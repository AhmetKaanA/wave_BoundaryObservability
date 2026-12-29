function [M, K] = element_matrices(scheme)
% Mass matrix M and stiffness matrix K of the element (4.7) on [0,1].

switch scheme
    case "fd"           % finite differences, theta = 0 in (4.1)
        M = [1 0; 0 1]/2;
        K = [1 -1; -1 1];
    case "p1"           % P1 elements, theta = 1/6
        M = [2 1; 1 2]/6;
        K = [1 -1; -1 1];
    case "box"          % box scheme, theta = 1/4
        M = [1 1; 1 1]/4;
        K = [1 -1; -1 1];
    case "spectral"     % spectral elements of degree 3
        p = (25 + 15*sqrt(5))/12;
        q = (15*sqrt(5) - 25)/12;
        M = diag([1 5 5 1])/12;
        K = [13/3   -p     q   -1/6
              -p   25/3 -25/6    q
               q  -25/6  25/3   -p
             -1/6    q    -p   13/3];
    case "gauss"        % Gauss collocation with 2 stages, written as P2 elements with
                        % the mass computed with 2 Gauss points, see Theorem 4.3(b)
        M = [2 2 -1; 2 8 2; -1 2 2]/18;
        K = [7 -8 1; -8 16 -8; 1 -8 7]/3;
    case "slow_wave"    % slow-wave cell (6.1)
        M = [1 1 0; 1 2 1; 0 1 1]/2;
        K = [1 0 -1; 0 4 0; -1 0 1];
end
end
