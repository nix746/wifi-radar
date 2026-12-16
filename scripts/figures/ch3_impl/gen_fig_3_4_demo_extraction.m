function figs = gen_fig_3_4_demo_extraction(show_figure, save_png)
% GEN_FIG_3_4_DEMO_EXTRACTION
% Figures 3.4a-b for Chapter 3 of the thesis:
%   Split into two separate figures on a unified Per_F [dB] scale using a
%   deterministic multi-target scenario from run_random_demo (seed 7):
%     Fig 3.4a (1x1): Range-Doppler periodogram before target extraction
%     Fig 3.4b (1x2): Extraction results — Binary STC vs. Coherent STC
%
% Output files:
%   thesis/img/ch3_impl/rys_3_4a_demo_przed_ekstrakcja.png
%   thesis/img/ch3_impl/rys_3_4b_demo_wyniki_stc.png

if nargin < 1 || isempty(show_figure), show_figure = true; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

project_root = fullfile(fileparts(mfilename('fullpath')), '..', '..', '..');
addpath(project_root);
init_paths();

fprintf('=================================================================\n');
fprintf('  Generating Fig. 3.4a-b: Multi-target extraction demo (seed 7)\n');
fprintf('=================================================================\n');

res = run_random_demo(3, 7, false);

Per_dB_base = 10 * log10(res.Per_before + 1e-12);
Per_dB_bin  = 10 * log10(res.Per_after_bin + 1e-12);
Per_dB_coh  = 10 * log10(res.Per_after_coh + 1e-12);

c_lims = [-45, 0];
v_lims = [-25, 25];
r_lims = [0, 50];

% 1. Figure 3.4a: 1x1 periodogram before extraction
fig_before = figure('Name', 'Figure 3.4a - Multi-target Periodogram Before Extraction (Seed 7)', ...
    'Color', 'white', 'Position', [100, 100, 680, 540], 'Visible', 'off');
tl_before = tiledlayout(fig_before, 1, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

ax1 = nexttile(tl_before, 1);
plot_panel(ax1, res.axis_velocity, res.axis_range, Per_dB_base, [], ...
    c_lims, v_lims, r_lims, res.targets_true, [], '', ...
    sprintf('Mapa odległość%sprędkość przed ekstrakcją (802.11ax, CBW40, MCS 5, Model-C)', char(8211)), true);

cb1 = colorbar(ax1);
cb1.Layout.Tile = 'east';
cb1.Label.String = 'Moc periodogramu [dB]';
cb1.Label.FontSize = 10.5;
cb1.Label.Interpreter = 'none';

save_thesis_figure(fig_before, 'ch3_impl', 'rys_3_4a_demo_przed_ekstrakcja.png', show_figure, save_png);

% 2. Figure 3.4b: 1x2 comparison of Binary STC vs Coherent STC results
fig_after = figure('Name', 'Figure 3.4b - Multi-target Extraction Results: Binary vs Coherent STC (Seed 7)', ...
    'Color', 'white', 'Position', [100, 100, 1240, 540], 'Visible', 'off');
tl_after = tiledlayout(fig_after, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl_after, 'Wyniki ekstrakcji celów (802.11ax, CBW40, MCS 5, Model-C)', ...
    'FontSize', 13, 'FontWeight', 'bold', 'Interpreter', 'none');

% Panel (a): After Binary STC
ax2 = nexttile(tl_after, 1);
plot_panel(ax2, res.axis_velocity, res.axis_range, Per_dB_bin, res.mask_B, ...
    c_lims, v_lims, r_lims, res.targets_true, res.targets_bin, 'Wykrycia Binary STC', ...
    'a) Binary STC (maskowanie binarne)', true);

% Panel (b): After Coherent STC
ax3 = nexttile(tl_after, 2);
plot_panel(ax3, res.axis_velocity, res.axis_range, Per_dB_coh, [], ...
    c_lims, v_lims, r_lims, res.targets_true, res.targets_coh, 'Wykrycia Coherent STC', ...
    'b) Coherent STC (odejmowanie koherentne)', false);

cb2 = colorbar(ax3);
cb2.Layout.Tile = 'east';
cb2.Label.String = 'Moc periodogramu [dB]';
cb2.Label.FontSize = 10.5;
cb2.Label.Interpreter = 'none';

save_thesis_figure(fig_after, 'ch3_impl', 'rys_3_4b_demo_wyniki_stc.png', show_figure, save_png);

if show_figure
    figs = [fig_before, fig_after];
else
    figs = gobjects(0);
end
fprintf('=================================================================\n');
end

function plot_panel(ax, axis_velocity, axis_range, Per_dB, mask_B, c_lims, v_lims, r_lims, ...
    targets_true, targets_det, det_label, panel_title, show_ylabel)
img = imagesc(ax, axis_velocity, axis_range, Per_dB);
if ~isempty(mask_B)
    set(img, 'AlphaData', double(mask_B));
    set(ax, 'Color', [0.15, 0.15, 0.15]);
end
axis(ax, 'xy');
colormap(ax, 'parula');
clim(ax, c_lims);
xlim(ax, v_lims);
ylim(ax, r_lims);

hold(ax, 'on');
plot(ax, [targets_true.velocity_mps], [targets_true.range_m], ...
    'o', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'w', ...
    'MarkerSize', 9, 'LineWidth', 1.3, 'DisplayName', 'Cele rzeczywiste');
if ~isempty(targets_det)
    plot(ax, [targets_det.v_hat], [targets_det.d_hat], ...
        'kx', 'MarkerSize', 11, 'LineWidth', 2.0, 'DisplayName', det_label);
end
hold(ax, 'off');

legend(ax, 'Location', 'northeast', 'FontSize', 9.5, 'Color', 'white', 'Interpreter', 'none');
title(ax, panel_title, 'FontSize', 11.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax, 'Prędkość radialna [m/s]', 'FontSize', 11, 'Interpreter', 'none');
if show_ylabel
    ylabel(ax, 'Odległość [m]', 'FontSize', 11, 'Interpreter', 'none');
end
set(ax, 'FontSize', 10, 'LineWidth', 1.0);
grid(ax, 'on');
box(ax, 'on');
end
