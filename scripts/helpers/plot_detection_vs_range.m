function fig = plot_detection_vs_range(mc, styles, title_str, d_bp_m, ci_style, x_lim)
% PLOT_DETECTION_VS_RANGE Two-panel P_D(R) plot (Binary STC | Coherent STC) with
% 95% Wilson confidence intervals for every target class.
%
% Inputs:
%   mc        - Output struct of run_detection_monte_carlo
%   styles    - Struct array (one per class, same order as mc.cfg.classes):
%               label (Polish legend text), color [1x3], marker, optional ls
%   title_str - Figure super-title (Polish)
%   d_bp_m    - (Optional) TGax LoS/NLOS breakpoint distance [m] to mark (default: [])
%   ci_style  - (Optional) 'errorbar' (default) or 'band' (shaded 95% Wilson band)
%   x_lim     - (Optional) X-axis display limits [min, max] (default: [edges(1), edges(end)])
%
% Output:
%   fig       - Invisible figure handle (shown/exported by save_thesis_figure)

if nargin < 4
    d_bp_m = [];
end
if nargin < 5 || isempty(ci_style)
    ci_style = 'errorbar';
end

min_count = 3; % Bins with fewer samples are not plotted

edges   = mc.bins.edges;
if nargin < 6 || isempty(x_lim)
    x_lim = [edges(1), edges(end)];
end
centers = mc.bins.centers;
n_alg   = numel(mc.alg_names);
n_cls   = numel(styles);
bin_w   = mean(diff(edges));
offsets = ((1:n_cls) - (n_cls + 1) / 2) * 0.07 * bin_w; % Avoid overlapping error bars
letters = 'abcd';
use_band = strcmpi(ci_style, 'band');

has_dbp = ~isempty(d_bp_m) && isfinite(d_bp_m);
n_leg   = n_cls + double(has_dbp);
h_leg   = gobjects(1, n_leg);

fig_w = 1280;
if x_lim(2) > 35 || edges(end) > 35
    fig_w = 1340;
end

fig = figure('Name', title_str, 'Color', 'w', 'Position', [80, 100, fig_w, 560], 'Visible', 'off');
tl  = tiledlayout(fig, 1, n_alg, 'TileSpacing', 'compact', 'Padding', 'compact');
title(tl, title_str, 'FontSize', 13.5, 'FontWeight', 'bold', 'Interpreter', 'none');

for a = 1:n_alg
    ax = nexttile(tl, a);
    hold(ax, 'on');

    if use_band
        for c = 1:n_cls
            [pd, lo, hi] = extract_valid_bins(mc.bins, a, c, min_count);
            valid = ~isnan(pd) & ~isnan(lo) & ~isnan(hi);
            d = diff([false, valid, false]);
            seg_starts = find(d == 1);
            seg_ends   = find(d == -1) - 1;
            for s = 1:numel(seg_starts)
                idx_seg = seg_starts(s):seg_ends(s);
                if numel(idx_seg) >= 2
                    x_seg  = centers(idx_seg);
                    lo_seg = lo(idx_seg);
                    hi_seg = hi(idx_seg);
                    fill(ax, [x_seg, fliplr(x_seg)], [lo_seg, fliplr(hi_seg)], ...
                        styles(c).color, 'FaceAlpha', 0.11, 'EdgeColor', 'none', ...
                        'HandleVisibility', 'off');
                else
                    plot(ax, [centers(idx_seg), centers(idx_seg)], [lo(idx_seg), hi(idx_seg)], ...
                        'Color', styles(c).color, 'LineWidth', 1.0, 'HandleVisibility', 'off');
                end
            end
        end
    end

    for c = 1:n_cls
        [pd, lo, hi] = extract_valid_bins(mc.bins, a, c, min_count);
        ls = '-';
        if isfield(styles(c), 'ls') && ~isempty(styles(c).ls)
            ls = styles(c).ls;
        end

        marker_sz = 6.5;
        if numel(centers) > 12
            marker_sz = 5.0;
        end

        if use_band
            h = plot(ax, centers, pd, ...
                'Color', styles(c).color, 'LineStyle', ls, 'Marker', styles(c).marker, ...
                'MarkerFaceColor', styles(c).color, 'MarkerSize', marker_sz, ...
                'LineWidth', 1.9, 'DisplayName', styles(c).label);
        else
            h = errorbar(ax, centers + offsets(c), pd, pd - lo, hi - pd, ...
                'Color', styles(c).color, 'LineStyle', ls, 'Marker', styles(c).marker, ...
                'MarkerFaceColor', styles(c).color, 'MarkerSize', marker_sz, ...
                'LineWidth', 1.8, 'CapSize', 6, 'DisplayName', styles(c).label);
        end
        if a == 1
            h_leg(c) = h;
        end
    end
    if has_dbp
        h_dbp = xline(ax, d_bp_m, ':k', 'LineWidth', 1.5, ...
            'DisplayName', 'Granica LOS/NLOS');
        if a == 1
            h_leg(n_cls + 1) = h_dbp;
        end
    end
    hold(ax, 'off');

    xlim(ax, x_lim);
    ylim(ax, [0, 1.05]);
    if x_lim(1) == 0 && mod(x_lim(2), 5) == 0
        xticks(ax, 0:5:x_lim(2));
    else
        xticks(ax, edges(edges >= x_lim(1) & edges <= x_lim(2)));
    end
    yticks(ax, 0:0.2:1);
    yticklabels(ax, {'0', '0,2', '0,4', '0,6', '0,8', '1'});
    desc_pl = mc.alg_desc{a};
    if ~isempty(desc_pl)
        desc_pl = [upper(desc_pl(1)), desc_pl(2:end)];
    end
    title(ax, sprintf('%s) %s', letters(a), desc_pl), ...
        'FontSize', 11, 'FontWeight', 'bold', 'Interpreter', 'none');
    xlabel(ax, 'Odległość [m]', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel(ax, 'Prawdopodobieństwo detekcji P_D', 'FontSize', 11, 'FontWeight', 'bold');
    grid(ax, 'on');
    set(ax, 'GridAlpha', 0.25, 'Layer', 'top', 'Box', 'on', 'LineWidth', 1.1, 'FontSize', 10.5);
end

n_cols = min(n_leg, 3);
if n_leg == 4
    n_cols = 2;
elseif n_leg == 7 || n_leg == 8
    n_cols = 4;
end
leg = legend(h_leg, 'Orientation', 'horizontal', 'NumColumns', n_cols, ...
    'FontSize', 9.5, 'Interpreter', 'none');
leg.Layout.Tile = 'south';
end

function [pd, lo, hi] = extract_valid_bins(bins, a, c, min_count)
n  = reshape(bins.n(a, c, :), 1, []);
pd = reshape(bins.pd(a, c, :), 1, []);
lo = reshape(bins.ci_lo(a, c, :), 1, []);
hi = reshape(bins.ci_hi(a, c, :), 1, []);
sparse_bins = n < min_count;
pd(sparse_bins) = NaN;
lo(sparse_bins) = NaN;
hi(sparse_bins) = NaN;
end
