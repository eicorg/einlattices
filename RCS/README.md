# einlattices
This repository contains the lattice files for the EIC EIN subproject

-Dec 17, 2026: added RCSV6S1 (18 GeV, 80 cells) and RCS9GeV/RCS9GeV40CellV3 (9 GeV, 40 cells) (MADX, BMAD, ELEGANT):
     * all straight-section quads large-bore (106 mm gap) and 0.81 m long, lowering the 18 GeV peak pole tip to 0.794 T
     * RCSV6S1: circumference commensurate with the ESR, C = 1509.233959 m, h = 2976, f_RF = 591.149 MHz
     * RCS9GeV40CellV3: same straights as RCSV6S1, arcs and girders on the RCSV6S1 positions for the 18 GeV upgrade;
       not ESR-commensurate (C = 1509.153069 m, h = 2976, 591.181 MHz)
     * straight BPMs upstream of each quad; 4 x 0.6 m extraction kickers; bend angle exactly 2*pi/320
     * details and verification in RCSV6S1_readme.txt and RCS9GeV/RCS9GeV40CellV3_readme.txt
