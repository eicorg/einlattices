# EIC Preinjector Lattice and Simulation Files

This directory contains the current EIC preinjector lattice, diagnostic beamline
layouts, PARMELA and GPT simulation inputs, field maps, and supporting analysis
for this release. The previous release is archived in
[legacy/052026/](legacy/052026/). Older PARMELA files are also retained in
[parmela/legacy/](parmela/legacy/).

I recommend starting with [lattice/lattice_rr18.xlsx](lattice/lattice_rr18.xlsx),
the main preinjector beamline lattice workbook in the [lattice/](lattice/)
folder. It provides the detailed layout, beam information at each element,
element settings, and references to the data sources.

## File and folder structure

```text
Preinjector/
├── README.md
├── .gitignore
├── lattice/
│   ├── lattice_rr18.xlsx
│   ├── Spin_diag.xlsx
│   └── gun_diag.xlsx
├── parmela/
│   ├── rr18.inp
│   ├── GUN350_22.T7
│   ├── 197M.T7
│   ├── 1300M.T7
│   ├── 1300MHz_3p0.T7
│   ├── OUTPAR_rr18.TXT
│   ├── TIMESTEPEMITTANCE_rr18.tbl
│   ├── report.md
│   ├── steerer_requirements.csv
│   ├── steerer_requirements.xlsx
│   ├── sensitivity_summary.md
│   ├── error_327781fa.yaml
│   ├── error_Summary_327781fa_baseline.md
│   ├── error_analysis_dat_327781fa.txt
│   ├── orbit_error_327781fa.txt
│   └── legacy/
│       ├── rr6_sep.inp
│       ├── rr_6_afterlinac_wk_jun13_1p7nC.dat
│       ├── rr_6_linac_interface.txt
│       └── rr_6_readme.md
├── gpt/
│   └── GPT_input_12-14-2026/
│       ├── au4_sb2.in
│       ├── original_30_3.bat
│       ├── 18.gdf
│       ├── E_11_P11_222205.gdf
│       ├── m23_X0_3D.gdf
│       ├── quad_2cm_41.gdf
│       ├── sol_ew.gdf
│       └── SolFGFG_ew_cw.gdf
├── figures/
│   ├── lattice_rr18_publication.png
│   ├── orbit_uncorrected_all_cases.png
│   ├── orbit_corrected_all_cases.png
│   ├── orbit_X_327781fa.png
│   └── orbit_Y_327781fa.png
└── legacy/
    └── 052026/
        ├── Main_lattice_may_2026.xlsx
        ├── Gun_diag.xlsx
        ├── rr6_sep.inp
        ├── rr_6_afterlinac_wk_jun13_1p7nC.dat
        ├── rr_6_linac_interface.txt
        ├── rr_6_readme.md
        ├── rr6_layout_OUTPAR_sep.png
        └── gpt/
            ├── au1.gpt
            ├── inj.sh
            ├── gdf.sh
            ├── 18.gdf
            ├── E_wf_2_1.gdf
            ├── B_wf_2_1.gdf
            ├── quad_2cm_41.gdf
            └── sol_ew.gdf
```

Temporary Excel lock files (`~$*`) and macOS metadata are omitted from this listing.

## Current lattice and diagnostic layouts

| File | Contents |
| --- | --- |
| [lattice/lattice_rr18.xlsx](lattice/lattice_rr18.xlsx) | Detailed preinjector layout, beam information at each element, element settings, and references to the data sources. |
| [lattice/Spin_diag.xlsx](lattice/Spin_diag.xlsx) | Spin-measurement diagnostic beamline layout. |
| [lattice/gun_diag.xlsx](lattice/gun_diag.xlsx) | Gun diagnostic beamline layout. |
| [figures/lattice_rr18_publication.png](figures/lattice_rr18_publication.png) | Lattice overview figure for this release. |

## Simulation models and field formats

### PARMELA

[parmela/rr18.inp](parmela/rr18.inp) is the current PARMELA input for the main
preinjector beamline. Its field maps use the **T7 format** and are provided as
`GUN350_22.T7`, `197M.T7`, `1300M.T7`, and `1300MHz_3p0.T7` in the same folder.

**The rr18 PARMELA model does not include the Wien-filter fields.** The regions
reserved for the Wien filters are represented by drifts. Parmela simulate the Wien filter takes more than 3 hours. Cannot used for optimization and error analysis. Detailed front-end
tracking with the Wien-filter fields is provided by the GPT model below.

`OUTPAR_rr18.TXT` and `TIMESTEPEMITTANCE_rr18.tbl` contain PARMELA output.
Supporting studies and corrector requirements are documented in:

- [report.md](parmela/report.md): alignment-error and steerer-sizing study.
- [steerer_requirements.xlsx](parmela/steerer_requirements.xlsx) and
  [steerer_requirements.csv](parmela/steerer_requirements.csv): corrector requirements.
- [sensitivity_summary.md](parmela/sensitivity_summary.md): parameter-sensitivity study.
- [error_Summary_327781fa_baseline.md](parmela/error_Summary_327781fa_baseline.md):
  error-study summary, with the associated YAML configuration and numerical
  results retained in the same folder.

The orbit plots are provided in [figures/](figures/). Each supporting study
records its own scan settings and correction criteria.

### GPT

Detailed front-end simulation is provided by
[gpt/GPT_input_12-14-2026/au4_sb2.in](gpt/GPT_input_12-14-2026/au4_sb2.in).
This model uses **GDF-format field maps** (`*.gdf`), including the electric and
magnetic fields of the Wien filters. The required field maps are packaged
alongside the input file.

[original_30_3.bat](gpt/GPT_input_12-14-2026/original_30_3.bat) contains an example
GPT launch command with model parameters and subsequent GDF postprocessing
commands. Keep the input and its field maps together when running the model.
    
## Changes from the previous version

1. **Linac FODO lattice and component spacing.** The linac section has been
   updated to use FODO cells. Magnet and instrument locations, together with
   the available space between linac structures, have been revised to resolve
   layout conflicts in the previous version.

2. **Spin-measurement diagnostics.** One quadrupole has been added to the
   spin-measurement diagnostic beamline to address the Mainz expert's
   recommendation concerning beam halo at the measurement target.

3. **Space for the ChDR system.** The separation between the L-band and S-band
   sections has been increased to accommodate the ChDR diagnostic system.

4. **Gun diagnostics and Wien-filter layout.** Magnet and instrument locations
   in the gun diagnostic and Wien-filter sections have been revised to resolve
   hardware interference and placement conflicts.

5. **S-band RF amplitude.** The S-band linac RF amplitude has been increased to
   compensate for the energy loss caused by wakefields.

6. **Orbit correction and alignment assumptions.** Corrector settings are now
   based on singular value decomposition (SVD) orbit correction with a
   **100 µm misalignment assumption for quadrupoles and S-band linac
   structures**. The previous version used a **50 µm** misalignment assumption
   and **one-to-one orbit correction**.
    
## Previous release

The previous release is preserved under [legacy/052026/](legacy/052026/),
including the earlier lattice workbook, gun diagnostic layout, PARMELA input,
associated data and interface files, layout figure, and GPT model. The older
PARMELA inputs under [parmela/legacy/](parmela/legacy/) are retained for comparison
with `rr18.inp`.
