# MetaPost Figures

A collection of [MetaPost](https://tug.org/metapost.html) source for diagrams
used in diffraction-grating/x-ray-optics work, spanning 2016–2025. Labels are
typeset with real LaTeX via the [`latexmp`](https://ctan.org/pkg/latexmp)
package.

| ![diffraction arc geometry](README-assets/diffraction_arc.png) | ![grating fabrication steps](README-assets/master_fab.png) |
|:---:|:---:|
| `gratings/diffraction_arc.mp` | `gratings/master_fab.mp` |

## Layout

| Folder | Contents |
|---|---|
| `gratings/` | The main set — diffraction geometry, grating fabrication process diagrams, and efficiency curves. Most actively maintained; `diffraction_arc.mp` alone has 66 sub-figures and is still being iterated on. |
| `uv_echelle/` | UV echelle spectrograph figure (`UV.mp`) + its LaTeX driver. |
| `grating_angle_geometry/` | Incidence/diffraction/pitch/yaw angle geometry for conical diffraction (`yaw.mp`), a precursor to `diffraction_arc.mp`. |
| `grayscale_ebl_grooves/` | Groove-shape and blaze-angle planning for a grayscale e-beam-lithography process (`taste.mp`), the oldest figure here (2016). |
| `archive/superseded/` | Earlier revisions of figures that were later redone — kept for reference, not maintained. |
| `archive/scratch/` | Tutorial/test/experimental `.mp` files and a couple of accidental saves — not real figures, kept in case anything in them is useful later. |

Each figure folder pairs its `.mp` source with a driver `.tex` file (which
`\includegraphics`'s the compiled output into a document) and a small
`.bat`/`.sh` build script.

## Building

Requires a TeX distribution with `mpost` and `latexmp`. From inside a
figure's folder:

```bash
mpost yourfigure.mp
```

This produces one `.mps` (EPS) file per `beginfig(...)...endfig` block, named
`yourfigure1.mps`, `yourfigure2.mps`, etc. Compiled output isn't tracked in
this repo (see `.gitignore`) — regenerate it as needed. The driver `.tex`
files can then be compiled with `pdflatex`/`latex` to see the figures in
context.

## License

Licensed under [CC BY 4.0](LICENSE) — reuse and adaptation are welcome,
with attribution to Jake McCoy.
