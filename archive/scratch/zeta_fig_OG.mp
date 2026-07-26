beginfig(6)
	d:=2cm;
	r:=4cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=5cm; gend:=9cm; %gend:=11cm;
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

	move:=0.1cm;
	drawdblarrow (grating_shift+gend/gslope,gend+move)--(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope) dashed evenly withpen pencircle scaled 0.5bp;
	label.top(btex $d$ etex scaled 1.1, 0.5[(grating_shift+gend/gslope,gend+move),(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope)]);

	%facet 3
	K:=(grating_shift+gstart/gslope-2*d,gstart-(2*shiftx-2*d)/gslope); L:=(grating_shift+gend/gslope-2*d,gend-(2*shiftx-2*d)/gslope);
	%fill K--L--J--I--cycle withcolor facet_shade*white;
	%draw K--L--J--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	M:=(grating_shift+shiftx+gstart/gslope-3*d,gstart-shifty-(3*shiftx-3*d)/gslope); N:=(grating_shift+shiftx+gend/gslope-3*d,gend-shifty-(3*shiftx-3*d)/gslope);
	%fill M--K--L--N--cycle withcolor facet_shade*white; %steep facet
	%draw M--K--L--N--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	%fill M--K--I--cycle withcolor edge_shade*white;
	%draw M--K--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T, U, V, W, X;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.464102cm); %point on arc for nth order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement

	%for blaze plane
	U:=(0.37527cm,1.69154cm);
	V:=(7.62473cm,-1.69154cm);
	W:=(5.69154cm,3.62473cm);
	X:=(4.74453cm,-0.34745cm);

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); 
	%mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); 
	mark_angle_larger_larger_radius_alt(O,G,P,3); %gamma
	mark_angle(U,F,A,4);
	mark_angle_larger_larger_radius_alt(X,G,E,5); %zeta
	mark_right_angle(E,X,V);
	
	%arcs
	draw X--G withpen pencircle scaled 0.5bp withcolor blue; %line on arc bottom to ray hit grating point
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    draw U .. W .. V--cycle dashed evenly withpen pencircle scaled 0.5bp withcolor blue;
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw U--F dashed evenly withpen pencircle scaled 0.5bp withcolor blue; %reference line for blaze plane
    draw V--F dashed evenly withpen pencircle scaled 0.5bp withcolor blue; %reference line for blaze plane
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
	sx:=0.02cm;
	draw (incx+sx,incy)--(r+arc_inc_x+sx,3.2cm) withpen pencircle scaled 3bp withcolor green;
    draw G--E withpen pencircle scaled 2bp withcolor blue; %incident ray path
    draw E--X withpen pencircle scaled 0.5bp withcolor blue; %line on arc

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius

	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	draw X withpen pencircle scaled 2.5bp;
	
	%labels
	label_scale:=1.55;
    %label.lft(btex $\gamma$ etex scaled label_scale, 0.3[E,G]); 
    label.rt(btex $\gamma$ etex scaled label_scale, 0.55[R,G]);  
    label.rt(btex $\alpha$ etex scaled label_scale, 0.8[B,F]); 
    label.rt(btex $\beta$ etex scaled label_scale, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled label_scale, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled label_scale, Q);
	label.ulft(btex $0^{th}$ order etex scaled label_scale, O);
	label.urt(btex $\delta$ etex scaled label_scale, 0.65[A,F]);
	label.lft(btex $\zeta$ etex scaled label_scale, 0.86[G,E]);

endfig;