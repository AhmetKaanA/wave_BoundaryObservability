function fig = plot_feedback(results, cfg)
% Figure 3: eigenvalues of the six schemes with boundary feedback.

fig    = figure('Color', 'w', 'Units', 'inches', 'Position', [1 1 5.1 3.3]);
layout = tiledlayout(fig, 2, 3, 'TileSpacing', 'compact', 'Padding', 'compact');
alpha  = log((1 + cfg.kappa)/(1 - cfg.kappa))/2;     % decay rate of the wave equation, (6.7)
x_text = ["" "" "" "Re$\,\lambda$" "Re$\,\lambda$" "Re$\,\lambda$"];
y_text = ["Im$\,\lambda$" "" "" "Im$\,\lambda$" "" ""];

for i = 1:6
    scheme = cfg.schemes(i);
    [name, color] = scheme_style(scheme);
    lambda = results.lambda.(scheme);

    ax = nexttile(layout); hold(ax, 'on');
    xline(ax, 0, 'Color', 0.72*[1 1 1], 'LineWidth', 0.6, 'Alpha', 1);
    plot(ax, -alpha*[1 1], [-360 360], 'Color', 0.15*[1 1 1], 'LineWidth', 1.3);
    plot(ax, real(lambda), imag(lambda), 'o', 'Color', color, 'MarkerSize', 3.8, 'LineWidth', 0.95);

    set(ax, 'XLim', [-3 0.2], 'YLim', [-360 360], 'XTick', -3:0, 'YTick', -300:100:300);
    format_axes(ax, 10, 'k');
    add_labels(ax, "(" + char('a' + i - 1) + ") " + name, x_text(i), y_text(i));
    if x_text(i) == ""; ax.XTickLabel = []; end
    if y_text(i) == ""; ax.YTickLabel = []; end
end
end
