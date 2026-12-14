# PARMELA sensitivity summary

Energy source: `<kE>(MeV)` is the final beam-average energy from each case's OUTPAR.TXT. The timestep table's reference-particle energy is not used for energy slopes or rankings. Other beam parameters use the final numeric timestep-table row.

Each scan varies one error family. All matching elements receive the same error value; all other errors (including their means and sigmas) are zero. Values are offsets from the original lattice settings.

Fits use y = y_at_mean + slope * (error - YAML_mean). Six steps means six points including both endpoints; an even point count does not include the mean itself.

Slope units depend on the input: RF phase in deg, laser timing in ps, transverse laser jitter in cm, amplitude in fraction (0.001 = 0.1%). The output columns follow the existing error_pal convention.

The nominal-sigma response is |slope| * YAML_sigma, using sigma before truncation. It estimates a coherent group's linear response; it is not a decomposition of the independent-element global Monte Carlo jitter. R² below 0.95 flags a poor linear approximation or simulation noise. A symmetric nonlinear response can have zero slope despite a large observed range.

## Energy sensitivity ranking

Ranked by estimated coherent energy jitter |slope| * YAML_sigma in MeV. Poor-R² fits require inspecting the raw scan.

| Error | Energy slope | Slope unit | Nominal-sigma response (MeV) | R² |
| --- | --- | ---: | ---: | ---: |
| trwave_rf_amp | 736.684 | MeV/fraction | 1.47337 | 1 |
| trwave_rf_phase | 0.715245 | MeV/deg | 1.43049 | 0.881822 |
| laser_longi_jitter | 0.0677199 | MeV/ps | 0.338599 | 0.995967 |
| cell1300_rf_amp | -100.249 | MeV/fraction | 0.200499 | 0.995846 |
| cell1300_rf_phase | -1.91104 | MeV/deg | 0.191104 | 0.998187 |
| cell197_rf_phase | 3.24029 | MeV/deg | 0.162014 | 0.999826 |
| cell197_rf_amp | -14.0661 | MeV/fraction | 0.0140661 | 0.997342 |
| ps_amp | 8.97571 | MeV/fraction | 0.00897571 | 0.719535 |
| bend_amp | -8.11468 | MeV/fraction | 0.00730321 | 0.978198 |
| laser_xjitter | -0.639393 | MeV/cm | 0.00639393 | 0.179151 |
| laser_yjitter | -0.399071 | MeV/cm | 0.00399071 | 0.0558912 |

## Most sensitive error for each beam parameter

Comparison is within each output parameter; slopes with different physical units are not compared directly.

| Beam parameter | Largest nominal-sigma response from | Response | Unit | R² |
| --- | --- | ---: | ---: | ---: |
| Xn(mm-mrad) | laser_longi_jitter | 0.775181 | mm-mrad | 0.654215 |
| Yn(mm-mrad) | laser_longi_jitter | 1.39371 | mm-mrad | 0.820991 |
| Zn(mm-mrad) | laser_longi_jitter | 1566.04 | mm-mrad | 0.950347 |
| Xrms(mm) | laser_longi_jitter | 0.0177135 | mm | 0.817328 |
| Yrms(mm) | trwave_rf_amp | 0.0143748 | mm | 0.998494 |
| Zrmz(mm) | laser_longi_jitter | 0.108581 | mm | 0.986852 |
| &lt;kE&gt;(MeV) | trwave_rf_amp | 1.47337 | MeV | 1 |
| Del-Erms | laser_longi_jitter | 7.161066e-04 | fraction | 0.963019 |
| &lt;X&gt;(mm) | laser_yjitter | 0.0213021 | mm | 0.954475 |
| &lt;Xpn&gt;(mrad) | laser_yjitter | 9.80772 | mrad | 0.929657 |
| &lt;Y&gt;(mm) | laser_xjitter | 0.0201247 | mm | 0.999894 |
| &lt;Ypn&gt;(mrad) | laser_xjitter | 3.36212 | mrad | 0.999865 |
| &lt;Z&gt;(cm) | laser_yjitter | 0.00808036 | cm | 0.204218 |
| &lt;Zpn&gt;(rad) | trwave_rf_phase | 1.77798 | rad | 0.999993 |

## cell197_rf_phase

Matching elements/structures: 1; points: 6; range: -0.1 to 0.1 deg; mean: 0; sigma: 0.05.

Energy sensitivity: 3.24029 MeV/deg; R² = 0.999826.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -0.272871 | mm-mrad/deg | 45.0498 | 0.00804216 | 0.0272871 | 0.61448 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | -0.150836 | mm-mrad/deg | 27.2169 | 0.00580631 | 0.0150836 | 0.41526 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | -11191.3 | mm-mrad/deg | 4512.89 | 0.995646 | 1119.13 | 2243.86 | OK |
| Xrms(mm) | RMS x radius | 0.146378 | mm/deg | 0.531515 | 0.973817 | 0.0146378 | 0.0292827 | OK |
| Yrms(mm) | RMS y radius | -0.12777 | mm/deg | 0.391591 | 0.982972 | 0.012777 | 0.0246315 | OK |
| Zrmz(mm) | RMS z radius | -0.82047 | mm/deg | 0.952312 | 0.999264 | 0.082047 | 0.164293 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | 3.24029 | MeV/deg | 751.824 | 0.999826 | 0.324029 | 0.64867 | OK |
| Del-Erms | dE/E | -0.00537273 | fraction/deg | 0.00323969 | 0.99836 | 5.372731e-04 | 0.0010762 | OK |
| &lt;X&gt;(mm) | x orbit | -0.0455642 | mm/deg | -9.530099e-04 | 0.804074 | 0.00455642 | 0.00955167 | Check fit |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | -15.3207 | mrad/deg | -1.10829 | 0.834187 | 1.53207 | 3.18594 | Check fit |
| &lt;Y&gt;(mm) | y orbit | -0.0041683 | mm/deg | 7.014485e-04 | 0.788491 | 4.168298e-04 | 8.257855e-04 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 0.0718643 | mrad/deg | -0.057848 | 0.0222343 | 0.00718643 | 0.100195 | Check fit |
| &lt;Z&gt;(cm) | z orbit | -0.0212493 | cm/deg | -0.0596931 | 0.903462 | 0.00212493 | 0.00366078 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 3.49508 | rad/deg | 1.56611 | 0.97894 | 0.349508 | 0.655145 | OK |

## cell197_rf_amp

Matching elements/structures: 1; points: 6; range: -0.002 to 0.002 fraction; mean: 0; sigma: 0.001.

Energy sensitivity: -14.0661 MeV/fraction; R² = 0.997342.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -189.081 | mm-mrad/fraction | 45.47 | 0.960218 | 0.378161 | 0.74869 | OK |
| Yn(mm-mrad) | RMS normalized y emittance | -361.294 | mm-mrad/fraction | 27.5111 | 0.99147 | 0.722587 | 1.40492 | OK |
| Zn(mm-mrad) | RMS normalized z emittance | 1.677928e+05 | mm-mrad/fraction | 4466.47 | 0.994377 | 335.586 | 668.643 | OK |
| Xrms(mm) | RMS x radius | -0.502704 | mm/fraction | 0.53452 | 0.54773 | 0.00100541 | 0.0024361 | Check fit |
| Yrms(mm) | RMS y radius | -4.32422 | mm/fraction | 0.393758 | 0.994577 | 0.00864844 | 0.0170264 | OK |
| Zrmz(mm) | RMS z radius | 10.8671 | mm/fraction | 0.950503 | 0.998635 | 0.0217342 | 0.0433225 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | -14.0661 | MeV/fraction | 751.828 | 0.997342 | 0.0281321 | 0.05573 | OK |
| Del-Erms | dE/E | 0.086412 | fraction/fraction | 0.00323314 | 0.989956 | 1.728240e-04 | 3.446060e-04 | OK |
| &lt;X&gt;(mm) | x orbit | 2.15782 | mm/fraction | 0.00134768 | 0.863226 | 0.00431565 | 0.00817097 | Check fit |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | -162.748 | mrad/fraction | -0.321526 | 0.366958 | 0.325495 | 1.1832 | Check fit |
| &lt;Y&gt;(mm) | y orbit | 0.368549 | mm/fraction | 6.358299e-04 | 0.939554 | 7.370971e-04 | 0.00155101 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | -49.0295 | mrad/fraction | -0.00891792 | 0.977946 | 0.098059 | 0.18002 | OK |
| &lt;Z&gt;(cm) | z orbit | -1.6013 | cm/fraction | -0.0584786 | 0.963552 | 0.0032026 | 0.00600778 | OK |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 61.5072 | rad/fraction | 1.50093 | 0.854678 | 0.123014 | 0.268274 | Check fit |

## cell1300_rf_phase

Matching elements/structures: 2; points: 6; range: -0.2 to 0.2 deg; mean: 0; sigma: 0.1.

Energy sensitivity: -1.91104 MeV/deg; R² = 0.998187.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | 0.6556 | mm-mrad/deg | 45.1337 | 0.784318 | 0.13112 | 0.23995 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | -0.731368 | mm-mrad/deg | 27.3553 | 0.837378 | 0.146274 | 0.31423 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | 1147.97 | mm-mrad/deg | 4455.87 | 0.998953 | 229.595 | 461.394 | OK |
| Xrms(mm) | RMS x radius | -0.00548546 | mm/deg | 0.531517 | 0.907474 | 0.00109709 | 0.0022606 | Check fit |
| Yrms(mm) | RMS y radius | 0.015785 | mm/deg | 0.392742 | 0.987327 | 0.003157 | 0.006172 | OK |
| Zrmz(mm) | RMS z radius | 0.0776987 | mm/deg | 0.950636 | 0.99906 | 0.0155397 | 0.0312626 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | -1.91104 | MeV/deg | 751.814 | 0.998187 | 0.382209 | 0.7649 | OK |
| Del-Erms | dE/E | 5.257750e-04 | fraction/deg | 0.0032347 | 0.973089 | 1.051550e-04 | 2.112560e-04 | OK |
| &lt;X&gt;(mm) | x orbit | 0.00611411 | mm/deg | -0.00111692 | 0.953111 | 0.00122282 | 0.00241737 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 2.67856 | mrad/deg | -0.908841 | 0.91569 | 0.535712 | 1.04241 | Check fit |
| &lt;Y&gt;(mm) | y orbit | -8.671058e-04 | mm/deg | 4.407603e-04 | 0.877374 | 1.734212e-04 | 3.299211e-04 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 0.258227 | mrad/deg | -0.0190171 | 0.989927 | 0.0516454 | 0.104899 | OK |
| &lt;Z&gt;(cm) | z orbit | 0.00527933 | cm/deg | -0.0593238 | 0.77872 | 0.00105587 | 0.00189799 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 1.43563 | rad/deg | 1.56286 | 0.984198 | 0.287125 | 0.58975 | OK |

## cell1300_rf_amp

Matching elements/structures: 2; points: 6; range: -0.004 to 0.004 fraction; mean: 0; sigma: 0.002.

Energy sensitivity: -100.249 MeV/fraction; R² = 0.995846.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | 50.3545 | mm-mrad/fraction | 45.1372 | 0.91703 | 0.201418 | 0.37454 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | -57.7988 | mm-mrad/fraction | 27.3862 | 0.963191 | 0.231195 | 0.4893 | OK |
| Zn(mm-mrad) | RMS normalized z emittance | -708.857 | mm-mrad/fraction | 4453.18 | 0.251289 | 2.83543 | 11.435 | Check fit |
| Xrms(mm) | RMS x radius | 1.74744 | mm/fraction | 0.53157 | 0.998226 | 0.00698978 | 0.0139205 | OK |
| Yrms(mm) | RMS y radius | 0.0127554 | mm/fraction | 0.393734 | 0.00215816 | 5.102143e-05 | 0.0017596 | Check fit |
| Zrmz(mm) | RMS z radius | -0.69813 | mm/fraction | 0.950599 | 0.976544 | 0.00279252 | 0.0054255 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | -100.249 | MeV/fraction | 751.806 | 0.995846 | 0.400997 | 0.80231 | OK |
| Del-Erms | dE/E | -0.00191193 | fraction/fraction | 0.00324754 | 0.0496266 | 7.647714e-06 | 6.354300e-05 | Check fit |
| &lt;X&gt;(mm) | x orbit | 0.32998 | mm/fraction | -0.00113174 | 0.964404 | 0.00131992 | 0.00255529 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 73.067 | mrad/fraction | -0.90887 | 0.800035 | 0.292268 | 0.5338 | Check fit |
| &lt;Y&gt;(mm) | y orbit | -0.053906 | mm/fraction | 4.388745e-04 | 0.944991 | 2.156241e-04 | 4.044547e-04 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 20.079 | mrad/fraction | -0.0192605 | 0.994635 | 0.0803161 | 0.157139 | OK |
| &lt;Z&gt;(cm) | z orbit | 0.317398 | cm/fraction | -0.0593153 | 0.842731 | 0.00126959 | 0.00232492 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 121.916 | rad/fraction | 1.56017 | 0.995223 | 0.487664 | 0.991004 | OK |

## trwave_rf_phase

Matching elements/structures: 14; points: 6; range: -4 to 4 deg; mean: 0; sigma: 2.

Energy sensitivity: 0.715245 MeV/deg; R² = 0.881822.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -0.214162 | mm-mrad/deg | 45.2154 | 0.998936 | 0.856649 | 1.71373 | OK |
| Yn(mm-mrad) | RMS normalized y emittance | 0.550769 | mm-mrad/deg | 27.4742 | 0.998893 | 2.20307 | 4.4258 | OK |
| Zn(mm-mrad) | RMS normalized z emittance | -26.4253 | mm-mrad/deg | 4423.87 | 0.917992 | 105.701 | 211.397 | Check fit |
| Xrms(mm) | RMS x radius | -0.00450298 | mm/deg | 0.534663 | 0.964506 | 0.0180119 | 0.0360855 | OK |
| Yrms(mm) | RMS y radius | 7.713179e-04 | mm/deg | 0.402586 | 0.0619536 | 0.00308527 | 0.0233124 | Check fit |
| Zrmz(mm) | RMS z radius | 6.065232e-04 | mm/deg | 0.950221 | 0.999997 | 0.00242609 | 0.0048567 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | 0.715245 | MeV/deg | 750.991 | 0.881822 | 2.86098 | 5.72524 | Check fit |
| Del-Erms | dE/E | 9.379821e-07 | fraction/deg | 0.00412027 | 1.261187e-05 | 3.751929e-06 | 0.00175607 | Check fit |
| &lt;X&gt;(mm) | x orbit | -0.00123709 | mm/deg | -8.000865e-04 | 0.999885 | 0.00494834 | 0.00987891 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | -0.17106 | mrad/deg | -0.757326 | 0.996887 | 0.68424 | 1.3506 | OK |
| &lt;Y&gt;(mm) | y orbit | 3.201969e-04 | mm/deg | 3.111732e-04 | 0.999755 | 0.00128079 | 0.00256023 | OK |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | -0.106292 | mrad/deg | -0.0198485 | 0.999457 | 0.425169 | 0.852334 | OK |
| &lt;Z&gt;(cm) | z orbit | -3.528000e-05 | cm/deg | -0.0588212 | 0.999817 | 1.411200e-04 | 2.824300e-04 | OK |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | -0.88899 | rad/deg | 1.53858 | 0.999993 | 3.55596 | 7.11087 | OK |

## trwave_rf_amp

Matching elements/structures: 14; points: 6; range: -0.004 to 0.004 fraction; mean: 0; sigma: 0.002.

Energy sensitivity: 736.684 MeV/fraction; R² = 1.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -1.33625 | mm-mrad/fraction | 45.1927 | 0.993647 | 0.005345 | 0.01031 | OK |
| Yn(mm-mrad) | RMS normalized y emittance | 6.59018 | mm-mrad/fraction | 27.4179 | 0.999582 | 0.0263607 | 0.05271 | OK |
| Zn(mm-mrad) | RMS normalized z emittance | 4616.57 | mm-mrad/fraction | 4449.1 | 1 | 18.4663 | 36.932 | OK |
| Xrms(mm) | RMS x radius | -2.05712 | mm/fraction | 0.531844 | 0.999948 | 0.00822849 | 0.0164529 | OK |
| Yrms(mm) | RMS y radius | -7.1874 | mm/fraction | 0.393978 | 0.998494 | 0.0287496 | 0.0574602 | OK |
| Zrmz(mm) | RMS z radius | 0.00464464 | mm/fraction | 0.950219 | 0.999968 | 1.857857e-05 | 3.720000e-05 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | 736.684 | MeV/fraction | 751.827 | 1 | 2.94674 | 5.89349 | OK |
| Del-Erms | dE/E | 1.282500e-04 | fraction/fraction | 0.00322006 | 0.999992 | 5.130000e-07 | 1.026000e-06 | OK |
| &lt;X&gt;(mm) | x orbit | 0.0339608 | mm/fraction | -7.617291e-04 | 0.999569 | 1.358430e-04 | 2.709289e-04 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 15.6465 | mrad/fraction | -0.728922 | 0.999701 | 0.0625861 | 0.124405 | OK |
| &lt;Y&gt;(mm) | y orbit | -0.00699356 | mm/fraction | 2.950112e-04 | 0.999998 | 2.797423e-05 | 5.598700e-05 | OK |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 2.0927 | mrad/fraction | -0.0120718 | 0.999947 | 0.0083708 | 0.0167508 | OK |
| &lt;Z&gt;(cm) | z orbit | 9.350000e-04 | cm/fraction | -0.0588198 | 0.999583 | 3.740000e-06 | 7.480000e-06 | OK |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 2.94571 | rad/fraction | 1.53098 | 1 | 0.0117829 | 0.023563 | OK |

## ps_amp

Matching elements/structures: 64; points: 6; range: -0.002 to 0.002 fraction; mean: 0; sigma: 0.001.

Energy sensitivity: 8.97571 MeV/fraction; R² = 0.719535.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | 89.9379 | mm-mrad/fraction | 45.7684 | 0.0314371 | 0.179876 | 2.03677 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | 195.829 | mm-mrad/fraction | 27.8169 | 0.0893741 | 0.391659 | 2.75276 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | -24014.1 | mm-mrad/fraction | 4442.61 | 0.925906 | 48.0282 | 111.564 | Check fit |
| Xrms(mm) | RMS x radius | 3.22326 | mm/fraction | 0.537364 | 0.315653 | 0.00644651 | 0.024039 | Check fit |
| Yrms(mm) | RMS y radius | 6.67808 | mm/fraction | 0.395146 | 0.784241 | 0.0133562 | 0.0343654 | Check fit |
| Zrmz(mm) | RMS z radius | -2.10496 | mm/fraction | 0.949273 | 0.830931 | 0.00420991 | 0.0104816 | Check fit |
| &lt;kE&gt;(MeV) | Average kinetic energy | 8.97571 | MeV/fraction | 751.83 | 0.719535 | 0.0179514 | 0.04662 | Check fit |
| Del-Erms | dE/E | -0.00985432 | fraction/fraction | 0.00321983 | 0.927529 | 1.970864e-05 | 4.102500e-05 | Check fit |
| &lt;X&gt;(mm) | x orbit | -0.664077 | mm/fraction | -3.090010e-04 | 0.166412 | 0.00132815 | 0.00604516 | Check fit |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 386.877 | mrad/fraction | -0.76898 | 0.343383 | 0.773755 | 2.22035 | Check fit |
| &lt;Y&gt;(mm) | y orbit | 0.0571017 | mm/fraction | 2.908625e-04 | 0.0156245 | 1.142034e-04 | 0.00200833 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | -9.91679 | mrad/fraction | 0.00105454 | 0.0226828 | 0.0198336 | 0.276016 | Check fit |
| &lt;Z&gt;(cm) | z orbit | 0.561501 | cm/fraction | -0.0537626 | 0.00617681 | 0.001123 | 0.0301399 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | -50.3807 | rad/fraction | 1.18252 | 0.00942137 | 0.100761 | 2.19317 | Check fit |

## bend_amp

Matching elements/structures: 1; points: 6; range: -0.0018 to 0.0018 fraction; mean: 0; sigma: 9.000000e-04.

Energy sensitivity: -8.11468 MeV/fraction; R² = 0.978198.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -844.688 | mm-mrad/fraction | 45.3551 | 0.9847 | 1.52044 | 3.20005 | OK |
| Yn(mm-mrad) | RMS normalized y emittance | -193.67 | mm-mrad/fraction | 27.501 | 0.893422 | 0.348606 | 0.81639 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | 8661.63 | mm-mrad/fraction | 4450.52 | 0.739726 | 15.5909 | 40.743 | Check fit |
| Xrms(mm) | RMS x radius | -0.334583 | mm/fraction | 0.53302 | 0.103473 | 6.022500e-04 | 0.0032506 | Check fit |
| Yrms(mm) | RMS y radius | 0.746575 | mm/fraction | 0.393235 | 0.793663 | 0.00134384 | 0.0026651 | Check fit |
| Zrmz(mm) | RMS z radius | 0.802151 | mm/fraction | 0.950032 | 0.86054 | 0.00144387 | 0.0034864 | Check fit |
| &lt;kE&gt;(MeV) | Average kinetic energy | -8.11468 | MeV/fraction | 751.829 | 0.978198 | 0.0146064 | 0.03184 | OK |
| Del-Erms | dE/E | 0.00258996 | fraction/fraction | 0.00322221 | 0.473102 | 4.661929e-06 | 1.403300e-05 | Check fit |
| &lt;X&gt;(mm) | x orbit | 14.9675 | mm/fraction | -6.858538e-04 | 0.994766 | 0.0269416 | 0.0520818 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 7394.48 | mrad/fraction | -0.749225 | 0.99871 | 13.3101 | 26.1383 | OK |
| &lt;Y&gt;(mm) | y orbit | -0.159582 | mm/fraction | 4.844462e-04 | 0.297551 | 2.872483e-04 | 0.00108723 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 45.3822 | mrad/fraction | -0.0420792 | 0.788478 | 0.081688 | 0.205006 | Check fit |
| &lt;Z&gt;(cm) | z orbit | -2.64639 | cm/fraction | -0.0581332 | 0.970491 | 0.0047635 | 0.0104043 | OK |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 202.97 | rad/fraction | 1.48191 | 0.97443 | 0.365347 | 0.793808 | OK |

## laser_longi_jitter

Matching elements/structures: 1; points: 6; range: -10 to 10 ps; mean: 0; sigma: 5.

Energy sensitivity: 0.0677199 MeV/ps; R² = 0.995967.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | 0.155036 | mm-mrad/ps | 44.1459 | 0.654215 | 1.55036 | 3.72264 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | 0.278741 | mm-mrad/ps | 26.9724 | 0.820991 | 2.78741 | 5.8219 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | -313.208 | mm-mrad/ps | 5027.8 | 0.950347 | 3132.08 | 6296.96 | OK |
| Xrms(mm) | RMS x radius | 0.00354269 | mm/ps | 0.51821 | 0.817328 | 0.0354269 | 0.0826192 | Check fit |
| Yrms(mm) | RMS y radius | 9.383636e-04 | mm/ps | 0.400043 | 0.0980032 | 0.00938364 | 0.0595551 | Check fit |
| Zrmz(mm) | RMS z radius | -0.0217162 | mm/ps | 0.971946 | 0.986852 | 0.217162 | 0.431642 | OK |
| &lt;kE&gt;(MeV) | Average kinetic energy | 0.0677199 | MeV/ps | 751.767 | 0.995967 | 0.677199 | 1.36974 | OK |
| Del-Erms | dE/E | -1.432213e-04 | fraction/ps | 0.00346687 | 0.963019 | 0.00143221 | 0.00285987 | OK |
| &lt;X&gt;(mm) | x orbit | -0.00167722 | mm/ps | -0.00823705 | 0.875237 | 0.0167722 | 0.0350677 | Check fit |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | -0.250563 | mrad/ps | -5.60172 | 0.283099 | 2.50563 | 8.76099 | Check fit |
| &lt;Y&gt;(mm) | y orbit | -1.983441e-04 | mm/ps | -3.534038e-04 | 0.933152 | 0.00198344 | 0.00345743 | Check fit |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 0.0101047 | mrad/ps | -0.183791 | 0.306199 | 0.101047 | 0.295024 | Check fit |
| &lt;Z&gt;(cm) | z orbit | -2.570473e-04 | cm/ps | -0.0863332 | 0.010163 | 0.00257047 | 0.0578196 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | 0.0905346 | rad/ps | 3.75185 | 0.118844 | 0.905346 | 5.84139 | Check fit |

## laser_xjitter

Matching elements/structures: 1; points: 6; range: -0.02 to 0.02 cm; mean: 0; sigma: 0.01.

Energy sensitivity: -0.639393 MeV/cm; R² = 0.179151.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -18.2545 | mm-mrad/cm | 44.3721 | 0.0879115 | 0.36509 | 2.585 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | 40.0461 | mm-mrad/cm | 26.9242 | 0.242812 | 0.800923 | 3.34233 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | 2772.08 | mm-mrad/cm | 4476.49 | 0.688215 | 55.4416 | 117.416 | Check fit |
| Xrms(mm) | RMS x radius | 0.525351 | mm/cm | 0.52312 | 0.336817 | 0.010507 | 0.0369916 | Check fit |
| Yrms(mm) | RMS y radius | 0.285798 | mm/cm | 0.393363 | 0.224107 | 0.00571596 | 0.0230681 | Check fit |
| Zrmz(mm) | RMS z radius | 0.138794 | mm/cm | 0.952479 | 0.457821 | 0.00277589 | 0.0087971 | Check fit |
| &lt;kE&gt;(MeV) | Average kinetic energy | -0.639393 | MeV/cm | 751.812 | 0.179151 | 0.0127879 | 0.06281 | Check fit |
| Del-Erms | dE/E | 0.0016473 | fraction/cm | 0.00323276 | 0.835013 | 3.294607e-05 | 6.147300e-05 | Check fit |
| &lt;X&gt;(mm) | x orbit | 1.96627 | mm/cm | -0.00523192 | 0.968949 | 0.0393253 | 0.0742207 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 903.136 | mrad/cm | -3.52484 | 0.948494 | 18.0627 | 34.2375 | Check fit |
| &lt;Y&gt;(mm) | y orbit | -2.01247 | mm/cm | -2.179380e-04 | 0.999894 | 0.0402494 | 0.0806526 | OK |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | 336.212 | mrad/cm | -0.109252 | 0.999865 | 6.72424 | 13.3916 | OK |
| &lt;Z&gt;(cm) | z orbit | 0.627726 | cm/cm | -0.071067 | 0.222597 | 0.0125545 | 0.0558272 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | -49.1531 | rad/cm | 2.6181 | 0.187694 | 0.983062 | 4.76522 | Check fit |

## laser_yjitter

Matching elements/structures: 1; points: 6; range: -0.02 to 0.02 cm; mean: 0; sigma: 0.01.

Energy sensitivity: -0.399071 MeV/cm; R² = 0.0558912.

| Beam parameter | Explanation | Slope | Slope unit | Fitted value at mean | R² | Linear change at ±bound | Observed max-min | Fit |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Xn(mm-mrad) | RMS normalized x emittance | -28.9866 | mm-mrad/cm | 45.0195 | 0.151049 | 0.579733 | 3.38662 | Check fit |
| Yn(mm-mrad) | RMS normalized y emittance | 85.9637 | mm-mrad/cm | 27.667 | 0.544794 | 1.71927 | 4.34844 | Check fit |
| Zn(mm-mrad) | RMS normalized z emittance | 4203.26 | mm-mrad/cm | 4448.08 | 0.619432 | 84.0651 | 197.206 | Check fit |
| Xrms(mm) | RMS x radius | 0.601962 | mm/cm | 0.527571 | 0.253592 | 0.0120392 | 0.0465857 | Check fit |
| Yrms(mm) | RMS y radius | 0.767147 | mm/cm | 0.399712 | 0.399533 | 0.0153429 | 0.0452307 | Check fit |
| Zrmz(mm) | RMS z radius | 0.206847 | mm/cm | 0.950184 | 0.464576 | 0.00413694 | 0.0107542 | Check fit |
| &lt;kE&gt;(MeV) | Average kinetic energy | -0.399071 | MeV/cm | 751.82 | 0.0558912 | 0.00798143 | 0.06661 | Check fit |
| Del-Erms | dE/E | 0.00252576 | fraction/cm | 0.00322316 | 0.782537 | 5.051529e-05 | 1.051550e-04 | Check fit |
| &lt;X&gt;(mm) | x orbit | 2.13021 | mm/cm | -0.00420712 | 0.954475 | 0.0426042 | 0.0854971 | OK |
| &lt;Xpn&gt;(mrad) | Average normalized x angular error | 980.772 | mrad/cm | -3.16654 | 0.929657 | 19.6154 | 39.41 | Check fit |
| &lt;Y&gt;(mm) | y orbit | 1.8427 | mm/cm | -2.527667e-06 | 0.998847 | 0.036854 | 0.0733703 | OK |
| &lt;Ypn&gt;(mrad) | Average normalized y angular error | -302.283 | mrad/cm | -0.0585175 | 0.999607 | 6.04567 | 12.0827 | OK |
| &lt;Z&gt;(cm) | z orbit | 0.808036 | cm/cm | -0.0673886 | 0.204218 | 0.0161607 | 0.0714485 | Check fit |
| &lt;Zpn&gt;(rad) | Average normalized z angular error | -63.7645 | rad/cm | 2.40668 | 0.164286 | 1.27529 | 6.32968 | Check fit |

## Scan data

`sensitivity_data.tsv` contains the scan values and final beam results. `sensitivity_fits.json` contains every fit, including residual RMS. Each point directory retains its input, effective YAML and PARMELA log.
