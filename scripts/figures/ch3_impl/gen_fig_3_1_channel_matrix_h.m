function figs = gen_fig_3_1_channel_matrix_h(show_figure, save_png)
% GEN_FIG_3_1_CHANNEL_MATRIX_H
% Experiment IMPL-1: Chained before/after visualization of the channel transfer
% matrix H(k,l) across 3 two-panel figures on identical centered axes
% k in [-256, +255] and unified [-42, 10] dB scale (IEEE 802.11ax, CBW40, MCS 5, TGax Model-C):
%   Fig 3.1a: H_raw       -> H_no_static (slow-time mean removal)
%   Fig 3.1b: H_no_static -> H_shifted   (DC null interpolation)
%   Fig 3.1c: H_shifted   -> H_win       (2D Blackman-Harris window)
%
% Output files:
%   thesis/img/ch3_impl/rys_3_1a_macierz_h_tlumienie_ech.png
%   thesis/img/ch3_impl/rys_3_1b_macierz_h_interpolacja_dc.png
%   thesis/img/ch3_impl/rys_3_1c_macierz_h_okno_2d.png

if nargin < 1 || isempty(show_figure), show_figure = true; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

fprintf('=================================================================\n');
fprintf('  Generating Fig. 3.1a-c: Chained Channel Matrix H (CBW40, MCS 5)\n');
fprintf('=================================================================\n');

% 1. Initialize paths and deterministic seed
project_root = fullfile(fileparts(mfilename('fullpath')), '..', '..', '..');
addpath(project_root);
init_paths();
rng(42);

wifi_standard = '802.11ax';
cbw           = 'CBW40';
mcs           = 5;
channel_model = 'Model-C';

% 2. Run transmitter, TGax channel, and receiver pipeline
[waveform, fs, params, cfg] = step1_transmitter(wifi_standard, cbw, mcs);

rng(23); % Deterministic seed for reproducible TGax Model-C channel realization
targets = [ ...
    struct('range_m', 16.0, 'velocity_mps', -4.0,  'type', 'human'), ...
    struct('range_m', 12.0, 'velocity_mps', +14.0, 'type', 'car') ...
    ];
[rx_signal, fc, intrinsic_delay] = step2_channel(waveform, fs, channel_model, cfg, targets);

radar_data = step3_receiver(rx_signal, waveform, fs, fc, params, [], [], intrinsic_delay);
Nfft      = radar_data.Nfft;
n_symbols = radar_data.n_symbols;

H_raw       = radar_data.H_raw;
H_no_static = radar_data.H_no_static;
H_shifted   = radar_data.H_shifted;
H_win       = radar_data.H_shifted .* radar_data.W;

total_power_raw_dB  = 10 * log10(mean(abs(H_raw(:)).^2));
total_power_proc_dB = 10 * log10(mean(abs(H_no_static(:)).^2));
total_drop_dB       = total_power_raw_dB - total_power_proc_dB;

fprintf('  Total power before static removal: %+.2f dB\n', total_power_raw_dB);
fprintf('  Total power after static removal:  %+.2f dB (drop of %.2f dB)\n', total_power_proc_dB, total_drop_dB);

% 3. Convert all 4 states to magnitude |H(k,l)| [dB] and log statistics
H_raw_dB       = 20 * log10(abs(H_raw)       + 1e-9);
H_no_static_dB = 20 * log10(abs(H_no_static) + 1e-9);
H_shifted_dB   = 20 * log10(abs(H_shifted)   + 1e-9);
H_win_dB       = 20 * log10(abs(H_win)       + 1e-9);

act_centered   = logical(params.active_mask);
dc_centered    = params.dc_indices;
guard_centered = ~act_centered;
guard_centered(dc_centered) = false;

log_stage_stats('H_raw',       H_raw_dB,       act_centered, ~act_centered, guard_centered, dc_centered);
log_stage_stats('H_no_static', H_no_static_dB, act_centered, ~act_centered, guard_centered, dc_centered);
log_stage_stats('H_shifted',   H_shifted_dB,   act_centered, ~act_centered, guard_centered, dc_centered);
log_stage_stats('H_win',       H_win_dB,       act_centered, ~act_centered, guard_centered, dc_centered);

% 4. Render 3 chained two-panel figures on identical axes and unified [-42, 10] dB scale
c_lims     = [-42, 10];
sym_axis   = 1:n_symbols;
k_centered = (-Nfft/2) : (Nfft/2 - 1);
y_label    = 'Indeks podnośnej k (częstotliwość)';

fig1 = render_h_pair( ...
    H_raw_dB, H_no_static_dB, sym_axis, k_centered, y_label, ...
    'Macierz transmitancji H[k,l]: tłumienie ech stałych (802.11ax, CBW40, MCS 5)', ...
    'a) Przed tłumieniem ech stałych (z echem DPI i clutterem)', ...
    'b) Po odjęciu średniej czasowej (widoczna luka DC)', ...
    c_lims, 'Figure 3.1a - Channel Matrix H(k,l): Static Echo Removal', ...
    'rys_3_1a_macierz_h_tlumienie_ech.png', show_figure, save_png);

fig2 = render_h_pair( ...
    H_no_static_dB, H_shifted_dB, sym_axis, k_centered, y_label, ...
    'Macierz transmitancji H[k,l]: interpolacja luk DC (802.11ax, CBW40, MCS 5)', ...
    'a) Przed interpolacją luk DC (ciemna linia przy k = 0)', ...
    'b) Po interpolacji liniowej luk DC', ...
    c_lims, 'Figure 3.1b - Channel Matrix H(k,l): DC Null Interpolation', ...
    'rys_3_1b_macierz_h_interpolacja_dc.png', show_figure, save_png);

fig3 = render_h_pair( ...
    H_shifted_dB, H_win_dB, sym_axis, k_centered, y_label, ...
    sprintf('Macierz transmitancji H[k,l]: oknowanie 2D Blackmana%sHarrisa (802.11ax, CBW40, MCS 5)', char(8211)), ...
    'a) Przed oknowaniem (po interpolacji luk DC)', ...
    sprintf('b) Po nałożeniu okna 2D Blackmana%sHarrisa', char(8211)), ...
    c_lims, 'Figure 3.1c - Channel Matrix H(k,l): 2D Blackman-Harris Window', ...
    'rys_3_1c_macierz_h_okno_2d.png', show_figure, save_png);

if show_figure
    figs = [fig1, fig2, fig3];
else
    figs = gobjects(0);
end
fprintf('=================================================================\n');
end

function log_stage_stats(label, mat_dB, act_mask, inact_mask, guard_mask, dc_idx)
act_vals   = mat_dB(act_mask, :);
inact_vals = mat_dB(inact_mask, :);
guard_vals = mat_dB(guard_mask, :);
dc_vals    = mat_dB(dc_idx, :);
fprintf(['  %-11s | all med=%6.1f max=%6.1f | act [p5,med,p95,max]=[%5.1f,%5.1f,%5.1f,%5.1f] ' ...
         '| inact med=%5.1f max=%6.1f | guard med=%5.1f max=%5.1f | dc med=%5.1f max=%5.1f\n'], ...
    label, median(mat_dB(:)), max(mat_dB(:)), ...
    prctile(act_vals(:), 5), median(act_vals(:)), prctile(act_vals(:), 95), max(act_vals(:)), ...
    median(inact_vals(:)), max(inact_vals(:)), ...
    median(guard_vals(:)), max(guard_vals(:)), ...
    median(dc_vals(:)), max(dc_vals(:)));
end

function fig = render_h_pair(mat_a_dB, mat_b_dB, sym_axis, k_axis, y_label, main_title, ...
    title_a, title_b, c_lims, fig_name, out_filename, show_figure, save_png)
fig = figure('Name', fig_name, ...
    'Color', 'white', 'Position', [100, 100, 1240, 540], 'Visible', 'off');
tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl, main_title, 'FontSize', 13.5, 'FontWeight', 'bold', 'Interpreter', 'none');

mats_dB = {mat_a_dB, mat_b_dB};
titles  = {title_a, title_b};

for p = 1:2
    ax = nexttile(tl, p);
    imagesc(ax, sym_axis, k_axis, mats_dB{p});
    axis(ax, 'xy');
    colormap(ax, 'parula');
    clim(ax, c_lims);
    title(ax, titles{p}, 'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
    xlabel(ax, 'Numer symbolu OFDM (czas wolny)', 'FontSize', 11, 'Interpreter', 'none');
    if p == 1
        ylabel(ax, y_label, 'FontSize', 11, 'Interpreter', 'none');
    end
    set(ax, 'FontSize', 10, 'LineWidth', 1.0, 'Box', 'on');
    grid(ax, 'on');
    set(ax, 'GridColor', [1 1 1], 'GridAlpha', 0.25);
end

cb = colorbar(ax);
cb.Layout.Tile = 'east';
cb.Label.String = 'Moduł transmitancji |H[k,l]| [dB]';
cb.Label.FontSize = 10.5;
cb.Label.Interpreter = 'none';

save_thesis_figure(fig, 'ch3_impl', out_filename, show_figure, save_png);
if ~show_figure
    fig = gobjects(0);
end
end
