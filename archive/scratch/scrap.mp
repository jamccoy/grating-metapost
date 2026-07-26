beginfig(41)
	d:=2cm;
	r:=4cm;
	incx:=7cm; incy:=7cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=5cm; gend:=12cm; %gend:=11cm;
	shiftx:=1.5cm; shifty:=0.7cm;
	flsope:=shifty/shiftx;
	facet_shade:=0.8;
	edge_shade:=0.9;
	line_shade:=0.2;
	grating_shift:=3cm;


	g:=grating_shift+gstart/gslope;
	h:=(shiftx-d)/gslope;
	i:=4.0;
	fill (g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-(i-1)*d,gend-shifty-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withcolor facet_shade*white;
	draw (g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-(i-1)*d,gend-shifty-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gend-(i-1)*h)--(g+shiftx-i*d,gend-shifty-i*h)--cycle withcolor facet_shade*white; %steep facet
	draw (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gend-(i-1)*h)--(g+shiftx-i*d,gend-shifty-i*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withcolor edge_shade*white;
	draw (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;



	%move:=0.1cm;
	%drawdblarrow (grating_shift+gend/gslope,gend+move)--(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope) dashed evenly withpen pencircle scaled 0.5bp;
	%label.top(btex $d$ etex scaled 1.1, 0.5[(grating_shift+gend/gslope,gend+move),(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope)]);


endfig;


beginfig(40)
	d:=2cm;
	r:=4cm;
	incx:=7cm; incy:=7cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=5cm; gend:=12cm; %gend:=11cm;
	shiftx:=1.5cm; shifty:=0.7cm;
	flsope:=shifty/shiftx;
	facet_shade:=0.8;
	edge_shade:=0.9;
	line_shade:=0.2;
	grating_shift:=3cm;

	%facet 1
	A:=(grating_shift+gstart/gslope,gstart); B:=(grating_shift+gend/gslope,gend); C:=(grating_shift+shiftx+gend/gslope,gend-shifty); D:=(grating_shift+shiftx+gstart/gslope,gstart-shifty); 
	fill A--B--C--D--cycle withcolor facet_shade*white; %shallow facet
	draw A--B--C--D--cycle--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white; %shallow facet
	E:=(grating_shift+shiftx+gstart/gslope-d,gstart-shifty-(shiftx-d)/gslope); F:=(grating_shift+shiftx+gend/gslope-d,gend-shifty-(shiftx-d)/gslope);
	fill E--A--B--F--cycle withcolor facet_shade*white; %steep facet
	draw E--A--B--F--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white; %steep facet
	fill E--A--D--cycle withcolor edge_shade*white;
	%mark_angle(A,D,E,4);
	draw E--A--D--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	%label.ulft(btex $\delta$ etex scaled 0.9, 0.6[E,D]);

	%facet 2
	G:=(grating_shift+gstart/gslope-d,gstart-(shiftx-d)/gslope); H:=(grating_shift+gend/gslope-d,gend-(shiftx-d)/gslope);
	fill G--H--F--E--cycle withcolor facet_shade*white;
	draw G--H--F--E--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	I:=(grating_shift+shiftx+gstart/gslope-2*d,gstart-shifty-(2*shiftx-2*d)/gslope); J:=(grating_shift+shiftx+gend/gslope-2*d,gend-shifty-(2*shiftx-2*d)/gslope);
	fill I--G--H--J--cycle withcolor facet_shade*white; %steep facet
	draw I--G--H--J--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill I--G--E--cycle withcolor edge_shade*white;
	mark_angle(G,E,I,4);
	draw I--G--E--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	label.ulft(btex $\delta$ etex scaled 1.1, 0.55[I,E]);

	%facet 3
	K:=(grating_shift+gstart/gslope-2*d,gstart-(2*shiftx-2*d)/gslope); L:=(grating_shift+gend/gslope-2*d,gend-(2*shiftx-2*d)/gslope);
	fill K--L--J--I--cycle withcolor facet_shade*white;
	draw K--L--J--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	M:=(grating_shift+shiftx+gstart/gslope-3*d,gstart-shifty-(3*shiftx-3*d)/gslope); N:=(grating_shift+shiftx+gend/gslope-3*d,gend-shifty-(3*shiftx-3*d)/gslope);
	fill M--K--L--N--cycle withcolor facet_shade*white; %steep facet
	draw M--K--L--N--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill M--K--I--cycle withcolor edge_shade*white;
	draw M--K--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;

	%facet 4
	O:=(grating_shift+gstart/gslope-3*d,gstart-(3*shiftx-3*d)/gslope); P:=(grating_shift+gend/gslope-3*d,gend-(3*shiftx-3*d)/gslope);
	fill O--P--N--M--cycle withcolor facet_shade*white;
	draw O--P--N--M--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	Q:=(grating_shift+shiftx+gstart/gslope-4*d,gstart-shifty-(4*shiftx-4*d)/gslope); R:=(grating_shift+shiftx+gend/gslope-4*d,gend-shifty-(4*shiftx-4*d)/gslope);
	fill Q--O--P--R--cycle withcolor facet_shade*white; %steep facet
	draw Q--O--P--R--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill Q--O--M--cycle withcolor edge_shade*white;
	draw Q--O--M--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;

	%move:=0.1cm;
	%drawdblarrow (grating_shift+gend/gslope,gend+move)--(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope) dashed evenly withpen pencircle scaled 0.5bp;
	%label.top(btex $d$ etex scaled 1.1, 0.5[(grating_shift+gend/gslope,gend+move),(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope)]);


endfig;





	for i=-0.0 step 1.0 until 4.0:
		fill (g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-(i-1)*d,gend-shifty-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withcolor facet_shade*white;
		draw (g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-(i-1)*d,gend-shifty-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-i*d,gend-shifty-i*h)--cycle withcolor facet_shade*white; %steep facet
		draw (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g-(i-1)*d,gend-(i-1)*h)--(g+shiftx-i*d,gend-shifty-i*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withcolor edge_shade*white;
		draw (g+shiftx-i*d,gstart-shifty-i*h)--(g-(i-1)*d,gstart-(i-1)*h)--(g+shiftx-(i-1)*d,gstart-shifty-(i-1)*h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	endfor;



	for i=-0.0 step 1.0 until 5.0:
		fill (g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-(i-1)*d1,gend-shifty-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withcolor facet_shade*white;
		draw (g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-(i-1)*d1,gend-shifty-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-i*d1,gend-shifty-h)--cycle withcolor facet_shade*white; %steep facet
		draw (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-i*d1,gend-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withcolor edge_shade*white;
		draw (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	endfor;



	for i=-0.0 step 1.0 until 5.0:
		bot_apex:=(g-(i-1)*d1,gstart-h);
		fill (g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-(i-1)*d1,gend-shifty-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withcolor facet_shade*white;
		draw (g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-(i-1)*d1,gend-shifty-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-i*d1,gend-shifty-h)--cycle withcolor facet_shade*white; %steep facet
		draw (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g-(i-1)*d1,gend-h)--(g+shiftx-i*d1,gend-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withcolor edge_shade*white;
		draw (g+shiftx-i*d1,gstart-shifty-h)--(g-(i-1)*d1,gstart-h)--(g+shiftx-(i-1)*d1,gstart-shifty-h)--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		draw bot_apex withpen pencircle scaled 2.5bp withcolor red;
	endfor;