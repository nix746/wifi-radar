function fig = gen_bandwidth_range_resolution(show_figure, save_png)
% GEN_BANDWIDTH_RANGE_RESOLUTION
% Range resolution limit vs. channel bandwidth:
%   Unnormalized 1D range periodogram cuts Per_F [dB] for bandwidths B = 20, 40, 80, 160 MHz
%   (IEEE 802.11ax, MCS 0, TGax Model-A) for two close targets separated
%   by Delta_R = 3.75 m (R_1 = 7.50 m, R_2 = 11.25 m) under constant AP
%   transmit power (P_tx = 100 mW EIRP, P_N = k_B * T * B * F).
%
% Output file: thesis/img/ch4_sim/rys_4_1_przekroj_odleglosci_pasma.png

if nargin < 1 || isempty(show_figure), show_figure = true; end
if nargin < 2 || isempty(save_png),    save_png    = true; end

fprintf('=================================================================\n');
fprintf('  Generating Bandwidth vs Range Resolution\n');
fprintf('=================================================================\n');

project_root = fullfile(fileparts(mfilename('fullpath')), '..');
addpath(project_root);
init_paths();

wifi_standard = '802.11ax';
channel_model = 'Model-A';
mcs           = 0;

cbw_list   = {'CBW20', 'CBW40', 'CBW80', 'CBW160'};
bw_mhz     = [20, 40, 80, 160];
delta_r_th = 3e8 ./ (2 * bw_mhz * 1e6);

% Constant AP EIRP (100 mW): default P_rx in step2_channel, thermal noise P_N = k_B*T_0*B*F (NF = 7 dB)
nf_dB = 7.0;

r1_m = 7.50;
r2_m = 11.25;
v_ms = 6.0;

targets = [ ...
    struct('range_m', r1_m, 'velocity_mps', v_ms, 'type', 'human'), ...
    struct('range_m', r2_m, 'velocity_mps', v_ms, 'type', 'car') ...
    ];

cuts_dB = cell(1, 4);
axes_r  = cell(1, 4);

for i = 1:numel(cbw_list)
    cbw = cbw_list{i};

    rng(42);
    [waveform, fs, params, cfg] = step1_transmitter(wifi_standard, cbw, mcs);

    rng(23);
    [rx_signal, fc, intrinsic_delay] = step2_channel(waveform, fs, channel_model, cfg, targets, [], [], nf_dB);

    radar_data = step3_receiver(rx_signal, waveform, fs, fc, params, [], [], intrinsic_delay);
    [det, ~, ~, eta, pnfr, dg] = step4_interpreter(radar_data, fs, fc, 1e-3, 'coherent', [], false);

    P_map = radar_data.Per_F;
    [~, max_idx] = max(P_map(:));
    [~, dop_col] = ind2sub(size(P_map), max_idx);

    cuts_dB{i} = 10 * log10(P_map(:, dop_col) + 1e-12);
    axes_r{i}  = radar_data.axis_range;

    ax_r       = radar_data.axis_range;
    far_mask   = (ax_r >= 60) & (ax_r <= 300);
    bg_2d_dB   = median(10 * log10(P_map(far_mask, :) + 1e-12), 'all');
    cfar_rel   = 10 * log10(eta / dg.sigma2_hat);
    r_ests     = sort([det.d_hat]);
    r_ests_str = sprintf('%.2f ', r_ests(1:min(2, numel(r_ests))));
    fprintf('  [%s] Delta_R_th = %.2f m | R_hat = [%s] m | PNFR(1) = %.1f dB | BG(60-300m) = %.1f dB | sigma2 = %.1f dB | CFAR_rel = %.2f dB\n', ...
        cbw, delta_r_th(i), strtrim(r_ests_str), pnfr.pnfr_dB(1), bg_2d_dB, 10 * log10(dg.sigma2_hat), cfar_rel);
end

fig = figure('Name', 'Figure 4.1 - Range Resolution vs Bandwidth', ...
    'Color', 'white', 'Position', [100, 100, 860, 540], 'Visible', 'off');

colors = [ ...
    0.0000, 0.4470, 0.7410; ...
    0.8500, 0.3250, 0.0980; ...
    0.4660, 0.6740, 0.1880; ...
    0.6350, 0.0780, 0.1840  ...
    ];
line_widths = [1.8, 1.8, 1.8, 2.1];

hold on;
for i = 1:4
    plot(axes_r{i}, cuts_dB{i}, ...
        'Color', colors(i, :), ...
        'LineStyle', '-', ...
        'LineWidth', line_widths(i), ...
        'DisplayName', sprintf('%d MHz', bw_mhz(i)));
end

xline(r1_m, ':k', 'LineWidth', 1.4, 'HandleVisibility', 'off');
xline(r2_m, '--k', 'LineWidth', 1.2, 'HandleVisibility', 'off');
text(r1_m - 0.45, -45, 'Rowerzysta', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'middle', ...
    'FontSize', 9.5, 'Color', 'k', 'BackgroundColor', 'white', ...
    'Margin', 1, 'Interpreter', 'none');
text(r2_m + 0.45, -45, 'Samochód', ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle', ...
    'FontSize', 9.5, 'Color', 'k', 'BackgroundColor', 'white', ...
    'Margin', 1, 'Interpreter', 'none');
hold off;

xlim([0, 45]);
ylim([-55, 35]);

title('Wpływ szerokości pasma na rozdzielczość odległościową', ...
    'FontSize', 12, 'FontWeight', 'bold', 'Interpreter', 'none');
xlabel('Odległość [m]', 'FontSize', 11, 'Interpreter', 'none');
ylabel('Moc periodogramu [dB]', 'FontSize', 11, 'Interpreter', 'none');

leg = legend('Location', 'northeast', 'FontSize', 10, 'Interpreter', 'none');
leg.Box = 'on';

set(gca, 'FontSize', 10.5, 'LineWidth', 1.0, 'Box', 'on');
grid on; box on;
set(gca, 'GridAlpha', 0.25);

save_thesis_figure(fig, 'ch4_sim', 'rys_4_1_przekroj_odleglosci_pasma.png', show_figure, save_png);
if ~show_figure
    fig = [];
end
fprintf('=================================================================\n');
end
