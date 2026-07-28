# Rectangular vs Hamming Windows in FFT Spectrum Analysis

## Overview

This MATLAB project compares the **Rectangular** and **Hamming** windows in FFT-based spectrum analysis. A two-tone signal containing 50 Hz and 100 Hz components is analysed to illustrate the trade-off between spectral leakage, main-lobe width, side-lobe suppression and frequency resolution.

The Rectangular window gives a narrower main lobe and sharper peaks. The Hamming window suppresses side lobes and produces a cleaner spectrum at the cost of a wider main lobe.

## Features

- Generates a two-tone signal
- Implements both windows without requiring the Signal Processing Toolbox
- Applies coherent-gain correction for fair magnitude comparison
- Displays linear-amplitude and normalized-decibel spectra
- Automatically saves the output graph
- Includes the original report

## Repository Structure

```text
fft-window-spectrum-analysis/
├── README.md
├── .gitignore
├── .gitattributes
├── src/
│   └── fft_window_comparison.m
├── data/
│   └── experiment_parameters.csv
└── results/
    └── fft_window_comparison.png
```

## Run in MATLAB

Open `src/fft_window_comparison.m` and click **Run**, or press **F5**.

The generated image will be saved as:

```text
results/fft_window_comparison.png
```

## Key Interpretation

### Rectangular window

- Narrower main lobe
- Better separation of nearby tones
- Higher side-lobe levels
- Greater leakage for off-bin tones

### Hamming window

- Lower side-lobe levels
- Cleaner spectrum
- Reduced leakage
- Wider main lobe and slightly lower frequency resolution

## Reference

F. J. Harris, “On the Use of Windows for Harmonic Analysis with the Discrete Fourier Transform,” *Proceedings of the IEEE*, vol. 66, no. 1, pp. 51–83, 1978.
