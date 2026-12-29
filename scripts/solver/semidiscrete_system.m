function [S, b] = semidiscrete_system(scheme, cells)
% Semi-discrete wave equation on a uniform mesh with v_0 = 0 and u_{N+1} = f, written as
%
%     x' = S x + b f,   y = v_{N+1} = b'x,   E_h = |x|^2/2,   S' = -S.
%
% The assembled equations are M w'' + K w = e f with the last unit vector e. We take
% x = [R_K w; R_M w'] with the Cholesky factors M = R_M'R_M and K = R_K'R_K.

[M_e, K_e] = element_matrices(scheme);
h = 1/cells;
k = size(M_e, 1) - 1;                          % degree of the element
n = k*cells;

M = zeros(n + 1);
K = zeros(n + 1);
for j = 1:cells
    i = k*(j - 1) + (1:k+1);
    M(i, i) = M(i, i) + h*M_e;
    K(i, i) = K(i, i) + K_e/h;
end

R_M = chol(M(2:end, 2:end));                   % w = 0 at the left end
R_K = chol(K(2:end, 2:end));
e   = [zeros(n - 1, 1); 1];

C = R_K/R_M;
S = [zeros(n), C; -C', zeros(n)];
b = [zeros(n, 1); R_M'\e];
end
