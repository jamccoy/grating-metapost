@ECHO OFF
ECHO Here's one way to run metapost...
ECHO.
ECHO I stole an example from a website. 
ECHO (https://math.berkeley.edu/~vojta/tex/samp-l/mpost.html)
ECHO.
ECHO The idea is to reference the ouput of a mpost execution
ECHO in a .tex file, as a graphic.
ECHO.
PAUSE
ECHO.
ECHO Say this is file.tex
ECHO.
ECHO \documentclass{article}
ECHO \usepackage{graphicx}
ECHO \begin{document}
ECHO Hi there:  \includegraphics{file1.mps}
ECHO \end{document}
ECHO.
PAUSE
ECHO.
ECHO And this is file.mp
ECHO.
ECHO outputtemplate:="%j%c.mps";
ECHO beginfig(1);
ECHO z1=(0,0);
ECHO (10mm,10mm);
ECHO drawarrow(z1--z2);
ECHO label.ulft(btex $A$ etex, .5[z1,z2]);
ECHO endfig;
ECHO bye
ECHO.
PAUSE
ECHO.
ECHO Then, type these commands to run mpost and latex:
ECHO.
ECHO mpost file
ECHO pdflatex file
ECHO.
ECHO Now check out the result by typing file.pdf
ECHO.
