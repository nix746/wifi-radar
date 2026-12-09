function fig = gen_fig_result_rd(show_figure, save_png)
% GEN_FIG_RESULT_RD
% 1x2 figure for the defense presentation showing the processed Range-Doppler
% map (802.11ax, CBW80, TGax Model-C) after slow-time mean subtraction,
% DC interpolation, and 2D Blackman-Harris windowing:
%   (a) Full unambiguous map - 3D mesh
%   (b) Target zone zoom (R: 0-30 m, v: +/-25 m/s) - 2D with Coherent STC detections
%
% Output file: presentation/img/rys_mapa_range_doppler_wynikowa.png

if nargin < 1 || isempty(show_figure), show_figure = false; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

pres_dir     = fileparts(mfilename('fullpath'));
project_root = fullfile(pres_dir, '..');
addpath(project_root);
init_paths();

wifi_standard = '802.11ax';
cbw           = 'CBW80';
channel_model = 'Model-C';

targets = [ ...
    struct('range_m', 7.5,  'velocity_mps', -4.0,  'type', 'human'), ...
    struct('range_m', 18.0, 'velocity_mps', +14.0, 'type', 'car') ...
    ];

rng(42);
[waveform, fs, params, cfg] = step1_transmitter(wifi_standard, cbw, 0);

rng(23);
[rx_signal, fc, intrinsic_delay] = step2_channel(waveform, fs, channel_model, cfg, targets);

radar_data = step3_receiver(rx_signal, waveform, fs, fc, params, [], [], intrinsic_delay);
[targets_det, ~, ~, ~, ~, diag_info] = step4_interpreter( ...
    radar_data, fs, fc, 1e-3, 'coherent', [], false);

axis_range    = radar_data.axis_range;
axis_velocity = radar_data.axis_velocity;
P_proc_dB     = 10 * log10(radar_data.Per_F + 1e-12);

c_lims = [-45, 55];
z_lims = [-45, 55];

step_r = 8;
step_v = 4;
idx_r  = 1:step_r:length(axis_range);
idx_v  = 1:step_v:length(axis_velocity);

vis_mode = 'off';
if show_figure, vis_mode = 'on'; end

fig = figure('Name', 'Wynikowa mapa Range-Doppler (3D i 2D)', ...
    'Color', 'white', 'Position', [100, 100, 1280, 480], 'Visible', vis_mode);
tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

% Panel (a): Processed 3D mesh
ax1 = nexttile(tl, 1);
mesh(ax1, axis_velocity(idx_v), axis_range(idx_r), max(P_proc_dB(idx_r, idx_v), z_lims(1)));
colormap(ax1, 'parula');
clim(ax1, c_lims);
view(ax1, -35, 42);
xlim(ax1, [axis_velocity(1), axis_velocity(end)]);
ylim(ax1, [0, axis_range(end)]);
zlim(ax1, z_lims);
title(ax1, 'a) Cała mapa po przetwarzaniu (widok 3D)', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax1, 'Prędkość radialna [m/s]', 'FontSize', 11.5, 'Interpreter', 'none');
ylabel(ax1, 'Odległość [m]', 'FontSize', 11.5, 'Interpreter', 'none');
zlabel(ax1, 'Moc periodogramu [dB]', 'FontSize', 11.5, 'Interpreter', 'none');
set(ax1, 'FontSize', 10.5, 'LineWidth', 0.9);
grid(ax1, 'on');

% Panel (b): Processed 2D zoom on target zone with Coherent STC detections
ax2 = nexttile(tl, 2);
imagesc(ax2, axis_velocity, axis_range, P_proc_dB);
axis(ax2, 'xy');
colormap(ax2, 'parula');
clim(ax2, c_lims);
xlim(ax2, [-25, 25]);
ylim(ax2, [0, 30]);
hold(ax2, 'on');
plot(ax2, targets(1).velocity_mps, targets(1).range_m, 'r+', 'MarkerSize', 11, 'LineWidth', 2.0, ...
    'DisplayName', sprintf('Pieszy (%.1f m, %+.1f m/s)', targets(1).range_m, targets(1).velocity_mps));
plot(ax2, targets(2).velocity_mps, targets(2).range_m, 'mx', 'MarkerSize', 11, 'LineWidth', 2.0, ...
    'DisplayName', sprintf('Samochód (%.1f m, %+.1f m/s)', targets(2).range_m, targets(2).velocity_mps));
if ~isempty(targets_det)
    plot(ax2, [targets_det.v_hat], [targets_det.d_hat], 'ko', 'MarkerSize', 11, 'LineWidth', 2.0, ...
        'DisplayName', sprintf('Wykrycia %s', diag_info.algorithm.name));
end
hold(ax2, 'off');
legend(ax2, 'Location', 'northwest', 'FontSize', 10, 'Interpreter', 'none');
title(ax2, 'b) Zbliżenie na strefę celów (widok 2D)', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax2, 'Prędkość radialna [m/s]', 'FontSize', 11.5, 'Interpreter', 'none');
ylabel(ax2, 'Odległość [m]', 'FontSize', 11.5, 'Interpreter', 'none');
set(ax2, 'FontSize', 10.5, 'LineWidth', 1.0, 'Box', 'on');
grid(ax2, 'on');
set(ax2, 'GridColor', [1 1 1], 'GridAlpha', 0.25);

cb = colorbar(ax2);
cb.Layout.Tile = 'east';
cb.Label.String = 'Moc [dB]';
cb.Label.FontSize = 11.5;
cb.Label.Interpreter = 'none';
cb.FontSize = 10.5;

if save_png
    out_dir = fullfile(pres_dir, 'img');
    if ~exist(out_dir, 'dir')
        mkdir(out_dir);
    end
    out_file = fullfile(out_dir, 'rys_mapa_range_doppler_wynikowa.png');
    exportgraphics(fig, out_file, 'Resolution', 300);
    fprintf('Saved: %s\n', out_file);
end

if ~show_figure
    close(fig);
end
end
