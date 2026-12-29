function [name, color, options] = scheme_style(scheme)
% Name, color and plot options of a scheme, the same in all figures.

switch scheme
    case "fd";        style = {'Finite differences', 'FD',        '#8F1D2C', '-'};
    case "p1";        style = {'$P_1$ elements',     '$P_1$',     '#ED7D31', '--'};
    case "spectral";  style = {'Spectral, $k=3$',    'Spectral',  '#5B3A7D', '-.'};
    case "box";       style = {'Box scheme',         'Box',       '#1F4E79', ':'};
    case "gauss";     style = {'Gauss, 2 stages',    'Gauss',     '#2F6B3C', '-.'};
    case "slow_wave"; style = {'Slow-wave cell',     'Slow wave', '#000000', '--'};
end
[name, short_name, color, line_style] = style{:};
options = {'DisplayName', bold(short_name), 'Color', color, 'LineStyle', line_style, 'LineWidth', 1.9};
end
