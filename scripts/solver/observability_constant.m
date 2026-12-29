function C_N = observability_constant(omega, y, T)
% Observability constant C_N(T) = 1/lambda_min(G) with the Gramian G of (6.3).

phase    = (omega.' - omega)*T/2;
integral = T*exp(1i*phase).*sin(phase)./phase;
integral(phase == 0) = T;

G      = (conj(y)*y.').*integral;
lambda = eig((G + G')/2);

% Rounding errors hide a very small eigenvalue of G. Then we use G = H'*H, where the
% integral is computed with Gauss points, and the singular values of H.
if min(lambda) < 1e-12*max(lambda)
    [t, w] = gauss_points(ceil(max(omega)*T/2) + 50, T);
    H      = sqrt(w).*exp(1i*t*omega.').*y.';
    lambda = svd(H, "econ").^2;
end
C_N = 1/min(lambda);
end

function [t, w] = gauss_points(n, T)
% Gauss points and weights on (0,T) from the Jacobi matrix of the Legendre polynomials.

beta   = (1:n-1)./sqrt(4*(1:n-1).^2 - 1);
[V, t] = eig(diag(beta, 1) + diag(beta, -1), 'vector');
t = T*(t + 1)/2;
w = T*V(1, :)'.^2;
end
