# Uniform boundary observability of semi-discrete wave equations

MATLAB code for the numerical experiments in

> A. K. Aydın, *A propagation condition for uniform boundary observability of semi-discrete wave equations in one dimension*, 2026.

The code compares six semi-discretizations of the wave equation on (0,1) with one fixed end and the observation at the other end: finite differences, $P_1$ elements, spectral elements of degree 3, the box scheme, Gauss collocation with two stages and the slow-wave cell.

## Usage

Run in this folder

```matlab
go_solver          % computes the results, about 10 seconds
go_show_results    % draws the figures
```

The results and the figures are saved in the folder `output`.

| Figure | Content | File |
|---|---|---|
| 1 | half-trace and group velocity | `sec6_dispersion.pdf` |
| 2 | observability constants $C_N(T)$ | `sec6_observability.pdf` |
| 3 | eigenvalues with boundary feedback | `damping_spectrum.pdf` |

The parameters are in `setup.m`, and the element matrices of the six schemes are in `scripts/solver/element_matrices.m`. The equation numbers in the comments refer to the paper.
