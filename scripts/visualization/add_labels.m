function add_labels(ax, title_text, x_text, y_text)
% Title and axis labels of a panel in bold LaTeX.

title(ax, bold(title_text), 'Interpreter', 'latex', 'FontSize', 10.5, 'Color', 'k', 'Units', 'normalized', ...
    'HorizontalAlignment', 'left', 'Position', [0 1.015 0]);
xlabel(ax, bold(x_text), 'Interpreter', 'latex', 'FontSize', 12);
ylabel(ax, bold(y_text), 'Interpreter', 'latex', 'FontSize', 12);
end
