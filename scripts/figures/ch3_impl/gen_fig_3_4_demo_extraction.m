function fig = gen_fig_3_4_demo_extraction(show_figure, save_png)
% GEN_FIG_3_4_DEMO_EXTRACTION
% Figure 3.4 for Chapter 3 of the thesis:
%   Comparison of the Range-Doppler map before target extraction, after
%   Binary STC masking, and after Coherent STC subtraction using a
%   deterministic multi-target scenario from run_random_demo (seed 7).
%
% Output file: thesis/img/ch3_impl/rys_3_4_demo_ekstrakcja_celow.png

if nargin < 1 || isempty(show_figure), show_figure = true; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

project_root = fullfile(fileparts(mfilename('fullpath')), '..', '..', '..');
addpath(project_root);
init_paths();

fprintf('=================================================================\n');
fprintf('  Generating Fig. 3.4: Multi-target extraction demo (seed 7)\n');
fprintf('=================================================================\n');

res = run_random_demo(3, 7, false);

Per_dB_base = 10 * log10(res.Per_before + 1e-12);
Per_dB_bin  = 10 * log10(res.Per_after_bin + 1e-12);
Per_dB_coh  = 10 * log10(res.Per_after_coh + 1e-12);

c_lims = [max(Per_dB_base(:)) - 60, max(Per_dB_base(:))];
v_lims = [-25, 25];
r_lims = [0, 50];

fig = figure('Name', 'Figure 3.4 - Multi-target Extraction Demo (Seed 7)', ...
    'Color', 'white', 'Position', [60, 120, 1420, 460], 'Visible', 'off');
tl = tiledlayout(fig, 1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl, 'Ekstrakcja celów w scenariuszu wielocelowym (802.11ax, CBW40, MCS 5, Model-C)', ...
    'FontSize', 12.5, 'FontWeight', 'bold', 'Interpreter', 'none');

% Panel (a): Before extraction
ax1 = nexttile(tl, 1);
plot_panel(ax1, res.axis_velocity, res.axis_range, Per_dB_base, [], ...
    c_lims, v_lims, r_lims, res.targets_true, [], '', ...
    'a) Periodogram przed ekstrakcją', true);

% Panel (b): After Binary STC
ax2 = nexttile(tl, 2);
plot_panel(ax2, res.axis_velocity, res.axis_range, Per_dB_bin, res.mask_B, ...
    c_lims, v_lims, r_lims, res.targets_true, res.targets_bin, 'Wykrycia Binary STC', ...
    'b) Po maskowaniu binarnym (Binary STC)', false);

% Panel (c): After Coherent STC
ax3 = nexttile(tl, 3);
plot_panel(ax3, res.axis_velocity, res.axis_range, Per_dB_coh, [], ...
    c_lims, v_lims, r_lims, res.targets_true, res.targets_coh, 'Wykrycia Coherent STC', ...
    'c) Po odejmowaniu koherentnym (Coherent STC)', false);

cb = colorbar(ax3);
cb.Layout.Tile = 'east';
cb.Label.String = 'Moc periodogramu [dB]';
cb.Label.FontSize = 10;
cb.Label.Interpreter = 'none';

save_thesis_figure(fig, 'ch3_impl', 'rys_3_4_demo_ekstrakcja_celow.png', show_figure, save_png);
if ~show_figure
    fig = [];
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
    'MarkerSize', 8, 'LineWidth', 1.2, 'DisplayName', 'Cele rzeczywiste');
if ~isempty(targets_det)
    plot(ax, [targets_det.v_hat], [targets_det.d_hat], ...
        'kx', 'MarkerSize', 10, 'LineWidth', 1.8, 'DisplayName', det_label);
end
hold(ax, 'off');

legend(ax, 'Location', 'northeast', 'FontSize', 8.5, 'Color', 'white', 'Interpreter', 'none');
title(ax, panel_title, 'FontSize', 10.5, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel(ax, 'Prędkość radialna [m/s]', 'FontSize', 10, 'Interpreter', 'none');
if show_ylabel
    ylabel(ax, 'Odległość [m]', 'FontSize', 10, 'Interpreter', 'none');
end
set(ax, 'FontSize', 9.5, 'LineWidth', 0.9);
grid(ax, 'on');
box(ax, 'on');
end
