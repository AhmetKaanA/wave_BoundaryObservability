function add_legend(lines)
% One legend for all panels, to the right of them.

lgd = legend(lines, 'Interpreter', 'latex', 'FontSize', 10.5, 'Box', 'off');
lgd.Layout.Tile   = 'east';
lgd.ItemTokenSize = [22 9];
end
