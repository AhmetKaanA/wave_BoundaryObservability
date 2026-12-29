function zoom_inset(ax, curves, widths, y_limits)
% Shows the curves for 150 to 190 cells and y_limits in an inset with a linear vertical axis.
% A box marks this part in the panel ax, and two lines join it to the inset.

grey     = 0.35*[1 1 1];
fig      = ancestor(ax, 'figure');
x_limits = [150 190];
drawnow
panel    = tightPosition(ax);                  % [left bottom width height] in the figure

%% Inset
inset = [panel(1:2) + [0.58 0.51].*panel(3:4), [0.32 0.30].*panel(3:4)];
small = axes(fig, 'Position', inset);
set(copyobj(curves, small), {'LineWidth'}, num2cell(widths(:)));
set(small, 'XLim', x_limits, 'YLim', y_limits, 'XTick', x_limits, 'XAxisLocation', 'top');
format_axes(small, 9, grey);

%% Box around the enlarged part
x = panel(1) + panel(3)*x_limits/ax.XLim(2);
y = panel(2) + panel(4)*(log(y_limits/ax.YLim(1))/log(ax.YLim(2)/ax.YLim(1)) + [-0.008 0.008]);
annotation(fig, 'rectangle', [x(1) y(1) diff(x) diff(y)], 'Color', grey, 'LineWidth', 0.8);

%% Lines from the box to the inset
annotation(fig, 'line', [x(1) inset(1)], [y(2) inset(2)], 'Color', grey, 'LineWidth', 0.8);
annotation(fig, 'line', [x(2) inset(1) + inset(3)], [y(2) inset(2)], 'Color', grey, 'LineWidth', 0.8);
end
