<div align="center">

# Zero-Pressure-Gradient Flat Plate Validation

**2D RANS validation of a smooth flat plate in ANSYS Fluent, following the CFD Support / NASA TMR flat-plate benchmark: wall-function $k\text{-}\omega$ SST versus sublayer-resolved Transition SST**

![Solver](https://img.shields.io/badge/Solver-ANSYS%20Fluent-ffb71b?style=flat-square)
![Models](https://img.shields.io/badge/Models-k--ω%20SST%20%7C%20Transition%20SST-informational?style=flat-square)
![Post-processing](https://img.shields.io/badge/Post--processing-MATLAB-orange?style=flat-square)
![Re](https://img.shields.io/badge/Re__L-6.67×10⁶-lightgrey?style=flat-square)
![Reference](https://img.shields.io/badge/Reference-NASA%20TMR%20%2B%20TCFD%20benchmark-blue?style=flat-square)

</div>

---

## Overview

This repository documents a 2D steady-state RANS study of incompressible flow over a smooth **zero-pressure-gradient flat plate** ($U_\infty = 50$ m/s, $Re_L = 6.67 \times 10^6$). The case is based on the NASA Turbulence Modeling Resource (TMR) [2D Zero Pressure Gradient Flat Plate Verification Case](https://tmbwg.github.io/turbmodels/flatplate.html) and follows the setup of the CFD Support benchmark *"NASA Turbulent Flat Plate Validation Benchmark using TCFD"*, which uses the same freestream speed, fluid properties and grid resolutions. Results are compared with classical boundary-layer theory: the Blasius laminar solution, White's turbulent skin-friction correlation and the law of the wall.

The goal is to compare two near-wall meshing and turbulence modeling approaches:

| Case | Approach | Grid | Near-wall $y^+$ | Turbulence model |
|:---:|---|:---:|:---:|---|
| **1** | Wall-function baseline | $200 \times 50$ (10,000 cells) | ≈ 15 | $k\text{-}\omega$ SST (2-equation) |
| **2** | Sublayer-resolved transition study | $200 \times 400$ (80,000 cells) | < 0.05 | Transition SST, $\gamma\text{-}Re_\theta$ (4-equation) |

Case 2 resolves the viscous sublayer and captures natural laminar-to-turbulent transition.

### Relation to the reference benchmark

| Item | CFD Support / TCFD benchmark | This study |
|---|---|---|
| Solver | TCFD (OpenFOAM-based) | ANSYS Fluent |
| Flow | Incompressible, 50 m/s, air | Incompressible, 50 m/s, air |
| Fluid properties | $\rho = 1.2$ kg/m³, $\mu = 1.8 \times 10^{-5}$ Pa·s | $\rho = 1.2$ kg/m³, $\mu = 1.8 \times 10^{-5}$ Pa·s |
| Plate | 2 m long, starting at $x = 0$, symmetry upstream | 2 m long, starting at $x = 0$, 0.33 m symmetry upstream |
| Grids | $200 \times 50$ and $200 \times 400$ | $200 \times 50$ and $200 \times 400$ |
| Near-wall $y^+$ (coarse / fine) | ≈ 100 / ≈ 0.3 | ≈ 15 / < 0.05 |
| Case 1 model | $k\text{-}\omega$ SST with wall functions | $k\text{-}\omega$ SST |
| Case 2 model | v2f, low-Re | Transition SST ($\gamma\text{-}Re_\theta$) |

Because Case 2 uses Transition SST rather than v2f, differences from the reference in the transitional region are expected.

## Key findings

| Quantity | Case 1 ($k\text{-}\omega$ SST) | Case 2 (Transition SST) |
|---|---|---|
| $C_f$ versus $Re_x$ | Follows the White turbulent correlation along the whole plate, down to $C_f \approx 0.0025$ at $Re_x = 6.67 \times 10^6$ | Follows the Blasius laminar solution up to $Re_x \approx 2.7 \times 10^6$, then transitions and joins the turbulent curve |
| Boundary-layer profile | n/a | Captures sublayer, buffer layer, log-law and wake region at $Re_\theta \approx 10{,}000$ |

---

## Domain and solver setup

- **Geometry:** 2.33 m × 1.0 m 2D domain with a 0.33 m upstream symmetry region ahead of a 2.0 m no-slip wall.
- **Fluid (air):** $\rho = 1.2$ kg/m³, $\mu = 1.8 \times 10^{-5}$ Pa·s.
- **Boundary conditions:**

| Boundary | Condition |
|---|---|
| Inlet | Velocity inlet, 50 m/s, turbulence intensity 0.1 %, viscosity ratio 1 |
| Outlet | Pressure outlet, 0 Pa gauge |
| Top | Symmetry |
| Upstream of plate | Symmetry |
| Plate | No-slip wall |

- **Solver:** pressure-based, steady, Coupled scheme, second-order upwind discretization, residuals converged to $10^{-6}$.

### Meshes

<table>
  <tr>
    <th align="center">Case 1 mesh (200 × 50)</th>
    <th align="center">Case 2 mesh (200 × 400)</th>
  </tr>
  <tr>
    <td align="center"><img src="results/mesh_for_k-W%28SST%29.png" alt="Case 1 mesh" width="100%"></td>
    <td align="center"><img src="results/mesh_for_low_Re.png" alt="Case 2 mesh" width="100%"></td>
  </tr>
</table>

---

## Results

### Velocity contours

<table>
  <tr>
    <th align="center">Case 1 (k-ω SST)</th>
    <th align="center">Case 2 (Transition SST)</th>
  </tr>
  <tr>
    <td align="center"><img src="results/velocity_contour_for_k-W%28SST%29.png" alt="Case 1 velocity contour" width="100%"></td>
    <td align="center"><img src="results/velocity_contour_for_low_Re.png" alt="Case 2 velocity contour" width="100%"></td>
  </tr>
</table>

### Skin friction coefficient ($C_f$ versus $Re_x$)

<p align="center">
  <img src="results/Cf_vs_Re_validation.png" width="80%" alt="Skin friction coefficient versus Reynolds number">
</p>

- **Case 1** follows White's turbulent correlation $C_f = 0.445 / \ln^2(0.06\,Re_x)$ across the plate, reaching $C_f \approx 0.0025$ at $Re_x = 6.67 \times 10^6$.
- **Case 2** tracks the Blasius laminar solution $C_f = 0.664 / \sqrt{Re_x}$ up to $Re_x \approx 2.7 \times 10^6$, captures transition, and aligns with the turbulent curve downstream.

### Dimensionless boundary-layer profile ($u^+$ versus $y^+$ at $Re_\theta \approx 10{,}000$)

<p align="center">
  <img src="results/uplus_vs_yplus_validation.png" width="80%" alt="u+ versus y+ profile">
</p>

Extracted at $x_{\text{plate}} = 1.55$ m ($Re_\theta \approx 10{,}000$), the $200 \times 400$ mesh captures:

- the linear viscous sublayer, $u^+ = y^+$ for $y^+ < 5$,
- the buffer layer, $5 < y^+ < 30$,
- the log-law region, $u^+ = \frac{1}{0.41}\ln y^+ + 5.0$,
- and the outer wake region.

---

## Repository structure

```
nasa-zpg-flat-plate-cfd/
├── README.md
├── data/                            # Fluent .xy exports: wall shear and BL profiles
├── scripts/
│   └── validate_flat_plate.m        # parses .xy data, plots against analytical curves
└── results/
    ├── mesh_for_k-W(SST).png
    ├── mesh_for_low_Re.png
    ├── velocity_contour_for_k-W(SST).png
    ├── velocity_contour_for_low_Re.png
    ├── Cf_vs_Re_validation.png
    └── uplus_vs_yplus_validation.png
```

## How to reproduce

1. Build the two structured grids ($200 \times 50$ and $200 \times 400$) for the domain above.
2. In Fluent, apply the boundary conditions and solver settings listed above; use $k\text{-}\omega$ SST for Case 1 and Transition SST for Case 2.
3. Converge both cases to residuals of $10^{-6}$.
4. Export wall shear stress and the boundary-layer profile at $x = 1.55$ m as `.xy` files into `data/`.
5. Run `scripts/validate_flat_plate.m` in MATLAB to regenerate the validation plots.

## References

1. CFD Support Ltd., *NASA Turbulent Flat Plate Validation Benchmark using TCFD*, benchmark report (reference setup for this study).
2. NASA Turbulence Modeling Resource, [2D Zero Pressure Gradient Flat Plate Verification Case](https://tmbwg.github.io/turbmodels/flatplate.html).
3. White, F. M., *Fluid Mechanics*, McGraw-Hill, 2011, turbulent flat-plate skin friction correlation.
4. Blasius laminar flat-plate solution, $C_f = 0.664 / \sqrt{Re_x}$.

## Author

**Utkarsh Pandey**
