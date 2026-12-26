# TAMW sensitivity analysis: figure scripts

MATLAB scripts that reproduce the illustrative figures in the sensitivity analysis of tension-adjusted myocardial work (TAMW), compared with the conventional myocardial work index (MWI). Each script is self-contained, uses closed-form model curves for left ventricular pressure and strain, and draws one two-panel figure.

## Requirements

- MATLAB R2019b or later (uses `tiledlayout`, `xline` and `yline`)
- No toolboxes

## Scripts

| Script | Figure | Contents |
|---|---|---|
| `plot_pressure_strain.m` | Model curves | (A) Left ventricular pressure. (B) Strain. |
| `plot_kernels.m` | Sensitivity kernels | (A) Kernels of MWI and TAMW. (B) Their difference, with its minimum and its value at aortic valve closure. Prints $`\tau^{\ast}`$, $`k`$, the minimum of the difference and its value at $`\tau = 1`$. |
| `plot_perturbation.m` | Most discriminating perturbation under $`\lvert\varphi\rvert \le 1`$ | (A) Optimal perturbation $`\mathrm{sign}(\omega)`$ and its smooth approximations. (B) Baseline and perturbed strain. |
| `plot_perturbation_L2.m` | Most discriminating perturbation under $`\int_0^1 \varphi^2 d\tau = 1`$ | (A) $`L^2`$-optimal perturbation compared with $`\mathrm{sign}(\omega)`$. (B) Baseline and perturbed strain. |

## Model

Time is normalised as $`\tau = t/T`$, from mitral valve closure ($`\tau = 0`$) to aortic valve closure ($`\tau = 1`$).

**Pressure** is a quadratic fixed by end-diastolic pressure, end-systolic pressure and peak pressure:

```math
P(\tau) = P_{\max} - k\,(\tau - \tau^{\ast})^2
```

```math
\tau^{\ast} = \frac{\sqrt{P_{\max} - \mathrm{EDP}}}{\sqrt{P_{\max} - \mathrm{EDP}} + \sqrt{P_{\max} - \mathrm{ESP}}}, \qquad
k = \left(\sqrt{P_{\max} - \mathrm{EDP}} + \sqrt{P_{\max} - \mathrm{ESP}}\right)^2
```

**Strain** is the cubic that starts at zero, reaches $`-\varepsilon_0`$ at aortic valve closure and has zero strain rate at both ends:

```math
\varepsilon(\tau) = -\varepsilon_0\left(3\tau^2 - 2\tau^3\right)
```

**Kernels** of MWI and TAMW (TAMW without the constant factor $`\lambda`$) and their difference:

```math
\mathcal{K}_M = \dot P, \qquad
\mathcal{K}_T = (1 + \varepsilon)^2\,\dot P, \qquad
\omega = \mathcal{K}_T - \mathcal{K}_M = \dot P\,\varepsilon\,(2 + \varepsilon)
```

In `plot_kernels.m` the difference is called `w`; in the perturbation scripts it is called `om`.

**Optimal perturbations.** Under $`\lvert\varphi\rvert \le 1`$ the optimum is $`\mathrm{sign}(\omega)`$, approximated by the smooth family

```math
\varphi_\kappa(\tau) = \frac{g_\kappa(\tau)}{\max_\tau \lvert g_\kappa(\tau) \rvert}, \qquad
g_\kappa(\tau) = \tanh\!\left(\frac{\tau}{\kappa}\right)\tanh\!\left(\frac{\tau - \tau^{\ast}}{\kappa}\right)
```

Under $`\int_0^1 \varphi^2 d\tau = 1`$ the optimum is

```math
\varphi^{\ast} = \frac{\omega}{\sqrt{\int_0^1 \omega^2\,d\tau}}
```

Perturbed strain is $`\varepsilon + r \eta_0 \varphi`$. In both perturbation scripts, the grey dash-dot curve in panel B is a deliberately large perturbation, included to show when the perturbed strain becomes unphysiological.

## Parameters

All parameters are set at the top of each script:

| Parameter | Value | Meaning |
|---|---|---|
| `EDP` | 10 mmHg | End-diastolic pressure |
| `ESP` | 100 mmHg | End-systolic pressure |
| `Pmax` | 120 mmHg | Peak pressure |
| `e0` | 0.2 | End-systolic strain magnitude, $\varepsilon_0$ |
| `eta0` | 0.2 | Perturbation amplitude, $\eta_0$ |
| `kappas`, `kB` | 0.5, 0.2, 0.05; 0.5 | Smoothing widths (`plot_perturbation.m`) |
| `rs` | see script | Perturbation scalings $r$ for panel B |

With the default values, `plot_kernels.m` prints:

```
tau* = 0.701, k = 223.8
min w = -18.4 at tau = 0.425, w(1) = 48.2
```

## Usage

Open a script in MATLAB and run it. The scripts draw the figure but do not save it. To export, add a line such as

```matlab
exportgraphics(gcf, 'figure.pdf', 'ContentType', 'vector');
```

at the end of the script (MATLAB R2020a or later).
