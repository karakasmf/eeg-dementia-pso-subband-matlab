# EEG Dementia Classification with PSO-Optimised Frequency Bands (MATLAB, archive)

Archived MATLAB code from two unpublished exploratory studies on resting-state EEG classification
of Alzheimer's disease (AD), frontotemporal dementia (FTD) and cognitively normal controls (CN).
In both, a particle swarm optimiser (PSO) searches the edges of an FIR band-pass filter, features
are extracted from the filtered EEG, and a classifier is evaluated with 10-fold cross-validation.

**This is an archive of exploratory work, not a validated method.** No paper was published from
it, and the evaluation design gives optimistic estimates (see [Known limitations](#known-limitations)).

This repository contains code only. No data or results are included.

## Folders

The two folders are self-contained; run each from inside its own folder.

### `fixed-band-pso/`

OpenNeuro ds004504 (88 subjects: 36 AD, 29 CN, 23 FTD), one 60 s segment per subject at 250 Hz.

| Option in `main.m` | Meaning |
|---|---|
| `task` | `"AD-CN"`, `"FTD-CN"`, `"AD-FTD"` or `"all"` (3-class) |
| `Sub_Band = "n"` | one band-pass band (`filtering.m`, edges in 0.5–45 Hz) |
| `Sub_Band = "y"` | five sub-bands: δ 0.5–4, θ 4–8, α 8–12, β 12–25, γ 25–45 Hz (`sub_filtering.m`) |
| `Freq_Opt = "n"` | fixed band(s) |
| `Freq_Opt = "y"` | band edges optimised with PSO (2 or 10 variables) |
| `net_type` | `"svm"` (ECOC SVM), `"ffn"` (shallow neural network) or `"knn"` |

Features: 21 time-domain, Hjorth and entropy features per channel (and per sub-band) from the
Jx-EEGT toolbox (`featureextraction33.m`, `sub_featureextraction33.m`). `single_c.m` removes
NaN/Inf features, z-scores them, selects features with LASSO (λ = 0.005) and reports 10-fold
cross-validated accuracy, AUC, sensitivity, specificity, PPV and NPV. `loocv.m` is an unused
leave-one-out alternative. `mainparfor.m` runs the three classifiers in parallel.

| File | Role |
|---|---|
| `main.m`, `mainparfor.m` | entry points |
| `preload.m` | reads ds004504 derivatives + `participants.tsv` → `data.mat` (`all_data`, `class`: 0 = AD, 1 = CN, 2 = FTD) |
| `select_task.m` | keeps the subjects of the chosen task |
| `main_s_c.m` | dispatches the four Sub_Band × Freq_Opt modes |
| `pso.m` | PSO (cost = −cross-validated accuracy) |
| `mycostfunc.m`, `sub_mycostfunc.m` | PSO cost functions (single band / five sub-bands) |
| `filtering.m`, `sub_filtering.m` | FIR band-pass filtering (order 250) |
| `featureextraction33.m`, `sub_featureextraction33.m` | feature extraction |
| `single_c.m`, `loocv.m` | feature selection, classification and metrics |

### `subband-decomposition/`

AD vs. CN, one 8 s segment (19 × 1024 samples at 128 Hz) per subject. PSO searches one band in
1–30 Hz; the filtered signal is then decomposed and features are computed per component:

| `feature_method` in `main.m` | Features |
|---|---|
| `"entropy"` | Tsallis, Shannon, log-energy and Rényi entropy per channel |
| `"jx33"` | 21 Jx-EEGT features per channel |
| `"tqwt"` | entropy features of each tunable-Q wavelet transform sub-band (5 levels, Q = 2) |
| `"vmd"` | entropy features of each variational mode decomposition mode (6 modes) |
| `"emd"` | 44 Jx-EMGT features of each empirical mode decomposition IMF (up to 6) |
| `"cissa"` | 44 Jx-EMGT features of each circulant SSA component (window length 11) |

`single_c.m` here z-scores the features without LASSO selection and reports 10-fold
cross-validated metrics.

Input `.mat` file: `all_data` (N × 1 cell of [19 × samples] at 128 Hz) and `class` (0 = AD, 1 = CN).
Two datasets were used:

1. OpenNeuro ds004504, AD and CN subjects (36 + 29), 0.5–45 Hz, resampled to 128 Hz.
2. The AD/CN EEG data of Pineda et al. (2020) (24 + 24), 1–30 Hz, 128 Hz.

The scripts that built these `.mat` files are not part of the archive.

## Requirements

MATLAB R2022b or later with the Signal Processing, Statistics and Machine Learning and Wavelet
(for `tqwt`) toolboxes; Parallel Computing Toolbox for `mainparfor.m`.

Third-party functions are not redistributed here. Download them and put them on the MATLAB path:

| Function(s) | Source | Needed by |
|---|---|---|
| `jfeeg.m` | Jx-EEGT, J. Too: https://github.com/JingweiToo/EEG-Feature-Extraction-Toolbox | both folders |
| `jfemg.m` | Jx-EMGT, J. Too: https://github.com/JingweiToo/EMG-Feature-Extraction-Toolbox | `subband-decomposition` (`emd`, `cissa`) |
| `cissa.m`, `diagaver.m`, `extend.m` | CiSSA, J. Bógalo: https://github.com/jbogalo/CiSSA | `subband-decomposition` (`cissa`) |

`pso.m` is adapted from the Yarpiz PSO implementation (M. Kalami Heris, www.yarpiz.com); the
original notice is kept in the file header.

## Usage

```matlab
% fixed-band-pso
setenv('DS004504_ROOT', 'D:\data\ds004504');   % BIDS root with participants.tsv and derivatives/
cd fixed-band-pso
main        % first run builds data.mat with preload.m

% subband-decomposition
cd ../subband-decomposition
main        % expects data1.mat (see above); edit data_file / feature_method in main.m
```

`results` holds the global best of every PSO iteration (`Cost`, `Position`, `metrics`). Band
edges in `Position` are normalised (0–1) in `fixed-band-pso` and in Hz in `subband-decomposition`.

## Corrections made for this archive

- `sub_filtering.m`: the filter bank was built as `[b1; b2; b2; b4; b5]` (α band never used, θ used
  twice) and each band was applied with `b(:, j)` (a column of the 5 × 251 coefficient matrix, not
  a filter). Now `[b1; b2; b3; b4; b5]` and `b(j, :)`.
- `main.m` (fixed-band): the AD-CN and FTD-CN subject-removal blocks were both active, leaving only
  CN subjects. Task selection is now done by label with `select_task.m`.
- `preload.m`: used the built-in function name `class` as a variable inside the function and
  contained an unused train/validation/test split; Windows-only paths. Rewritten to read the
  labels from `participants.tsv`.
- `loocv.m`: the ROC class names were hard-coded as `[1; 2]`; labels are 0/1/2.
- `filtering.m`, `sub_filtering.m`: when PSO drives both band edges to the same value, `fir1`
  fails; a minimum bandwidth is now enforced.
- `subband-decomposition/mycostfunc.m` called a non-existent `featureextraction`; the cost
  function now selects the feature method from `main.m`, and `main.m` loads its data file.
- `featureextractioncissa.m`: errors were replaced by zero features (a missing `jfemg.m` silently
  produced all-zero features); failed features are now NaN and missing functions raise an error.
- `featureextractionemd.m`: when EMD returned fewer than 6 IMFs, rows of the previous channel were
  reused; missing IMFs are now NaN.
- Unused files were left out (an auto-generated low-pass filter, duplicated helpers, notes).

## Known limitations

- PSO selects the band that maximises the 10-fold cross-validated accuracy on the same subjects
  whose accuracy is then reported; there is no nested cross-validation, so the reported metrics
  are optimistically biased.
- In `fixed-band-pso`, z-scoring and LASSO feature selection are fitted on all subjects before
  cross-validation (information leakage into the test folds).
- For the 3-class task, `AUC` is the maximum of the one-vs-rest AUCs.
- Small samples (fixed-band tasks: 65 AD-CN, 52 FTD-CN, 59 AD-FTD, 88 all; sub-band datasets: 65
  and 48 subjects) and a single segment per subject.

## License

MIT for the code written for these studies, see `LICENSE`. `pso.m` keeps the Yarpiz notice. The
third-party toolboxes and the datasets are distributed under their own terms.

## References

- Miltiadous, A. et al. (2023). A dataset of scalp EEG recordings of Alzheimer's disease,
  frontotemporal dementia and healthy subjects from routine EEG. *Data*, 8(6), 95.
  OpenNeuro ds004504: https://openneuro.org/datasets/ds004504
- Pineda, A. M., Ramos, F. M., Betting, L. E., & Campanharo, A. S. L. O. (2020). Quantile graphs
  for EEG-based diagnosis of Alzheimer's disease. *PLoS ONE*, 15(6), e0231169.
- Bógalo, J., Poncela, P., & Senra, E. (2021). Circulant singular spectrum analysis: A new
  automated procedure for signal extraction. *Signal Processing*, 179, 107824.
- Selesnick, I. W. (2011). Wavelet transform with tunable Q-factor. *IEEE Transactions on Signal
  Processing*, 59(8), 3560–3575.
- Dragomiretskiy, K., & Zosso, D. (2014). Variational mode decomposition. *IEEE Transactions on
  Signal Processing*, 62(3), 531–544.
- Huang, N. E. et al. (1998). The empirical mode decomposition and the Hilbert spectrum for
  nonlinear and non-stationary time series analysis. *Proc. R. Soc. Lond. A*, 454, 903–995.
- Kennedy, J., & Eberhart, R. (1995). Particle swarm optimization. *Proc. ICNN'95*, 4, 1942–1948.
