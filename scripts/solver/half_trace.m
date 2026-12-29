function Delta = half_trace(scheme, Omega)
% Half-trace Delta(Omega) = tr Phi(i Omega)/2 of the transfer matrix Phi, see (2.13).
%
% With zeta = i Omega and D = zeta^2 M + K the element equations are
%     D w = (-u_j, 0, ..., 0, u_{j+1}),   v_j = zeta w_1,   v_{j+1} = zeta w_{k+1}.
% We solve them for (u_j, v_j) = (1,0) and (0,1), which gives the two columns of w.

[M, K] = element_matrices(scheme);
k = size(M, 1) - 1;
e = [1; zeros(k - 1, 1)];

Delta = zeros(size(Omega));
for i = 1:numel(Omega)
    zeta = 1i*Omega(i);
    D    = zeta^2*M + K;
    w    = [0, 1/zeta; D(1:k, 2:end)\[-e, -D(1:k, 1)/zeta]];
    Phi  = [D(end, :)*w; zeta*w(end, :)];
    Delta(i) = real(trace(Phi))/2;
end
end
