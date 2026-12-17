RCSV6S1 -- 18 GeV, 80-cell EIC Rapid Cycling Synchrotron (2026-12-17)

Changes from RCSV6S0:
- All straight-section quads are large-bore with a 106 mm gap (bore radius 53 mm):
  MQF11_LB, MQD11, MQF21, MQD21, QDS_LB, QFS_LB (11 per straight), each 0.81 m long.
  The longer quads lower the peak pole-tip field at 18 GeV to 0.794 T (MQD21).
- Each quad grows downstream and every drift is kept, so each straight is 1.10 m longer.
- The circumference is commensurate with the ESR: C = C_ESR * 2976/7560 = 1509.233959 m
  (ESR version 7.0). h = 2976, so f_RF = 591.149 MHz, the ESR frequency. MQA4 is padded by 2.39 mm (x4 per straight).
- Straight-section BPMs sit upstream of each quad; quad-to-corrector gap as in the arc cell (2026-11-18).
- Extraction kickers are 4 x 0.6 m between MQD11 and MQF21. The injection kicker IS_HKI01 is 0.25 m
  and the injection septum 0.8 m (kicker and septum update of 2026-11-24).
- Arc cell as in the Oct 2026 RCSV6S0 update (CLOB drift, arc BPM at the end of each half-cell).
- Six straight families rematched: MUX 1.5648255, MUY 1.0 per straight, beta <= 75/47 m;
  sextupoles refit to MAD-X DQ = 1/1.

Optics (MAD-X 5.09.01; Tao agrees on Q and C):
  Q = 43.129651 / 47.210009
  DQ = 1.000 / 1.000 (MAD-X), 1.104 / 0.973 (Bmad/Tao)
  beta max = 75.0 / 47.0 m, Dx max = 0.431 m, gamma_t = 40.487
  The ring closes to 3e-12 m (MAD-X survey).

Files: .madx is the master; .twiss, _survey.dat and .seq are its outputs. .bmad is the Bmad version.
.lte was translated from the .bmad with Bmad's bmad_to_mad_sad_elegant (ECOL apertures); its total length
is 1509.233959 m. ELEGANT 2026.4.0 twiss on the .lte: Q = 43.129651 / 47.210009, beta max = 75.000 / 47.000 m,
Dx max = 0.4313 m (same as MAD-X); chromaticity 1.075 / 0.986 (code-dependent, see above).

Verification (BEAMBOT, compared with the 0.71 m large-bore version, same procedures):
- dynamic aperture with errors (seeds 200-202): unchanged;
- full 18 GeV ramp (SciBmad): 1013/1024 particles survive, against 1012/1024;
- spin (intrinsic and imperfection resonances): unchanged.
Open: error seed 207 does not converge in the orbit correction.
