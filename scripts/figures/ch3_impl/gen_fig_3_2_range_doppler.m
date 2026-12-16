function figs = gen_fig_3_2_range_doppler(show_figure, save_png)
% GEN_FIG_3_2_RANGE_DOPPLER
% Experiment IMPL-2: Comparison of Baseline vs. Conditioned 2D Range-Doppler
% periodograms for IEEE 802.11ax (CBW40, 40 MHz, MCS 5) in a multipath TGax
% Model-C channel with two moving targets (pedestrian and vehicle), split
% into two separate two-panel (1x2) figures on a unified unnormalized Per_F [dB] scale:
%   Fig 3.2a (3D full unambiguous map):
%     (a) Baseline - 3D mesh (no static echo removal, rectangular window)
%     (b) Conditioned - 3D mesh (slow-time mean subtraction + DC interpolation + 2D Blackman-Harris)
%   Fig 3.2b (2D zoom on target zone: R: 0-30 m, v: +/-25 m/s):
%     (a) Baseline - 2D zoom
%     (b) Conditioned - 2D zoom with true target positions
%
% Output files:
%   thesis/img/ch3_impl/rys_3_2a_mapa_range_doppler_3d.png
%   thesis/img/ch3_impl/rys_3_2b_mapa_range_doppler_2d.png

if nargin < 1 || isempty(show_figure), show_figure = true; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

fprintf('=================================================================\n');
fprintf('  Generating Fig. 3.2a-b: Range-Doppler Maps 3D & 2D (CBW40, MCS 5)\n');
fprintf('=================================================================\n');

project_root = fullfile(fileparts(mfilename('fullpath')), '..', '..', '..');
addpath(project_root);
init_paths();

wifi_standard = '802.11ax';
cbw           = 'CBW40';
mcs           = 5;
channel_model = 'Model-C';

targets = [ ...
    struct('range_m', 16.0, 'velocity_mps', -4.0,  'type', 'human'), ...
    struct('range_m', 12.0, 'velocity_mps', +14.0, 'type', 'car') ...
    ];

% 1. Run transmitter, TGax channel, and receiver
rng(42);
[waveform, fs, params, cfg] = step1_transmitter(wifi_standard, cbw, mcs);

rng(23); % Deterministic seed for reproducible TGax Model-C channel realization
[rx_signal, fc, intrinsic_delay] = step2_channel(waveform, fs, channel_model, cfg, targets);

radar_data = step3_receiver(rx_signal, waveform, fs, fc, params, [], [], intrinsic_delay);

axis_range    = radar_data.axis_range;
axis_velocity = radar_data.axis_velocity;
Nfft          = radar_data.Nfft;
n_symbols     = radar_data.n_symbols;

% 2. Real unnormalized Per_F [dB]: baseline (rect, with DPI) vs conditioned (MTI + DC + 2D BH)
[~, ~, ~, ~, P_raw_lin] = compute_range_doppler_map( ...
    radar_data.H_raw, Nfft, n_symbols, params.active_mask, 4, false);
P_raw_dB  = 10 * log10(P_raw_lin + 1e-12);
P_proc_dB = 10 * log10(radar_data.Per_F + 1e-12);

fprintf('  [Baseline]    Per_F [median, max] = [%.1f, %+.1f] dB\n', median(P_raw_dB(:)), max(P_raw_dB(:)));
fprintf('  [Conditioned] Per_F [median, max] = [%.1f, %+.1f] dB\n', median(P_proc_dB(:)), max(P_proc_dB(:)));

% 3. Figure 3.2a: 1x2 3D mesh comparison (full unambiguous map)
c_lims = [-45, 55];
z_lims = [-45, 55];

step_r = 4;
step_v = 4;
idx_r  = 1:step_r:length(axis_range);
idx_v  = 1:step_v:length(axis_velocity);

fig3d = figure('Name', 'Figure 3.2a - Range-Doppler Map 3D: Baseline vs Conditioned (CBW40, MCS 5)', ...
    'Color', 'white', 'Position', [100, 100, 1280, 540], 'Visible', 'off');
tl3d = tiledlayout(fig3d, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl3d, sprintf('Mapa odległość%sprędkość %s widok 3D (802.11ax, %s, MCS %d)', char(8211), char(8211), cbw, mcs), ...
    'FontSize', 13, 'FontWeight', 'bold', 'Interpreter', 'none');

% Panel (a): Before DSP - 3D mesh
ax1 = nexttile(tl3d, 1);
mesh(ax1, axis_velocity(idx_v), axis_range(idx_r), max(P_raw_dB(idx_r, idx_v), z_lims(1)));
colormap(ax1, 'parula');
clim(ax1, c_lims);
view(ax1, -35, 42);
xlim(ax1, [axis_velocity(1), axis_velocity(end)]);
ylim(ax1, [0, axis_range(end)]);
zlim(ax1, z_lims);
title(ax1, 'a) Periodogram bazowy (bez tłumienia ech stałych)', ...
    'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax1, 'Prędkość radialna [m/s]', 'FontSize', 10.5, 'Interpreter', 'none');
ylabel(ax1, 'Odległość [m]', 'FontSize', 10.5, 'Interpreter', 'none');
zlabel(ax1, 'Moc periodogramu [dB]', 'FontSize', 10.5, 'Interpreter', 'none');
set(ax1, 'FontSize', 10, 'LineWidth', 0.9);
grid(ax1, 'on');

% Panel (b): After DSP - 3D mesh (identical uniform grid and real Z scale)
ax2 = nexttile(tl3d, 2);
mesh(ax2, axis_velocity(idx_v), axis_range(idx_r), max(P_proc_dB(idx_r, idx_v), z_lims(1)));
colormap(ax2, 'parula');
clim(ax2, c_lims);
view(ax2, -35, 42);
xlim(ax2, [axis_velocity(1), axis_velocity(end)]);
ylim(ax2, [0, axis_range(end)]);
zlim(ax2, z_lims);
title(ax2, 'b) Po usunięciu ech stałych, interpolacji DC i oknowaniu 2D', ...
    'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax2, 'Prędkość radialna [m/s]', 'FontSize', 10.5, 'Interpreter', 'none');
ylabel(ax2, 'Odległość [m]', 'FontSize', 10.5, 'Interpreter', 'none');
zlabel(ax2, 'Moc periodogramu [dB]', 'FontSize', 10.5, 'Interpreter', 'none');
set(ax2, 'FontSize', 10, 'LineWidth', 0.9);
grid(ax2, 'on');

cb3d = colorbar(ax2);
cb3d.Layout.Tile = 'east';
cb3d.Label.String = 'Moc periodogramu [dB]';
cb3d.Label.FontSize = 10.5;
cb3d.Label.Interpreter = 'none';

save_thesis_figure(fig3d, 'ch3_impl', 'rys_3_2a_mapa_range_doppler_3d.png', show_figure, save_png);

% 4. Figure 3.2b: 1x2 2D zoom comparison on target zone
zoom_r = [0, 30];
zoom_v = [-25, 25];

fig2d = figure('Name', 'Figure 3.2b - Range-Doppler Map 2D: Baseline vs Conditioned (CBW40, MCS 5)', ...
    'Color', 'white', 'Position', [100, 100, 1240, 540], 'Visible', 'off');
tl2d = tiledlayout(fig2d, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl2d, sprintf('Mapa odległość%sprędkość %s zbliżenie 2D na strefę celów (802.11ax, %s, MCS %d)', char(8211), char(8211), cbw, mcs), ...
    'FontSize', 13, 'FontWeight', 'bold', 'Interpreter', 'none');

% Panel (a): Before DSP - 2D zoom
ax3 = nexttile(tl2d, 1);
imagesc(ax3, axis_velocity, axis_range, P_raw_dB);
axis(ax3, 'xy');
colormap(ax3, 'parula');
clim(ax3, c_lims);
xlim(ax3, zoom_v);
ylim(ax3, zoom_r);
hold(ax3, 'on');
plot(ax3, targets(1).velocity_mps, targets(1).range_m, 'o', ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', [0.92, 0.20, 0.20], 'MarkerSize', 8.5, 'LineWidth', 1.3, ...
    'DisplayName', strrep(sprintf('Pieszy (%.1f m, %+.1f m/s)', targets(1).range_m, targets(1).velocity_mps), '.', ','));
plot(ax3, targets(2).velocity_mps, targets(2).range_m, 'd', ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'w', 'MarkerSize', 9, 'LineWidth', 1.4, ...
    'DisplayName', strrep(sprintf('Samochód (%.1f m, %+.1f m/s)', targets(2).range_m, targets(2).velocity_mps), '.', ','));
hold(ax3, 'off');
legend(ax3, 'Location', 'northwest', 'FontSize', 9.5, 'Interpreter', 'none');
title(ax3, 'a) Periodogram bazowy (bez tłumienia ech stałych)', ...
    'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax3, 'Prędkość radialna [m/s]', 'FontSize', 11, 'Interpreter', 'none');
ylabel(ax3, 'Odległość [m]', 'FontSize', 11, 'Interpreter', 'none');
set(ax3, 'FontSize', 10, 'LineWidth', 1.0, 'Box', 'on');
grid(ax3, 'on');
set(ax3, 'GridColor', [1 1 1], 'GridAlpha', 0.25);

% Panel (b): After DSP - 2D zoom with true target positions
ax4 = nexttile(tl2d, 2);
imagesc(ax4, axis_velocity, axis_range, P_proc_dB);
axis(ax4, 'xy');
colormap(ax4, 'parula');
clim(ax4, c_lims);
xlim(ax4, zoom_v);
ylim(ax4, zoom_r);
hold(ax4, 'on');
plot(ax4, targets(1).velocity_mps, targets(1).range_m, 'o', ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', [0.92, 0.20, 0.20], 'MarkerSize', 8.5, 'LineWidth', 1.3, ...
    'DisplayName', strrep(sprintf('Pieszy (%.1f m, %+.1f m/s)', targets(1).range_m, targets(1).velocity_mps), '.', ','));
plot(ax4, targets(2).velocity_mps, targets(2).range_m, 'd', ...
    'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'w', 'MarkerSize', 9, 'LineWidth', 1.4, ...
    'DisplayName', strrep(sprintf('Samochód (%.1f m, %+.1f m/s)', targets(2).range_m, targets(2).velocity_mps), '.', ','));
hold(ax4, 'off');
legend(ax4, 'Location', 'northwest', 'FontSize', 9.5, 'Interpreter', 'none');
title(ax4, 'b) Po usunięciu ech stałych, interpolacji DC i oknowaniu 2D', ...
    'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax4, 'Prędkość radialna [m/s]', 'FontSize', 11, 'Interpreter', 'none');
set(ax4, 'FontSize', 10, 'LineWidth', 1.0, 'Box', 'on');
grid(ax4, 'on');
set(ax4, 'GridColor', [1 1 1], 'GridAlpha', 0.25);

cb2d = colorbar(ax4);
cb2d.Layout.Tile = 'east';
cb2d.Label.String = 'Moc periodogramu [dB]';
cb2d.Label.FontSize = 10.5;
cb2d.Label.Interpreter = 'none';

save_thesis_figure(fig2d, 'ch3_impl', 'rys_3_2b_mapa_range_doppler_2d.png', show_figure, save_png);

if show_figure
    figs = [fig3d, fig2d];
else
    figs = gobjects(0);
end
fprintf('=================================================================\n');
end
