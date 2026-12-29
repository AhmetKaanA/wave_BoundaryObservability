% Computes all results of Section 6 and saves them in output/results.mat.

clear variables
cfg = setup();

for scheme = cfg.schemes
    fprintf('Computing %s\n', scheme);

    %% Half-trace and group velocity (Figure 1)
    Delta.(scheme) = half_trace(scheme, cfg.Omega);
    c_g.(scheme)   = group_velocity(cfg.Omega, Delta.(scheme));

    %% Observability constants on uniform meshes (Figure 2)
    cells = cfg.cells.(scheme);
    for i = 1:numel(cells)
        [S, b]     = semidiscrete_system(scheme, cells(i));
        [omega, y] = modes(S, b);
        for j = 1:numel(cfg.T)
            C_N.(scheme)(i, j) = observability_constant(omega, y, cfg.T(j));
        end
    end

    %% Eigenvalues with the feedback u_{N+1} = -kappa v_{N+1} (Figure 3)
    [S, b] = semidiscrete_system(scheme, cfg.feedback_cells.(scheme));
    lambda.(scheme) = eig(S - cfg.kappa*(b*b'));
end

save(fullfile(cfg.output_folder, 'results.mat'), 'Delta', 'c_g', 'C_N', 'lambda');
