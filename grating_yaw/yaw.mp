outputtemplate:="%j%c.mps";

% set some user-adjustable constants
angle_radius := 0.55cm;
larger_angle_radius := 2.5*angle_radius;
larger_larger_angle_radius := 4*angle_radius;
larger_larger_larger_angle_radius := 5.5*angle_radius;
angle_delta := 0.5mm;
mark_size := 2cm;

def mark_angle(expr A, common, B, n) =
	% draw 1, 2, 3 or 4 arcs
	draw_angle(A, common, B, angle_radius);
	if n>1: draw_angle(A, common, B,
	angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	angle_radius+2*angle_delta); fi;
enddef;

def mark_angle_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3 or 4 arcs
	draw_angle(A, common, B, larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_angle_radius+2*angle_delta); fi;
enddef;

def mark_angle_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3 or 4 arcs
	draw_angle(A, common, B, larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_angle_radius+2*angle_delta); fi;
enddef;

def mark_angle_larger_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3 or 4 arcs
	draw_angle(A, common, B, larger_larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+2*angle_delta); fi;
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
	gslope:=7/4; %slope of groove direction
	gstart:=5.5cm; gend:=10cm; %where the front end of the grating starts/ends in x
	incx:=8cm; incy:=7cm; %where the ray strikes the grating (absolute coordinates)

	%define a bunch of points for the drawing
	pair A, B, C, D, Dr, E, Er, Eb, F, Fr, G, Gb, H, I, J, K, alphax, alphaxy, alphay, yawx, yawxy, yawy, pitchx, pitchxy, pitchy;
	A:=(0,0); B:=(r,r); C:=(2r,0); %defining points for arc
	D:=(r/2,0); Dr:=(r/2+0.05cm,0); %x-position of ray on arc (but on the bottom)
	E:=(r/2,3.464102cm); Er:=(r/2+0.05cm,3.3cm); Eb:=(0.5r+0.04cm,3.42cm); %position of ray on arc
	F:=(r,0); Fr:=(r-0.05cm,0); %bottom-center of arc (would be center of full circle)
	G:=(incx,incy); Gb:=(incx-0.05cm,incy-0.08cm);
	H:=(gstart/gslope,gstart); I:=(gstart/gslope+2r,gstart); %defines start of grating
	J:=(gend/gslope,gend); K:=(gend/gslope+2r,gend); %defines end of grating
	%points for manually drawn right angles
	rau:= 0.3cm; %right angle unit
	alphax:=(rau+r/2,0); alphaxy:=(rau+r/2,rau); alphay:=(r/2,rau); %for alpha triangle
	%yaw use gslope=7/4 for yaw trianlge
	yawx:=(3.6cm,0); yawxy:=(3.75cm,0.2625cm); yawy:=(4.15cm,0.2625cm);
	%yawx:=(3.65cm,0); yawxy:=(3.75cm,0.175cm); yawy:=(4.1cm,0.175cm);
	%use slope=7/6 for pitch triangle
	pitchx:=(2.3cm,0.35cm); pitchxy:=(2.3cm,0.65cm); pitchy:=(2cm,0.35cm);

	%getting started
    draw A .. B .. C--cycle; %draw the arc
    %for point of reference
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; %reference line for alpha
	draw A--H dashed withdots withpen pencircle scaled 0.8bp; draw C--I dashed withdots withpen pencircle scaled 0.8bp; %shows how grooves are aligned better (optional)

    %draw the grating
	draw H--I withpen pencircle scaled 1bp withcolor 0.6*white; %front horizontal/beginning of grating
	draw H--J withpen pencircle scaled 1bp withcolor 0.6*white; %left side of grating
	draw I--K withpen pencircle scaled 1bp withcolor 0.6*white; %right side of grating
	%use a for loop to write a bunch of grating grooves
	d:=0.2cm; %groove spacing
	for i=gstart/gslope step d until gstart/gslope+2r:
		draw (i,gstart)--(i+gend/gslope-gstart/gslope,gend) withcolor 0.6*white withpen pencircle scaled 0.01bp;
	endfor;

	%draw some angles
	draw Gb--D withpen pencircle scaled 1.5bp withcolor blue;  % draw this blue line first
	%mark_right_angle(E,D,F); %mark_right_angle_2(D,F,G);
	mark_angle(E,F,B,1); mark_angle(D,E,F,1);
	mark_angle_larger_radius(D,G,E,2); 
	mark_angle_larger_larger_radius(D,G,F,3);
	mark_angle_larger_larger_larger_radius(E,G,F,4);

	%manunally draw right angles
	draw alphax--alphaxy--alphay;
	draw yawx--yawxy--yawy;
	draw pitchx--pitchxy--pitchy;

	%draw the 3 triangles for gamma, pitch and alpha (use some offset points (Fr, etc.) you can see mult-color lines)
	%the bottom multi-colored triangle will be for yaw
    draw D--Eb withpen pencircle scaled 1.5bp withcolor blue; draw Gb--Eb withpen pencircle scaled 2bp withcolor blue;
    draw D--E withpen pencircle scaled 2bp withcolor blue;  %triangle for pitch
    draw E--G--F withpen pencircle scaled 1.5bp withcolor green; draw F--E withpen pencircle scaled 2bp withcolor green; %triangle for gamma
    draw Er--Fr withpen pencircle scaled 1.5bp withcolor red; draw Dr--Er withpen pencircle scaled 1bp withcolor red; draw Dr--Fr withpen pencircle scaled 1bp withcolor red; %triangle for alpha

	%mark a few important points
	draw D withpen pencircle scaled 2.5bp; draw E withpen pencircle scaled 2.5bp; draw F withpen pencircle scaled 2.5bp; draw G withpen pencircle scaled 2.5bp;
    
	%labels
    %label.rt(btex $r$ etex scaled 1, 0.4[E,F]); label.ulft(btex $L$ etex scaled 1, 0.35[E,G]); 
    label.lrt(btex $\eta$ etex scaled 1, 0.77[E,G]); 
    label.ulft(btex $\varphi$ etex scaled 1, 0.68[F,G]); 
    label.ulft(btex $\gamma$ etex scaled 1, 0.63[D,G]);  
    label.lft(btex $\alpha$ etex scaled 1, 0.8[B,F]);
    dotlabel.top(btex $A$ etex, E);
    dotlabel.llft(btex $B$ etex, D);
    dotlabel.lrt(btex $C$ etex, F);
    dotlabel.top(btex $I$ etex, G);
	
endfig;

bye
