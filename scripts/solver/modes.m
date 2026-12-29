function [omega, y] = modes(S, b)
% Frequencies omega_l and observations y_l = b'x_l of the modes x_l exp(i omega_l t)
% of x' = S x, which are orthonormal in the energy |x|^2/2.

[X, omega] = eig(-1i*S, 'vector');
y = sqrt(2)*(b'*X).';
end
