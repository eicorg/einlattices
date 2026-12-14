# Error Summary - Run ID: 327781fa

Generated: 2026-11-11 20:01:17

Runs in YAML: 60; rows in error_analysis_dat: 60

Energy source: final beam-average energy from each case's OUTPAR.TXT; verified by the data file's .energy.json sidecar. Other beam parameters come from the timestep-emittance table.

## Initial error setup from YAML

The table lists the truncated-normal mean+-bound values with sigma values read from the YAML file.

| Error parameter | Unit | Mean | Sigma | Bound |
| --- | --- | ---: | ---: | ---: |
| cell1300_rf_phase | deg | 0 | 0.1 | 0.2 |
| cell1300_rf_amp | fraction | 0 | 0.002 | 0.004 |
| cell197_rf_phase | deg | 0 | 0.05 | 0.1 |
| cell197_rf_amp | fraction | 0 | 0.001 | 0.002 |
| trwave_rf_phase | deg | 0 | 2 | 4 |
| trwave_rf_amp | fraction | 0 | 0.002 | 0.004 |
| ps_amp | fraction | 0 | 0.001 | 0.002 |
| bend_amp | fraction | 0 | 9.000000e-04 | 0.0018 |
| laser_longi_jitter | ps | 0 | 2.5 | 5 |
| laser_xjitter | cm | 0 | 0.01 | 0.02 |
| laser_yjitter | cm | 0 | 0.01 | 0.02 |

## Beam parameter statistics from error_analysis_dat

Average and sample standard deviation are computed across all runs. The last two columns give average - 3*std and average + 3*std.

| Parameter | Explanation | Average | Std | Avg - 3*Std | Avg + 3*Std |
| --- | --- | ---: | ---: | ---: | ---: |
| T(deg) | Time | 2.734450e+05 | 0 | 2.734450e+05 | 2.734450e+05 |
| Z(cm) | Beam position | 7760.73 | 0.0322214 | 7760.63 | 7760.83 |
| Xun(mm-mrad) | RMS un-normalized x emittance | 0.029931 | 9.008043e-04 | 0.0272286 | 0.0326334 |
| Yun(mm-mrad) | RMS un-normalized y emittance | 0.0184848 | 0.00107826 | 0.0152501 | 0.0217196 |
| Zun(mm-mrad) | RMS un-normalized z emittance | 3.08865 | 0.65665 | 1.1187 | 5.0586 |
| Xn(mm-mrad) | RMS normalized x emittance | 44.0482 | 1.34543 | 40.0119 | 48.0845 |
| Yn(mm-mrad) | RMS normalized y emittance | 27.1715 | 1.59848 | 22.3761 | 31.967 |
| Zn(mm-mrad) | RMS normalized z emittance | 4497.51 | 941.404 | 1673.3 | 7321.73 |
| Xrms(mm) | RMS x radius | 0.511755 | 0.0225056 | 0.444238 | 0.579272 |
| Yrms(mm) | RMS y radius | 0.413874 | 0.0315839 | 0.319123 | 0.508626 |
| Zrmz(mm) | RMS z radius | 0.951433 | 0.0668238 | 0.750962 | 1.1519 |
| &lt;kE&gt;(MeV) | Average kinetic energy | 751.468 | 0.583206 | 749.718 | 753.218 |
| Del-Erms | dE/E | 0.00329431 | 4.949045e-04 | 0.00180959 | 0.00477902 |
| &lt;X&gt;(mm) | x orbit | -0.00982348 | 0.0290103 | -0.0968545 | 0.0772075 |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | -6.84434 | 13.808 | -48.2683 | 34.5796 |
| &lt;Y&gt;(mm) | y orbit | -0.0019268 | 0.0239765 | -0.0738563 | 0.0700027 |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 0.0144401 | 3.99122 | -11.9592 | 11.9881 |
| &lt;Z&gt;(cm) | z orbit | -0.0879787 | 0.0282707 | -0.172791 | -0.0031667 |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 4.3565 | 2.7117 | -3.77859 | 12.4916 |
| EZref(MV/m) | RF field | 0 | 0 | 0 | 0 |
