# Test report — development package

## Executed checks
- JavaScript syntax check with Node.js v22: PASS (`node --check`).
- Numerical smoke checks: PASS (10 assertions for mean, sample variance, sample SD, median, quantile, Pearson, Student-t tail probability, chi-square tail probability, F tail probability, and one-sample t statistic).

## Not executed
- Flutter/Dart compilation: Flutter SDK is not installed in the authoring environment.
- Android APK build: not executed.
- Klencod IDE import/build: not executed.
- Physical Android device test: not executed.
- End-to-end UI test, file chooser, downloads, and Android storage integration: not executed.

## Known statistical limitations
- Independent t-test currently uses pooled equal-variance Student t; no Welch option or Levene test.
- One-way ANOVA has no post-hoc tests.
- Mann–Whitney and Wilcoxon use normal approximations; tie-corrected variance and exact small-sample p-values are not implemented.
- Kruskal–Wallis does not apply tie correction.
- Simple regression omits inferential regression ANOVA and confidence intervals.
- Cronbach's Alpha currently computes on the two selected variables only; it is not a full multi-item scale workflow.
- Chi-square results warn about small expected cell counts but do not automatically switch to an exact test.
- Boxplot display uses min/max whiskers rather than Tukey 1.5×IQR fences.

This package is a development build and must not be represented as error-free or as having passed device testing.
