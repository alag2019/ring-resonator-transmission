# Analytic ring-resonator calculator

Get the spectrum, quality factor, free spectral range and critical-coupling gap of a ring next to a bus waveguide.

![Output of the example](example.png)

## Background

Light that couples into the ring returns after each round trip with a phase and a loss. When the loss per trip equals the coupled fraction, the transmission at resonance falls to zero (critical coupling). The coupling falls off exponentially with the gap.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Edit `ring_parameters.m`, or pass your own structure. The example uses a silicon-nitride ring near 738 nm.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `ring_coefficients.m` | Round-trip amplitude a and self-coupling amplitude t. |
| `ring_parameters.m` | Example: silicon-nitride strip ring, TM mode, near 738 nm (SI units). |
| `ring_q.m` | Analytic loaded, intrinsic and coupling Q, FSR and critical-coupling gap. |
| `ring_transmission.m` | Through-port power of a ring coupled to one bus waveguide. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
[a,t] = ring_coefficients(p,gap)
  RING_COEFFICIENTS  Round-trip amplitude a and self-coupling amplitude t.

p = ring_parameters()
  RING_PARAMETERS  Example: silicon-nitride strip ring, TM mode, near 738 nm (SI units).

[Q,Qi,Qc,fsr,gapc] = ring_q(p,gap)
  RING_Q  Analytic loaded, intrinsic and coupling Q, FSR and critical-coupling gap.

T = ring_transmission(p,lam,gap)
  RING_TRANSMISSION  Through-port power of a ring coupled to one bus waveguide.
     p from ring_parameters, lam wavelengths (m), gap bus-ring gap (m)
```

## Checks

Peak spacing, line width and zero transmission found numerically agree with the closed formulas.

## Limits

One bus, one mode, wavelength-independent coupling. The coupling law needs two numbers from a simulation or a measurement (see `lumerical-ring-resonator-fdtd`).

## Origin

- Author: G. Alagappan
- Original codes: 2017-10-23 to 2017-10-24
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-10-23 to 2017-10-24; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- Y. Akimov, A. A. Eapen, S. Zhu, D. K. T. Ng, N. Li, W. L. Loh, L. T. Lee, G. Alagappan, and A. P. Anthur, "Eigenmode decomposition method for full-wave modeling of microring resonators", Phys. Rev. A 109, 043514 (2024). https://doi.org/10.1103/PhysRevA.109.043514
- D. A. Kalashnikov, G. Alagappan, T. Hu, N. Lim, V. Leong, C. E. Png, and L. A. Krivitsky, "Tuning of Silicon Nitride Micro-Cavities by Controlled Nanolayer Deposition", Scientific Reports 12, 15074 (2022). https://doi.org/10.1038/s41598-022-19255-9

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
