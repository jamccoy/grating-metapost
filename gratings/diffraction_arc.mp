outputtemplate:="%j%c.mps";

%outputformat:="png"; 
%outputtemplate:="%j-%c.%o";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath,mathtools,physics,tikz,xcolor", mode=rerun);

% set some user-adjustable constants
angle_radius := 0.55cm;
angle_radius_alt := 0.75cm;
smaller_angle_radius := 0.35cm;
larger_angle_radius := 2.5*angle_radius;
larger_angle_radius_alt := 2.75*angle_radius;
larger_larger_angle_radius := 5*angle_radius;
%larger_larger_angle_radius_alt := 5.25*angle_radius;
larger_larger_angle_radius_alt := 10*angle_radius;
larger_larger_larger_angle_radius := 8*angle_radius;
largest_angle_radius := 10.0*angle_radius;
%larger_larger_larger_angle_radius_alt := 5.25*angle_radius;
larger_larger_larger_angle_radius_alt := 5.0*angle_radius;
angle_delta := 0.5mm;
mark_size := 0.3cm;

def mark_angle(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, angle_radius);
	if n>1: draw_angle(A, common, B,
	angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	angle_radius+3*angle_delta); fi;
enddef;

def mark_angle_alt(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, angle_radius_alt);
	if n>1: draw_angle(A, common, B,
	angle_radius_alt+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	angle_radius_alt-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	angle_radius_alt+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	angle_radius_alt+3*angle_delta); fi;
enddef;

def mark_angle_smaller_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, smaller_angle_radius);
	if n>1: draw_angle(A, common, B,
	smaller_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	smaller_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	smaller_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	smaller_angle_radius+3*angle_delta); fi;
enddef;

def mark_angle_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_angle_radius+3*angle_delta); fi;
enddef;

def mark_angle_larger_radius_alt(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_angle_radius_alt);
	if n>1: draw_angle(A, common, B,
	larger_angle_radius_alt+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_angle_radius_alt-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_angle_radius_alt+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_angle_radius_alt+3*angle_delta); fi;
enddef;

def mark_angle_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_angle_radius+3*angle_delta); fi;
enddef;

def mark_angle_larger_larger_radius_alt(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_larger_angle_radius_alt);
	if n>1: draw_angle(A, common, B,
	larger_larger_angle_radius_alt+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_angle_radius_alt-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_angle_radius_alt+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_angle_radius_alt+3*angle_delta); fi;
enddef;

def mark_angle_larger_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+3*angle_delta); fi;
enddef;

def mark_angle_larger_larger_larger_radius_alt(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, larger_larger_larger_angle_radius_alt);
	if n>1: draw_angle(A, common, B,
	larger_larger_larger_angle_radius_alt+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_larger_angle_radius_alt-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_larger_angle_radius_alt+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_larger_angle_radius_alt+3*angle_delta); fi;
enddef;

def mark_angle_largest_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4 or 5 arcs
	draw_angle(A, common, B, largest_angle_radius);
	if n>1: draw_angle(A, common, B,
	largest_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	largest_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	largest_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	largest_angle_radius+3*angle_delta); fi;
enddef;

def draw_angle(expr endofa, common, endofb, r) =
	begingroup
	save tn;
	tn := turningnumber(common--endofa--endofb--cycle);
	draw (unitvector(endofa-common){(endofa-common)
	rotated(tn*90)} .. unitvector(endofb-common))
	scaled r shifted common;
	endgroup
enddef;

def mark_right_angle(expr endofa, common, endofb) =
	begingroup
	save tn; tn :=
	turningnumber(common--endofa--endofb--cycle);
	draw ((1,0)--(1,1)--(0,1)) zscaled(mark_size*
	unitvector((1+tn)*endofa+(1-tn)*endofb-2*common))
	shifted common;
	endgroup
enddef;

beginfig(1)
	r:=4cm; %radius of diffraction arc
	
	pair A, B, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4.5cm);
	alpha_arc:=(r/2,3.464102cm); alpha_arc_zero:=(3*r/2,3.464102cm);  
	beta_arc:=(2*r/5,3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 
	
	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	%draw alpha_arc withpen pencircle scaled 2.5bp; draw circle_center withpen pencircle scaled 2.5bp; draw beta_arc withpen pencircle scaled 2.5bp;
	%draw B--circle_center dashed evenly withpen pencircle scaled 0.5bp; %for reference
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow alpha_arc--circle_center withpen pencircle scaled 0.5bp; %incidence
	%drawarrow circle_center--beta_arc withpen pencircle scaled 0.5bp; %diffracted
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 0.5bp; %zero order
	mark_angle_larger_radius(alpha_arc,circle_center,B,1); %incidence
	%mark_angle_larger_radius(beta_arc,circle_center,B,2); %diffracted
	mark_angle_larger_radius(alpha_arc_zero,circle_center,B,2); %zero order
	drawarrow gratA--gratB_plus withpen pencircle scaled 0.25bp;
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	for i=-1cm step d until 8.8cm:
		draw (i,0)--(i,0.25*d)--(i+0.5*d,0.25*d)--(i+0.5*d,0) withcolor 0.6*white withpen pencircle scaled 0.01bp;
		fill (i,0)--(i,0.25*d)--(i+0.5*d,0.25*d)--(i+0.5*d,0)--cycle withcolor 0.6*white;
	endfor;
	label.top(btex $g(x)$ etex scaled 1, 0.95[gratA,gratB]);
	%label.lft(btex $r=L$ etex scaled 1, 0.5[beta_arc,circle_center]);
	label.lft(btex $- \alpha$ etex scaled 1, 0.6[B,circle_center]); 
	label.rt(btex $\beta_n$ etex scaled 1, 0.6[B,circle_center]); 
	%label.lft(btex $\beta$ etex scaled 1, 0.6[B,circle_center]);
	%label.bot(btex $I$ etex scaled 1, circle_center);
	label.urt(btex $n^{th}$ order etex scaled 1, alpha_arc_zero);
	%label.ulft(btex $n^{th}$ order etex scaled 0.75, beta_arc);
	label.rt(btex $x$ etex scaled 1, gratB_plus); label.top(btex $y$ etex scaled 1, B_plus); 
	label.ulft(btex incident ray etex scaled 1, alpha_arc);
	
	%for x-y axis
	%axis_ref_x:=-1cm; axis_ref_y:=1cm; axis_length:=0.5cm;
	%pair axiscenter, axisx, axisy;
	%axiscenter:=(axis_ref_x,axis_ref_y); axisx:=(axis_ref_x+axis_length,axis_ref_y); %axisy:=(axis_ref_x,axis_ref_y+axis_length);
	%drawarrow axiscenter--axisx; drawarrow axiscenter--axisy; %x-y plane
	%label.rt(btex $x$ etex scaled 0.75, axisx); label.top(btex $y$ etex scaled 0.75, axisy);

endfig;

beginfig(2)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	%%for radial grooves
	%for i=0 step d until r:
	%	draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for i=0 step -d until -r:
	%	draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); mark_angle(M,P,Q,1); %alpha
	mark_angle(O,P,M,2); %beta
	mark_angle_larger_radius(D,G,E,3); %eta/pitch
	mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(E,G,F,5); mark_angle_larger_larger_larger_radius(O,G,P,5); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %for diffracted arc
	draw G--O--P--cycle withpen pencircle scaled 1.5bp withcolor green; %beta
	draw G--Q--P--cycle dashed evenly withpen pencircle scaled 1.5bp withcolor green; %alpha
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
	label_scale := 1.1;
    label.rt(btex $r$ etex scaled label_scale, 0.4[O,P]); label.ulft(btex $L$ etex scaled label_scale, 0.5[O,G]); 
    label.lrt(btex $\eta$ etex scaled label_scale, 0.74[E,G]); 
    label.ulft(btex $\Psi$ etex scaled label_scale, 0.66[F,G]); 
    label.ulft(btex $\gamma$ etex scaled label_scale, 0.6[D,G]); 
    label.rt(btex $\gamma$ etex scaled label_scale, 0.52[R,G]);  
    label.lft(btex $\alpha$ etex scaled label_scale, 0.8[B,F]); label.rt(btex $\alpha$ etex scaled label_scale, 0.8[M,P]);
    label.lft(btex $\beta$ etex scaled label_scale, 0.8[M,P]);

    dotlabel.top(btex $C$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $D$ etex, B);
    dotlabel.top(btex $I$ etex, G);

    %dotlabel.urt(btex $H$ etex, M);
    %%dotlabel.urt(btex $G$ etex, Q);
    %dotlabel.lrt(btex $F$ etex, U);
    %dotlabel.llft(btex $E$ etex, P);
    %%dotlabel.top(btex $J$ etex, O);

    %label.top(btex $\Delta x$ etex scaled label_scale, 0.5[S,T]);

    %dotlabel.top(btex $C$ etex, E);
    %dotlabel.llft(btex $B$ etex, D);
    %dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $I$ etex, G);
    %label.lrt(btex $\Sigma$ etex scaled 1, I);
    label.urt(btex $0^{th}$ order etex scaled label_scale, Q);
	label.ulft(btex $n^{th}$ order etex scaled label_scale, O);
	label.top(btex $x = n \lambda L/d$ etex scaled label_scale, 0.5[S,T]);

	%draw axes
	%px:=6cm;
	%shiftx:=0.75cm;
	%interceptp:=incy-gslope*(incx-px);
	%drawarrow (incx-px,incy)--(incx-px+1cm,incy)
    %        withpen pencircle scaled 0.75bp;
    %drawarrow (incx-px,incy)--(incx-px,incy+1cm)
    %        withpen pencircle scaled 0.75bp;
    %drawarrow (incx-px,incy)--(incx-px+shiftx,gslope*(incx-px+shiftx)+interceptp)
    %        withpen pencircle scaled 0.75bp;
    %pair pointA,pointB,pointC;
    %pointA:=(incx-px+1cm,incy); pointB:=(incx-px,incy+1cm); pointC:=(incx-px+shiftx,gslope*(incx-px+shiftx)+interceptp);
    %label.urt(btex $x$ etex,pointA);
    %label.top(btex $y$ etex,pointB);
    %label.top(btex $z$ etex,pointC);
	
endfig;

beginfig(3)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%%for parallel grooves 
	%for i=gstart/gslope step d until gstart/gslope+2r:
	%	draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for radial grooves
	for i=0 step d until r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.9*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	for i=0 step -d until -r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.9*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	%draw yawx--yawxy--yawy;
	%draw pitchx--pitchxy--pitchy;

	%draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	%draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,1); %alpha
	mark_angle(O,P,M,2); %beta
	%mark_angle_larger_radius(D,G,E,3); %eta/pitch
	%mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	%draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    %draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    %draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %for diffracted arc
	draw G--O--P--cycle withpen pencircle scaled 1.5bp withcolor green; %beta
	draw G--Q--P--cycle dashed evenly withpen pencircle scaled 1.5bp withcolor green; %alpha
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw D withpen pencircle scaled 2.5bp; 
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r_a$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1, 0.5[O,G]); 
    %label.lrt(btex $\eta$ etex scaled 1, 0.74[E,G]); 
    %label.ulft(btex $\varphi$ etex scaled 1, 0.66[F,G]); 
    label.ulft(btex $\gamma$ etex scaled 1.5, 0.6[D,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.lft(btex $\alpha$ etex scaled 1.5, 0.8[B,F]); label.rt(btex $\alpha$ etex scaled 1, 0.8[M,P]);
    label.lft(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    %dotlabel.top(btex $C$ etex, E);
    %dotlabel.llft(btex $B$ etex, D);
    %dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $I$ etex, G);
    %label.lrt(btex $\Sigma$ etex scaled 1, I);
    label.urt(btex $0^{th}$ order etex scaled 1.5, Q);
	label.ulft(btex $n^{th}$ order etex scaled 1.5, O);
	label.top(btex $x = n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	
endfig;

beginfig(4)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor green; %ray path

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.8[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.5, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.5, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.5, O);
	label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	
endfig;

beginfig(5)
	r:=2cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=5cm; gend:=11cm;
	shiftx:=1.5cm; shifty:=0.5cm;
	fslope:=shifty/shiftx;
	facet_shade:=0.8;

	%facet 1
	fill (shiftx+gstart/gslope-2*r,gstart-shifty)--(gstart/gslope-r,gstart)--(gend/gslope-r,gend)--(shiftx+gend/gslope-2*r,gend-shifty)--cycle withcolor facet_shade*white;
	fill (gstart/gslope-r,gstart)--(gend/gslope-r,gend)--(shiftx+gend/gslope-r,gend-shifty)--(shiftx+gstart/gslope-r,gstart-shifty)--cycle withcolor facet_shade*white;

	%edge 1
	fill (gstart/gslope-r,gstart)--(shiftx+gstart/gslope-r,gstart-shifty)--(shiftx+gstart/gslope-2*r,gstart-shifty)--cycle withcolor green;

	%facet 2
	fill (shiftx+gstart/gslope-r,gstart-shifty)--(gstart/gslope,gstart)--(gend/gslope,gend)--(shiftx+gend/gslope-r,gend-shifty)--cycle withcolor facet_shade*white;
	fill (gstart/gslope,gstart)--(gend/gslope,gend)--(shiftx+gend/gslope,gend-shifty)--(shiftx+gstart/gslope,gstart-shifty)--cycle withcolor facet_shade*white;

	%facet 3
	fill (shiftx+gstart/gslope,gstart-shifty)--(gstart/gslope+r,gstart)--(gend/gslope+r,gend)--(shiftx+gend/gslope,gend-shifty)--cycle withcolor facet_shade*white;
	fill (gstart/gslope+r,gstart)--(gend/gslope+r,gend)--(shiftx+gend/gslope+r,gend-shifty)--(shiftx+gstart/gslope+r,gstart-shifty)--cycle withcolor facet_shade*white;

	%groove 1 lines
	draw (shiftx+gstart/gslope-2*r,gstart-shifty)--(gstart/gslope-r,gstart)--(gend/gslope-r,gend)--(shiftx+gend/gslope-2*r,gend-shifty)--cycle;
	draw (gstart/gslope-r,gstart)--(gend/gslope-r,gend)--(shiftx+gend/gslope-r,gend-shifty)--(shiftx+gstart/gslope-r,gstart-shifty)--cycle;

	%groove 2 lines
	draw (shiftx+gstart/gslope-r,gstart-shifty)--(gstart/gslope,gstart)--(gend/gslope,gend)--(shiftx+gend/gslope-r,gend-shifty);
	draw (gstart/gslope,gstart)--(gend/gslope,gend)--(shiftx+gend/gslope,gend-shifty)--(shiftx+gstart/gslope,gstart-shifty)--cycle;

	%groove 3 lines
	draw (shiftx+gstart/gslope,gstart-shifty)--(gstart/gslope+r,gstart)--(gend/gslope+r,gend)--(shiftx+gend/gslope,gend-shifty);
	draw (gstart/gslope+r,gstart)--(gend/gslope+r,gend)--(shiftx+gend/gslope+r,gend-shifty)--(shiftx+gstart/gslope+r,gstart-shifty)--cycle;

	%A:=(8.19cm,4cm); I:=(2.5*r+gstart/gslope,0.5*(gstart+gend));
	
	%draw A--I withpen pencircle scaled 1.5bp withcolor green;
	%draw A withpen pencircle scaled 2.5bp;
	%draw I withpen pencircle scaled 2.5bp;


endfig;

beginfig(6)
	d:=2cm;
	r:=4cm;
	incx:=-6cm; incy:=7cm;
	gslope:=incy/(incx-r); %slope of groove direction
	inv_gslope:=(r-incx)/incy;
	gstart:=5.5cm; gend:=9.5cm; %gend:=11cm;
	%shiftx:=0.5cm; 
	shiftx:=0.01cm; 
	shifty:=0.7cm;
	flsope:=shifty/shiftx;
	facet_shade:=0.8;
	edge_shade:=0.9;
	line_shade:=0.2;
	grating_shift:=7.85cm;
	persp:=4mm;
	diffract_y:=1.6*incy;

	%facet 1
	A:=(grating_shift+gstart/gslope,gstart+40*shiftx); B:=(grating_shift+gend/gslope,gend+40*shiftx); C:=(grating_shift+shiftx+gend/gslope,gend-shifty); D:=(grating_shift+shiftx+gstart/gslope,gstart-shifty); 
	fill A--B--C--D--cycle withcolor facet_shade*white; %shallow facet
	draw A--B--C--D--cycle--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white; %shallow facet
	E:=(grating_shift+shiftx+gstart/gslope-d,gstart-shifty-persp); F:=(grating_shift+shiftx+gend/gslope-d,gend-shifty-persp);
	fill E--A--B--F--cycle withcolor facet_shade*white; %steep facet
	draw E--A--B--F--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white; %steep facet
	fill E--A--D--cycle withcolor edge_shade*white;
	%mark_angle(A,E,D,4);
	draw E--A--D--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	%label.ulft(btex $\delta$ etex scaled 0.9, 0.5[E,D]);
	%draw A withpen pencircle scaled 4bp;

	%facet 2
	G:=(grating_shift+gstart/gslope-d,gstart-(shiftx)); H:=(grating_shift+gend/gslope-d,gend-(shiftx));
	fill G--H--F--E--cycle withcolor facet_shade*white;
	draw G--H--F--E--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	I:=(grating_shift+shiftx+gstart/gslope-2*d,gstart-shifty-2*persp); J:=(grating_shift+shiftx+gend/gslope-2*d,gend-shifty-2*persp);
	fill I--G--H--J--cycle withcolor facet_shade*white; %steep facet
	draw I--G--H--J--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill I--G--E--cycle withcolor edge_shade*white;
	%mark_angle(G,I,E,4);
	draw I--G--E--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	%label.ulft(btex $\delta$ etex scaled 1.1, 0.55[I,E]);
	%draw G withpen pencircle scaled 4bp;

	%facet 3new
	K:=(grating_shift+gstart/gslope-2*d,gstart-(shiftx+persp)); L:=(grating_shift+gend/gslope-2*d,gend-(shiftx+persp));
	fill K--L--J--I--cycle withcolor facet_shade*white;
	draw K--L--J--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	M:=(grating_shift+shiftx+gstart/gslope-3*d,gstart-shifty-3*persp); N:=(grating_shift+shiftx+gend/gslope-3*d,gend-shifty-3*persp);
	fill M--K--L--N--cycle withcolor facet_shade*white; %steep facet
	draw M--K--L--N--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	fill M--K--I--cycle withcolor edge_shade*white;
	draw M--K--I--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
	mark_angle(K,M,I,4);
	label.ulft(btex $\delta$ etex scaled 1.55, 0.65[M,I]);

	move:=0.1cm;
	%drawdblarrow (grating_shift+gend/gslope,gend+move)--(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope) dashed evenly withpen pencircle scaled 0.5bp;
	%label.top(btex $p$ etex scaled 1.1, 0.5[(grating_shift+gend/gslope,gend+move),(grating_shift+gend/gslope-d,move+gend-(shiftx-d)/gslope)]);
	drawdblarrow (grating_shift+gend/gslope,gend+move+40*shiftx)--(grating_shift+gend/gslope-d,gend+move-persp+40*shiftx) dashed evenly withpen pencircle scaled 0.5bp;
	label.top(btex $p$ etex scaled 1.1, 0.5[(grating_shift+gend/gslope,gend+move+40*shiftx),(grating_shift+gend/gslope-d,gend+move-persp+40*shiftx)]);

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
	%A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	A:=(0,-(persp/d)*r); B:=(r,r); C:=(2r,(persp/d)*r); %defining points for incidence arc
	arc_inc_x:=0.7*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r-arc_inc_x,2.8cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y-(persp/d)*r); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y+(persp/d)*r); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2.1*r/5,diffract_y+3.2cm); %point on arc for mth order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.5cm); %point on arc for 0th order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement

	%for blaze plane
	%U:=(0.37527cm,-1.69154cm);
	%W:=(2.30846cm,3.62473cm);
	%V:=(7.62473cm,1.69154cm);
	%X:=(3.25547cm,-0.34745cm);

	U:=(0.66cm,-2.5cm);

	W:=(2.30846cm,3.6cm);

	V:=(7.27cm,1.69154cm+(persp/d)*3.62473cm);


	
	X:=(3.6cm,-0.3cm);

	%draw X withpen pencircle scaled 4bp;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); 
	%mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,1); %alpha
	mark_angle(O,P,M,2); %beta
	%mark_angle_larger_larger_larger_radius(E,G,F,3); 
	mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	mark_angle(V,F,C,4);
	mark_angle_larger_larger_radius_alt(X,G,E,5); %zeta
	mark_angle_larger_larger_larger_radius(F,G,E,3); %gamma
	mark_right_angle(E,X,V);
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    draw U .. W .. V dashed evenly withpen pencircle scaled 0.5bp withcolor blue;
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw U--F dashed evenly withpen pencircle scaled 0.5bp withcolor blue; %reference line for blaze plane
    draw V--F dashed evenly withpen pencircle scaled 0.5bp withcolor blue; %reference line for blaze plane
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw X--G withpen pencircle scaled 0.5bp withcolor blue; %line on arc bottom to ray hit grating point

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
	sx:=0.02cm;
	draw (incx+sx,incy)--(r-arc_inc_x+sx,2.8cm) withpen pencircle scaled 3bp withcolor green;
    draw G--E withpen pencircle scaled 2bp withcolor blue; %incident ray path
    draw E--X withpen pencircle scaled 0.5bp withcolor blue; %line on arc

    %for diffracted arc
	draw G--O withpen pencircle scaled 2bp withcolor blue; %ray path for mth order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0th order
	draw Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius

	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	draw X withpen pencircle scaled 2.5bp;
	
	%labels
	label_scale:=1.55;
    %label.lft(btex $\gamma$ etex scaled label_scale, 0.3[E,G]); 
    label.top(btex $\gamma$ etex scaled label_scale, 0.36[P,G]);  
    label.lft(btex $\alpha$ etex scaled label_scale, 0.77[B,F]); 
    %label.rt(btex $\alpha$ etex scaled label_scale, 0.75[M,P]);
    label.ulft(btex $\beta_b$ etex scaled label_scale, 0.8[M,P]);
    label.urt(btex $0^{th}$ order etex scaled label_scale, Q);
	%label.ulft(btex $m^{th}$ order etex scaled label_scale, O);
	label.ulft(btex blaze etex scaled label_scale, O);
	label.urt(btex $\delta$ etex scaled label_scale, 0.8[C,F]);
	label.urt(btex $\zeta$ etex scaled label_scale, 0.5[G,X]);

	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;

	axis_OGx:=-4.5cm; axis_OGy:=2.0cm; 

    center_point:= (axis_OGx,axis_OGy);
    pointA:=(axis_OGx+shiftx*2.25,axis_OGy+0.275*inv_gslope*shiftx*2.25); pointB:=(axis_OGx,axis_OGy+0.8cm); 
    pointC:=(axis_OGx-shiftx*2.25,axis_OGy-gslope*shiftx*2.25);

	drawarrow center_point--pointA withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.urt(textext("$\vu{d}$") scaled 1.75,pointA);
    label.top(textext("$\vu{n}$") scaled 1.75,pointB);
    label.ulft(textext("$\vu{g}$")scaled 1.75,pointC);

endfig;


beginfig(7)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	fill I--H--J--K--cycle withcolor 0.95*white;
	d:=0.2cm; %groove spacing

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	mark_angle_larger_larger_larger_radius_alt(D,G,F,4); %yaw
	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); mark_angle(M,P,Q,1); %alpha
	%mark_angle(O,P,M,2); %beta
	mark_angle_larger_radius(D,G,E,3); %eta/pitch
	mark_angle_larger_larger_larger_radius(Q,G,U,3); %eta/pitch
	%mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(E,G,F,2); mark_angle_largest_radius(Q,G,P,2); %gamma
	mark_angle_larger_larger_larger_radius_alt(P,G,U,4); %yaw prime

	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %for diffracted arc
	%draw G--O--P--cycle withpen pencircle scaled 1.5bp withcolor green; %beta
	draw G--Q--P--cycle withpen pencircle scaled 1.5bp withcolor green; %alpha
	draw Gc--U--Qb--cycle withpen pencircle scaled 1.5bp withcolor blue;
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; 
	draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp; draw U withpen pencircle scaled 2.5bp;
	
	%draw axes
	px:=6cm;
	shiftx:=0.75cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.rt(btex $z$ etex,pointC);

	%labels
	angle_scale := 1.1;
    label.lrt(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    label.lft(btex $\eta ''$ etex scaled angle_scale, 0.59[U,G]); 
    label.ulft(btex $\gamma$ etex scaled angle_scale, 0.6[D,G]);
    label.urt(btex $\gamma ''$ etex scaled angle_scale, 0.25[P,G]);  
    label.lft(btex $-\alpha$ etex scaled angle_scale, 0.7[B,F]); 
    label.rt(btex $\alpha ''$ etex scaled angle_scale, 0.8[M,P]);

    label.urt(btex $\varphi$ etex,(1.13*r,2.65cm));
    label.urt(btex $\varphi''$ etex,(2.3*r,11.0cm));

    dotlabel.top(btex $C$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    dotlabel.top(btex $D$ etex, B);
    dotlabel.top(btex $I$ etex, G);

    dotlabel.urt(btex $H$ etex, M);
    dotlabel.urt(btex $G$ etex, Q);
    dotlabel.lrt(btex $F$ etex, U);
    dotlabel.llft(btex $E$ etex, P);

    label.top(btex $Y(x,z)$ etex scaled angle_scale, (gstart/gslope+1.75*r,1.1*gstart));
	
endfig;

beginfig(8)
  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.5*axes_size)--(-1.25*axes_size,-0.5*axes_size)--cycle withcolor 0.95*white;
  %label.lft(btex $\Sigma$ etex,(-1.25*axes_size,0));
  
  mark_angle((-3cm,3cm),(0,0),(-3cm,0),1); mark_angle((3cm,3cm),(0,0),(3cm,0),1);
  mark_angle((3cm,-1.5cm),(0,0),(3cm,0),2); 

  drawarrow (-axes_size,0)--(axes_size,0);
  label.bot(btex $x$ etex,(axes_size,0));
  drawarrow (0,-0.5*axes_size)--(0,axes_size);
  label.top(btex $y$ etex,(0,axes_size));

  drawarrow (2.5cm,0)--(2.5cm,1cm)
  			withpen pencircle scaled 0.75bp;

  drawarrow (-3cm,3cm)--(0,0)
            withpen pencircle scaled 1bp;
  drawarrow (0,0)--(3cm,3cm)
            withpen pencircle scaled 1bp;
  drawarrow (0,0)--(3cm,-1.5cm)
            withpen pencircle scaled 1bp;
  label.top(btex vacuum etex,(-2.5cm,0.5cm));
  label.bot(btex mirror (dispersive medium) etex,(-2.5cm,-0.5cm));
  label.top(btex $\eta$ etex,(-0.75cm,0)); 
  label.top(btex $\eta''$ etex,(0.8cm,0)); 
  label.bot(btex $\tilde{\eta}'$ etex,(1.0cm,0.05cm));

  pair labelpointa,labelpointb;
  labelpointa:=(2.5cm,1cm); labelpointb:=(2.5cm,1cm);
  label.urt(textext("$\hat{\mathbold{n}}$"),labelpointa);
  %label.urt(textext("$\mathbold{\hat{n}}$"), nB);

  draw (0,0) withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted (0,0);
	label.llft(btex $z$ etex, (0,0));

endfig;

beginfig(9)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	fill I--H--J--K--cycle withcolor 0.95*white;
	d:=0.2cm; %groove spacing

	%for groove direction
	draw G--F withpen pencircle scaled 1bp withcolor green;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 1bp withcolor green;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw R--O withpen pencircle scaled 1bp withcolor blue;
	draw R--G withpen pencircle scaled 1bp withcolor blue;
	draw D--E withpen pencircle scaled 1bp withcolor blue;
    draw D--G withpen pencircle scaled 1bp withcolor blue;
	draw E--F withpen pencircle scaled 1bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 1bp withcolor green; %ray path

    %for diffracted arc
	draw G--O withpen pencircle scaled 1bp withcolor green; %ray path for 0 order
	draw O--P withpen pencircle scaled 1bp withcolor green; %alpha/arc radius
	%draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp; draw R withpen pencircle scaled 2.5bp; 
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; 
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; %draw Q withpen pencircle scaled 2.5bp;
	
	%labels
	angle_scale := 1.1;
    label.lft(btex $\gamma$ etex scaled angle_scale, 0.33[E,G]); 
    label.rt(btex $\gamma''$ etex scaled angle_scale, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled angle_scale, 0.8[B,F]);
    label.lft(btex $\alpha''$ etex scaled angle_scale, 0.8[M,P]);
	%label.ulft(btex $0^{th}$ order etex scaled 1.5, O);
	dotlabel.lrt(btex $D$ etex, P);
	dotlabel.llft(btex $A$ etex, F);
	dotlabel.top(btex $F$ etex, O); dotlabel.urt(btex $C$ etex, E); 
	dotlabel.bot(btex $B$ etex, D); dotlabel.urt(btex $E$ etex, R);

	%draw axes
	px:=6cm;
	shiftx:=0.75cm;
	interceptp:=incy-gslope*(incx-px);
	drawarrow (incx-px,incy)--(incx-px+1cm,incy)
            withpen pencircle scaled 0.75bp;
    drawarrow (incx-px,incy)--(incx-px,incy+1cm)
            withpen pencircle scaled 0.75bp;
    drawarrow (incx-px,incy)--(incx-px+shiftx,gslope*(incx-px+shiftx)+interceptp)
            withpen pencircle scaled 0.75bp;
    pair pointA,pointB,pointC;
    pointA:=(incx-px+1cm,incy); pointB:=(incx-px,incy+1cm); pointC:=(incx-px+shiftx,gslope*(incx-px+shiftx)+interceptp);
    label.urt(btex $x$ etex,pointA);
    label.top(btex $y$ etex,pointB);
    label.top(btex $z$ etex,pointC);
	
endfig;

beginfig(10)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%draw (ux*xmin,0) -- (ux*xmax,0);
	%draw (0,uy*ymin) -- (0,uy*ymax);
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $\Lambda$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

	r:=4cm; %radius of diffraction arc
	
	pair A, B, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4.5cm);
	alpha_arc:=(r/2,3.464102cm); alpha_arc_zero:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	%beta_arc:=(2*r/5,3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 
	
	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow alpha_arc--circle_center withpen pencircle scaled 1bp withcolor green; %incidence
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 1bp withcolor green; %zero order
	drawarrow circle_center--beta_arc withpen pencircle scaled 1bp withcolor blue;
	mark_angle_larger_radius(alpha_arc,circle_center,B,1); %incidence
	mark_angle(alpha_arc_zero,circle_center,B,1); %zero order
	mark_angle_larger_larger_radius(alpha_arc_zero,circle_center,beta_arc,2); %diffracted order
	drawarrow gratA--gratB_plus withpen pencircle scaled 0.25bp;

	d:=0.2cm; %groove spacing
	label.lft(btex $\alpha$ etex scaled 1, 0.6[B,circle_center]); 
	%label.rt(btex $\alpha$ etex scaled 1, 0.8[B,circle_center]); 
	label.top(btex $\Delta \beta$ etex scaled 1, (5.6cm,2cm)); 
	label.urt(btex $0^{th}$ order etex scaled 1, alpha_arc_zero);
	label.urt(btex $1^{st}$ order etex scaled 1, beta_arc);
	label.rt(btex $x$ etex scaled 1, gratB_plus); label.top(btex $y$ etex scaled 1, B_plus); 
	label.ulft(btex incident etex scaled 1, alpha_arc);
	

endfig;

beginfig(11)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+5*r/4,diffract_y+3.873cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+5*r/4,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%fill I--H--J--K--cycle withcolor 0.95*white;
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%draw some angles
	mark_angle_larger_larger_larger_radius(B,G,F,1);
	mark_angle_larger_larger_radius(M,P,Q,2);
	mark_angle_largest_radius(P,G,U,3); %yaw prime

	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    %draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    draw B--G--F--cycle dashed evenly withpen pencircle scaled 1bp withcolor green; 
    drawarrow B--G withpen pencircle scaled 1bp withcolor green; 

    %for diffracted arc
	draw G--M--P--cycle dashed evenly withpen pencircle scaled 1bp withcolor green; %alpha
	drawarrow G--M withpen pencircle scaled 1bp withcolor green; %alpha
	draw G--U--Q--cycle dashed evenly withpen pencircle scaled 1bp withcolor blue;
	drawarrow G--Q--cycle withpen pencircle scaled 1bp withcolor blue;

	draw P--Q dashed evenly withpen pencircle scaled 1bp withcolor 0.5*white;
    
	%mark a few important points
	draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp; draw U withpen pencircle scaled 2.5bp;
	
	%draw axes
	px:=6cm;
	shiftx:=0.75cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $z$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.rt(btex $x$ etex,pointC);

	%labels
	angle_scale := 1.1;  
    label.lrt(btex $\gamma = \zeta$ etex scaled angle_scale, 0.15[B,G]);
    label.urt(btex $\Delta \beta$ etex scaled angle_scale, 0.7[P,M]);

    label.top(btex $\varphi''$ etex,(2.4*r,12.0cm));

    %dotlabel.lrt(btex $A$ etex, F);
    dotlabel.ulft(btex incident etex, B);
    %dotlabel.top(btex $I$ etex, G);

    dotlabel.ulft(btex $0^{th}$ order etex, M);
    dotlabel.urt(btex $1^{st}$ order etex, Q);
    %dotlabel.lrt(btex $F$ etex, U);
    %dotlabel.llft(btex $E$ etex, P);

    draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $\Lambda$ etex scaled 1, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);
	
endfig;

beginfig(12)
  drawdblarrow (0,2.1cm)--(1.275cm,2.1cm);
  label.bot(textext("$\lambda + \Delta \lambda$"), 0.6[(0,2.1cm),(1.275cm,2.1cm)]);
  drawdblarrow (0,1.5cm)--(1.125cm,1.5cm);
  label.bot(textext("$\lambda$"), 0.5[(0,1.5cm),(1.125cm,1.5cm)]);
  drawdblarrow (0,-1.2cm)--(7.2cm,-1.2cm);
  label.bot(textext("$\ell_{coh}$"), 0.5[(0,-1.2cm),(7.2cm,-1.2cm)]);


  ux:=2mm;
  uy:=5mm;
  numeric xmin, xmax, ymin, ymax, M;
  xmin := -5; xmax := 50;
  ymin := -4;   ymax := 4;
  M := 1000;
  draw (ux*xmin,0) -- (ux*xmax,0);
  draw (0,uy*ymin) -- (0,uy*ymax);
  pair a[];
  for i=0 upto M:
    a[i] := (
      xmin + (i/M)*(xmax-xmin),
      2*sind(180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    ) xscaled ux yscaled uy;
  endfor;
  draw a[0] for i=1 upto M: --a[i] endfor dashed evenly;

  pair b[];
  for i=0 upto M:
    b[i] := (
      xmin + (i/M)*(xmax-xmin),
      2*sind(1.1*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    ) xscaled ux yscaled uy;
  endfor;
  draw b[0] for i=1 upto M: --b[i] endfor;

endfig;

beginfig(13)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=0cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, Ba, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for incidence arc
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
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; %draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope+r step d until gstart/gslope+1.05r:
		draw (i-0.025r,gstart)--(i-0.025r+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	%draw G--P withpen pencircle scaled 0.5bp withcolor green;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	%mark_angle(M,P,Q,2); %beta
	%mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); %mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    %draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	%draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw E--G withpen pencircle scaled 2bp withcolor green; %ray path
    drawarrow E--G withpen pencircle scaled 0.5bp; %ray path

    %for diffracted arc
	%draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	%draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	%draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	%draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    %label.rt(btex $r$ etex scaled 1, 0.4[O,P]); %label.ulft(btex $L$ etex scaled 1, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); %label.rt(btex $\gamma$ etex scaled 1, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.6[B,F]); %label.rt(btex $\beta$ etex scaled 1, 0.8[M,P]);
    %label.lft(btex $\alpha$ etex scaled 1, 0.8[M,P]);
    %label.urt(btex $n^{th}$ order etex scaled 1, Q);
	%label.ulft(btex $0^{th}$ order etex scaled 1, O);
	%label.top(btex $x = n \lambda L/d$ etex scaled 1, 0.5[S,T]);

	shiftx:=1.0cm;
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+2cm,0); pointB:=(r,2.5cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.llft(btex $x$ etex scaled 1.25,pointA);
    label.ulft(btex $y$ etex scaled 1.25,pointB);
    label.lft(btex $z$ etex scaled 1.25,pointC);
	
	label.rt(textext("$\mathbold{k}$") scaled 1.25,0.75[E,G]);

	pair pA, pB;
	pA:=(7.75cm,1.01*gend); pB:=(8.0cm,1.01*gend);
	draw pA--pB withpen pencircle scaled 0.75bp;
	label.top(btex $d$ etex scaled 1.25, 0.5[pA,pB]);

endfig;

beginfig(14)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%draw (ux*xmin,0) -- (ux*xmax,0);
	%draw (0,uy*ymin) -- (0,uy*ymax);
	%pair a[];
	%for i=0 upto M:
  	%	a[i] := (
  	%  		xmin + (i/M)*(xmax-xmin),
  	% 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    %	) xscaled ux yscaled uy;
	%endfor;
  	%draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $\Lambda$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-3cm);
	alpha_arc:=(r/2,3.464102cm); alpha_arc_zero:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	%beta_arc:=(2*r/5,3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 
	
	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_plus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	draw alpha_arc_zero--circle_center withpen pencircle scaled 2bp withcolor green; 
	drawarrow alpha_arc_zero--circle_center withpen pencircle scaled 0.5bp; 
	%mark_angle_larger_radius(alpha_arc,circle_center,B,1); %incidence
	mark_angle_larger_radius(alpha_arc_zero,circle_center,B,1); %zero order
	%mark_angle_larger_larger_radius(alpha_arc_zero,circle_center,beta_arc,2); %diffracted order
	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;

	d:=0.2cm; %groove spacing
	%label.lft(btex $- \alpha$ etex scaled 1, 0.6[B,circle_center]); 
	label.rt(btex $\alpha$ etex scaled 1.5, 0.6[B,circle_center]); 
	%label.top(btex $\Delta \beta$ etex scaled 1, (5.6cm,2cm)); 
	%label.urt(btex $0^{th}$ order etex scaled 1, alpha_arc_zero);
	%label.rt(btex $1^{st}$ order etex scaled 1, beta_arc);
	label.rt(btex $x$ etex scaled 1.25, (2*r,0)); label.top(btex $y$ etex scaled 1.25, B_plus); 
	%label.ulft(btex incident etex scaled 1, alpha_arc);
	
    label.top(textext("$\vb{k}$") scaled 1.25,0.55[A,C]);

endfig;

beginfig(15)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, Ba, C, D, E, F, G, H, I, J, K, L, M, Ma, N, O, Oa, P, Q, Qa, R, S, T;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); Ma:=(diffract_y/gslope+r,diffract_y-r); N:=(diffract_y/gslope+2r,diffract_y); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order   
	Oa:=(diffract_y/gslope+2*r/5,diffract_y-3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.464102cm); %point on arc for nth order
	Qa:=(diffract_y/gslope+1.5*r,diffract_y-3.464102cm); %point on arc for nth order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	draw G--Qa withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw G--Oa dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order

	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle_larger_radius(Ma,P,Qa,2); %beta
	mark_angle_larger_radius(Oa,P,Ma,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(Qa,G,P,3); mark_angle_larger_larger_radius(Oa,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the incidence arc
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    %draw M--P withcolor 0.6*white; %reference line for angles for diffraction
    draw Ma--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. Ma .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor green; %ray path

    %for diffracted arc
    %draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw Oa--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	%draw Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	draw Qa--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
	draw O--Oa dashed evenly withpen pencircle scaled 0.5bp withcolor 0.6*white; 
    draw Q--Qa dashed evenly withpen pencircle scaled 0.5bp withcolor 0.6*white;

	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	draw Oa withpen pencircle scaled 2.5bp; draw Qa withpen pencircle scaled 2.5bp;
	
	%labels
    label.urt(btex $r = L \sin (\gamma)$ etex scaled 1.25, 0.3[O,P]); label.lrt(btex $L$ etex scaled 1.5, 0.25[Qa,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); %label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.5, 0.55[Ma,P]);
    %label.lft(btex $\alpha$ etex scaled 1.5, 0.6[M,P]);
    label.lrt(btex $n^{th}$ order etex scaled 1.25, Qa);
	label.lft(btex $0^{th}$ order etex scaled 1.25, Oa);
	label.top(btex $x_n = n \lambda L/d$ etex scaled 1.25, 0.5[S,T]);
	
endfig;

beginfig(16)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	mark_angle_larger_radius(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor green; %ray path

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.urt(btex $r$ etex scaled 1.25, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.5, 0.55[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.5, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.25, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.25, O);
	label.top(btex $x_n = n \lambda L/d$ etex scaled 1.25, 0.5[S,T]);
	
endfig;

beginfig(17)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor green; %ray path

    draw E--D withpen pencircle scaled 0.5bp withcolor blue;
	draw G--D withpen pencircle scaled 0.5bp withcolor blue;

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	draw D withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.8[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.5, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.5, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.5, O);
	label.top(btex $x = n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	
endfig;

beginfig(18)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	%draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	mark_angle_larger_larger_larger_radius_alt(D,G,F,4); %yaw
	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); %mark_angle(M,P,Q,1); %alpha
	%mark_angle(O,P,M,2); %beta
	mark_angle_larger_radius(D,G,E,3); %eta/pitch
	%mark_angle_larger_larger_larger_radius(Q,G,U,3); %eta/pitch
	%mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(E,G,F,2); %mark_angle_largest_radius(Q,G,P,2); %gamma
	%mark_angle_larger_larger_larger_radius_alt(P,G,U,4); %yaw prime

	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    %draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	%draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %for diffracted arc
	%draw G--O--P--cycle withpen pencircle scaled 1.5bp withcolor green; %beta
	%draw G--Q--P--cycle withpen pencircle scaled 1.5bp withcolor green; %alpha
	%draw Gc--U--Qb--cycle withpen pencircle scaled 1.5bp withcolor blue;
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; 
	%draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp; draw U withpen pencircle scaled 2.5bp;
	
	%draw axes
	px:=6cm;
	shiftx:=0.75cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.rt(btex $z$ etex,pointC);

	%labels
	angle_scale := 1.25;
    label.lrt(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    %label.lft(btex $\eta ''$ etex scaled angle_scale, 0.59[U,G]); 
    label.ulft(btex $\gamma$ etex scaled angle_scale, 0.6[D,G]);
    %label.urt(btex $\gamma ''$ etex scaled angle_scale, 0.25[P,G]);  
    label.lft(btex $-\alpha$ etex scaled angle_scale, 0.7[B,F]); 
    %label.rt(btex $\alpha ''$ etex scaled angle_scale, 0.8[M,P]);

    label.urt(btex $- \varphi$ etex scaled angle_scale,(1.05*r,2.6cm));
    %label.urt(btex $\varphi''$ etex,(2.3*r,11.0cm));

    dotlabel.top(btex $C$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $D$ etex, B);
    dotlabel.top(btex $I$ etex, G);

    %dotlabel.urt(btex $H$ etex, M);
    %dotlabel.urt(btex $G$ etex, Q);
    %dotlabel.lrt(btex $F$ etex, U);
    %dotlabel.llft(btex $E$ etex, P);

    %label.top(btex $Y(x,z)$ etex scaled angle_scale, (gstart/gslope+1.75*r,1.1*gstart));
	
endfig;

beginfig(19)
	r:=4cm; %radius of diffraction arc
	incx:=-2cm; incy:=6.5cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=7cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(3*r/2,0); Dr:=(3*r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(3*r/2,3.464102cm); Er:=(3*r/2+0.03cm,3.5cm); Eb:=(3*0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx+0.03cm,incy-0.04cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+3*r/2,0); alphaxy:=(rau+3*r/2,rau); alphay:=(3*r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	%draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	%draw yawx--yawxy--yawy;
	%draw pitchx--pitchxy--pitchy;

	mark_angle_larger_larger_larger_radius_alt(D,G,F,4); %yaw
	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); %mark_angle(M,P,Q,1); %alpha
	%mark_angle(O,P,M,2); %beta
	mark_angle_larger_radius(D,G,E,3); %eta/pitch
	%mark_angle_larger_larger_larger_radius(Q,G,U,3); %eta/pitch
	%mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(E,G,F,2); %mark_angle_largest_radius(Q,G,P,2); %gamma
	%mark_angle_larger_larger_larger_radius_alt(P,G,U,4); %yaw prime

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; 
	%draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp; draw U withpen pencircle scaled 2.5bp;

	%draw axes
	px:=6cm;
	shiftx:=-0.75cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);
    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.llft(btex $z$ etex,pointC);

	%labels
	angle_scale := 1.25;
    label.lrt(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    %label.lft(btex $\eta ''$ etex scaled angle_scale, 0.59[U,G]); 
    label.ulft(btex $\gamma$ etex scaled angle_scale, 0.6[D,G]);
    %label.urt(btex $\gamma ''$ etex scaled angle_scale, 0.25[P,G]);  
    label.lft(btex $-\alpha$ etex scaled angle_scale, 0.7[B,F]); 
    %label.rt(btex $\alpha ''$ etex scaled angle_scale, 0.8[M,P]);

    label.urt(btex $- \varphi$ etex scaled angle_scale,(1.05*r,2.6cm));
    %label.urt(btex $\varphi''$ etex,(2.3*r,11.0cm));

    dotlabel.top(btex $C$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $D$ etex, B);
    dotlabel.top(btex $I$ etex, G);

    %dotlabel.urt(btex $H$ etex, M);
    %dotlabel.urt(btex $G$ etex, Q);
    %dotlabel.lrt(btex $F$ etex, U);
    %dotlabel.llft(btex $E$ etex, P);

    %label.top(btex $Y(x,z)$ etex scaled angle_scale, (gstart/gslope+1.75*r,1.1*gstart));
	
endfig;

beginfig(20)
	r:=4cm; %radius of diffraction arc
	incx:=2cm; incy:=6.5cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=3.5cm; gend:=7cm; %where the front end of the grating starts/ends in x

	bslope:=incy/(incx-(3*r/2));
    inter:=-bslope*(3*r/2);
    bshiftx:=(3*r/2)-0.15cm;
    bshifty:=(bshiftx*bslope)+inter;

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(3*r/2,0); Dr:=(3*r/2+0.045cm,0); %x-position of ray on arc (but on the bottom)
	E:=(3*r/2,3.464102cm); Er:=(3*r/2+0.045cm,3.43cm); Eb:=(3*0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r+0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx+0.03cm,incy-0.04cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+3*r/2,0); alphaxy:=(rau+3*r/2,rau); alphay:=(3*r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(bshiftx,bshifty); pitchxy:=(bshiftx,bshifty+0.3cm); pitchy:=(3*r/2,0.3cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	%draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	%draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	%draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	larger_angle_radius := 2*angle_radius;
	larger_larger_angle_radius := 3.1*angle_radius;
	larger_larger_larger_angle_radius := 4*angle_radius;

	mark_angle_larger_larger_larger_radius(D,G,F,4); %yaw
	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	mark_angle_larger_radius(D,G,E,3); %eta/pitch
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); 
	mark_angle_larger_larger_radius(E,G,F,2); 

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;

	%draw axes
	px:=6cm;
	shiftx:=-0.4cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);
    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x'$ etex,pointA);
    label.urt(btex $y'$ etex,pointB);
    label.llft(btex $z'$ etex,pointC);

	%labels
	angle_scale := 1.25;
    label.llft(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    label.llft(btex $\varphi$ etex scaled angle_scale, 0.68[D,G]); 
    label.rt(btex $\alpha$ etex scaled angle_scale, 0.76[B,F]); 
    label.urt(btex $\gamma$ etex scaled angle_scale,0.73[D,G]);

    dotlabel.top(btex $C$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    dotlabel.top(btex $I$ etex, G);

endfig;

beginfig(21)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(2.3cm,0.4cm); pitchxy:=(2.3cm,0.77cm); pitchy:=(2cm,0.35cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	fill I--H--J--K--cycle withcolor 0.95*white;
	d:=0.2cm; %groove spacing

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	%draw yawx--yawxy--yawy;
	%draw pitchx--pitchxy--pitchy;

	%mark_angle_larger_larger_larger_radius_alt(D,G,F,4); %yaw
	%draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	%draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	%mark_angle(E,F,B,1); mark_angle(D,E,F,1); mark_angle(M,P,Q,1); %alpha
	%mark_angle(O,P,M,2); %beta
	%mark_angle_larger_radius(D,G,E,3); %eta/pitch
	mark_angle_larger_larger_larger_radius(Q,G,U,3); %eta/pitch
	%mark_angle_larger_larger_radius(D,G,F,4); %yaw
	mark_angle_larger_larger_larger_radius(B,G,F,2); mark_angle_largest_radius(Q,G,P,2); %gamma
	mark_angle_larger_larger_larger_radius_alt(P,G,U,4); %yaw prime

	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    draw M--P dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	%draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    %draw alphax--alphaxy--alphay; %draw right triangle for alpha
    %draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw B--G withpen pencircle scaled 1.5bp withcolor green; draw F--G dashed evenly withpen pencircle scaled 1.5bp withcolor green; %draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    %draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %for diffracted arc
	%draw G--O--P--cycle withpen pencircle scaled 1.5bp withcolor green; %beta
	draw G--Q--P--cycle withpen pencircle scaled 1.5bp withcolor green; %alpha
	draw Gc--U--Qb--cycle withpen pencircle scaled 1.5bp withcolor blue;
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; 
	draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; 
	draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp; draw U withpen pencircle scaled 2.5bp;
	
	%draw axes
	px:=6cm;
	shiftx:=0.75cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.rt(btex $z$ etex,pointC);

	%labels
	angle_scale := 1.1;
    %label.lrt(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    label.lft(btex $\eta ''$ etex scaled angle_scale, 0.59[U,G]); 
    label.ulft(btex $\zeta$ etex scaled angle_scale, 0.6[D,G]);
    label.urt(btex $\gamma ''$ etex scaled angle_scale, 0.25[P,G]);  
    %label.lft(btex $-\alpha$ etex scaled angle_scale, 0.7[B,F]); 
    label.rt(btex $\alpha ''$ etex scaled angle_scale, 0.8[M,P]);

    %label.urt(btex $\varphi$ etex,(1.13*r,2.65cm));
    label.urt(btex $\varphi''$ etex,(2.3*r,11.0cm));

    %dotlabel.top(btex $C$ etex, E);
    %dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $A$ etex, F);
    dotlabel.top(btex $D$ etex, B);
    dotlabel.top(btex $I$ etex, G);

    dotlabel.urt(btex $H$ etex, M);
    dotlabel.urt(btex $G$ etex, Q);
    dotlabel.lrt(btex $F$ etex, U);
    dotlabel.llft(btex $E$ etex, P);

    label.top(btex $Y(x,z)$ etex scaled angle_scale, (gstart/gslope+1.75*r,1.1*gstart));
	
endfig;

beginfig(22)
  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.5*axes_size)--(-1.25*axes_size,-0.5*axes_size)--cycle withcolor 0.95*white;
  %label.lft(btex $\Sigma$ etex,(-1.25*axes_size,0));
  
  mark_angle((-3cm,3cm),(0,0),(-3cm,0),1); mark_angle((3cm,3cm),(0,0),(3cm,0),1);
  mark_angle((3cm,-1.5cm),(0,0),(3cm,0),2); 

  drawarrow (-axes_size,0)--(axes_size,0);
  label.bot(btex $x$ etex,(axes_size,0));
  drawarrow (0,-0.5*axes_size)--(0,axes_size);
  label.top(btex $y$ etex,(0,axes_size));

  drawarrow (2.5cm,0)--(2.5cm,1cm)
  			withpen pencircle scaled 0.75bp;

  drawarrow (-3cm,3cm)--(0,0)
            withpen pencircle scaled 1bp;
  drawarrow (0,0)--(3cm,3cm)
            withpen pencircle scaled 1bp;
  drawarrow (0,0)--(3cm,-1.5cm)
            withpen pencircle scaled 1bp;
  label.top(btex vacuum etex,(-2.5cm,0.5cm));
  %label.top(btex $\tilde{\nu} (\omega) = 1$ etex,(-2.5cm,0.0cm));
  label.top(btex $n (\omega) = 1$ etex,(-2.5cm,0.0cm));
  label.bot(btex mirror (dispersive medium) etex,(-2.5cm,-0.5cm));
  %label.top(btex $\tilde{\nu} (\omega) = 1 - \delta_{\nu} (\omega) + i \xi(\omega)$ etex,(-2.5cm,-1.5cm));
  label.top(btex $n (\omega) = 1 - \delta (\omega) + i \beta (\omega)$ etex,(-2.5cm,-1.5cm));
  label.top(btex $\zeta$ etex,(-0.75cm,0)); 
  label.top(btex $\zeta''$ etex,(0.8cm,0)); 
  label.bot(btex $\tilde{\zeta}'$ etex,(1.1cm,0.05cm));

  pair labelpointa,labelpointb;
  labelpointa:=(2.5cm,1cm); labelpointb:=(2.5cm,1cm);
  label.urt(textext("$\hat{\mathbold{n}}$"),labelpointa);
  %label.urt(textext("$\mathbold{\hat{n}}$"), nB);
  label.urt(textext("$\mathbold{k}$"),(-3cm,3cm));
  label.ulft(textext("$\mathbold{k}''$"),(3cm,3cm));
  label.llft(textext("$\tilde{\mathbold{k'}}$"),(3cm,-1.5cm));

  draw (0,0) withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted (0,0);
	label.llft(btex $z$ etex, (0,0));

endfig;

beginfig(23)

  drawarrow (1.5cm,0.25cm)--(2.0cm,1.0cm) withpen pencircle scaled 0.75bp;
  draw (-5.0cm,1.0cm)--(5.0cm,1.0cm) dashed withdots withpen pencircle scaled 0.25bp;
  draw (-5.0cm,0.0cm)--(5.0cm,0.0cm) dashed withdots withpen pencircle scaled 0.25bp;

  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.5*axes_size)--(-1.25*axes_size,-0.5*axes_size)--cycle withcolor 0.95*white;
  fill (-5cm,0.0cm)--(-5cm,1.0cm)--(-3.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (-3.5cm,0.0cm)--(-3cm,1.0cm)--(-1.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (-1.5cm,0.0cm)--(-1cm,1.0cm)--(0.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (0.5cm,0.0cm)--(1cm,1.0cm)--(2.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (2.5cm,0.0cm)--(3cm,1.0cm)--(4.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (4.5cm,0.0cm)--(5.0cm,1.0cm)--(5.0cm,0.0cm)--cycle withcolor 0.95*white;

  drawdblarrow (0.5cm,-0.25cm)--(2.5cm,-0.25cm) withpen pencircle scaled 0.25bp withcolor 0.5*white; 
  label.bot(btex $d$ etex scaled 0.75,0.5[(0.5cm,-0.25cm),(2.5cm,-0.25cm)]);

  draw (-5cm,1.0cm)--(-3.5cm,0.0cm)--(-3cm,1.0cm)--(-1.5cm,0.0cm)--(-1cm,1.0cm)--(0.5cm,0.0cm)--(1cm,1.0cm)--(2.5cm,0.0cm)--(3cm,1.0cm)--(4.5cm,0.0cm)--(5.0cm,1.0cm) dashed evenly withpen pencircle scaled 0.25bp;

  drawarrow (-axes_size,0)--(axes_size,0);
  label.bot(btex $x$ etex,(axes_size,0));
  drawarrow (0,-0.5*axes_size)--(0,axes_size);
  label.top(btex $y$ etex,(0,axes_size));

  label.top(btex vacuum etex,(1.0cm,2.25cm));
  label.top(btex $\tilde{\nu} (\omega) = 1$ etex,(1.0cm,1.75cm));
  label.bot(btex grating (dispersive medium) etex,(2.5cm,-0.85cm));
  label.top(btex $\tilde{\nu} (\omega) = 1 - \delta_{\nu} (\omega) + i \xi(\omega)$ etex,(2.5cm,-1.85cm));

  pair labelpointa,labelpointb;
  labelpointa:=(1.8cm,0.95cm); labelpointb:=(2.5cm,1cm);
  label.urt(textext("$\hat{\mathbold{n}}_{\mathcal{P}} (x)$"),labelpointa);

  draw (0,0) withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted (0,0);
	label.llft(btex $z$ etex, (0,0));
 
  draw (0.0707cm,0.0707cm)--(-0.0707cm,-0.0707cm) withpen pencircle scaled 0.5bp;
  draw (-0.0707cm,0.0707cm)--(0.0707cm,-0.0707cm) withpen pencircle scaled 0.5bp;

  label.top(btex $y = $ max$[g(x)] \equiv h$ etex scaled 0.75, (-3.85cm,1.0cm));
  label.top(btex $g(x)$ etex, (-4.65cm,0.05cm));
  label.bot(btex $y = $ min$[g(x)] \equiv 0$ etex scaled 0.75, (-3.85cm,0.0cm));

endfig;

beginfig(24)
	r:=4cm; %radius of diffraction arc
	incx:=2cm; incy:=6.5cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=3.5cm; gend:=7cm; %where the front end of the grating starts/ends in x

	bslope:=incy/(incx-(3*r/2));
    inter:=-bslope*(3*r/2);
    bshiftx:=(3*r/2)-0.15cm;
    bshifty:=(bshiftx*bslope)+inter;

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, Gc, H, I, J, K, 
	alphax, alphaxy, alphay, 
	yawx, yawxy, yawy, pitchx, pitchxy, pitchy,
	L, M, N, O, P, Q, R, S, T, U, Qb;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	D:=(3*r/2,0); Dr:=(3*r/2+0.045cm,0); %x-position of ray on arc (but on the bottom)
	E:=(3*r/2,3.464102cm); Er:=(3*r/2+0.045cm,3.43cm); Eb:=(3*0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r+0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx+0.03cm,incy-0.04cm); Gc:=(incx+0.07cm,incy+0.06cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+3*r/2,0); alphaxy:=(rau+3*r/2,rau); alphay:=(3*r/2,rau); %for alpha triangle
	%yaw use gslope=7/3 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.35cm); yawy:=(4.15cm,0.35cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/5 for pitch triangle
	pitchx:=(bshiftx,bshifty); pitchxy:=(bshiftx,bshifty+0.3cm); pitchy:=(3*r/2,0.3cm);
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); %defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for beta                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+3*r/2,diffract_y+3.464102cm); %point on arc for alpha
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	U:=(diffract_y/gslope+3*r/2,diffract_y); Qb:=(0.05cm+diffract_y/gslope+3*r/2,diffract_y+3.464102cm-0.02cm);

	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	%draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	%draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%manunally draw right angles
	%draw alphax--alphaxy--alphay; %do later
	%draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	larger_angle_radius := 2*angle_radius;
	larger_larger_angle_radius := 3.1*angle_radius;
	larger_larger_larger_angle_radius := 4*angle_radius;

	%mark_angle_larger_larger_larger_radius(D,G,F,4); %yaw
	draw D--Gb withpen pencircle scaled 1.5bp withcolor blue;  %triangle for pitch to have line under angles...

	%draw some angles
	%mark_angle_larger_radius(D,G,E,3); %eta/pitch
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	mark_angle(E,F,B,1); mark_angle(D,E,F,1); 
	mark_angle_larger_radius(E,G,F,2); 

    %draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
	draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    %draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw alphax--alphaxy--alphay; %draw right triangle for alpha
    draw D--E withpen pencircle scaled 2bp withcolor blue;
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

    %arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for angles for incidence
    
	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;

	%draw axes
	px:=6cm;
	shiftx:=-0.4cm;
	
	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);
    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp;

    label.urt(btex $x$ etex,pointA);
    label.urt(btex $y$ etex,pointB);
    label.llft(btex $z$ etex,pointC);

	%labels
	angle_scale := 1.25;
    %label.llft(btex $\eta$ etex scaled angle_scale, 0.73[E,G]); 
    %label.llft(btex $\varphi$ etex scaled angle_scale, 0.68[D,G]); 
    label.rt(btex $\alpha$ etex scaled angle_scale, 0.76[B,F]); 
    label.urt(btex $\gamma$ etex scaled angle_scale,0.78[D,G]);

    %dotlabel.top(btex $C$ etex, E);
    %dotlabel.llft(btex $B$ etex, D);
    %dotlabel.lrt(btex $A$ etex, F);
    %dotlabel.top(btex $I$ etex, G);

    pair pA,pB,pC;
 	pA:=(3*r/2,3.464102cm); 
 	pB:=(6.75cm,4.763cm);
 	pC:=(7.32cm,4.17656cm);

    mark_angle(pB,pA,pC,3);
    draw fullcircle withpen pencircle scaled 2bp scaled 1.5cm shifted (3*r/2,3.464102cm);

    draw (3*r/2,3.464102cm)--(6.75cm,4.763cm) dashed evenly withpen pencircle scaled 0.5bp;
    drawarrow (3*r/2,3.464102cm)--(7.32cm,4.17656cm) withpen pencircle scaled 1bp;

    label.rt(btex $\theta_p$ etex scaled angle_scale,0.6[pA,pB]);
    label.rt(textext("$\mathbold{E}_0$"), pC);


endfig;

beginfig(25)

  drawarrow (1.5cm,0.25cm)--(2.0cm,1.0cm) withpen pencircle scaled 0.75bp;
  draw (-5.0cm,1.0cm)--(5.0cm,1.0cm) dashed withdots withpen pencircle scaled 0.25bp;
  draw (-5.0cm,0.0cm)--(5.0cm,0.0cm) dashed withdots withpen pencircle scaled 0.25bp;

  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.5*axes_size)--(-1.25*axes_size,-0.5*axes_size)--cycle withcolor 0.95*white;
  fill (-5cm,0.0cm)--(-5cm,1.0cm)--(-3.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (-3.5cm,0.0cm)--(-3cm,1.0cm)--(-1.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (-1.5cm,0.0cm)--(-1cm,1.0cm)--(0.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (0.5cm,0.0cm)--(1cm,1.0cm)--(2.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (2.5cm,0.0cm)--(3cm,1.0cm)--(4.5cm,0.0cm)--cycle withcolor 0.95*white;
  fill (4.5cm,0.0cm)--(5.0cm,1.0cm)--(5.0cm,0.0cm)--cycle withcolor 0.95*white;

  drawdblarrow (0.5cm,-0.25cm)--(2.5cm,-0.25cm) withpen pencircle scaled 0.25bp withcolor 0.5*white; 
  label.bot(btex $d$ etex scaled 0.75,0.5[(0.5cm,-0.25cm),(2.5cm,-0.25cm)]);

  draw (-5cm,1.0cm)--(-3.5cm,0.0cm)--(-3cm,1.0cm)--(-1.5cm,0.0cm)--(-1cm,1.0cm)--(0.5cm,0.0cm)--(1cm,1.0cm)--(2.5cm,0.0cm)--(3cm,1.0cm)--(4.5cm,0.0cm)--(5.0cm,1.0cm) dashed evenly withpen pencircle scaled 0.25bp;

  drawarrow (-axes_size,0)--(axes_size,0);
  label.bot(btex $x$ etex,(axes_size,0));
  drawarrow (0,-0.5*axes_size)--(0,axes_size);
  label.top(btex $y$ etex,(0,axes_size));

  label.top(btex vacuum etex,(3.5cm,2.25cm));
  label.bot(btex grating (perfectly conducting) etex,(2.5cm,-0.85cm));

  pair labelpointa,labelpointb;
  labelpointa:=(1.4cm,0.95cm); labelpointb:=(2.5cm,1cm);
  label.urt(textext("$\hat{\mathbold{n}}_{\mathcal{P}} (x)$"),labelpointa);

  draw (0,0) withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted (0,0);
	label.llft(btex $z$ etex, (0,0));
 
  draw (0.0707cm,0.0707cm)--(-0.0707cm,-0.0707cm) withpen pencircle scaled 0.5bp;
  draw (-0.0707cm,0.0707cm)--(0.0707cm,-0.0707cm) withpen pencircle scaled 0.5bp;

  label.top(btex $y = $ max$[g(x)] \equiv h$ etex scaled 0.75, (-3.85cm,1.0cm));
  label.top(btex $g(x)$ etex, (-4.65cm,0.05cm));
  label.bot(btex $y = $ min$[g(x)] \equiv 0$ etex scaled 0.75, (-3.85cm,0.0cm));

  draw (0.5cm,0.0cm)--(1cm,1.0cm)--(2.5cm,0.0cm)--(2.5cm,3.0cm)--(0.5cm,3.0cm)--cycle withpen pencircle scaled 1.25bp withcolor blue;

  drawarrow (2.0cm,1.0cm)--(1.5cm,0.25cm) withpen pencircle scaled 0.75bp withcolor blue;
  drawarrow (1.5cm,3.0cm)--(1.5cm,3.5cm) withpen pencircle scaled 0.75bp withcolor blue;
  drawarrow (2.5cm,1.5cm)--(3.0cm,1.5cm) withpen pencircle scaled 0.75bp withcolor blue;
  drawarrow (0.5cm,1.5cm)--(0.0cm,1.5cm) withpen pencircle scaled 0.75bp withcolor blue;

  label.urt(textext("$\mathcal{L}$"), (2.5cm,3.0cm));
  label.urt(textext("$\hat{\mathbold{n}}$"), (1.5cm,3.5cm));


endfig;

beginfig(26)
    draw (0,0) withpen pencircle scaled 3bp;
    draw halfcircle scaled 6cm withpen pencircle scaled 0.5bp;
    draw (-3cm,0)--(3cm,0) withpen pencircle scaled 0.5bp;
    drawarrow (-4cm,0)--(4cm,0) withpen pencircle scaled 0.5bp dashed evenly;
    drawarrow (0,-2cm)--(0,4cm) withpen pencircle scaled 0.5bp dashed evenly;

    drawarrow (1.5cm,2.598cm)--(0,0) withpen pencircle scaled 1bp;
  
    label.rt(btex $x$ etex, (4cm,0)); label.top(btex $y$ etex, (0,4cm)); 

    mark_angle_larger_radius((0,4cm),(0,0),(1.5cm,2.598cm),1);
    mark_angle_larger_radius((1cm,1.732cm),(0,0),(1.813cm,0.8452cm),2);
    mark_right_angle((1.75cm,3.031cm),(0,0),(3.031cm,-1.75cm));

    label.urt(btex $\alpha$ etex, (0.25cm,1.05cm));

    label.rt(btex $\theta_p$ etex, 0.6[(0,0),(1cm,1.732cm)]);

    drawarrow (0,0)--(1.75cm,3.031cm) dashed withdots withcolor blue withpen pencircle scaled 1.25bp;
    drawarrow (0,0)--(3.031cm,-1.75cm) dashed withdots withcolor blue withpen pencircle scaled 1.25bp;
    drawarrow (0,0)--(1.813cm,0.8452cm) withcolor blue withpen pencircle scaled 1.25bp;

    label.rt(btex TE etex, (1.75cm,3.031cm)); label.lrt(btex TM etex, (3.031cm,-1.75cm));
    label.lft(textext("$\mathbold{k}_{xy}$"), 0.7[(0,0),(1.5cm,2.598cm)]);
    label.rt(textext("$\hat{\mathbold{E}}_{xy}$"), (1.813cm,0.8452cm));

endfig;

beginfig(27)
  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.65*axes_size)--(-1.25*axes_size,-0.65*axes_size)--cycle withcolor 0.95*white;
  %label.lft(btex $\Sigma$ etex,(-1.25*axes_size,0));

  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,0.4*axes_size)--(-1.25*axes_size,0.4*axes_size)--cycle withcolor 0.5(blue+white);
  
  mark_angle((-1.5cm,3.2cm),(0,1.6cm),(0,2cm),1); %mark_angle((3cm,3cm),(0,0),(3cm,0),1);
  mark_angle((0,0),(0,1.6cm),(0.75cm,0cm),2);
  mark_angle((1.0cm,-1.5cm),(0.75cm,0cm),(0.75cm,-3cm),3); 

  mark_angle_smaller_radius((0,2cm),(0,1.6cm),(1.5cm,3.2cm),1);
  mark_angle_smaller_radius((1.5cm,2.6cm),(1.5cm,1.6cm),(3.0cm,3.2cm),1);
  mark_angle((0.75cm,0cm),(1.5cm,1.6cm),(1.5cm,0cm),2);

  draw (0.75cm,1.6cm)--(0.75cm,-1.5cm) dashed evenly withpen pencircle scaled 0.25bp;
  draw (1.5cm,0cm)--(1.5cm,2.6cm) dashed evenly withpen pencircle scaled 0.25bp;

  drawarrow (-axes_size,0)--(axes_size,0);
  label.bot(btex $x$ etex,(axes_size,0));
  drawarrow (0,-0.5*axes_size)--(0,axes_size);
  label.top(btex $y$ etex,(0,axes_size));

  drawdblarrow (2.1cm,0)--(2.1cm,0.4*axes_size) withpen pencircle scaled 0.5bp;

  label.rt(textext("$\tau_2$"),(2.1cm,0.2*axes_size));

  %drawarrow (2.5cm,0)--(2.5cm,1cm)
  %			withpen pencircle scaled 0.75bp;

  drawarrow (-1.5cm,3.2cm)--(0,1.6cm)
            withpen pencircle scaled 1bp;
  drawarrow (0,1.6cm)--(1.5cm,3.2cm)
            withpen pencircle scaled 1bp withcolor 0.5*white; %top-reflected ray
  drawarrow (0,1.6cm)--(0.75cm,0cm)
            withpen pencircle scaled 1bp;
  drawarrow (0.75cm,0cm)--(1.5cm,1.6cm)
            withpen pencircle scaled 1bp withcolor 0.5*white; %filmsub-reflected ray
  drawarrow (1.5cm,1.6cm)--(3.0cm,3.2cm)
            withpen pencircle scaled 1bp withcolor 0.5*white; %top refracted/reflected ray
  %drawarrow (0,1.6cm)--(2cm,3.6cm)
  %          withpen pencircle scaled 1bp;
  drawarrow (0.75cm,0cm)--(1.0cm,-1.5cm)
            withpen pencircle scaled 1bp;
  label.top(btex air ($\nu_1$) etex,(-2.5cm,2.0cm));
  %label.top(btex $\tilde{\nu}_1$ etex,(-2.5cm,1.4cm));

  label.top(btex film ($\tilde{\nu}_2$) etex,(-2.5cm,0.5cm));
  %label.top(btex $\tilde{\nu}_1$ etex,(-2.5cm,0.0cm));

  label.bot(btex substrate ($\tilde{\nu}_3$) etex,(-2.5cm,-0.5cm));
  %label.top(btex $\tilde{\nu}_3$ etex,(-2.5cm,-1.5cm));
  label.top(btex $\theta$ etex,(-0.25cm,2.25cm)); 
  %label.top(btex $\zeta''$ etex,(0.8cm,0)); 
  %label.bot(btex $\tilde{\zeta}'$ etex,(1.1cm,0.05cm));

  %pair labelpointa,labelpointb;
  %labelpointa:=(2.5cm,1cm); labelpointb:=(2.5cm,1cm);
  %label.urt(textext("$\hat{\mathbold{n}}$"),labelpointa);
  %label.urt(textext("$\mathbold{\hat{n}}$"), nB);
  label.urt(textext("$\mathbold{k}_1$"),(-1.5cm,3.2cm));
  label.urt(textext("$\mathbold{k}_1''$"),(2.0cm,3.2cm));

  label.lft(textext("$\tilde{\mathbold{k}}_2$"),0.65[(0.05cm,1.7cm),(0.8cm,0.1cm)]);
  label.lft(textext("$\tilde{\mathbold{k}}_2''$"),0.7[(0.75cm,0cm),(1.5cm,1.6cm)]);
  label.urt(textext("$\tilde{\mathbold{k}}_3$"),0.5[(0.75cm,0cm),(1.0cm,-1.5cm)]);

  %label.ulft(textext("$\mathbold{k}''$"),(3cm,3cm));
  %label.llft(textext("$\tilde{\mathbold{k'}}$"),(3cm,-1.5cm));

  draw (0,0) withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted (0,0);
	label.llft(btex $z$ etex, (0,0));

endfig;

beginfig(28)
  axes_size:=4cm;
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,-0.65*axes_size)--(-1.25*axes_size,-0.65*axes_size)--cycle withcolor 0.95*white;
  %label.lft(btex $\Sigma$ etex,(-1.25*axes_size,0));
  fill (-1.25*axes_size,0)--(1.25*axes_size,0)--(1.25*axes_size,0.1*axes_size)--(-1.25*axes_size,0.1*axes_size)--cycle withcolor 0.5(green+white);
  fill (-1.25*axes_size,0.1*axes_size)--(1.25*axes_size,0.1*axes_size)--(1.25*axes_size,0.4*axes_size)--(-1.25*axes_size,0.4*axes_size)--cycle withcolor 0.5(blue+white);
  
  %mark_angle((-1.5cm,3.2cm),(0,1.6cm),(0,2cm),1); %mark_angle((3cm,3cm),(0,0),(3cm,0),1);
  %mark_angle((0,0),(0,1.6cm),(0.75cm,0cm),2);
  %mark_angle((1.0cm,-1.5cm),(0.75cm,0cm),(0.75cm,-3cm),3); 
  %draw (0.75cm,0cm)--(0.75cm,-1.5cm) dashed evenly withpen pencircle scaled 0.25bp;

  %drawarrow (-axes_size,0)--(axes_size,0);
  %label.bot(btex $x$ etex,(axes_size,0));
  %drawarrow (0,-0.5*axes_size)--(0,axes_size);
  %label.top(btex $y$ etex,(0,axes_size));

  drawdblarrow (2.1cm,0.1*axes_size)--(2.1cm,0.4*axes_size) withpen pencircle scaled 0.5bp;

  label.rt(textext("$\tau_2$"),(2.1cm,0.25*axes_size));

  drawdblarrow (2.5cm,0)--(2.5cm,0.1*axes_size) withpen pencircle scaled 0.5bp;

  label.rt(textext("$\tau_3$"),(2.5cm,0.05*axes_size));

  %drawarrow (2.5cm,0)--(2.5cm,1cm)
  %			withpen pencircle scaled 0.75bp;

  %drawarrow (-1.5cm,3.2cm)--(0,1.6cm)
  %          withpen pencircle scaled 1bp;
  %drawarrow (0,1.6cm)--(0.75cm,0cm)
  %          withpen pencircle scaled 1bp;
  %drawarrow (0,1.6cm)--(2cm,3.6cm)
  %          withpen pencircle scaled 1bp;
  %drawarrow (0.75cm,0cm)--(1.0cm,-1.5cm)
  %          withpen pencircle scaled 1bp;
  label.top(btex air ($\nu_1$) etex,(-2.5cm,1.8cm));
  %label.top(btex $\tilde{\nu}_1$ etex,(-2.5cm,1.4cm));

  drawarrow (0,1.8cm)--(0,2.7cm) withcolor white;
  label.top(btex PMMA ($\nu_2$) etex,(-2.5cm,0.6cm));
  %label.top(btex $\tilde{\nu}_1$ etex,(-2.5cm,0.0cm));

  label.top(btex native oxide ($\nu_3$) etex,(-2.5cm,-0.08cm));

  label.bot(btex silicon wafer ($\tilde{\nu}_4$) etex,(-2.5cm,-0.5cm));
  %label.top(btex $\tilde{\nu}_3$ etex,(-2.5cm,-1.5cm));
  %label.top(btex $\theta$ etex,(-0.25cm,2.25cm)); 
  %label.top(btex $\zeta''$ etex,(0.8cm,0)); 
  %label.bot(btex $\tilde{\zeta}'$ etex,(1.1cm,0.05cm));

  %pair labelpointa,labelpointb;
  %labelpointa:=(2.5cm,1cm); labelpointb:=(2.5cm,1cm);
  %label.urt(textext("$\hat{\mathbold{n}}$"),labelpointa);
  %label.urt(textext("$\mathbold{\hat{n}}$"), nB);
  %label.urt(textext("$\tilde{\mathbold{k}}_1$"),(-1.5cm,3.2cm));

  %label.urt(textext("$\tilde{\mathbold{k}}_2$"),0.5[(0,1.6cm),(0.75cm,0cm)]);
  %label.urt(textext("$\tilde{\mathbold{k}}_3$"),0.5[(0.75cm,0cm),(1.0cm,-1.5cm)]);

  %label.ulft(textext("$\mathbold{k}''$"),(3cm,3cm));
  %label.llft(textext("$\tilde{\mathbold{k'}}$"),(3cm,-1.5cm));

  %draw (0,0) withpen pencircle scaled 2bp;
  %draw fullcircle scaled 0.2cm shifted (0,0);
	%label.llft(btex $z$ etex, (0,0));

endfig;

beginfig(29)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F dashed withdots withpen pencircle scaled 0.5bp withcolor black;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P dashed withdots withpen pencircle scaled 0.5bp withcolor black;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor black; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor black; %ray path

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor black; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor black; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor black; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor black; %beta/arc radius
	drawdblarrow S--T withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.65[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.5, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.5, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.5, O);
	label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);

	%draw axes
	px:=6cm;
	shiftx:=0.75cm;

	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

    label.urt(btex $x$ etex scaled 1.25,pointA);
    label.urt(btex $y$ etex scaled 1.25,pointB);
    label.rt(btex $z$ etex scaled 1.25,pointC);

    draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);
	
endfig;

beginfig(30)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%%for parallel grooves 
	%for i=gstart/gslope step d until gstart/gslope+2r:
	%	draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for radial grooves
	for i=0 step d until r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	for i=0 step -d until -r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F dashed withdots withpen pencircle scaled 0.5bp withcolor black;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P dashed withdots withpen pencircle scaled 0.5bp withcolor black;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor black; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor black; %ray path

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor black; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor black; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor black; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor black; %beta/arc radius
	drawdblarrow S--T withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.5, 0.65[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.5, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.5, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.5, O);
	label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);

	%draw axes
	px:=6cm;
	shiftx:=0.75cm;

	pair center_point,pointA,pointB,pointC;
	center_point:= (r,0);
    pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

    label.urt(btex $x$ etex scaled 1.25,pointA);
    label.urt(btex $y$ etex scaled 1.25,pointB);
    label.rt(btex $z$ etex scaled 1.25,pointC);

    draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);
	
endfig;

beginfig(31)
	d:=2cm;
	r:=4cm;
	incx:=7cm; incy:=7cm;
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
	arc_inc_x:=0.3939*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.677cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.3939*r,diffract_y+3.677cm); %point on arc for nth order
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
	mark_angle_larger_larger_radius_alt(O,G,P,2); %gamma
	mark_angle(U,F,A,4);
	mark_angle_larger_larger_radius_alt(F,G,E,2); %zeta
	%mark_right_angle(E,X,V);
	
	%arcs
	%draw X--G withpen pencircle scaled 0.5bp withcolor blue; %line on arc bottom to ray hit grating point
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
	%draw (incx+sx,incy)--(r+arc_inc_x+sx,3.2cm) withpen pencircle scaled 3bp withcolor green;
    draw G--E withpen pencircle scaled 2bp withcolor green; %incident ray path
    %draw E--X withpen pencircle scaled 0.5bp withcolor blue; %line on arc

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius

	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	%draw X withpen pencircle scaled 2.5bp;
	
	%labels
	label_scale:=1.55;
    %label.lft(btex $\gamma$ etex scaled label_scale, 0.3[E,G]); 
    label.rt(btex $\gamma$ etex scaled label_scale, 0.55[R,G]);  
    label.rt(btex $\alpha$ etex scaled label_scale, 0.7[B,F]); 
    label.rt(btex $\beta$ etex scaled label_scale, 0.8[M,P]);
    label.lft(btex $\alpha$ etex scaled label_scale, 0.8[M,P]);
    label.urt(btex $n^{th}$ order etex scaled label_scale, Q);
	label.ulft(btex $0^{th}$ order etex scaled label_scale, O);
	label.urt(btex $\delta$ etex scaled label_scale, 0.65[A,F]);
	%label.lft(btex $\gamma$ etex scaled label_scale, 0.82[G,E]);

endfig;

beginfig(32)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	mark_angle(M,P,Q,2); %beta
	mark_angle(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    draw G--E withpen pencircle scaled 2bp withcolor green; %ray path

    %for diffracted arc
	draw G--O dashed evenly withpen pencircle scaled 2bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	draw G--Q withpen pencircle scaled 2bp withcolor green; %ray path for nth order
	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.rt(btex $r$ etex scaled 2, 0.4[O,P]); label.ulft(btex $L$ etex scaled 2, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 2, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 2, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 2, 0.7[B,F]); label.lrt(btex $\beta_n$ etex scaled 2, 0.5[M,P]);
    label.lft(btex $\alpha$ etex scaled 2, 0.7[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 2, Q);
	label.ulft(btex $0^{th}$ order etex scaled 2, O);
	label.top(btex $x_n = n \lambda L/d$ etex scaled 2, 0.5[S,T]);
	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 2.0, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);
	
endfig;

beginfig(33)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	mark_angle_larger_radius(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    %label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.65[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	%label.top(btex $x_n = n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	%draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx);

    %drawarrow center_point--pointA
    %        withpen pencircle scaled 0.75bp withcolor 0.3white;
    %drawarrow center_point--pointB
    %        withpen pencircle scaled 0.75bp withcolor 0.3white;
    %drawarrow center_point--pointC
    %        withpen pencircle scaled 0.75bp withcolor 0.3white;

  	%label.rt(textext("$\vu{x}$") scaled 1.75,pointA);
    %label.top(textext("$\vu{y}$") scaled 1.75,pointB);
    %label.rt(textext("$\vu{z}$")scaled 1.75,pointC);

    label.rt(textext("$\vb{k}_{\text{i}}$")scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}_n$")scaled 1.75, 0.2[Q,G]);
    label.lft(textext("$\vb{k}_0$")scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;
	
endfig;

beginfig(34)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus, tiltx, tiltx_m, tilty, tilty_m;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-3cm);
	alpha_arc:=(r/2,3.464102cm); alpha_arc_zero:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	%beta_arc:=(2*r/5,3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 
	tiltx:= (1.9848*r,0.1736*r); %r * ( 1 + cos (phi), sin(phi) )
	tiltx_m:= (0.0152*r,-0.1736*r); %r * ( 1 - cos (phi), -sin(phi) )
	tilty:= (0.8264*r,0.9848*r); %r * ( 1 - sin (phi), cos(phi) )
	tilty_m:= (1.1736*r,-0.9848*r); %r * ( 1 + sin (phi), -cos(phi) )
	
	draw A .. B .. C withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C withcolor 0.6*white; %draw the arc
	draw circle_center--B withpen pencircle scaled 0.25bp withcolor 0.6*white;
	%mark_angle_larger_radius(alpha_arc,circle_center,B,1); %incidence
	mark_angle_larger_radius(alpha_arc_zero,circle_center,B,1); %zero order
	%mark_angle_larger_larger_radius(alpha_arc_zero,circle_center,beta_arc,2); %diffracted order

	mark_angle_larger_larger_radius(tiltx,circle_center,C,2);
	mark_angle_larger_larger_radius(tilty,circle_center,alpha_arc_zero,3);

	drawarrow (r,-r)--B dashed evenly withpen pencircle scaled 0.25bp;
	drawarrow A--C dashed evenly withpen pencircle scaled 0.25bp;

	drawarrow tiltx_m--tiltx withpen pencircle scaled 0.25bp;
	drawarrow tilty_m--tilty withpen pencircle scaled 0.25bp;

	drawarrow alpha_arc_zero--circle_center withpen pencircle scaled 2bp withcolor green; 
	drawarrow alpha_arc_zero--circle_center withpen pencircle scaled 0.5bp; 

	d:=0.2cm; %groove spacing
	label.rt(btex $\alpha$ etex scaled 1.5, 0.67[B,circle_center]); 
	label.rt(btex $\alpha '$ etex scaled 1.5, 0.45[B,circle_center]); 
	label.rt(btex $\phi$ etex scaled 1.25, (1.5*r,2mm)); 
	label.rt(textext("$\vu{x}$") scaled 1.25, C); label.top(textext("$\vu{y}$") scaled 1.25, B_plus); 
	label.urt(textext("$\vu{d}$") scaled 1.25, tiltx); label.top(textext("$\vu{n}$") scaled 1.25, tilty); 	
    label.lrt(textext("$\vb{k}_{\text{i}}$") scaled 1.25,0.55[alpha_arc_zero,circle_center]);

endfig;

beginfig(35)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=1.25*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--(0.3*diffract_y/gslope+r,0.3*diffract_y) withpen pencircle scaled 0.5bp withcolor green;
	draw G--(0.3*diffract_y/gslope+r,0.3*diffract_y) dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	%mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	%mark_angle_larger_radius(M,P,Q,2); %beta
	%mark_angle_larger_radius(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); %mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    %draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F withcolor 0.6*white; %reference line for angles for incidence
    %draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	%draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	%drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	%draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; %draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    %label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    %label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    %label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    %label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
    label.lrt(btex incident etex scaled 1.75, E);
	%label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	%label.top(btex $n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{d}$") scaled 1.75,pointA);
    label.top(textext("$\vu{s}$") scaled 1.75,pointB);
    label.rt(textext("$\vu{g}$")scaled 1.75,pointC);

    label.rt(textext("$\vb{k}_{\text{i}}$")scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}_n$")scaled 1.75, 0.2[Q,G]);
    %label.lft(textext("$\vb{k}_0$")scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	%drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;

  	label.lft(textext("$I$")scaled 1.75, center_point);
	
endfig;

beginfig(36)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%draw (ux*xmin,0) -- (ux*xmax,0);
	%draw (0,uy*ymin) -- (0,uy*ymax);
	%pair a[];
	%for i=0 upto M:
  	%	a[i] := (
  	%  		xmin + (i/M)*(xmax-xmin),
  	% 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    %	) xscaled ux yscaled uy;
	%endfor;
  	%draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $\Lambda$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-3cm);
	alpha_arc_zero:=(r/2,3.464102cm); alpha_arc:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	beta_arc:=(8*r/5,3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 
	
	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_plus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	draw alpha_arc_zero--circle_center dashed evenly withpen pencircle scaled 2bp withcolor green; 
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 0.5bp; 
	draw alpha_arc--circle_center withpen pencircle scaled 2bp withcolor green; 
	drawarrow alpha_arc--circle_center withpen pencircle scaled 0.5bp; 
	draw beta_arc--circle_center withpen pencircle scaled 2bp withcolor red; 
	drawarrow circle_center--beta_arc withpen pencircle scaled 0.5bp; 
	mark_angle_larger_larger_radius(alpha_arc_zero,circle_center,B,1); %incidence
	mark_angle_larger_radius(alpha_arc,circle_center,B,1); %zero order
	mark_angle_larger_larger_radius(B,circle_center,beta_arc,2); %diffracted order
	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;

	d:=0.2cm; %groove spacing
	%label.lft(btex $- \alpha$ etex scaled 1, 0.6[B,circle_center]); 
	label.rt(textext("$\alpha$") scaled 1.5, 0.67[B,circle_center]); 
	label.rt(textext("$\beta_n$")  scaled 1.5, 0.5[B,circle_center]); 
	label.lft(textext("$-\alpha$") scaled 1.5, 0.5[B,circle_center]); 
	%label.top(btex $\Delta \beta$ etex scaled 1, (5.6cm,2cm)); 
	label.ulft(btex $0^{th}$ order etex scaled 1.75, alpha_arc_zero);
	label.urt(btex $n^{th}$ order etex scaled 1.75, beta_arc);
	label.lrt(textext("$\vu{x}$")  scaled 1.5, (2*r,0)); label.top(textext("$\vu{y}$")  scaled 1.5, B_plus); 
	%label.ulft(btex incident etex scaled 1, alpha_arc);
	
    label.ulft(textext("$\vb{k}$") scaled 1.5,0.3[alpha_arc,circle_center]);
    label.lrt(textext("$\vb{k}'_n$") scaled 1.5,0.3[beta_arc,circle_center]);
    label.llft(textext("$\vb{k}'_0$") scaled 1.5,0.3[alpha_arc_zero,circle_center]);

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%draw (ux*xmin,0) -- (ux*xmax,0);
	%draw (0,uy*ymin) -- (0,uy*ymax);
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);


endfig;

beginfig(37)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=1.25*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--(r,0) withpen pencircle scaled 0.5bp withcolor green; %(0.3*diffract_y/gslope+r,0.3*diffract_y)
	draw G--(r,0) dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	%mark_angle_larger_radius(M,P,Q,2); %beta
	%mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,2); %mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.7*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    %draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	%draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	%drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	%draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; %draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    %label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); %label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); %label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    %label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
    label.lrt(btex incident etex scaled 1.75, E);
	%label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	%label.top(btex $n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{x}$") scaled 1.75,pointA);
    label.top(textext("$\vu{y}$") scaled 1.75,pointB);
    label.rt(textext("$\vu{z}$")scaled 1.75,pointC);

    label.rt(textext("$\vb{k}$")scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}'_n$")scaled 1.75, 0.2[Q,G]);
    %label.lft(textext("$\vb{k}_0$")scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	%drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;

  	label.lft(textext("$I$")scaled 1.75, center_point);
	
endfig;

beginfig(38)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	mark_angle_larger_radius(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	label.top(btex $x_n = n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{x}$") scaled 1.75,pointA);
    label.top(textext("$\vu{y}$") scaled 1.75,pointB);
    label.rt(textext("$\vu{z}$")scaled 1.75,pointC);

    label.rt(textext("$\vb{k}$") scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}_n'$") scaled 1.75, 0.2[Q,G]);
    label.lft(textext("$\vb{k}_0'$") scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;
	
endfig;

beginfig(39)
    pair A, B, C;
    A:=(0,0); B:=(10cm,0); C:=(0,5cm);
    draw A--B--C--cycle; 
    mark_angle(C,B,A,1);

    pair D, E, F, G, H, I, J;
    D:=(0.2cm,4.36cm); E:=(2cm,4cm); F:=(4cm,3.6cm);
    G:=(0.25cm,4cm); H:=(5cm,4cm); 
    I:=(5.0cm,4.20657cm); J:=(0.25cm,4.875cm);
    draw D--F withpen pencircle scaled 1bp withcolor blue;
    draw J--E withpen pencircle scaled 1bp withcolor green;
    draw E--I withpen pencircle scaled 1bp withcolor green;
    draw G--H dashed evenly withpen pencircle scaled 0.25bp;
    draw E--(2cm,0) dashed evenly withpen pencircle scaled 0.25bp;
    mark_angle(C,E,G,1); mark_angle_alt(B,E,H,1); 
    mark_angle(I,E,F,2); 
    mark_angle_larger_larger_radius(F,E,H,3);
    mark_angle_larger_radius(B,E,F,2); mark_angle_larger_radius(C,E,D,2);
    mark_angle_larger_radius_alt(G,E,D,3);
    mark_angle_larger_larger_larger_radius_alt(I,E,H,4);
	mark_right_angle(B, A, C);
    mark_right_angle(G, E, (2cm,0cm));

    %label.rt(textext("$\eta"), (3.25cm,3.5cm));
    %label.bot(textext("$\eta$"), (3.25cm,3.5cm));

    drawdblarrow (0,-5mm)--(10cm,-5mm) withpen pencircle scaled 0.5bp;

    draw (6.5cm,3.75cm)--(7cm,3.75cm) withpen pencircle scaled 2bp withcolor green;
    label.rt(textext("$0^{\text{th}}$-order reflection"), (7cm,3.75cm));
    draw (6.5cm,2.25cm)--(7cm,2.25cm) withpen pencircle scaled 2bp withcolor blue;
    label.rt(textext("grating orientation"), (7cm,2.25cm));

    label.rt(textext("$\theta$: grating pitch angle"), (6.5cm,1.85cm));
    label.rt(textext("$\eta$: grating graze angle"), (6.5cm,3.35cm));
    label.rt(textext("$\eta'$: reflection angle in Long Cell frame"), (6.5cm,2.85cm));

    %label.top(textext("$4 \alpha_T' = \eta + \theta$"), (7.25cm,4.5cm));
    %label.top(textext("$\eta = \eta' + \theta$"), (7.25cm,4cm));

    label.bot(textext("$\eta$"), (3.25cm,3.8cm));
    label.rt(textext("$\theta = 4 \alpha_T' - \eta$"), (3.7cm,3.8cm));
    label.rt(textext("$\eta' = \eta - \theta$"), (4.9cm,4.15cm));

    draw (10cm,0) withpen pencircle scaled 3bp;
    draw (2cm,0) withpen pencircle scaled 3bp;
    draw (0,0) withpen pencircle scaled 3bp;
    draw E withpen pencircle scaled 3bp;

    label.bot(textext("$Z_i$"), (10cm,0cm));
    label.bot(textext("$Z_g$"), (2cm,0cm));
    label.bot(textext("$Z_c$"), (0cm,0cm));
    label.lft(textext("$R_c$"), 0.5[A,C]);

    label.top(textext("$4 \alpha_T'$"), 0.87[A,B]);

    label.bot(textext("$\Delta Z_i$"), (5cm,-5mm));

    %xp:=10cm;
    %fp:=0.625cm;

	%vardef func (expr X) = 
  	%	2*sqrt(fp*(xp-X)) 
	%enddef;

	%pair Z[]; numeric N;
	%N=10;
	%for j=0 upto N:
  	%	Z[j] := ( j/N, func (j/N) );
	%endfor
  
  	%path P;
	%P := Z0 for j=1 upto N: ..Z[j] endfor;
	%u := 1cm;
  	%draw P scaled u;

  	%draw B withpen pencircle scaled 4bp;

endfig;


beginfig(41)
    d1:=2cm; d2:=2.2cm;
	r:=4cm;
	incx:=7cm; incy:=7cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=0cm; gend:=15cm; %gend:=11cm;
	shiftx_bot:=0.75*d1; shiftx_top:=0.75*d2; shifty:=0.7cm;
	facet_shade:=0.8;
	edge_shade:=0.9;
	line_shade:=0.2;
	grating_shift:=3cm;

	g:=grating_shift+gstart/gslope;
	h_bot:=(shiftx_bot-d)/gslope; h_top:=(shiftx_top-d)/gslope;

	for i=-3 step 1 until 3:
		pair bot_apex,bot_vall,bot_vall_shift,top_apex,top_vall,top_vall_shift;
		bot_apex:=(g-i*d1,gstart-h_bot); bot_vall:=(g+shiftx_bot-(i+1)*d1,gstart-shifty-h_bot); bot_vall_shift:=(g+shiftx_bot-i*d1,gstart-shifty-h_bot);
		top_apex:=(g-i*d2,gend-h_top); top_vall:=(g+shiftx_top-i*d2,gend-shifty-h_top); top_vall_shift:=(g+shiftx_top-(i+1)*d2,gend-shifty-h_top);
		fill bot_apex--top_apex--top_vall--bot_vall_shift--cycle withcolor facet_shade*white;
		draw bot_apex--top_apex--top_vall--bot_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill bot_vall--bot_apex--top_apex--top_vall_shift--cycle withcolor facet_shade*white; %steep facet
		draw bot_vall--bot_apex--top_apex--top_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill bot_vall--bot_apex--bot_vall_shift--cycle withcolor edge_shade*white;
		draw bot_vall--bot_apex--bot_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		%draw bot_apex withpen pencircle scaled 4bp withcolor blue;
		%draw top_apex withpen pencircle scaled 4bp withcolor red;
	endfor;

	bot_apex:=(g,gstart-h_bot); bot_vall:=(g+shiftx_bot-d1,gstart-shifty-h_bot); bot_vall_shift:=(g+shiftx_bot,gstart-shifty-h_bot);
	%draw bot_apex withpen pencircle scaled 2.5bp;
	%draw bot_vall withpen pencircle scaled 2.5bp;
	mark_angle(bot_apex,bot_vall_shift,bot_vall,1);
	label.ulft(btex $\delta$ etex scaled 0.9, 0.68[bot_vall,bot_vall_shift]);

  	%move1:=-0.9cm;
	%drawdblarrow (g,gstart-h_bot+move1)--(g+d1,gstart-h_bot+move1) dashed evenly withpen pencircle scaled 0.5bp;
	%label.bot(btex $d_1$ etex scaled 1.1, 0.5[(g,gstart-h_bot+move1),(g+d1,gstart-h_bot+move1)]);
	%move2:=0.1cm;
	%drawdblarrow (g,gend-h_top+move2)--(g+d2,gend-h_top+move2) dashed evenly withpen pencircle scaled 0.5bp;
	%label.top(btex $d_2$ etex scaled 1.1, 0.5[(g,gend-h_top+move2),(g+d2,gend-h_top+move2)])
endfig;

beginfig(42)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	mark_angle_larger_radius(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	label.top(btex $n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC,pointD;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx); pointD:=(incx-shiftx,incy-gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointD
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{d} = \vu{x}$") scaled 1.75,pointA);
    label.lft(textext("$\vu{s} = \vu{y}$") scaled 1.75,pointB);
    label.rt(textext("$\vu{g} = - \vu{z}$")scaled 1.75,pointC);
    label.lft(textext("$\vu{z}$")scaled 1.75,pointD);

    label.rt(textext("$\vb{k}_{\text{i}}$")scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}_n$")scaled 1.75, 0.2[Q,G]);
    label.lft(textext("$\vb{k}_0$")scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;
	
endfig;

beginfig(43)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	%gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x
	gstart:=-1.5cm; gend:=gstart+6cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, Qalt, R, S, T, U, V;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	grat_half_width:=0.8*r;
	grating_cent_start:=gstart/gslope+r;
	H:=(grating_cent_start-grat_half_width,gstart); I:=(grating_cent_start+grat_half_width,gstart); %defines start of grating
	grating_cent_end:=gend/gslope+r;
	J:=(grating_cent_end-grat_half_width,gend); K:=(grating_cent_end+grat_half_width,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); 
	U:=(diffract_y/gslope+r,diffract_y-r);
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.464102cm); %point on arc for nth order
	Qalt:=(diffract_y/gslope+1.5*r,diffract_y+3.25cm); %point on arc for nth order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	focus_x:=diffract_y/gslope+2*r/5; focus_y:=diffract_y-3.2cm;
	%V:=(diffract_y/gslope+2*r/5,diffract_y-3.2cm);
	V:=(focus_x,focus_y);
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%%for parallel grooves 
	%for i=gstart/gslope step d until gstart/gslope+2r:
	%	draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for radial grooves
	for i=0 step d until grat_half_width:
		draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	for i=0 step -d until -grat_half_width:
		draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	%draw G--F dashed withdots withpen pencircle scaled 0.5bp withcolor black;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P dashed withdots withpen pencircle scaled 0.5bp withcolor black;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	%mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	%mark_angle(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    %draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. U .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%draw E--F withpen pencircle scaled 0.5bp withcolor black; %arc radius
    %draw G--E withpen pencircle scaled 2bp withcolor black; %ray path

    %for diffracted arc
	%draw G--O dashed evenly withpen pencircle scaled 2bp withcolor black; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor black; %alpha/arc radius
	%draw G--Q withpen pencircle scaled 2bp withcolor black; %ray path for nth order
	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor black; %beta/arc radius
	drawdblarrow S--T withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	%draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; %0th order focus
	draw V withpen pencircle scaled 2.5bp; %telescope focus
	%draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp; %nth order focus

	incx1:=2cm; incy1:=1cm;
	draw (incx1,incy1) withpen pencircle scaled 2.5bp;
	draw (incx1,incy1)--O withcolor blue;
	rise1:=focus_y-incy1;
	run1:=focus_x-incx1;
	slope1:=rise1/run1;
	yint1:=focus_y-slope1*focus_x;
	%startx1:=0.5cm; starty1:=slope1*startx1+yint1;
	starty1:=-2.5cm; startx1:=starty1/slope1-yint1/slope1;
	draw (startx1,starty1)--(incx1,incy1) withcolor blue;
	draw (incx1,incy1)--V dashed evenly withcolor blue;
	draw (incx1,incy1)--Qalt withcolor green;

	incx2:=6.5cm; incy2:=0.5cm;
	draw (incx2,incy2) withpen pencircle scaled 2.5bp;
	draw (incx2,incy2)--O withcolor blue;
	rise2:=focus_y-incy2;
	run2:=focus_x-incx2;
	slope2:=rise2/run2;
	yint2:=focus_y-slope2*focus_x;
	%startx2:=6cm; starty2:=slope2*startx2+yint2;
	starty2:=-2.5cm; startx2:=starty2/slope2-yint2/slope2;
	draw (startx2,starty2)--(incx2,incy2) withcolor blue;
	draw (incx2,incy2)--V dashed evenly withcolor blue;
	draw (incx2,incy2)--Qalt withcolor green;

	draw Qalt withpen pencircle scaled 2.5bp; %nth order focus
	
	%labels
    %label.rt(btex $r$ etex scaled 1.5, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    %label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    %label.rt(btex $\alpha$ etex scaled 1.5, 0.65[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    %label.lft(btex $\alpha_{\text{nom}}$ etex scaled 1.5, 0.8[M,P]); 
    label.ulft(textext("$\alpha_{\text{nom}}$") scaled 1.5, 0.625[M,P]);


    label.urt(btex $n^{th}$ order etex scaled 1.5, (diffract_y/gslope+1.5*r,diffract_y+3.8cm));
	label.ulft(btex $0^{th}$ order etex scaled 1.5, (diffract_y/gslope+2*r/5,diffract_y+3.8cm));
	%label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	label.ulft(btex $(X_f,Y_f,0)$ etex scaled 1.1, O);
	label.urt(btex $(X_{f,n},Y_{f_n},Z_{f_n})$ etex scaled 1.1, Qalt);
	label.top(btex $\approx n \lambda/\theta_d$ etex scaled 1.25, 0.5[S,T]);
	label.lft(btex focus etex scaled 1.5, (focus_x,focus_y));
	%label.lft(btex $(X_f,-Y_f,0)$ etex scaled 1.1, (focus_x,focus_y-5mm));

	%draw axes
	px:=6cm;
	shiftx:=0.5cm;
	label.lft(btex $R_f$ etex scaled 1.5, 0.4[O,P]); 

	pair center_point,pointA,pointB,pointC;

	center_point:= (diffract_y/gslope+r,diffract_y); 
	pointA:=(diffract_y/gslope+r+1cm,diffract_y); pointB:=(diffract_y/gslope+r,diffract_y+1.5cm);
	%pointC:=(diffract_y/gslope+r+shiftx,diffract_y+gslope*shiftx);
	pointC:=(diffract_y/gslope+r-shiftx,diffract_y-gslope*shiftx);

	%center_point:= (r,0);
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

    label.urt(btex $x$ etex scaled 1.25,pointA);
    label.urt(btex $y$ etex scaled 1.25,pointB);
    label.rt(btex $z$ etex scaled 1.25,pointC);

    draw (2.15cm,-1.6cm)--(2.30cm,-1.6cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d = \theta_d \sqrt{x^2 + z^2}$ etex scaled 1.25, (3.50cm,-1.6cm));
	
endfig;

beginfig(44)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=1.25*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%%for parallel grooves 
	%for i=gstart/gslope step d until gstart/gslope+2r:
	%	draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for radial grooves
	for i=0 step d until r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	for i=0 step -d until -r:
		draw (gstart/gslope+r+i,gstart)--(gend/gslope+r+0.8*i,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--(0.3*diffract_y/gslope+r,0.3*diffract_y) withpen pencircle scaled 0.5bp withcolor green;
	draw G--(0.3*diffract_y/gslope+r,0.3*diffract_y) dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	%mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	%mark_angle_larger_radius(M,P,Q,2); %beta
	%mark_angle_larger_radius(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); %mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    %draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F withcolor 0.6*white; %reference line for angles for incidence
    %draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	%draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	%drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	%draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	%drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	%draw O withpen pencircle scaled 2.5bp; %draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    %label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    %label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    %label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    %label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
	%label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	%label.top(btex $n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(textext("$d(\vb{r}_g)$") scaled 1.75, (7.5cm,4.9cm));

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{d} (\vb{r}_g)$") scaled 1.75,pointA);
    label.top(textext("$\vu{s}$") scaled 1.75,pointB);
    label.rt(textext("$\vu{g} (\vb{r}_g)$")scaled 1.75,pointC);

    label.rt(textext("$\vb{k}_{\text{i}} (\vb{r}_g)$") scaled 1.75, 0.1[E,G]);
    label.lrt(textext("$\vb{k}_n (\vb{r}_g)$") scaled 1.75, 0.2[Q,G]);
    %label.lft(textext("$\vb{k}_0 (\vb{r}_g)$") scaled 1.75, 0.2[O,G]);
    label.lrt(btex incident etex scaled 1.75, E);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	%drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;

  	label.lft(textext("$I (\vb{r}_g)$")scaled 1.75, center_point);
	
endfig;

beginfig(45)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=5cm; gend:=9cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T;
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
	
	draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	draw G--F withpen pencircle scaled 0.5bp withcolor green;
	draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P withpen pencircle scaled 0.5bp withcolor green;
    draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	mark_angle_larger_radius(E,F,B,1); %mark_angle_larger_radius(D,E,F,1); %alpha
	mark_angle_larger_radius(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	draw E--F withpen pencircle scaled 0.5bp withcolor green; %arc radius
    drawarrow E--G withpen pencircle scaled 2.5bp withcolor green; %ray path

    %for diffracted arc
	drawarrow G--O dashed evenly withpen pencircle scaled 2.5bp withcolor green; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor green; %alpha/arc radius
	drawarrow G--Q withpen pencircle scaled 2.5bp withcolor green; %ray path for nth order

	draw G--Q--P withpen pencircle scaled 0.5bp withcolor green; %beta/arc radius
	drawdblarrow S--T dashed evenly withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; draw P withpen pencircle scaled 2.5bp; draw Q withpen pencircle scaled 2.5bp;
	
	%labels
    label.urt(btex $r$ etex scaled 1.75, 0.4[O,P]); label.ulft(btex $L$ etex scaled 1.75, 0.5[O,G]);  
    label.lft(btex $\gamma$ etex scaled 1.75, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.75, 0.52[R,G]);  
    label.rt(btex $\alpha$ etex scaled 1.75, 0.6[B,F]); label.rt(btex $\beta_n$ etex scaled 1.75, 0.55[M,P]);
    label.lft(btex $\alpha$ etex scaled 1.75, 0.6[M,P]);
    label.urt(btex $n^{th}$ order etex scaled 1.75, Q);
	label.ulft(btex $0^{th}$ order etex scaled 1.75, O);
	label.top(btex $n \lambda L/d$ etex scaled 1.75, 0.5[S,T]);

	draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $d$ etex scaled 1.75, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	%label.bot(btex $\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{1}$ etex scaled 2.0, (3cm,10cm));

  	%$\sin \left( \alpha \right) + \sin \left( \beta_n \right) = \frac{n \lambda}{d \sin \left( \gamma \right)}$

  	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC,pointD;
	%center_point:= (r,0); 
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    center_point:= (incx,incy);
    pointA:=(incx+0.75cm,incy); pointB:=(incx,incy+1cm); pointC:=(incx+shiftx,incy+gslope*shiftx); pointD:=(incx-shiftx,incy-gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    %drawarrow center_point--pointC withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointD
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	%label.rt(textext("$\vu{d} = \vu{x}$") scaled 1.75,pointA);
  	label.rt(textext("$\vu{x}$") scaled 1.75,pointA);
    %label.lft(textext("$\vu{s} = \vu{y}$") scaled 1.75,pointB);
    label.lft(textext("$\vu{y}$") scaled 1.75,pointB);
    %label.rt(textext("$\vu{g} = - \vu{z}$")scaled 1.75,pointC);
    label.lft(textext("$\vu{z}$")scaled 1.75,pointD);

    label.rt(textext("$\vb{k}_{\text{i}}$")scaled 1.75, 0.2[E,G]);
    label.lrt(textext("$\vb{k}_n$")scaled 1.75, 0.2[Q,G]);
    label.lft(textext("$\vb{k}_0$")scaled 1.75, 0.2[O,G]);

    %draw (7.12cm,4.9cm)--(7.28cm,4.9cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d$ etex scaled 1.25, 0.5[(7.12cm,4.9cm),(7.28cm,4.9cm)]);

  	drawarrow G--Q withpen pencircle scaled 0.5bp; %ray path for nth order
  	drawarrow G--O dashed evenly withpen pencircle scaled 0.5bp; %ray path for 0 order
  	drawarrow E--G withpen pencircle scaled 0.5bp; %ray path
  	draw G withpen pencircle scaled 2.5bp;
	
endfig;

beginfig(46)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	%gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x
	gstart:=-1.5cm; gend:=gstart+6cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, Qalt, R, S, T, U, V;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	grat_half_width:=0.8*r;
	grating_cent_start:=gstart/gslope+r;
	H:=(grating_cent_start-grat_half_width,gstart); I:=(grating_cent_start+grat_half_width,gstart); %defines start of grating
	grating_cent_end:=gend/gslope+r;
	J:=(grating_cent_end-grat_half_width,gend); K:=(grating_cent_end+grat_half_width,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); 
	U:=(diffract_y/gslope+r,diffract_y-r);
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.464102cm); %point on arc for nth order
	Qalt:=(diffract_y/gslope+1.5*r,diffract_y+3.25cm); %point on arc for nth order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	focus_x:=diffract_y/gslope+2*r/5; focus_y:=diffract_y-3.2cm;
	%V:=(diffract_y/gslope+2*r/5,diffract_y-3.2cm);
	V:=(focus_x,focus_y);
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=-0.25*gstart/gslope step d until gstart/gslope+1.8*r:
	%for i=1 step d until grat_half_width:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	%%for radial grooves
	%for i=0 step d until grat_half_width:
	%	draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for i=0 step -d until -grat_half_width:
	%	draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;

	%for groove direction
	%draw G--F dashed withdots withpen pencircle scaled 0.5bp withcolor black;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P dashed withdots withpen pencircle scaled 0.5bp withcolor black;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	%mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	%mark_angle(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    %draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. U .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%draw E--F withpen pencircle scaled 0.5bp withcolor black; %arc radius
    %draw G--E withpen pencircle scaled 2bp withcolor black; %ray path

    %for diffracted arc
	%draw G--O dashed evenly withpen pencircle scaled 2bp withcolor black; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor black; %alpha/arc radius
	%draw G--Q withpen pencircle scaled 2bp withcolor black; %ray path for nth order
	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor black; %beta/arc radius
	%drawdblarrow S--T withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	%draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; %0th order focus
	draw V withpen pencircle scaled 2.5bp; %telescope focus
	%draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp; %nth order focus

	incx1:=2cm; incy1:=1cm;
	draw (incx1,incy1) withpen pencircle scaled 2.5bp;
	draw (incx1,incy1)--O withcolor blue;
	rise1:=focus_y-incy1;
	run1:=focus_x-incx1;
	slope1:=rise1/run1;
	yint1:=focus_y-slope1*focus_x;
	%startx1:=0.5cm; starty1:=slope1*startx1+yint1;
	starty1:=-2.5cm; startx1:=starty1/slope1-yint1/slope1;
	draw (startx1,starty1)--(incx1,incy1) withcolor blue;
	draw (incx1,incy1)--V dashed evenly withcolor blue;
	%draw (incx1,incy1)--Qalt withcolor green;

	incx2:=6.5cm; incy2:=0.5cm;
	draw (incx2,incy2) withpen pencircle scaled 2.5bp;
	draw (incx2,incy2)--O withcolor blue;
	rise2:=focus_y-incy2;
	run2:=focus_x-incx2;
	slope2:=rise2/run2;
	yint2:=focus_y-slope2*focus_x;
	%startx2:=6cm; starty2:=slope2*startx2+yint2;
	starty2:=-2.5cm; startx2:=starty2/slope2-yint2/slope2;
	draw (startx2,starty2)--(incx2,incy2) withcolor blue;
	draw (incx2,incy2)--V dashed evenly withcolor blue;
	%draw (incx2,incy2)--Qalt withcolor green;

	%draw Qalt withpen pencircle scaled 2.5bp; %nth order focus
	
	%labels
    label.lft(btex $R_f$ etex scaled 1.5, 0.4[O,P]); 
    %label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    %label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    %label.rt(btex $\alpha$ etex scaled 1.5, 0.65[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    %label.lft(btex $\alpha_{\text{nom}}$ etex scaled 1.5, 0.8[M,P]); 
    label.ulft(textext("$\alpha_{\text{nom}}$") scaled 1.5, 0.625[M,P]);

    %label.urt(btex $n^{th}$ order etex scaled 1.5, (diffract_y/gslope+1.5*r,diffract_y+3.8cm));
	label.ulft(btex $0^{th}$ order etex scaled 1.5, (diffract_y/gslope+2*r/5,diffract_y+3.8cm));
	%label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	label.ulft(btex $(X_f,Y_f,0)$ etex scaled 1.1, O);
	%label.urt(btex $(X_{f,n},Y_{f_n},Z_{f_n})$ etex scaled 1.1, Qalt);
	%label.top(btex $\approx n \lambda/\theta_d$ etex scaled 1.25, 0.5[S,T]);
	label.lft(btex focus etex scaled 1.5, (focus_x,focus_y));
	label.urt(btex $(X_f,-Y_f,0)$ etex scaled 1.1, (focus_x,focus_y));

	%draw axes
	px:=6cm;
	shiftx:=0.5cm;

	pair center_point,pointA,pointB,pointC;

	center_point:= (diffract_y/gslope+r,diffract_y); 
	pointA:=(diffract_y/gslope+r+1cm,diffract_y); pointB:=(diffract_y/gslope+r,diffract_y+1.5cm);
	%pointC:=(diffract_y/gslope+r+shiftx,diffract_y+gslope*shiftx);
	pointC:=(diffract_y/gslope+r-shiftx,diffract_y-gslope*shiftx);

	%center_point:= (r,0);
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

    label.urt(btex $x$ etex scaled 1.25,pointA);
    label.urt(btex $y$ etex scaled 1.25,pointB);
    label.rt(btex $z$ etex scaled 1.25,pointC);

    draw (2.15cm,-1.6cm)--(2.30cm,-1.6cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d = \theta_d \sqrt{x^2 + z^2}$ etex scaled 1.25, (3.50cm,-1.6cm));
  	label.bot(btex $d$ etex scaled 1.25, (2.2cm,-1.6cm));
	
endfig;

beginfig(47)
	r:=4cm; %radius of diffraction arc
	incx:=7cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	%gstart:=5cm; gend:=11cm; %where the front end of the grating starts/ends in x
	gstart:=-1.5cm; gend:=gstart+6cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, Qalt, R, S, T, U, V;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	grat_half_width:=0.8*r;
	grating_cent_start:=gstart/gslope+r;
	H:=(grating_cent_start-grat_half_width,gstart); I:=(grating_cent_start+grat_half_width,gstart); %defines start of grating
	grating_cent_end:=gend/gslope+r;
	J:=(grating_cent_end-grat_half_width,gend); K:=(grating_cent_end+grat_half_width,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); N:=(diffract_y/gslope+2r,diffract_y); 
	U:=(diffract_y/gslope+r,diffract_y-r);
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+2*r/5,diffract_y+3.2cm); %point on arc for 0 order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.5*r,diffract_y+3.464102cm); %point on arc for nth order
	Qalt:=(diffract_y/gslope+1.5*r,diffract_y+3.25cm); %point on arc for nth order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement
	focus_x:=diffract_y/gslope+2*r/5; focus_y:=diffract_y-3.2cm;
	%V:=(diffract_y/gslope+2*r/5,diffract_y-3.2cm);
	V:=(focus_x,focus_y);
	
	%draw L--H dashed withdots withpen pencircle scaled 0.8bp; draw N--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	%draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)
	
	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%%for parallel grooves 
	%for i=-0.25*gstart/gslope step d until gstart/gslope+1.8*r:
	%%for i=1 step d until grat_half_width:
	%		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	%endfor;
	%for radial grooves
	for i=0 step d until grat_half_width:
		draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;
	for i=0 step -d until -grat_half_width:
		draw (gstart/gslope+r+i,gstart)--P withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%for groove direction
	%draw G--F dashed withdots withpen pencircle scaled 0.5bp withcolor black;
	%draw G--F dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;
	draw G--P dashed withdots withpen pencircle scaled 0.5bp withcolor black;
    %draw G--P dashed evenly withpen pencircle scaled 0.5bp withcolor 0.4white;

	%draw some angles
	%mark_angle_larger_radius(E,F,B,1); %mark_angle(D,E,F,1); %alpha
	%mark_angle(M,P,Q,2); %beta
	mark_angle_larger_radius(O,P,M,1); %alpha
	%mark_angle_larger_larger_larger_radius(E,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma
	
	%arcs
    %draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc
    %for point of reference
    %draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. U .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%draw E--F withpen pencircle scaled 0.5bp withcolor black; %arc radius
    %draw G--E withpen pencircle scaled 2bp withcolor black; %ray path

    %for diffracted arc
	%draw G--O dashed evenly withpen pencircle scaled 2bp withcolor black; %ray path for 0 order
	draw O--P dashed evenly withpen pencircle scaled 0.5bp withcolor black; %alpha/arc radius
	%draw G--Q withpen pencircle scaled 2bp withcolor black; %ray path for nth order
	%draw G--Q--P withpen pencircle scaled 0.5bp withcolor black; %beta/arc radius
	%drawdblarrow S--T withpen pencircle scaled 0.5bp;
    
	%mark a few important points
	%draw E withpen pencircle scaled 2.5bp; %draw F withpen pencircle scaled 2.5bp; 
	%draw G withpen pencircle scaled 2.5bp;
	draw O withpen pencircle scaled 2.5bp; %0th order focus
	draw V withpen pencircle scaled 2.5bp; %telescope focus
	%draw P withpen pencircle scaled 2.5bp; 
	%draw Q withpen pencircle scaled 2.5bp; %nth order focus

	incx1:=2cm; incy1:=1cm;
	draw (incx1,incy1) withpen pencircle scaled 2.5bp;
	draw (incx1,incy1)--O withcolor blue;
	rise1:=focus_y-incy1;
	run1:=focus_x-incx1;
	slope1:=rise1/run1;
	yint1:=focus_y-slope1*focus_x;
	%startx1:=0.5cm; starty1:=slope1*startx1+yint1;
	starty1:=-2.5cm; startx1:=starty1/slope1-yint1/slope1;
	draw (startx1,starty1)--(incx1,incy1) withcolor blue;
	draw (incx1,incy1)--V dashed evenly withcolor blue;
	%draw (incx1,incy1)--Qalt withcolor green;

	incx2:=6.5cm; incy2:=0.5cm;
	draw (incx2,incy2) withpen pencircle scaled 2.5bp;
	draw (incx2,incy2)--O withcolor blue;
	rise2:=focus_y-incy2;
	run2:=focus_x-incx2;
	slope2:=rise2/run2;
	yint2:=focus_y-slope2*focus_x;
	%startx2:=6cm; starty2:=slope2*startx2+yint2;
	starty2:=-2.5cm; startx2:=starty2/slope2-yint2/slope2;
	draw (startx2,starty2)--(incx2,incy2) withcolor blue;
	draw (incx2,incy2)--V dashed evenly withcolor blue;
	%draw (incx2,incy2)--Qalt withcolor green;

	%draw Qalt withpen pencircle scaled 2.5bp; %nth order focus
	
	%labels
    label.lft(btex $R_f$ etex scaled 1.5, 0.4[O,P]); 
    %label.ulft(btex $L$ etex scaled 1.5, 0.5[O,G]);  
    %label.lft(btex $\gamma$ etex scaled 1.5, 0.33[E,G]); label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    %label.rt(btex $\alpha$ etex scaled 1.5, 0.65[B,F]); label.rt(btex $\beta$ etex scaled 1.5, 0.8[M,P]);
    %label.lft(btex $\alpha_{\text{nom}}$ etex scaled 1.5, 0.8[M,P]); 
    label.ulft(textext("$\alpha_{\text{nom}}$") scaled 1.5, 0.625[M,P]);

    %label.urt(btex $n^{th}$ order etex scaled 1.5, (diffract_y/gslope+1.5*r,diffract_y+3.8cm));
	label.ulft(btex $0^{th}$ order etex scaled 1.5, (diffract_y/gslope+2*r/5,diffract_y+3.8cm));
	%label.top(btex $n \lambda L/d$ etex scaled 1.5, 0.5[S,T]);
	label.ulft(btex $(X_f,Y_f,0)$ etex scaled 1.1, O);
	%label.urt(btex $(X_{f,n},Y_{f_n},Z_{f_n})$ etex scaled 1.1, Qalt);
	%label.top(btex $\approx n \lambda/\theta_d$ etex scaled 1.25, 0.5[S,T]);
	label.lft(btex focus etex scaled 1.5, (focus_x,focus_y));
	label.urt(btex $(X_f,-Y_f,0)$ etex scaled 1.1, (focus_x,focus_y));

	%draw axes
	px:=6cm;
	shiftx:=0.5cm;

	pair center_point,pointA,pointB,pointC;

	center_point:= (diffract_y/gslope+r,diffract_y); 
	pointA:=(diffract_y/gslope+r+1cm,diffract_y); pointB:=(diffract_y/gslope+r,diffract_y+1.5cm);
	%pointC:=(diffract_y/gslope+r+shiftx,diffract_y+gslope*shiftx);
	pointC:=(diffract_y/gslope+r-shiftx,diffract_y-gslope*shiftx);

	%center_point:= (r,0);
    %pointA:=(r+1cm,0); pointB:=(r,2cm); pointC:=(r+shiftx,gslope*shiftx);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

    label.urt(btex $x$ etex scaled 1.25,pointA);
    label.urt(btex $y$ etex scaled 1.25,pointB);
    label.rt(btex $z$ etex scaled 1.25,pointC);

    draw (2.15cm,-1.6cm)--(2.30cm,-1.6cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $d = \theta_d \sqrt{x^2 + z^2}$ etex scaled 1.25, (3.50cm,-1.6cm));
  	label.bot(btex $d$ etex scaled 1.25, (2.2cm,-1.6cm));
	
endfig;

beginfig(48)
    pair A, B, C;
    A:=(0,0); B:=(10cm,0); C:=(0,5cm);
    draw A--B--C--cycle; 
    mark_angle(C,B,A,1);

    pair D, E, F, G, H, I, J;
    D:=(0.2cm,4.36cm); E:=(2cm,4cm); F:=(4cm,3.6cm);
    G:=(0.25cm,4cm); H:=(5cm,4cm); 
    I:=(5.0cm,4.20657cm); J:=(0.25cm,4.875cm);
    %draw D--(10.4615cm,2.3077cm) dashed evenly withpen pencircle scaled 0.5bp withcolor blue;
    draw D--(10.4615cm,2.3077cm) withpen pencircle scaled 1.0bp withcolor blue;
    draw D--F withpen pencircle scaled 1bp withcolor blue;
    draw J--E withpen pencircle scaled 1bp withcolor green;
    %draw E--I withpen pencircle scaled 1bp withcolor green;
    draw E--(11cm,5cm) withpen pencircle scaled 1bp withcolor green;
    draw G--H dashed evenly withpen pencircle scaled 0.25bp;
    draw E--(2cm,0) dashed evenly withpen pencircle scaled 0.25bp;
    mark_angle(C,E,G,1); mark_angle_alt(B,E,H,1); 
    mark_angle(I,E,F,2); 
    mark_angle_larger_larger_radius(F,E,H,3);
    mark_angle_larger_radius(B,E,F,2); mark_angle_larger_radius(C,E,D,2);
    mark_angle_larger_radius_alt(G,E,D,3);
    %mark_angle_larger_larger_larger_radius_alt(I,E,H,4);
    mark_angle_larger_larger_larger_radius_alt((11cm,5cm),E,H,4);
	mark_right_angle(B, A, C);
    mark_right_angle(D, (10.4615cm,2.3077cm), (11cm,5cm) );

    mark_right_angle(G, E, (2cm,0cm));

    %label.rt(textext("$\eta"), (3.25cm,3.5cm));
    %label.bot(textext("$\eta$"), (3.25cm,3.5cm));

    drawdblarrow (0,-5mm)--(10cm,-5mm) withpen pencircle scaled 0.5bp;

    draw (6.5cm,6.4cm)--(7cm,6.4cm) withpen pencircle scaled 2bp withcolor green;
    label.rt(textext("$0^{\text{th}}$-order reflection"), (7cm,6.4cm));
    draw (1.0cm,6.4cm)--(1.5cm,6.4cm) withpen pencircle scaled 2bp withcolor blue;
    label.rt(textext("grating orientation"), (1.6cm,6.4cm));

    label.rt(textext("$\theta \equiv 4 \alpha_T - \eta$: grating pitch angle"), (-0.5cm,5.65cm));
    label.rt(textext("$\eta$: grating graze angle"), (1.25cm,6.05cm));
    label.rt(textext("$L$: grating center to focus"), (6.75cm,6.05cm));
    label.rt(textext("$\eta' \equiv \eta - \theta$: reflection angle rel.~to axis"), (5.4cm,5.65cm));

    %%label.top(textext("$4 \alpha_T = \eta + \theta$"), (7.25cm,4.5cm));
    %%label.top(textext("$\eta = \eta' + \theta$"), (7.25cm,4cm));

    label.bot(textext("$\eta$"), (3.25cm,3.8cm));
    label.rt(textext("$\theta$"), (3.7cm,3.8cm));
    label.rt(textext("$\eta'$"), (4.9cm,4.15cm));

    draw (10cm,0) withpen pencircle scaled 3bp;
    draw (2cm,0) withpen pencircle scaled 3bp;
    draw (0,0) withpen pencircle scaled 3bp;
    draw E withpen pencircle scaled 3bp;
	draw (10.4615cm,2.3077cm) withpen pencircle scaled 3bp;

    draw (11cm,5cm) withpen pencircle scaled 3bp;
    draw (10cm,0)--(11cm,5cm) dashed evenly withpen pencircle scaled 0.5bp;

    label.bot(textext("$Z_i = 0$"), (10cm,0cm));
    label.bot(textext("$Z_g$"), (2cm,0cm));
    label.bot(textext("$Z_c$"), (0cm,0cm));
    label.lft(textext("$R_c$"), 0.5[A,C]);

    label.top(textext("$4 \alpha_T$"), 0.9[A,B]);

    label.bot(textext("$\Delta Z_i$"), (5cm,-5mm));

    label.rt(textext("groove hub"), (10.4615cm,2.3077cm));
    label.rt(textext("telescope focus"), (10cm,0));
    label.rt(textext("$0^{\text{th}}$ order"), (11cm,5cm));
    %label.urt(textext("grating"), E);

    label.bot(textext("$L$"), 0.5[E,(10cm,0cm)]);
    label.top(textext("$L$"), 0.5[E,(11cm,5cm)]);
    label.urt(textext("$r_g$"), 0.6[D,(10.4615cm,2.3077cm)]);

    label.rt(textext("$r_g$: groove convergence length (from grating center to hub)"), (2cm,-1.5cm));

endfig;

beginfig(49)
    pair A, B, C;
    A:=(0,0); B:=(10cm,0); C:=(0,5cm);
    draw A--B--C--cycle; 
    mark_angle(C,B,A,1);

    pair D, E, F, G, H, I, J;
    D:=(0.2cm,4.36cm); E:=(2cm,4cm); F:=(4cm,3.6cm);
    G:=(0.25cm,4cm); H:=(5cm,4cm); 
    I:=(5.0cm,4.20657cm); J:=(0.25cm,4.875cm);
    %draw D--(10.4615cm,2.3077cm) dashed evenly withpen pencircle scaled 0.5bp withcolor blue;
    draw D--(10.4615cm,2.3077cm) withpen pencircle scaled 1.0bp withcolor blue;
    draw D--F withpen pencircle scaled 1bp withcolor blue;
    draw J--E withpen pencircle scaled 1bp withcolor green;
    %draw E--I withpen pencircle scaled 1bp withcolor green;
    draw E--(11cm,5cm) withpen pencircle scaled 1bp withcolor green;
    draw G--H dashed evenly withpen pencircle scaled 0.25bp;
    draw E--(2cm,0) dashed evenly withpen pencircle scaled 0.25bp;
    mark_angle(C,E,G,1); mark_angle_alt(B,E,H,1); 
    mark_angle(I,E,F,2); 
    mark_angle_larger_larger_radius(F,E,H,3);
    mark_angle_larger_radius(B,E,F,2); mark_angle_larger_radius(C,E,D,2);
    mark_angle_larger_radius_alt(G,E,D,3);
    %mark_angle_larger_larger_larger_radius_alt(I,E,H,4);
    mark_angle_larger_larger_larger_radius_alt((11cm,5cm),E,H,4);
	mark_right_angle(B, A, C);
    mark_right_angle(D, (10.4615cm,2.3077cm), (11cm,5cm) );

    mark_right_angle(G, E, (2cm,0cm));

    %label.rt(textext("$\eta"), (3.25cm,3.5cm));
    %label.bot(textext("$\eta$"), (3.25cm,3.5cm));

    drawdblarrow (0,-5mm)--(10cm,-5mm) withpen pencircle scaled 0.5bp;

    %draw (6.5cm,6.4cm)--(7cm,6.4cm) withpen pencircle scaled 2bp withcolor green;
    %label.rt(textext("$0^{\text{th}}$-order reflection"), (7cm,6.4cm));
    %draw (1.0cm,6.4cm)--(1.5cm,6.4cm) withpen pencircle scaled 2bp withcolor blue;
    %label.rt(textext("grating orientation"), (1.6cm,6.4cm));

    %label.rt(textext("$\theta \equiv 4 \alpha_T - \eta$: grating pitch angle"), (-0.5cm,5.65cm));
    %label.rt(textext("$\eta$: grating graze angle"), (1.25cm,6.05cm));
    %label.rt(textext("$L$: grating center to focus"), (6.75cm,6.05cm));
    %label.rt(textext("$\eta' \equiv \eta - \theta$: reflection angle rel.~to axis"), (5.4cm,5.65cm));

    %%label.top(textext("$4 \alpha_T = \eta + \theta$"), (7.25cm,4.5cm));
    %%label.top(textext("$\eta = \eta' + \theta$"), (7.25cm,4cm));

    label.bot(textext("$\eta$"), (3.25cm,3.8cm));
    label.rt(textext("$\theta$"), (3.7cm,3.8cm));
    label.rt(textext("$\eta'$"), (4.9cm,4.15cm));

    draw (10cm,0) withpen pencircle scaled 3bp;
    draw (2cm,0) withpen pencircle scaled 3bp;
    draw (0,0) withpen pencircle scaled 3bp;
    draw E withpen pencircle scaled 3bp;
	draw (10.4615cm,2.3077cm) withpen pencircle scaled 3bp;

    draw (11cm,5cm) withpen pencircle scaled 3bp;
    draw (10cm,0)--(11cm,5cm) dashed evenly withpen pencircle scaled 0.5bp;

    label.bot(textext("$Z_i = 0$"), (10cm,0cm));
    label.bot(textext("$Z_g$"), (2cm,0cm));
    label.bot(textext("$Z_c$"), (0cm,0cm));
    label.lft(textext("$R_c$"), 0.5[A,C]);

    label.top(textext("$4 \alpha_T$"), 0.9[A,B]);

    label.bot(textext("$\Delta Z_i$"), (5cm,-5mm));

    %label.rt(textext("groove hub"), (10.4615cm,2.3077cm));
    %label.rt(textext("telescope focus"), (10cm,0));
    %label.rt(textext("$0^{\text{th}}$ order"), (11cm,5cm));
    %%label.urt(textext("grating"), E);

    label.bot(textext("$L$"), 0.5[E,(10cm,0cm)]);
    label.top(textext("$L$"), 0.5[E,(11cm,5cm)]);
    label.urt(textext("$r_g$"), 0.6[D,(10.4615cm,2.3077cm)]);

    %label.rt(textext("$r_g$: groove convergence length (from grating center to hub)"), (2cm,-1.5cm));

    grat_cent_x:=10.4615cm; grat_cent_y:=2.3077cm; grat_radius:=8.6291cm;
    %draw (-grat_radius+grat_cent_x,grat_cent_y) .. (grat_cent_x,grat_radius+grat_cent_y) .. (grat_radius+grat_cent_x,grat_cent_y);
    draw (grat_cent_x,grat_cent_y-grat_radius) .. (-grat_radius+grat_cent_x,grat_cent_y) .. (grat_cent_x,grat_radius+grat_cent_y);

endfig;

beginfig(50)
	r:=4cm; %radius of diffraction arc
	incx:=10cm; incy:=2.0cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=1.5cm; gend:=2.5cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, Ba, C, D, E, Ea, F, G, H, I, J, K, L, M, Ma, N, O, Oa, P, Q, Qa, R, S, T;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.6*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	Ea:=(r-arc_inc_x,3.2cm); %position of ray on arc
	F:=(r,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	L:=(diffract_y/gslope,diffract_y); M:=(diffract_y/gslope+r,diffract_y+r); Ma:=(diffract_y/gslope+r,diffract_y-r); N:=(diffract_y/gslope+2r,diffract_y); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+3.5*r/5,diffract_y+3.8cm); %point on arc for nth order   
	Oa:=(diffract_y/gslope+3.5*r/5,diffract_y-3.8cm); %point on arc for nth order                                          
	P:=(diffract_y/gslope+r,diffract_y); %center of arc
	Q:=(diffract_y/gslope+1.6*r,diffract_y+3.2cm); %point on arc for 0th order %3.464102cm
	Qa:=(diffract_y/gslope+1.6*r,diffract_y-3.2cm); %point on arc for 0th order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement

	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%diffractd arcs
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
    draw Ma--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. Ma .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%wave vectors
	drawarrow Ea--G dashed evenly withpen pencircle scaled 1.5bp; %indicent ray path
	%drawarrow G--Q dashed evenly withpen pencircle scaled 1.5bp; %ray path for 0th order (refl)
	drawarrow G--Qa dashed evenly withpen pencircle scaled 1.5bp withcolor 0.5*white; % withcolor 0.5*white; %ray path for 0th order (trans)
	drawarrow G--O withpen pencircle scaled 1.5bp; %ray path for nth order (refl)
	drawarrow G--Oa withpen pencircle scaled 1.5bp withcolor 0.5*white; %ray path for nth order (trans)

	draw F--P withcolor 0.5*white;

	%draw Ea--Qa;

	draw Ea--F withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius
	draw O--P withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius
	draw Qa--P withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius

	mark_angle_larger_radius(Ea,F,B,1); %alpha incident
	mark_angle_larger_radius(Qa,P,Ma,1); %alpha direct thru
	mark_angle_larger_radius(M,P,O,2); %beta
	mark_angle_larger_larger_larger_radius(Ea,G,F,3); mark_angle_larger_larger_larger_radius(O,G,P,3); %gamma

	
   	draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc

endfig;

beginfig(51)
	r:=4cm; %radius of diffraction arc
	incx:=10cm; incy:=2.0cm; %where the ray strikes the grating (absolute coordinates)
	gslope:=incy/(incx-r); %slope of groove direction
	diffract_y:=2*incy; %y position of second (diffracted arc)
	gstart:=2.75cm; gend:=3.25cm; %where the front end of the grating starts/ends in x

	%define a bunch of points for the drawing
	pair A, B, Ba, C, D, E, Ea, F, G, H, I, J, K, L, M, Ma, N, O, Oa, P, Q, Qa, R, S, T, Ored, Oblue, Ogreen;
	A:=(0,0.25*r); B:=(r,r+0.1*r); Ba:=(r,-r); C:=(2r,0); %defining points for incidence arc
	arc_inc_x:=0.75*r;
	D:=(r+arc_inc_x,0); %x-position of ray on arc (but on the bottom)
	E:=(r+arc_inc_x,3.2cm); %position of ray on arc
	Ea:=(r-arc_inc_x,3.1cm); %position of ray on arc
	F:=(r,+0.125*r); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy+0.125*r);
	%H:=(gstart/gslope-0.25*r,gstart); I:=(gstart/gslope+2r-0.25*r,gstart-0.25*r); %defines start of grating
	%J:=(gend/gslope-0.25*r,gend); K:=(gend/gslope+2r-0.25*r,gend-0.25*r); %defines end of grating
	H:=(gstart/gslope-0.75*r+1.25*d,gstart-0.125*gstart/gslope+0.25*r); I:=(gstart/gslope-0.75*r+1.25*d+2*r,gstart-0.125*gstart/gslope); %defines start of grating
	J:=(gstart/gslope+gend/gslope-gstart/gslope-0.75*r+1.25*d,gend-0.125*gstart/gslope+0.25*r); K:=(gstart/gslope+gend/gslope-gstart/gslope-0.75*r+1.25*d+2*r,gend-0.125*gstart/gslope); %defines end of grating
	L:=(diffract_y/gslope,diffract_y+0.25*r); M:=(diffract_y/gslope+r,diffract_y+r+0.1*r); 
	Ma:=(diffract_y/gslope+r,diffract_y-r+0.125*r); N:=(diffract_y/gslope+2r,diffract_y); 
	
	%defining points for diffracted arc
	O:=(diffract_y/gslope+3.5*r/5,diffract_y+4.25cm); %point on arc for nth order   
	Oa:=(diffract_y/gslope+3.5*r/5,diffract_y-3.55cm); %point on arc for nth order                                          
	P:=(diffract_y/gslope+r,diffract_y+0.125*r); %center of arc
	Q:=(diffract_y/gslope+1.6*r,diffract_y+3.6cm); %point on arc for 0th order %3.464102cm
	Qa:=(diffract_y/gslope+1.78*r,diffract_y-2.1cm); %point on arc for 0th order
	R:=(diffract_y/gslope+2*r/5,diffract_y);
	S:=(diffract_y/gslope+2*r/5,diffract_y+4.5cm); T:=(diffract_y/gslope+3*r/2,diffract_y+4.5cm); %for x measurement

	Ored:=(diffract_y/gslope+2.5*r/5,diffract_y+3.9cm);
	Ogreen:=(diffract_y/gslope+3.5*r/5,diffract_y+4.25cm);
	Oblue:=(diffract_y/gslope+4.5*r/5,diffract_y+4.38cm);

	%draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	draw J--K withpen pencircle scaled 1bp withcolor 0.6*white; %end of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	%for parallel grooves 
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i-0.75*r+1.25*d,gstart-0.125*i+0.25*r)--(i+gend/gslope-gstart/gslope-0.75*r+1.25*d,gend-0.125*i+0.25*r) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%diffractd arcs
    draw B--F withcolor 0.6*white; %reference line for angles for incidence
    draw M--P withcolor 0.6*white; %reference line for angles for diffraction
    draw Ma--P withcolor 0.6*white; %reference line for angles for diffraction
	draw L .. M .. N--cycle withcolor 0.6*white; %draw the diffracted arc
	draw L .. Ma .. N--cycle withcolor 0.6*white; %draw the diffracted arc

	%wave vectors
	drawarrow Ea--G dashed evenly withpen pencircle scaled 1.5bp; %indicent ray path
	%drawarrow G--Q dashed evenly withpen pencircle scaled 1.5bp; %ray path for 0th order (refl)
	drawarrow G--Qa dashed evenly withpen pencircle scaled 1.5bp withcolor 0.5*white; % withcolor 0.5*white; %ray path for 0th order (trans)
	drawarrow G--O withpen pencircle scaled 1.5bp; %ray path for nth order (refl)
	%drawarrow G--Oa withpen pencircle scaled 1.5bp withcolor 0.5*white; %ray path for nth order (trans)
	drawarrow G--(incx+1.5cm,incy+2.9mm) withpen pencircle scaled 1.5bp; %grating vector

	drawarrow G--Ored withcolor red withpen pencircle scaled 1.5bp; %ray path for nth order (refl)
	drawarrow G--Ogreen withcolor green withpen pencircle scaled 1.5bp; %ray path for nth order (refl)
	drawarrow G--Oblue withcolor blue withpen pencircle scaled 1.5bp; %ray path for nth order (refl)

	draw F--P withcolor 0.5*white;

	%draw Ea--Qa;

	draw Ea--F withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius
	draw O--P withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius
	draw Qa--P withpen pencircle scaled 0.5bp withcolor 0.5*white; %arc radius

	mark_angle_larger_radius(Ea,F,B,1); %alpha incident
	mark_angle_larger_radius(Qa,P,Ma,1); %alpha direct thru
	mark_angle_larger_radius(M,P,O,2); %beta
	mark_angle_larger_larger_radius(Ea,G,F,3); mark_angle_larger_larger_radius(O,G,P,3); %gamma

	label.llft(btex $\gamma$ etex scaled 1.5, (incx-0.45*r,incy+0.1*r)); %label.rt(btex $\gamma$ etex scaled 1.5, 0.52[R,G]);  
    %label.lft(btex $\theta$ etex scaled 1.5, 0.6[B,F]); 
    %label.ulft(textext("$\theta_{\text{i}}$") scaled 1.5, 0.6[B,F]);
    label.ulft(textext("$\alpha$") scaled 1.5, 0.6[B,F]);

    label.urt(btex $\beta_m$ etex scaled 1.5, (15.3cm,6.25cm)); %label.ulft(btex $\beta_m$ etex scaled 1.5, 0.55[M,P]);

   	draw A .. B .. C--cycle withcolor 0.6*white; %draw the incidence arc

   	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;

    center_point:= (incx,incy-0.35*r);
    pointA:=(incx+0.75cm,incy-1.1mm-0.35*r); pointB:=(incx,incy+0.8cm-0.35*r); pointC:=(incx+shiftx*2.25,incy+gslope*shiftx*2.25-0.35*r);

    drawarrow center_point--pointA
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointB
            withpen pencircle scaled 0.75bp withcolor 0.3white;
    drawarrow center_point--pointC
            withpen pencircle scaled 0.75bp withcolor 0.3white;

  	label.rt(textext("$\vu{d}$") scaled 1.75,pointA);
    label.top(textext("$\vu{n}$") scaled 1.75,pointB);
    label.urt(textext("$\vu{g}$")scaled 1.75,pointC);
    label.rt(textext("$\vb{K}$") scaled 1.75,(incx+0.75cm,incy));%(incx+1.5cm,incy+2.9mm) 

    label.top(textext("$\vb{k}_{\text{i}}$") scaled 1.75, Ea);
    %label.ulft(textext("$\vb{k}_{\text{i}}$") scaled 1.75, 0.5[Ea,G]);
    %label.lrt(textext("$\vb{k}_m$") scaled 1.75, 0.2[Q,G]);
    %label.ulft(textext("$\vb{k}_m$") scaled 1.75, 0.2[O,G]);

    %label.ulft(textext("$\vb{k}_m \! (\lambda_1)$") scaled 1.5, Ored);
    %label.top(textext("$\vb{k}_m \! (\lambda_2)$") scaled 1.5, Ogreen);
    %label.urt(textext("$\vb{k}_m \! (\lambda_3)$") scaled 1.5, Oblue);

    label.top(textext("$\vb{k}_m \! (\lambda)$") scaled 1.75, Ogreen);

    label.top(textext("$ \left( \vb{k}_m - \vb{k}_{\text{i}} \right) \cdot \vu{d} = m K \quad \left( \vb{k}_m - \vb{k}_{\text{i}} \right) \cdot \vu{g} = 0$") scaled 1.5, (r,7.5cm));

    label.top(textext("$ \implies \sin \left( \alpha \right) + \sin \left( \beta_m \right) = \frac{m \lambda}{p \sin \left( \gamma \right)}$") scaled 1.5, (r,6.1cm));

    label.rt(textext("$\vb{K} \equiv \frac{2 \pi}{p} \vu{d}$") scaled 1.75,(incx+2.75cm,incy-3mm-0.5*r));

    %picture P;
	%P = btex $\beta$ etex;
	%draw P shifted Ored withcolor red;

endfig;

beginfig(52)
	h:=3cm; w:=15cm;
    pair A, B, C, D, E, F, G;
    A:=(0,0); B:=(w,0); C:=(0,h);
    D:=(0.5*w,0.5*h); E:=(0.5*w,0); F:=(0.25*w,0.75*h); G:=(0.25*w,0);
    draw A--B--C--cycle;
    fill A--B--C--cycle withcolor .8 white;

    draw D--E;
    fill D--E--B--cycle withcolor white;
    draw F--G dashed evenly;

    mark_angle_larger_radius(A,B,C,1);
    label.ulft(textext("$\theta_w$") scaled 1, (13.7cm,-0.5mm));
    label.rt(textext("$s_-$") scaled 1, 0.5[D,E]);
    label.rt(textext("$s_c$") scaled 1, 0.5[F,G]);
    label.rt(textext("$s_+$") scaled 1, 0.5[A,C]);

    drawdblarrow (0,-1mm)--(0.5*w,-1mm) withpen pencircle scaled 0.5bp;
    label.bot(textext("$\ell$") scaled 1, (0.25*w,-1mm));

    drawdblarrow (0.25*w,0.8*h)--(w,0.8*h) withpen pencircle scaled 0.5bp;
    label.bot(textext("$r_g$") scaled 1, (0.625*w,0.8*h));
  
endfig;

beginfig(53)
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

beginfig(54)
	d:=4cm;
	h:=0.2*d;
	s:=2.5cm;

	A:=(0,0); B:=(d,h); C:=(d,0); D:=(2*d,h); E:=(2*d,0); F:=(3*d,h); G:=(3*d,0); %for grooves
	H:=(1.5*d,0); I:=(1.5*d,1.25*s); J:=(-0.25*d,0.5*h); K:=(3.25*d,0.5*h);

	pair ray_start, ray_strike, ray_zero, ray_blaze;
	ray_start:=(0,s); ray_strike:=(1.5*d,0.5*h); ray_zero:=(3*d,s); ray_blaze:=(3*d,0.672727*1.5*d);
	draw ray_start--ray_strike withcolor blue;
	draw ray_strike--ray_zero withcolor green;
	draw ray_strike--ray_blaze withcolor blue;
	draw H--I dashed evenly withcolor 0.7*white; %draw J--K dashed evenly withcolor 0.7*white;

	mark_angle(ray_start,ray_strike,I,1); %alpha
	mark_angle(I,ray_strike,ray_blaze,2); %beta_b
	mark_angle_smaller_radius(I,ray_strike,ray_zero,1); %alpha zero order
	mark_angle(ray_start,ray_strike,C,4); %zeta
	mark_angle(ray_blaze,ray_strike,D,4); %zeta for blaze

	draw A--B--C--D--E--F--G--cycle;
	fill A--B--C--D--E--F--G--cycle withcolor 0.9*white;
	mark_angle_larger_radius(D,C,E,3); %delta groove facet angle

	label.top(btex $\alpha$ etex scaled 1.0, (1.42*d,0.35*s)); 
	label.top(btex $\beta_b$ etex scaled 1.0, (1.58*d,0.37*s)); 
	label.top(btex $\zeta$ etex scaled 1.0, (1.3*d,0.08*s)); 
	label.rt(btex $\delta$ etex scaled 0.91, (1.28*d,0.05*s)); 

	label.ulft(btex blaze etex scaled 0.9, ray_blaze); 
	label.ulft(btex $0^{th}$ order etex scaled 0.9, ray_zero); 

	drawdblarrow (d,-0.25cm)--(2*d,-0.25cm) dashed evenly withpen pencircle scaled 0.25bp;
	label.bot(btex $p$ etex scaled 1.0, (1.5*d,-0.25cm));

	%draw axes
	px:=6cm;
	shiftx:=0.3cm;

	pair center_point,pointA,pointB,pointC;

	axis_OGx:=d; axis_OGy:=0.5*s; 

    center_point:= (axis_OGx,axis_OGy);
    pointA:=(axis_OGx+0.5cm,axis_OGy); pointB:=(axis_OGx,axis_OGy+0.5cm); 

	drawarrow center_point--pointA withpen pencircle scaled 0.5bp withcolor 0.3white;
    drawarrow center_point--pointB withpen pencircle scaled 0.5bp withcolor 0.3white;

  	label.rt(textext("$\vu{d}$") scaled 0.9,pointA);
    label.top(textext("$\vu{n}$") scaled 0.9,pointB);


endfig;

beginfig(55)
	pair A, B;
    A := (-1cm,0); B := (1cm,0);
    draw A withpen pencircle scaled 4bp;
    draw B withpen pencircle scaled 4bp;
    draw fullcircle scaled abs(B-A) shifted 1/2[A,B];

    pair C, D, E, F, G, H;
    C := (-1.5cm,0); D := (1.5cm,0);
    E := (-0.75cm,1.299cm); F := (0.75cm,1.299cm);
    G := (-0.75cm,-1.299cm); H := (0.75cm,-1.299cm);
    draw C withpen pencircle scaled 4bp;
    draw D withpen pencircle scaled 4bp;
    draw E withpen pencircle scaled 4bp;
    draw F withpen pencircle scaled 4bp;
    draw G withpen pencircle scaled 4bp;
    draw H withpen pencircle scaled 4bp;
    draw fullcircle scaled abs(C-D) shifted 1/2[C,D];

    fill fullcircle scaled 0.75cm;
endfig;

beginfig(56)
	pair A, B;
    A := (-1cm,0); B := (1cm,0);
    draw A withpen pencircle scaled 4bp;
    draw B withpen pencircle scaled 4bp;
    draw fullcircle scaled abs(B-A) shifted 1/2[A,B];

    pair C, D;
    C := (-1.5cm,0); D := (1.5cm,0);
    draw fullcircle scaled abs(C-D) shifted 1/2[C,D] withcolor white;

    fill fullcircle scaled 0.75cm;
endfig;

beginfig(57)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-4cm);
	alpha_arc_zero:=(r/2,3.464102cm); alpha_arc:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	beta_arc:=(8*r/5,-3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 

	pair red_p_one, red_p_two, green_p_one, green_p_two, blue_m_one, blue_p_one, blue_p_two, blue_p_three, bot_dummy;
	red_p_one:=(1.2*r,0.9797959*r); red_p_two:=(1.9*r,0.435890*r);
	green_p_one:=(1.05*r,0.998749218*r); green_p_two:=(1.6*r,0.8*r);
	blue_m_one:=(0.1*r,0.435890*r); blue_p_one:=(0.9*r,0.99498744*r); blue_p_two:=(1.3*r,0.9539392*r); blue_p_three:=(1.7*r,0.714143*r); 
	bot_dummy:=(1.05*r,-0.998749218*r);

	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_minus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 1.5bp; 
	drawarrow alpha_arc--circle_center withpen pencircle scaled 1.5bp; 

	label.ulft(btex $0$ etex scaled 1, alpha_arc_zero);
	label.urt(btex inc etex scaled 1, alpha_arc);

	drawarrow circle_center--red_p_one withpen pencircle scaled 1bp withcolor red; 
	drawarrow circle_center--red_p_two withpen pencircle scaled 1bp withcolor red; 

	label.top(btex $+1$ etex scaled 1, red_p_one) withcolor red;
	label.urt(btex $+2$ etex scaled 1, red_p_two) withcolor red;

	drawarrow circle_center--green_p_one withpen pencircle scaled 1bp withcolor green; 
	drawarrow circle_center--green_p_two withpen pencircle scaled 1bp withcolor green; 

	label.top(btex $+1$ etex scaled 1, green_p_one) withcolor green;
	label.urt(btex $+2$ etex scaled 1, green_p_two) withcolor green;

	label.bot(btex $+1$ etex scaled 1, bot_dummy) withcolor white;

	drawarrow circle_center--blue_m_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_two withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_three withpen pencircle scaled 1bp withcolor blue; 

	label.ulft(btex $-1$ etex scaled 1, blue_m_one) withcolor blue;
	label.top(btex $+1$ etex scaled 1, blue_p_one) withcolor blue;
	label.urt(btex $+2$ etex scaled 1, blue_p_two) withcolor blue;
	label.urt(btex $+3$ etex scaled 1, blue_p_three) withcolor blue;

	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;
	label.lrt(textext("$\vu{d}$")  scaled 1.5, (2*r,0)); label.top(textext("$\vu{n}$")  scaled 1.5, B_plus); 

	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

  	label.top(textext("$ \left( \vb{k}_m - \vb{k}_{\text{i}} \right) \cdot \vu{d} = m K$") scaled 1.5, (2.5cm,-2cm));

    label.top(textext("$ \implies \sin \left( \alpha \right) + \sin \left( \beta_m \right) = \frac{m \lambda}{p}$") scaled 1.5, (2.5cm,-3cm));


endfig;

beginfig(58)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-4cm);
	alpha_arc_zero:=(r/2,-3.464102cm); alpha_arc:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	beta_arc:=(8*r/5,-3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 

	pair red_p_one, red_p_two, green_p_one, green_p_two, blue_m_one, blue_p_one, blue_p_two, blue_p_three;
	red_p_one:=(1.2*r,-0.9797959*r); red_p_two:=(1.9*r,-0.435890*r);
	green_p_one:=(1.05*r,-0.998749218*r); green_p_two:=(1.6*r,-0.8*r);
	blue_m_one:=(0.1*r,-0.435890*r); blue_p_one:=(0.9*r,-0.99498744*r); blue_p_two:=(1.3*r,-0.9539392*r); blue_p_three:=(1.7*r,-0.714143*r); 

	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_minus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 1.5bp; 
	drawarrow alpha_arc--circle_center withpen pencircle scaled 1.5bp; 

	label.bot(btex $0$ etex scaled 1, alpha_arc_zero);
	label.urt(btex inc etex scaled 1, alpha_arc);

	drawarrow circle_center--red_p_one withpen pencircle scaled 1bp withcolor red; 
	drawarrow circle_center--red_p_two withpen pencircle scaled 1bp withcolor red; 

	label.bot(btex $+1$ etex scaled 1, red_p_one) withcolor red;
	label.lrt(btex $+2$ etex scaled 1, red_p_two) withcolor red;

	drawarrow circle_center--green_p_one withpen pencircle scaled 1bp withcolor green; 
	drawarrow circle_center--green_p_two withpen pencircle scaled 1bp withcolor green; 

	label.bot(btex $+1$ etex scaled 1, green_p_one) withcolor green;
	label.lrt(btex $+2$ etex scaled 1, green_p_two) withcolor green;

	drawarrow circle_center--blue_m_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_two withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_three withpen pencircle scaled 1bp withcolor blue; 

	label.llft(btex $-1$ etex scaled 1, blue_m_one) withcolor blue;
	label.bot(btex $+1$ etex scaled 1, blue_p_one) withcolor blue;
	label.lrt(btex $+2$ etex scaled 1, blue_p_two) withcolor blue;
	label.lrt(btex $+3$ etex scaled 1, blue_p_three) withcolor blue;

	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;
	label.lrt(textext("$\vu{d}$")  scaled 1.5, (2*r,0)); label.top(textext("$\vu{n}$")  scaled 1.5, B_plus); 

	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);


endfig;

beginfig(59)
	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := 0; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

 	d:=0.3cm; %groove spacing
 	%draw (i*d,-2*d)--(i*d,-d)--(0.5*(i+1)*d,-d)--(0.5*(i+1)*d,-2*d)--((i+1)*d,-2*d);

 	for i=0 step 1 until 30:
		draw (i*d,-2*d)--(i*d,-d)--((i+0.5)*d,-d)--((i+0.5)*d,-2*d)--((i+1)*d,-2*d);
	endfor;

  	for i=0 step 1 until 30:
		draw (i*d,-4*d)--(i*d,-3*d)--((i+1)*d,-4*d);
	endfor;

	%label.lrt(textext("$\sin (x)$")  scaled 1.5, (2*d,-5*d));


endfig;

beginfig(60)
	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := 0; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

 	d:=0.3cm; %groove spacing
 	%draw (i*d,-2*d)--(i*d,-d)--(0.5*(i+1)*d,-d)--(0.5*(i+1)*d,-2*d)--((i+1)*d,-2*d);

 	%for i=0 step 1 until 30:
	%	draw (i*d,-2*d)--(i*d,-d)--((i+0.5)*d,-d)--((i+0.5)*d,-2*d)--((i+1)*d,-2*d);
	%endfor;

  	%for i=0 step 1 until 30:
	%	draw (i*d,-4*d)--(i*d,-3*d)--((i+1)*d,-4*d);
	%endfor;

	%label.lrt(textext("$\sin (x)$")  scaled 1.5, (2*d,-5*d));


endfig;

beginfig(61)
	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := 0; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%pair a[];
	%for i=0 upto M:
  	%	a[i] := (
  	%  		xmin + (i/M)*(xmax-xmin),
  	% 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    %	) xscaled ux yscaled uy;
	%endfor;
  	%draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

 	d:=0.3cm; %groove spacing
 	%draw (i*d,-2*d)--(i*d,-d)--(0.5*(i+1)*d,-d)--(0.5*(i+1)*d,-2*d)--((i+1)*d,-2*d);

 	for i=0 step 1 until 30:
		draw (i*d,-2*d)--(i*d,-d)--((i+0.5)*d,-d)--((i+0.5)*d,-2*d)--((i+1)*d,-2*d);
	endfor;

  	%for i=0 step 1 until 30:
	%	draw (i*d,-4*d)--(i*d,-3*d)--((i+1)*d,-4*d);
	%endfor;

	%label.lrt(textext("$\sin (x)$")  scaled 1.5, (2*d,-5*d));


endfig;

beginfig(62)
	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := 0; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	%pair a[];
	%for i=0 upto M:
  	%	a[i] := (
  	%  		xmin + (i/M)*(xmax-xmin),
  	% 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    %	) xscaled ux yscaled uy;
	%endfor;
  	%draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	%draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	%label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

 	d:=0.3cm; %groove spacing
 	%draw (i*d,-2*d)--(i*d,-d)--(0.5*(i+1)*d,-d)--(0.5*(i+1)*d,-2*d)--((i+1)*d,-2*d);

 	%for i=0 step 1 until 30:
	%	draw (i*d,-2*d)--(i*d,-d)--((i+0.5)*d,-d)--((i+0.5)*d,-2*d)--((i+1)*d,-2*d);
	%endfor;

  	for i=0 step 1 until 30:
		draw (i*d,-4*d)--(i*d,-3*d)--((i+1)*d,-4*d);
	endfor;

	%label.lrt(textext("$\sin (x)$")  scaled 1.5, (2*d,-5*d));


endfig;


beginfig(63)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-4cm);
	alpha_arc_zero:=(r/2,3.464102cm); alpha_arc:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	beta_arc:=(8*r/5,-3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 

	pair red_p_one, red_p_two, green_p_one, green_p_two, blue_m_one, blue_p_one, blue_p_two, blue_p_three, bot_dummy;
	red_p_one:=(1.2*r,0.9797959*r); red_p_two:=(1.9*r,0.435890*r);
	green_p_one:=(1.05*r,0.998749218*r); green_p_two:=(1.6*r,0.8*r);
	blue_m_one:=(0.1*r,0.435890*r); blue_p_one:=(0.9*r,0.99498744*r); blue_p_two:=(1.3*r,0.9539392*r); blue_p_three:=(1.7*r,0.714143*r); 
	bot_dummy:=(1.05*r,-0.998749218*r);

	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_minus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 1.5bp; 
	drawarrow alpha_arc--circle_center withpen pencircle scaled 1.5bp; 

	label.ulft(btex $0$ etex scaled 1, alpha_arc_zero);
	label.urt(btex inc etex scaled 1, alpha_arc);

	%drawarrow circle_center--red_p_one withpen pencircle scaled 1bp withcolor red; 
	%drawarrow circle_center--red_p_two withpen pencircle scaled 1bp withcolor red; 

	%label.top(btex $+1$ etex scaled 1, red_p_one) withcolor red;
	%label.urt(btex $+2$ etex scaled 1, red_p_two) withcolor red;

	%drawarrow circle_center--green_p_one withpen pencircle scaled 1bp withcolor green; 
	%drawarrow circle_center--green_p_two withpen pencircle scaled 1bp withcolor green; 

	%label.top(btex $+1$ etex scaled 1, green_p_one) withcolor green;
	%label.urt(btex $+2$ etex scaled 1, green_p_two) withcolor green;

	label.bot(btex $+1$ etex scaled 1, bot_dummy) withcolor white;

	drawarrow circle_center--blue_m_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_one withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_two withpen pencircle scaled 1bp withcolor blue; 
	drawarrow circle_center--blue_p_three withpen pencircle scaled 1bp withcolor blue; 

	label.ulft(btex $-1$ etex scaled 1, blue_m_one) withcolor blue;
	label.top(btex $+1$ etex scaled 1, blue_p_one) withcolor blue;
	label.urt(btex $+2$ etex scaled 1, blue_p_two) withcolor blue;
	label.urt(btex $+3$ etex scaled 1, blue_p_three) withcolor blue;

	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;
	label.lrt(textext("$\vu{d}$")  scaled 1.5, (2*r,0)); label.top(textext("$\vu{n}$")  scaled 1.5, B_plus); 

	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

  	label.top(textext("$ \left( \vb{k}_m - \vb{k}_{\text{i}} \right) \cdot \vu{d} = m K$") scaled 1.5, (2.5cm,-2cm));

    label.top(textext("$ \implies \sin \left( \alpha \right) + \sin \left( \beta_m \right) = \frac{m \lambda}{p}$") scaled 1.5, (2.5cm,-3cm));


endfig;

beginfig(64)
	ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;

	r:=4cm; %radius of diffraction arc
	
	pair A, B, Ba, C, circle_center, alpha_arc, alpha_arc_zero, beta_arc, 
	gratA, gratB, gratB_plus, B_plus, B_minus;
	A:=(0,0); B:=(r,r); Ba:=(r,-r); C:=(2r,0); %defining points for arc
	circle_center:=(r,0);
	B_plus:=(r,4cm);
	B_minus:=(r,-4cm);
	alpha_arc_zero:=(r/2,-3.464102cm); alpha_arc:=(3*r/2,3.464102cm); beta_arc:=(33*r/20,3.0397cm);  
	beta_arc:=(8*r/5,-3.2cm);
	gratA:=(-1cm,0); gratB:=(9cm,0); gratB_plus:=(9.5cm,0); 

	pair red_p_one, red_p_two, green_p_one, green_p_two, blue_m_one, blue_p_one, blue_p_two, blue_p_three;
	red_p_one:=(1.2*r,-0.9797959*r); red_p_two:=(1.9*r,-0.435890*r);
	green_p_one:=(1.05*r,-0.998749218*r); green_p_two:=(1.6*r,-0.8*r);
	blue_m_one:=(0.1*r,-0.435890*r); blue_p_one:=(0.9*r,-0.99498744*r); blue_p_two:=(1.3*r,-0.9539392*r); blue_p_three:=(1.7*r,-0.714143*r); 

	draw A .. B .. C--cycle withcolor 0.6*white; %draw the arc
	draw A .. Ba .. C--cycle withcolor 0.6*white; %draw the arc
	draw circle_center--B_minus withpen pencircle scaled 0.25bp withcolor 0.6*white;
	drawarrow circle_center--B_plus withpen pencircle scaled 0.25bp;
	drawarrow circle_center--alpha_arc_zero dashed evenly withpen pencircle scaled 1.5bp; 
	draw alpha_arc_zero--(r/2,0) dashed evenly withpen pencircle scaled 0.25bp;
	drawarrow alpha_arc--circle_center withpen pencircle scaled 1.5bp; 

	label.bot(btex $0$ etex scaled 1, alpha_arc_zero);
	label.urt(btex inc etex scaled 1, alpha_arc);

	%drawarrow circle_center--red_p_one withpen pencircle scaled 1bp withcolor red; 
	%drawarrow circle_center--red_p_two withpen pencircle scaled 1bp withcolor red; 

	%label.bot(btex $+1$ etex scaled 1, red_p_one) withcolor red;
	%label.lrt(btex $+2$ etex scaled 1, red_p_two) withcolor red;

	%drawarrow circle_center--green_p_one withpen pencircle scaled 1bp withcolor green; 
	%drawarrow circle_center--green_p_two withpen pencircle scaled 1bp withcolor green; 

	%label.bot(btex $+1$ etex scaled 1, green_p_one) withcolor green;
	%label.lrt(btex $+2$ etex scaled 1, green_p_two) withcolor green;

	drawarrow circle_center--blue_m_one withpen pencircle scaled 1bp withcolor blue; 
	draw blue_m_one--(0.1*r,0) dashed evenly withpen pencircle scaled 0.25bp withcolor blue;
	drawarrow circle_center--blue_p_one withpen pencircle scaled 1bp withcolor blue; 
	draw blue_p_one--(0.9*r,0) dashed evenly withpen pencircle scaled 0.25bp withcolor blue;
	drawarrow circle_center--blue_p_two withpen pencircle scaled 1bp withcolor blue; 
	draw blue_p_two--(1.3*r,0) dashed evenly withpen pencircle scaled 0.25bp withcolor blue;
	drawarrow circle_center--blue_p_three withpen pencircle scaled 1bp withcolor blue; 
	draw blue_p_three--(1.7*r,0) dashed evenly withpen pencircle scaled 0.25bp withcolor blue;

	label.llft(btex $-1$ etex scaled 1, blue_m_one) withcolor blue;
	label.bot(btex $+1$ etex scaled 1, blue_p_one) withcolor blue;
	label.lrt(btex $+2$ etex scaled 1, blue_p_two) withcolor blue;
	label.lrt(btex $+3$ etex scaled 1, blue_p_three) withcolor blue;

	drawarrow circle_center--(2*r,0) withpen pencircle scaled 0.25bp;
	label.lrt(textext("$\vu{d}$")  scaled 1.5, (2*r,0)); label.top(textext("$\vu{n}$")  scaled 1.5, B_plus); 

	d:=0.2cm; %groove spacing

    ux:=2mm;
	uy:=5mm;
	numeric xmin, xmax, ymin, ymax, M;
	xmin := -5; xmax := 47;
	ymin := -0.5;   ymax := 0.5;
	M := 1000;
	pair a[];
	for i=0 upto M:
  		a[i] := (
  	  		xmin + (i/M)*(xmax-xmin),
  	 		0.2*sind(4*180/3.14*( xmin + (i/M)*(xmax-xmin) ))
    	) xscaled ux yscaled uy;
	endfor;
  	draw a[0] for i=1 upto M: --a[i] endfor;
  	
  	draw (1.2cm,-0.25cm)--(1.5cm,-0.25cm) withpen pencircle scaled 0.1bp;
  	label.bot(btex $p$ etex scaled 1, 0.5[(1.2cm,-0.25cm),(1.5cm,-0.25cm)]);

  	mark_angle(alpha_arc,circle_center,B,1);
  	label.rt(textext("$\alpha$")  scaled 1.0, 0.2[circle_center,B]);


endfig;

beginfig(65)
    d1:=2.2cm; d2:=2cm;
	r:=4cm;
	incx:=7cm; incy:=7cm;
	gslope:=incy/(incx-r); %slope of groove direction
	gstart:=0cm; gend:=15cm; %gend:=11cm;
	shiftx_bot:=0.75*d1; shiftx_top:=0.75*d2; shifty:=0.7cm;
	facet_shade:=0.8;
	edge_shade:=0.9;
	line_shade:=0.2;
	grating_shift:=3cm;

	g:=grating_shift+gstart/gslope;
	h_bot:=(shiftx_bot-d)/gslope; h_top:=(shiftx_top-d)/gslope;

	for i=-3 step 1 until 3:
		pair bot_apex,bot_vall,bot_vall_shift,top_apex,top_vall,top_vall_shift;
		bot_apex:=(g-i*d1,gstart-h_bot); bot_vall:=(g+shiftx_bot-(i+1)*d1,gstart-shifty-h_bot); bot_vall_shift:=(g+shiftx_bot-i*d1,gstart-shifty-h_bot);
		top_apex:=(g-i*d2,gend-h_top); top_vall:=(g+shiftx_top-i*d2,gend-shifty-h_top); top_vall_shift:=(g+shiftx_top-(i+1)*d2,gend-shifty-h_top);
		fill bot_apex--top_apex--top_vall--bot_vall_shift--cycle withcolor facet_shade*white;
		draw bot_apex--top_apex--top_vall--bot_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill bot_vall--bot_apex--top_apex--top_vall_shift--cycle withcolor facet_shade*white; %steep facet
		draw bot_vall--bot_apex--top_apex--top_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		fill bot_vall--bot_apex--bot_vall_shift--cycle withcolor edge_shade*white;
		draw bot_vall--bot_apex--bot_vall_shift--cycle withpen pencircle scaled 0.5bp withcolor line_shade*white;
		%draw bot_apex withpen pencircle scaled 4bp withcolor blue;
		%draw top_apex withpen pencircle scaled 4bp withcolor red;
	endfor;

	bot_apex:=(g,gstart-h_bot); bot_vall:=(g+shiftx_bot-d1,gstart-shifty-h_bot); bot_vall_shift:=(g+shiftx_bot,gstart-shifty-h_bot);
	%draw bot_apex withpen pencircle scaled 2.5bp;
	%draw bot_vall withpen pencircle scaled 2.5bp;
	mark_angle(bot_apex,bot_vall_shift,bot_vall,1);
	label.ulft(btex $\delta$ etex scaled 0.9, 0.68[bot_vall,bot_vall_shift]);

  	%move1:=-0.9cm;
	%drawdblarrow (g,gstart-h_bot+move1)--(g+d1,gstart-h_bot+move1) dashed evenly withpen pencircle scaled 0.5bp;
	%label.bot(btex $d_1$ etex scaled 1.1, 0.5[(g,gstart-h_bot+move1),(g+d1,gstart-h_bot+move1)]);
	%move2:=0.1cm;
	%drawdblarrow (g,gend-h_top+move2)--(g+d2,gend-h_top+move2) dashed evenly withpen pencircle scaled 0.5bp;
	%label.top(btex $d_2$ etex scaled 1.1, 0.5[(g,gend-h_top+move2),(g+d2,gend-h_top+move2)])
endfig;

beginfig(66)
	p:=8cm; d:=0.28868*p; w:=0.25*p; v:=w; t:=0.5*d;
    pair A, B, C, D, E, F, G, H;
    A:=(0,0); B:=(0,d); C:=(w,d); D:=(p-v,0); 
    E:=(p,0); F:=(p,d); G:=(p+w,d); H:=(2*p-v,0);
    fill A--B--C--D--cycle withcolor .9 white;
    fill E--F--G--H--cycle withcolor .9 white;
    fill (0,-1*t)--A--H--(2*p-v,-1*t)--cycle withcolor .9 white;
    draw A--B--C--D--E--F--G--H;
    draw A--H dashed evenly;
    draw (p+w,d*(1+(w/v)))--D;
  
endfig;

beginfig(67)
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

end.


bye