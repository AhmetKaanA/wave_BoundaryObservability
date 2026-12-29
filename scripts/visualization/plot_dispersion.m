function fig = plot_dispersion(results, cfg)
% Figure 1: (a) half-trace and (b) group velocity of the six schemes.

fig    = figure('Color', 'w', 'Units', 'inches', 'Position', [1 1 5.1 1.95]);
layout = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
a = nexttile(layout); hold(a, 'on');
b = nexttile(layout); hold(b, 'on');

fill(a, [0 9 9 0], [-1 -1 1 1], 0.9*[1 1 1], 'EdgeColor', 'none');     % |Delta| <= 1
for i = 1:numel(cfg.schemes)
    scheme = cfg.schemes(i);
    [~, ~, options] = scheme_style(scheme);
    lines(i) = plot(a, cfg.Omega, results.Delta.(scheme), options{:});
    plot(b, cfg.Omega, results.c_g.(scheme), options{:});
end
yline(b, 1, 'Color', 0.15*[1 1 1], 'LineWidth', 1.3, 'Alpha', 1);      % wave equation

set(a, 'XLim', [0 9], 'YLim', [-1.8 1.8], 'XTick', 0:2:8, 'YTick', -1:1);
set(b, 'XLim', [0 9], 'YLim', [0 3], 'XTick', 0:2:8, 'YTick', 0:0.5:3);
format_axes(a, 10, 'k');
format_axes(b, 10, 'k');
add_labels(a, "(a) Half-trace", "$\Omega$", "$\Delta(\Omega)$");
add_labels(b, "(b) Group velocity", "$\Omega$", "$c_g(\Omega)$");
add_legend(lines);
end
