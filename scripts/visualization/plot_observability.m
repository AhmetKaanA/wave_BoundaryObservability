function fig = plot_observability(results, cfg)
% Figure 2: observability constants C_N(T) of the six schemes at two times T.

fig    = figure('Color', 'w', 'Units', 'inches', 'Position', [1 1 5.1 2]);
layout = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

for j = 1:2
    ax(j) = nexttile(layout); hold(ax(j), 'on');
    for i = 1:numel(cfg.schemes)
        scheme = cfg.schemes(i);
        [~, ~, options] = scheme_style(scheme);
        lines(i, j) = plot(ax(j), cfg.cells.(scheme), results.C_N.(scheme)(:, j), options{:});
    end
    wave(j) = yline(ax(j), 1/(4*floor(cfg.T(j)/2)), ...                % wave equation, (6.4)
        'Color', 0.15*[1 1 1], 'LineWidth', 1.3, 'Alpha', 1);

    set(ax(j), 'YScale', 'log', 'XLim', [0 200], 'YLim', [1e-2 1e16], ...
        'XTick', 0:50:200, 'YTick', 10.^(0:4:16), 'YMinorTick', 'off');
    format_axes(ax(j), 10, 'k');
end
add_labels(ax(1), "(a) $T=" + cfg.T(1) + "$", "Number of cells", "$C_N(T)$");
add_labels(ax(2), "(b) $T=" + cfg.T(2) + "$", "Number of cells", "");
ax(2).YTickLabel = [];
add_legend(lines(:, 1));

% Insets for the box scheme and Gauss collocation. At T = 5 their curves lie on the line of
% the wave equation, so the lower ones are wider.
shown = ismember(cfg.schemes, ["box" "gauss"]);
zoom_inset(ax(1), [lines(shown, 1); wave(1)], [1.9 1.9 1], [0.117 0.145]);
zoom_inset(ax(2), [lines(shown, 2); wave(2)], [4.5 2.4 1], [0.1235 0.1265]);
end
