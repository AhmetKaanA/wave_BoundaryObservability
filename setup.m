function cfg = setup()
% Parameters of the numerical experiments, used by go_solver.m and go_show_results.m.

root = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(root, 'scripts')));

cfg.schemes = ["fd" "p1" "spectral" "box" "gauss" "slow_wave"];    % see element_matrices.m

% Figure 1: half-trace and group velocity, on a grid that avoids Omega = 0
cfg.Omega = -0.0025:0.005:9.0025;

% Figure 2: observability constants, observation times and numbers of cells
cfg.T = [4 5];
cfg.cells.fd        = 4:2:72;
cfg.cells.p1        = 4:4:200;
cfg.cells.spectral  = 4:2:44;
cfg.cells.box       = [4:4:16 24:8:200];
cfg.cells.gauss     = [4:4:16 24:8:200];
cfg.cells.slow_wave = 4:4:200;

% Figure 3: feedback gain and numbers of cells
cfg.kappa = 1/2;
cfg.feedback_cells.fd        = 100;
cfg.feedback_cells.p1        = 100;
cfg.feedback_cells.spectral  = 34;
cfg.feedback_cells.box       = 100;
cfg.feedback_cells.gauss     = 50;
cfg.feedback_cells.slow_wave = 50;

cfg.output_folder = fullfile(root, 'output');
if ~isfolder(cfg.output_folder); mkdir(cfg.output_folder); end
end
