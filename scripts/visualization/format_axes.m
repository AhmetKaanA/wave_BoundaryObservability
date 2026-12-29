function format_axes(ax, font_size, color)
% Box, ticks and bold numbers at the ticks of the axes ax.

set(ax, 'Box', 'on', 'Layer', 'top', 'LineWidth', 0.9, 'TickLength', [0.02 0.02], ...
    'FontSize', font_size, 'XColor', color, 'YColor', color, ...
    'TickLabelInterpreter', 'latex', 'XTickLabelRotation', 0);
ax.XTickLabel = bold(compose("$%g$", ax.XTick(:)));
if strcmp(ax.YScale, 'log')
    ax.YTickLabel = bold(compose("$10^{%d}$", round(log10(ax.YTick(:)))));
else
    ax.YTickLabel = bold(compose("$%g$", ax.YTick(:)));
end
end
