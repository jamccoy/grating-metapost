@ECHO off
cd ..\geometry
mpost path_length
mpost diffraction_arc
mpost scattering
cd ..\efficiency
mpost efficiency
cd ..\reflection_gratings_paper
pdflatex gratings
bibtex gratings
pdflatex gratings
pdflatex gratings
gratings.pdf
