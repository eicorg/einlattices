RCS9GeV40CellV3 -- 9 GeV, 40-cell EIC Rapid Cycling Synchrotron (2026-12-17)

The 9 GeV ring that is upgraded to RCSV6S1 (18 GeV, 80 cells).
- Straights: identical to the RCSV6S1 straights (0.81 m large-bore quads, 106 mm gap), so they need not be
  rebuilt for the 18 GeV upgrade. The entry quad of each straight is the 9 GeV arc-end QFE2.
- Arcs: the RCS9GeV40CellV2 arc cell (all-long-quad 40-cell arcs). Bend angle exactly 2*pi/320 per unit
  (the earlier constant 0.01963495 left the ring 0.28 mm open).
- Layout: both straights and every regular arc girder sit on their RCSV6S1 positions
  (extraction straight within 0.005 mm sideways and 0.12 mm along the beam).
- The ring is temporary, so it is not commensurate with the ESR:
  C = 1509.153069 m (80.9 mm shorter than RCSV6S1), h = 2976, f_RF = 591.181 MHz (ESR + 31.7 kHz).
- Match: 6 straight families + 4 arc-end families (kqfe2, kqde0, kqfe0, kqde1). Targets: straight
  mux/muy = 1.1/2.0 (integer muy for spin transparency), eta = 0 in the straights, arc twiss as in the 40-cell arcs,
  beta <= 56.6/38.8 m. SF/SD set for Bmad chromaticity 1/1.
- RF: the first 2 cavities of the extraction straight installed (1.12 MV each); the other six 18 GeV cavity
  positions are reserved drifts (RFC_FUT).
- Peak large-bore pole tip at 9 GeV (r = 53 mm): 0.554 T (MQD11).

Optics (MAD-X 5.09.01; Tao agrees on Q, chromaticity and C):
  Q = 26.200231 / 27.437530
  DQ = 0.820 / 1.128 (MAD-X), 1.000 / 1.000 (Bmad/Tao)
  beta max = 56.29 / 38.79 m, Dx max = 0.903 m, gamma_t = 23.347
  The ring closes to 6e-13 m (MAD-X survey).

Files: .madx is the master; .twiss, _survey.dat and .seq are its outputs. .bmad is the Bmad version.
.lte was translated from the .bmad with Bmad's bmad_to_mad_sad_elegant (ECOL apertures); its total length
is 1509.153069 m. ELEGANT 2026.4.0 twiss on the .lte: Q = 26.200231 / 27.437530, beta max = 56.288 / 38.792 m,
Dx max = 0.9033 m (same as MAD-X); chromaticity 0.993 / 1.074 (code-dependent, see above).

Verification (BEAMBOT): dynamic aperture with errors (seeds 200-202), worst case 4.76 sigma
(4.13 sigma for the previous 0.71 m large-bore version).
Ramp tracking (BEAMBOT, 2026-12-17): Will Bergan's 9 GeV ramp (21,450 turns) with his power-supply errors,
ideal + 10 corrected error seeds, 100 particles each: 0 of 1100 lost, as for the version with the same straights
and +0.5 mm longer arc cells; final emittances the same as that version within sampling noise.
Spin check (BEAMBOT, 2026-12-17): intrinsic resonance strengths (DEPOL) equal to the previous 0.71 m
large-bore version within 0.08% below Ggamma 20.42 (largest 2.83e-4, nu - 8). Imperfection resonances after
orbit correction: FS 0.9752-0.9919 and P91 >= 0.992 on every seed, the same seed by seed as the +0.5 mm arc-cell
version.
