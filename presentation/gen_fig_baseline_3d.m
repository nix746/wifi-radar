function fig = gen_fig_baseline_3d(show_figure, save_png)
% GEN_FIG_BASELINE_3D
% Standalone panel (a) from gen_fig_3_2_range_doppler.m for the defense presentation:
% Baseline 3D Range-Doppler periodogram (802.11ax, CBW80, TGax Model-C) without
% MTI, DC interpolation, or 2D Blackman-Harris windowing.
%
% Output file: presentation/img/rys_periodogram_bazowy_3d.png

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

axis_range    = radar_data.axis_range;
axis_velocity = radar_data.axis_velocity;
Nfft          = radar_data.Nfft;
n_symbols     = radar_data.n_symbols;

[~, ~, ~, ~, P_raw_lin] = compute_range_doppler_map( ...
    radar_data.H_raw, Nfft, n_symbols, params.active_mask, 4, false);
P_raw_dB = 10 * log10(P_raw_lin + 1e-12);

c_lims = [-45, 55];
z_lims = [-45, 55];

step_r = 8;
step_v = 4;
idx_r  = 1:step_r:length(axis_range);
idx_v  = 1:step_v:length(axis_velocity);

vis_mode = 'off';
if show_figure, vis_mode = 'on'; end

fig = figure('Name', 'Periodogram bazowy (widok 3D)', ...
    'Color', 'white', 'Position', [100, 100, 680, 480], 'Visible', vis_mode);
ax = axes(fig);
mesh(ax, axis_velocity(idx_v), axis_range(idx_r), max(P_raw_dB(idx_r, idx_v), z_lims(1)));
colormap(ax, 'parula');
clim(ax, c_lims);
view(ax, -35, 42);
xlim(ax, [axis_velocity(1), axis_velocity(end)]);
ylim(ax, [0, axis_range(end)]);
zlim(ax, z_lims);
title(ax, 'Periodogram bazowy (widok 3D)', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax, 'Prędkość radialna [m/s]', 'FontSize', 12, 'Interpreter', 'none');
ylabel(ax, 'Odległość [m]', 'FontSize', 12, 'Interpreter', 'none');
zlabel(ax, 'Moc periodogramu [dB]', 'FontSize', 12, 'Interpreter', 'none');
set(ax, 'FontSize', 11, 'LineWidth', 0.9);
grid(ax, 'on');

cb = colorbar(ax);
cb.Label.String = 'Moc [dB]';
cb.Label.FontSize = 11.5;
cb.Label.Interpreter = 'none';
cb.FontSize = 10.5;

if save_png
    out_dir = fullfile(pres_dir, 'img');
    if ~exist(out_dir, 'dir')
        mkdir(out_dir);
    end
    out_file = fullfile(out_dir, 'rys_periodogram_bazowy_3d.png');
    exportgraphics(fig, out_file, 'Resolution', 300);
    fprintf('Saved: %s\n', out_file);
end

if ~show_figure
    close(fig);
end
end
