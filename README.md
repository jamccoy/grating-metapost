# MetaPost Figures

A collection of [MetaPost](https://tug.org/metapost.html) source for diagrams
used in diffraction-grating/x-ray-optics work, spanning 2016–2025. Labels are
typeset with real LaTeX via the [`latexmp`](https://ctan.org/pkg/latexmp)
package.

| ![diffraction arc geometry](README-assets/diffraction_arc.png) | ![grating fabrication steps](README-assets/master_fab.png) |
|:---:|:---:|
| `geometry/diffraction_arc.mp` | `fabrication/master_fab.mp` |

## Layout

Figures are grouped by what they show, not by which paper they came from:

| Folder | Contents |
|---|---|
| `geometry/` | Static/projection diagrams of grating and diffraction geometry — incidence & diffraction angles, path lengths, cones of diffraction, groove cross-sections. Includes `diffraction_arc.mp` (66 sub-figures, still actively developed), `yaw.mp`, and `taste.mp`. |
| `fabrication/` | Multi-step fabrication process diagrams — e-beam lithography dose steps, thermal reflow, resist profiles (`master_fab.mp`, `taste_fab.mp`, `reflow_fab.mp`). |
| `efficiency/` | Grating diffraction efficiency curves (`efficiency.mp`). |
| `reflection_gratings_paper/` | The "Reflection gratings" paper draft (`gratings.tex`) and its bibliography — pulls figures from `geometry/`, `fabrication/`, and `efficiency/` via `\graphicspath`. |
| `uv_echelle/` | UV echelle spectrograph figure (`UV.mp`) + its own paper draft. |
| `archive/superseded/` | Earlier revisions of figures that were later redone — kept for reference, not maintained. |
| `archive/scratch/` | Tutorial/test/experimental `.mp` files and a couple of accidental saves — not real figures, kept in case anything in them is useful later. |

Most `.mp` files pair with their own driver `.tex` file (which
`\includegraphics`'s the compiled output into a small document) and a
`.bat`/`.sh` build script, living in the same folder. The exception is
`reflection_gratings_paper/gratings.tex`, which draws on figures split
across `geometry/`, `fabrication/`, and `efficiency/`.

## Building

Requires a TeX distribution with `mpost` and `latexmp`. From inside a
figure's folder:

```bash
mpost yourfigure.mp
```

This produces one `.mps` (EPS) file per `beginfig(...)...endfig` block, named
`yourfigure1.mps`, `yourfigure2.mps`, etc., in that same folder. Compiled
output isn't tracked in this repo (see `.gitignore`) — regenerate it as
needed. Driver `.tex` files can then be compiled with `pdflatex`/`latex` to
see the figures in context; `reflection_gratings_paper/grat.sh` (or
`grat.bat`) builds every figure it needs and the paper itself in one go.

## License

Licensed under [CC BY 4.0](LICENSE) — reuse and adaptation are welcome,
with attribution to Jake McCoy.
