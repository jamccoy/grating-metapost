#!/bin/bash
(cd ../geometry && mpost diffraction_arc)
(cd ../geometry && mpost path_length)
(cd ../geometry && mpost cone)
(cd ../fabrication && mpost taste_fab)
pdflatex gratings
open gratings.pdf&
