function figs = run_all_figures(show_figures, save_png)
% RUN_ALL_FIGURES Generates and displays all active thesis figures.
%
% Usage:
%   run_all_figures()             % Generate and open all figure windows (save_png = false)
%   run_all_figures(true, false)  % Display figures only without overwriting PNGs
%   run_all_figures(false, true)  % Headless batch export to thesis/img/
%
% Inputs:
%   show_figures - (Optional) Open each figure in its own window (default: true)
%   save_png     - (Optional) Save 300 DPI PNGs to thesis/img/ (default: false)
%
% Output:
%   figs         - Array of open figure handles (empty when show_figures is false)

if nargin < 1 || isempty(show_figures)
    show_figures = true;
end
if nargin < 2 || isempty(save_png)
    save_png = false;
end

project_root = fullfile(fileparts(mfilename('fullpath')), '..');
addpath(project_root);
project_root = init_paths();

if show_figures
    close all force;
end

jobs = [ ...
    struct('name', 'gen_channel_matrix_h',           'label', 'Channel transfer matrix H(k,l): 3 chained before/after stages',            'fn', @gen_channel_matrix_h), ...
    struct('name', 'gen_range_doppler_maps',         'label', 'Range-Doppler maps (3D & 2D): baseline vs conditioned',                    'fn', @gen_range_doppler_maps), ...
    struct('name', 'gen_demo_target_extraction',     'label', 'Multi-target extraction demo: before vs Binary/Coherent STC',              'fn', @gen_demo_target_extraction), ...
    struct('name', 'gen_bandwidth_range_resolution', 'label', 'Range resolution vs bandwidth (20-160 MHz)',                               'fn', @gen_bandwidth_range_resolution), ...
    struct('name', 'gen_doppler_aliasing',           'label', 'Doppler velocity aliasing (802.11a vs 802.11ax)',                          'fn', @gen_doppler_aliasing), ...
    struct('name', 'gen_mcs_noise_enhancement',      'label', 'MCS order vs subcarrier-division noise enhancement & PNFR',                'fn', @gen_mcs_noise_enhancement), ...
    struct('name', 'gen_range_detection_limits',     'label', 'Range detection limits PNFR(R) by target class (Model-C)',                 'fn', @gen_range_detection_limits), ...
    struct('name', 'gen_monte_carlo_detection',      'label', 'Monte Carlo detection probability P_D(R): Binary vs Coherent STC (Model-C)', 'fn', @gen_monte_carlo_detection) ...
    ];

fprintf('=================================================================\n');
fprintf('  Wi-Fi Passive Radar - Thesis Figures Runner (%d scripts)\n', numel(jobs));
fprintf('  Show windows: %d | Save 300 DPI PNG: %d\n', show_figures, save_png);
fprintf('=================================================================\n\n');

figs = gobjects(0);
t_total = tic;

for idx = 1:numel(jobs)
    job = jobs(idx);
    fprintf('[%d/%d] %s: %s\n', idx, numel(jobs), job.name, job.label);
    t_fig = tic;
    fig = job.fn(show_figures, save_png);
    elapsed = toc(t_fig);
    fprintf('  Completed %s in %.2f s.\n\n', job.name, elapsed);

    if show_figures && ~isempty(fig) && all(isgraphics(fig))
        figs = [figs, reshape(fig, 1, [])]; %#ok<AGROW>
    end
end

total_time = toc(t_total);
fprintf('=================================================================\n');
fprintf('  Finished %d script(s) in %.2f s.\n', numel(jobs), total_time);
if save_png
    fprintf('  PNG output directory: %s\n', fullfile(project_root, 'thesis', 'img'));
end
if show_figures
    fprintf('  Open figure windows: %d\n', numel(figs));
end
fprintf('=================================================================\n');
end
