# Second Harmonic Generation in BBO Crystal

## Overview

This project presents a MATLAB simulation of second harmonic generation (SHG) in a beta-barium borate (BBO) nonlinear optical crystal.

The simulation considers Type-I phase matching (oo -> e), in which two ordinary fundamental photons generate an extraordinary second-harmonic wave.

The phase-matching angle is calculated using the wavelength-dependent Sellmeier equations of BBO.

## Physical Model

The simulation is based on the undepleted pump approximation and plane-wave propagation.

The main physical parameters are:

| Parameter | Value |
|---|---:|
| Fundamental wavelength | 1064 nm |
| Second-harmonic wavelength | 532 nm |
| Crystal | BBO |
| Phase-matching type | Type-I (oo -> e) |
| Crystal length | 1 mm |
| Fundamental intensity | 1e8 W/m² |
| Nonlinear coefficient | Angle-dependent |

The effective extraordinary refractive index is calculated as a function of the propagation angle.

The effective nonlinear coefficient is evaluated using the selected BBO nonlinear tensor coefficients and azimuthal angle.

## Numerical Method

The simulation performs the following calculations:

1. Calculation of ordinary and extraordinary refractive indices using Sellmeier equations.
2. Determination of the Type-I phase-matching angle.
3. Calculation of the phase mismatch.
4. Evaluation of the effective nonlinear coefficient.
5. Calculation of the second-harmonic intensity.
6. Angular analysis of the phase-matching factor and SHG intensity.

## Results

The simulation generates the following figures:

### Phase-Matching Factor

<p align="center">
  <img src="Results/BBO_Phase_Matching_Factor.png" width="400">
</p>

### Second-Harmonic Intensity vs Crystal Angle

<p align="center">
  <img src="Results/BBO_SHG_vs_Angle.png" width="400">
</p>

## Simulation Results

For a fundamental wavelength of 1064 nm, the calculated phase-matching angle is approximately:

**$$22.782^{\circ}$$**

The second-harmonic intensity under the selected simulation conditions is approximately:

**$$231.44\,\mathrm{W/m^2}$$**

## Model Assumptions

- Plane-wave approximation
- Undepleted pump approximation
- Monochromatic optical waves
- Lossless nonlinear medium
- Negligible diffraction and spatial walk-off
- Room-temperature Sellmeier coefficients

The nonlinear tensor coefficients are model inputs and should be interpreted according to the selected BBO coefficient convention.

## Requirements

- MATLAB
- `fzero`
- `exportgraphics`

## Author

**Douman**  
PhD Student in Photonics  
University of Tabriz

Research Interests: Photonic Crystals, Nonlinear Optics, Excitonic Physics, and Scientific Computing.

## Reference

Boyd, R. W., *Nonlinear Optics*, 3rd Edition, Academic Press, 2008.
