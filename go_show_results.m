% Draws the three figures of the paper from output/results.mat and saves them as PDF files.

clear variables
cfg     = setup();
results = load(fullfile(cfg.output_folder, 'results.mat'));

fig = plot_dispersion(results, cfg);       % Figure 1
exportgraphics(fig, fullfile(cfg.output_folder, 'sec6_dispersion.pdf'), 'ContentType', 'vector');

fig = plot_observability(results, cfg);    % Figure 2
exportgraphics(fig, fullfile(cfg.output_folder, 'sec6_observability.pdf'), 'ContentType', 'vector');

fig = plot_feedback(results, cfg);         % Figure 3
exportgraphics(fig, fullfile(cfg.output_folder, 'damping_spectrum.pdf'), 'ContentType', 'vector');
