input latexmp;
setupLaTeXMP(packages="xcolor", mode="rerun");


beginfig(1)
	pair orig, grat_cent, zero_order, focus, hub;
	orig:=(0,0); grat_cent:=(-5cm,0); zero_order:=(4.5cm,2.17945cm); focus:=(4.5cm,-2.17945cm); hub:=(4.5cm,0);

    draw grat_cent--hub withpen pencircle scaled 0.5bp withcolor green;
    draw grat_cent--zero_order withpen pencircle scaled 0.5bp withcolor blue;
    draw grat_cent--focus withpen pencircle scaled 0.5bp withcolor blue;
    draw orig--focus withpen pencircle scaled 0.5bp withcolor red;
    draw focus--zero_order dashed evenly withpen pencircle scaled 0.5bp;

    draw orig withpen pencircle scaled 4bp;
    draw grat_cent withpen pencircle scaled 4bp;
    draw zero_order withpen pencircle scaled 4bp;
    draw focus withpen pencircle scaled 4bp;
    draw fullcircle scaled 10cm;

    
    %label.ulft(btex $L$ etex scaled 1, 0.5[grat_cent,zero_order]);
    %label.ulft(textext.latex("\textcolor{blue}{$L$}"), 0.5[grat_cent, zero_order]);

endfig;