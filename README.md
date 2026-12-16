# ✈️ Zero-Pressure-Gradient Flat Plate Validation (ANSYS Fluent)

2D steady-state RANS simulation of incompressible flow over a smooth zero-pressure-gradient flat plate ($U_\infty = 50\text{ m/s}$, $Re_L = 6.67 \times 10^6$), validated against the NASA Turbulence Modeling Resource (TMR) dataset and classical boundary-layer correlations.

The goal of this study was to compare two near-wall meshing and turbulence modeling approaches:
- **Case 1 (Wall-resolved turbulent baseline):** $200 \times 50$ structured grid with the 2-equation $k\text{-}\omega$ SST model ($y^+ \approx 15$).
- **Case 2 (Sublayer-resolved transition study):** $200 \times 400$ structured grid with the 4-equation Transition SST ($\gamma\text{-}Re_\theta$) model ($y^+ < 0.05$) to resolve the viscous sublayer and capture natural laminar-to-turbulent transition.

## ⚙️ Domain & Solver Setup

- **Geometry:** $2.33\text{ m} \times 1.0\text{ m}$ 2D domain with a $0.33\text{ m}$ upstream symmetry region ahead of a $2.0\text{ m}$ no-slip wall.
- **Fluid (Air):** $\rho = 1.2\text{ kg/m}^3$, $\mu = 1.8 \times 10^{-5}\text{ Pa}\cdot\text{s}$
- **Boundary Conditions:** Velocity inlet at $50\text{ m/s}$ (0.1% turbulent intensity, viscosity ratio 1), pressure outlet at $0\text{ Pa}$ gauge, top symmetry boundary.
- **Solver:** Pressure-based steady solver, Coupled scheme, Second-Order Upwind discretization, residuals converged to $10^{-6}$.

| Case | Grid | Near-Wall $y^+$ | Turbulence Model |
| :--- | :--- | :--- | :--- |
| Case 1 | $200 \times 50$ (10,000 cells) | $\approx 15$ | $k\text{-}\omega$ SST |
| Case 2 | $200 \times 400$ (80,000 cells) | $< 0.05$ | Transition SST ($\gamma\text{-}Re_\theta$) |

| Case 1 Mesh ($200 \times 50$) | Case 2 Mesh ($200 \times 400$) |
| :---: | :---: |
| ![Case 1 Mesh](<results/mesh_for_k-W(SST).png>) | ![Case 2 Mesh](results/mesh_for_low_Re.png) |

## 📊 Results

### 🌊 Velocity Contours

| Case 1 ($k\text{-}\omega$ SST) | Case 2 (Transition SST) |
| :---: | :---: |
| ![Case 1 Velocity](<results/velocity_contour_for_k-W(SST).png>) | ![Case 2 Velocity](results/velocity_contour_for_low_Re.png) |

### 📈 Skin Friction Coefficient ($C_f$ vs. $Re_x$)

![Cf vs Rex](results/Cf_vs_Re_validation.png)

- **Case 1 ($k\text{-}\omega$ SST)** follows Frank White's turbulent correlation $C_f = 0.445 / \ln^2(0.06\,Re_x)$ across the plate down to $C_f \approx 0.0025$ at $Re_x = 6.67 \times 10^6$.
- **Case 2 (Transition SST)** tracks the Blasius laminar solution ($C_f = 0.664 / \sqrt{Re_x}$) up to $Re_x \approx 2.7 \times 10^6$, captures transition, and aligns with the turbulent curve downstream.

### 📐 Dimensionless Boundary Layer Profile ($u^+$ vs. $y^+$ at $Re_\theta \approx 10,000$)

![u+ vs y+](results/uplus_vs_yplus_validation.png)

Extracted at $x_{\text{plate}} = 1.55\text{ m}$ ($Re_\theta \approx 10,000$), the $200 \times 400$ mesh captures the linear viscous sublayer ($u^+ = y^+$ for $y^+ < 5$), the buffer layer ($5 < y^+ < 30$), the log-law region ($u^+ = \frac{1}{0.41}\ln y^+ + 5.0$), and the outer wake region.

## 📁 Repository Files

- `data/` — Exported wall shear and boundary-layer profile `.xy` files from Fluent
- `scripts/validate_flat_plate.m` — MATLAB script used to parse the `.xy` data and plot against analytical curves
- `results/` — Mesh screenshots, velocity contours, and validation plots
