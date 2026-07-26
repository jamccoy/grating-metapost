outputtemplate:="%j%c.mps";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath,physics", mode=rerun);

% set some user-adjustable constants
angle_radius := 0.5cm;
angle_delta := 0.5mm;
mark_size := 0.25cm;

% set some user-adjustable constants
angle_radius := 0.55cm;
larger_angle_radius := 2.5*angle_radius;
larger_larger_angle_radius := 4*angle_radius;
larger_larger_larger_angle_radius := 5.5*angle_radius;
largest_angle_radius := 10.0*angle_radius;
larger_larger_larger_angle_radius_alt := 5.25*angle_radius;
angle_delta := 0.5mm;
mark_size := 0.3cm;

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

beginfig(1)
	d:= 5.0cm; %groove spacing for ideal symmetric sawtooth
	h:= 2.0cm;
	slope:= 0.470588235;
	extralinespace := 2cm;
	labelscale:=1;
	diffalphax:=5.82948cm;
	diffalphay:=3.53485cm;
	diffbetax:=3.05727cm;
	diffbetay:=2.74993cm;

	pair gratA, gratB, gratC, gratD, gratE, gratF, gratG, vertA, vertB, vertC, vertD, vertE, vertF, 
	alphaA, betaA, alphaC, betaC, alphaE, betaE, diffAalpha, diffCalpha, diffCbeta, diffEbeta,
	bottomA, bottomC, axiscenter, axisx, axisy;
	gratA:=(0,0); gratB:=(0.85*d,h); gratC:=(1.0*d,0); gratD:=(1.85*d,h); gratE:=(2.0*d,0); gratF:=(2.85*d,h); gratG:=(3.0*d,0); %for the sawtooth
	vertA:=(0.5*d,0.5*slope*d); vertB:=(0.5*d,h+extralinespace); %for vertical grating normal lines
	vertC:=(1.5*d,0.5*slope*d); vertD:=(1.5*d,h+extralinespace);
	vertE:=(2.5*d,0.5*slope*d); vertF:=(2.5*d,h+extralinespace);
	alphaA:=(0.1*d,h+extralinespace); betaA:=(0.7*d,h+extralinespace); %for alpha and beta incidence angles
	alphaC:=(1.1*d,h+extralinespace); betaC:=(1.7*d,h+extralinespace);
	alphaE:=(2.1*d,h+extralinespace); betaE:=(2.7*d,h+extralinespace);
	diffAalpha:=(diffalphax,diffalphay); % for first alpha path length difference
	diffCalpha:=(diffalphax+d,diffalphay); % for second '' ''
	diffCbeta:=(diffbetax,diffbetay); % for first beta path length difference
	diffEbeta:=(diffbetax+d,diffbetay); % for second '' ''
	bottomA:=(0.5*d,-0.5cm); bottomC:=(1.5*d,-0.5cm); %for groove spacing label
	axiscenter:=(0,1cm); axisx:=(0.5cm,1cm); axisy:=(0,1.5cm);
	
	draw vertA--diffAalpha dashed evenly scaled 0.25bp withpen pencircle scaled 0.1bp; %for alpha path length differences
	draw vertC--diffCalpha dashed evenly scaled 0.25bp withpen pencircle scaled 0.1bp;
	mark_right_angle(alphaA,vertA,diffAalpha); mark_right_angle(alphaC,diffAalpha,vertA); mark_right_angle(alphaE,diffCalpha,vertC); mark_right_angle(betaE,vertE,diffCalpha);
	draw vertC--diffCbeta dashed evenly scaled 0.25bp withpen pencircle scaled 0.1bp; %for beta path length differences
	draw vertE--diffEbeta dashed evenly scaled 0.25bp withpen pencircle scaled 0.1bp;
	mark_right_angle(betaA,diffCbeta,vertC); mark_right_angle(betaC,vertC,diffCbeta); mark_right_angle(alphaC,vertC,diffCalpha); mark_right_angle(betaC,diffEbeta,vertE);
	
	drawarrow vertA--vertB dashed evenly withpen pencircle scaled 0.5bp; %draw verticallines for grating normal
	drawarrow vertC--vertD dashed evenly withpen pencircle scaled 0.5bp;
	drawarrow vertE--vertF dashed evenly withpen pencircle scaled 0.5bp;
	
	drawarrow alphaA--vertA withpen pencircle scaled 0.5bp; drawarrow vertA--betaA withpen pencircle scaled 0.5bp; %draw alpha and beta lines
	drawarrow alphaC--vertC withpen pencircle scaled 0.5bp; drawarrow vertC--betaC withpen pencircle scaled 0.5bp;
	drawarrow alphaE--vertE withpen pencircle scaled 0.5bp; drawarrow vertE--betaE withpen pencircle scaled 0.5bp;
	mark_angle(alphaA,vertA,vertB,1); mark_angle(alphaC,vertC,vertD,1); mark_angle(alphaE,vertE,vertF,1); %alpha
	label.urt(btex $\alpha$ etex scaled labelscale,0.75[alphaA,vertA]); label.urt(btex $\alpha$ etex scaled labelscale,0.75[alphaC,vertC]); label.urt(btex $\alpha$ etex scaled labelscale,0.75[alphaE,vertE]);
	mark_angle(vertB,vertA,betaA,2); mark_angle(vertD,vertC,betaC,2); mark_angle(vertF,vertE,betaE,2); %beta
	label.lft(btex $\beta$ etex scaled labelscale,0.6[betaA,vertA]); label.lft(btex $\beta$ etex scaled labelscale,0.6[betaC,vertC]); label.lft(btex $\beta$ etex scaled labelscale,0.6[betaE,vertE]);
	
	fill gratA--gratB--gratC--gratD--gratE--gratF--gratG--cycle withcolor .95white; draw gratA--gratB--gratC--gratD--gratE--gratF--gratG; %draw the grating
	drawdblarrow bottomA--bottomC dashed evenly withpen pencircle scaled 0.5bp; label.bot(btex $d$ etex scaled labelscale, 0.5[bottomA,bottomC]);
	label.rt(btex $\Sigma$ etex scaled labelscale,0.25[gratF,gratG]);
	
	draw vertA--diffCbeta withpen pencircle scaled 0.5bp withcolor red; draw vertC--diffEbeta withpen pencircle scaled 0.5bp withcolor red; %path length differences
	label.urt(btex $\Delta s_2$ etex scaled labelscale, 0.5[vertA,diffCbeta]); label.urt(btex $\Delta s_2$ etex scaled labelscale, 0.5[vertC,diffEbeta]);
	draw vertC--diffAalpha withpen pencircle scaled 0.5bp withcolor blue; draw vertE--diffCalpha withpen pencircle scaled 0.5bp withcolor blue; 
	label.lft(btex $\Delta s_1$ etex scaled labelscale, 0.5[vertC,diffAalpha]); label.lft(btex $\Delta s_1$ etex scaled labelscale, 0.5[vertE,diffCalpha]);

	drawarrow axiscenter--axisx; drawarrow axiscenter--axisy; %x-y plane
	label.rt(btex $x$ etex scaled 0.75, axisx); label.top(btex $y$ etex scaled 0.75, axisy);
	
endfig;

beginfig(2)
	d:=3.0cm;
	r:= 0.365cm;
	L:=7.0cm;

	for i=1 upto 10:
		draw (-1*i*r,d-8*r)--(-1*i*r,3*d+8*r) withpen pencircle scaled 0.5bp withcolor .6white;
	endfor;

	draw (0,0)--(0,4*d) withpen pencircle scaled 0.5bp;
	%draw (L,0)--(L,4*d) withpen pencircle scaled 0.5bp;

	drawdblarrow (-3*r,0)--(-2*r,0) withpen pencircle scaled 0.2bp; label.bot(btex $\lambda$ etex, (-2.5*r,0));
	%drawdblarrow (0,0)--(L,0) withpen pencircle scaled 0.2bp; label.bot(btex $L$ etex, (0.5*L,0));
	drawdblarrow (-0.3*r,d)--(-0.3*r,2*d) withpen pencircle scaled 0.2bp; label.lft(btex $d$ etex, (-0.15*r,1.5*d));

	%slit 1
	draw (0,d) withpen pencircle scaled 2bp withcolor white;
	draw (0,d+r) .. (r,d) .. (0,d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,d+2*r) .. (2*r,d) .. (0,d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,d+3*r) .. (3*r,d) .. (0,d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,d+4*r) .. (4*r,d) .. (0,d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,d+5*r) .. (5*r,d) .. (0,d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,d+6*r) .. (6*r,d) .. (0,d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,d+7*r) .. (7*r,d) .. (0,d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,d+8*r) .. (8*r,d) .. (0,d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	%slit 2
	draw (0,2*d) withpen pencircle scaled 2bp withcolor white;
	draw (0,2*d+r) .. (r,2*d) .. (0,2*d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,2*d+2*r) .. (2*r,2*d) .. (0,2*d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,2*d+3*r) .. (3*r,2*d) .. (0,2*d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,2*d+4*r) .. (4*r,2*d) .. (0,2*d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,2*d+5*r) .. (5*r,2*d) .. (0,2*d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,2*d+6*r) .. (6*r,2*d) .. (0,2*d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,2*d+7*r) .. (7*r,2*d) .. (0,2*d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,2*d+8*r) .. (8*r,2*d) .. (0,2*d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;
	
	%slit 3
	draw (0,3*d) withpen pencircle scaled 2bp withcolor white;
	draw (0,3*d+r) .. (r,3*d) .. (0,3*d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,3*d+2*r) .. (2*r,3*d) .. (0,3*d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,3*d+3*r) .. (3*r,3*d) .. (0,3*d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,3*d+4*r) .. (4*r,3*d) .. (0,3*d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,3*d+5*r) .. (5*r,3*d) .. (0,3*d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,3*d+6*r) .. (6*r,3*d) .. (0,3*d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,3*d+7*r) .. (7*r,3*d) .. (0,3*d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,3*d+8*r) .. (8*r,3*d) .. (0,3*d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	draw (0,d)--(L,d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,2*d)--(L,2*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,3*d)--(L,3*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;

	draw (0,d)--(L,d) dashed withdots withpen pencircle scaled 0.2bp withcolor .4white;

	pair A,B,C;
	A:=(L,d+0.35*L); B:=(0,d); C:=(L,d);
	mark_angle(C,B,A,1); label.ulft(btex $\theta$ etex,0.15[B,C]);

	draw (L,2*d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) dashed withdots withpen pencircle scaled 0.2bp withcolor .4white;
	drawdblarrow (L,d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) withpen pencircle scaled 0.2bp;
	label.bot(btex $\Delta s$ etex, 0.6[(L,d+0.4*L),(0.3448*d+L,1.1379*d+0.4*L)]);

endfig;

beginfig(3)
	d:=0.2cm;
	r:= 0.2cm;

	for j=1 upto 40:
		draw (j*d,0) withpen pencircle scaled 2bp withcolor white;
		for i=1 upto 20:
			draw (j*d+i*r,0) .. (j*d,i*r) .. (j*d-i*r,0) withpen pencircle scaled 0.01bp withcolor .6white;
		endfor;
	endfor;
	
endfig;

beginfig(4)
	d:=3.0cm;
	r:= 0.5cm;
	L:=7.0cm;

	for i=1 upto 10:
		draw (-1*i*r,d-9*r)--(-1*i*r,2*d+9*r) withpen pencircle scaled 0.5bp withcolor .6white;
	endfor;

	draw (0,d-9*r)--(0,2*d+9*r) withpen pencircle scaled 0.5bp;
	%draw (L,0)--(L,4*d) withpen pencircle scaled 0.5bp;

	drawdblarrow (-3*r,0)--(-2*r,0) withpen pencircle scaled 0.2bp; label.bot(btex $\lambda$ etex, (-2.5*r,0));
	%drawdblarrow (0,0)--(L,0) withpen pencircle scaled 0.2bp; label.bot(btex $L$ etex, (0.5*L,0));
	drawdblarrow (-0.3*r,d)--(-0.3*r,2*d) withpen pencircle scaled 0.2bp; label.lft(btex $d$ etex, (-0.15*r,1.5*d));

	%slit 1
	draw (0,d) withpen pencircle scaled 2bp withcolor white;
	draw (0,d+r) .. (r,d) .. (0,d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,d+2*r) .. (2*r,d) .. (0,d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,d+3*r) .. (3*r,d) .. (0,d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,d+4*r) .. (4*r,d) .. (0,d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,d+5*r) .. (5*r,d) .. (0,d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,d+6*r) .. (6*r,d) .. (0,d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,d+7*r) .. (7*r,d) .. (0,d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,d+8*r) .. (8*r,d) .. (0,d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	%slit 2
	draw (0,2*d) withpen pencircle scaled 2bp withcolor white;
	draw (0,2*d+r) .. (r,2*d) .. (0,2*d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,2*d+2*r) .. (2*r,2*d) .. (0,2*d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,2*d+3*r) .. (3*r,2*d) .. (0,2*d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,2*d+4*r) .. (4*r,2*d) .. (0,2*d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,2*d+5*r) .. (5*r,2*d) .. (0,2*d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,2*d+6*r) .. (6*r,2*d) .. (0,2*d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,2*d+7*r) .. (7*r,2*d) .. (0,2*d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,2*d+8*r) .. (8*r,2*d) .. (0,2*d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;
	
	%slit 3
	%draw (0,3*d) withpen pencircle scaled 2bp withcolor white;
	%draw (0,3*d+r) .. (r,3*d) .. (0,3*d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	%draw (0,3*d+2*r) .. (2*r,3*d) .. (0,3*d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	%draw (0,3*d+3*r) .. (3*r,3*d) .. (0,3*d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	%draw (0,3*d+4*r) .. (4*r,3*d) .. (0,3*d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	%draw (0,3*d+5*r) .. (5*r,3*d) .. (0,3*d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	%draw (0,3*d+6*r) .. (6*r,3*d) .. (0,3*d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	%draw (0,3*d+7*r) .. (7*r,3*d) .. (0,3*d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	%draw (0,3*d+8*r) .. (8*r,3*d) .. (0,3*d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	drawdblarrow (L,d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) withpen pencircle scaled 0.2bp withcolor red;
	draw (0,d)--(L,d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,1.5*d)--(L,1.5*d+0.4*L) dashed withdots withpen pencircle scaled 0.75bp withcolor .2white;
	draw (0,2*d)--(L,2*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	%draw (0,3*d)--(L,3*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,d) withpen pencircle scaled 2bp; draw (0,2*d) withpen pencircle scaled 2bp;

	%draw (0,d)--(L,d) dashed withdots withpen pencircle scaled 0.2bp withcolor .4white;
	drawarrow (0,1.5*d)--(1.1*L,1.5*d) withpen pencircle scaled 0.5bp; label.bot(btex $y$ etex,(1.1*L,1.5*d));
	drawarrow (0,2*d+9*r)--(0,d-9*r) withpen pencircle scaled 0.5bp; label.bot(btex $x$ etex,(0,d-9*r));

	pair A,B,C;
	A:=(L,1.5*d+0.4*L); B:=(0,1.5*d); C:=(L,1.5*d);
	mark_angle_larger_radius(C,B,A,1); label.ulft(btex $\vartheta$ etex,0.25[B,C]);

	label.ulft(btex $S_1$ etex scaled 1, (0,2*d)); label.llft(btex $S_2$ etex scaled 1, (0,d));
	%label.ulft(btex $r_0$ etex scaled 1, 0.5[(0,1.5*d),(L,1.5*d+0.4*L)]); 

	draw (L,2*d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) dashed withdots withpen pencircle scaled 0.2bp withcolor .4white;
	label.bot(btex $\Delta s$ etex, 0.6[(L,d+0.4*L),(0.3448*d+L,1.1379*d+0.4*L)]);
	label.lrt(btex $O$ etex, (0,1.5*d)); draw (0,1.5*d) withpen pencircle scaled 2bp;

endfig;

beginfig(5)
	d:=3.0cm;
	%r:= 0.365cm;
	r:= 0.5cm;
	L:=7.0cm;

	for i=1 upto 10:
		draw (-1*i*r,d-9*r)--(-1*i*r,2*d+9*r) withpen pencircle scaled 0.5bp withcolor .6white;
	endfor;

	%draw (L,0)--(L,4*d) withpen pencircle scaled 0.5bp;

	drawdblarrow (-3*r,0)--(-2*r,0) withpen pencircle scaled 0.2bp; label.bot(btex $\lambda$ etex, (-2.5*r,0));
	%drawdblarrow (0,0)--(L,0) withpen pencircle scaled 0.2bp; label.bot(btex $L$ etex, (0.5*L,0));
	drawdblarrow (-0.3*r,d)--(-0.3*r,2*d) withpen pencircle scaled 0.2bp; label.lft(btex $d$ etex, (-0.15*r,1.5*d));

	draw (0,2*d)--(0.445992*d,1.27397*d) withpen pencircle scaled 0.5bp;

	%slit 1
	draw (0,d) withpen pencircle scaled 2bp withcolor white;
	draw (0,d+r) .. (r,d) .. (0,d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,d+2*r) .. (2*r,d) .. (0,d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,d+3*r) .. (3*r,d) .. (0,d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,d+4*r) .. (4*r,d) .. (0,d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,d+5*r) .. (5*r,d) .. (0,d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,d+6*r) .. (6*r,d) .. (0,d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,d+7*r) .. (7*r,d) .. (0,d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,d+8*r) .. (8*r,d) .. (0,d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	%slit 2
	draw (0,2*d) withpen pencircle scaled 2bp withcolor white;
	draw (0,2*d+r) .. (r,2*d) .. (0,2*d-r) withpen pencircle scaled 0.5bp withcolor .6white;
	draw (0,2*d+2*r) .. (2*r,2*d) .. (0,2*d-2*r) withpen pencircle scaled 0.5bp withcolor .63white;
	draw (0,2*d+3*r) .. (3*r,2*d) .. (0,2*d-3*r) withpen pencircle scaled 0.5bp withcolor .66white;
	draw (0,2*d+4*r) .. (4*r,2*d) .. (0,2*d-4*r) withpen pencircle scaled 0.5bp withcolor .69white;
	draw (0,2*d+5*r) .. (5*r,2*d) .. (0,2*d-5*r) withpen pencircle scaled 0.5bp withcolor .72white;
	draw (0,2*d+6*r) .. (6*r,2*d) .. (0,2*d-6*r) withpen pencircle scaled 0.5bp withcolor .75white;
	draw (0,2*d+7*r) .. (7*r,2*d) .. (0,2*d-7*r) withpen pencircle scaled 0.5bp withcolor .78white;
	draw (0,2*d+8*r) .. (8*r,2*d) .. (0,2*d-8*r) withpen pencircle scaled 0.5bp withcolor .81white;

	drawdblarrow (0,d)--(0.445992*d,1.27397*d) withpen pencircle scaled 0.1bp withcolor red;
	draw (0,d)--(L,1.5*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,2*d)--(L,1.5*d+0.4*L) dashed evenly withpen pencircle scaled 0.2bp withcolor .4white;
	draw (0,d) withpen pencircle scaled 2bp; draw (0,2*d) withpen pencircle scaled 2bp;

	draw (0,1.5*d)--(L,1.5*d+0.4*L) dashed withdots withpen pencircle scaled 0.75bp withcolor .2white;
	drawarrow (0,1.5*d)--(1.1*L,1.5*d) withpen pencircle scaled 0.5bp; label.bot(btex $y$ etex,(1.1*L,1.5*d));
	drawarrow (0,2*d+9*r)--(0,d-9*r) withpen pencircle scaled 0.5bp; label.bot(btex $x$ etex,(0,d-9*r));

	draw (L,1.5*d+0.4*L) withpen pencircle scaled 2bp;
	label.top(btex $P_0$ etex scaled 1,(L,1.5*d+0.4*L));

	draw (0.445992*d,1.27397*d) withpen pencircle scaled 2bp;
	label.lrt(btex $Q$ etex scaled 1, (0.445992*d,1.27397*d));

	mark_right_angle((L,1.5*d+0.4*L),(0.445992*d,1.27397*d),(0,2*d));

	pair A,B,C;
	A:=(L,1.5*d+0.4*L); B:=(0,1.5*d); C:=(L,1.5*d);
	mark_angle_larger_radius(C,B,A,1); label.ulft(btex $\vartheta$ etex,0.25[B,C]);
	label.ulft(btex $S_1$ etex scaled 1, (0,2*d)); label.llft(btex $S_2$ etex scaled 1, (0,d)); 
	label.ulft(btex $r_0$ etex scaled 1, 0.5[(0,1.5*d),(L,1.5*d+0.4*L)]); 
	label.lrt(btex $\Delta s$ etex scaled 1, 0.5[(0,d),(0.445992*d,1.27397*d)]);
	label.lrt(btex $O$ etex, (0,1.5*d)); draw (0,1.5*d) withpen pencircle scaled 2bp;

	drawdblarrow (0,0)--(L,0) withpen pencircle scaled 0.2bp; label.bot(btex $L$ etex,0.5[(0,0),(L,0)]);

	%draw (L,2*d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) dashed withdots withpen pencircle scaled 0.2bp withcolor .4white;
	%drawdblarrow (L,d+0.4*L)--(0.3448*d+L,1.1379*d+0.4*L) withpen pencircle scaled 0.2bp;
	%label.bot(btex $\Delta s$ etex, 0.6[(L,d+0.4*L),(0.3448*d+L,1.1379*d+0.4*L)]);

endfig;

beginfig(6)
	y_end:=7.0cm;
	x_neg:=-7.0cm; x_pos:=7.0cm;
	Ix:= 5.0cm;
	Iy:= 6.0cm;
	inc:=0.37cm;
	xshift:=1.45cm;
	slope1:=-Iy/Ix;
	inv_slope1:=-1/slope1;

	x_start:=-5.0cm;

	x_end:=5.0cm;
	slope2:=Iy/Ix;
	inv_slope2:=-1/slope2;

	for i=1 upto 12:
		draw (x_start+i*inc+xshift,slope1*(x_start+i*inc)+inv_slope1*xshift)--(x_start+i*inc-xshift,slope1*(x_start+i*inc)-inv_slope1*xshift) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=1 upto 12:
		draw (x_end-i*inc-xshift,slope2*(x_end-i*inc)-inv_slope2*xshift)--(x_end-i*inc+xshift,slope2*(x_end-i*inc)+inv_slope2*xshift) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	below:=-1.0cm; 
	fill (x_neg,below)--(x_neg,0)--(x_pos,0)--(x_pos,below)--cycle withcolor white;

	drawarrow (0,0)--(0,y_end) withpen pencircle scaled 0.5bp; label.top(btex $y$ etex scaled 1.25,(0,y_end));
	drawarrow (x_neg,0)--(x_pos,0) withpen pencircle scaled 0.5bp; label.bot(btex $x$ etex scaled 1.25,(x_pos,0));

	drawarrow (-Ix,Iy)--(0,0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (Ix,Iy)--(0,0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;

	mark_angle_larger_larger_radius((-Ix,Iy), (0,0), (0,y_end), 1);
	mark_angle_larger_radius((Ix,Iy), (0,0), (0,y_end), 1);

	label.urt(textext("$\mathbold{k}_1$") scaled 1.25,(-Ix,Iy));

	label.ulft(textext("$\mathbold{k}_2$") scaled 1.25,(Ix,Iy));

	label.ulft(textext("$\theta$") scaled 1.25,(-0.15*Ix,0.35*Iy));

endfig;

beginfig(7)
	r:=6.25cm;
	y_end:=7.0cm;
	x_neg:=-7.0cm; x_pos:=7.0cm;
	Ix:= 5.0cm;
	Iy:= 6.0cm;
	inc:=0.37cm;
	xshift:=1.45cm;
	slope1:=-Iy/Ix;
	inv_slope1:=-1/slope1;
	wav:=0.5cm;

	x_start:=-5.0cm;

	x_end:=5.0cm;
	%slope2:=Iy/Ix;
	inv_slope2:=-1/slope2;

	slope_1:= 2.29129;
	inv_slope_1:= -0.43644;
	slope_2:= 0.75;
	inv_slope_2:= -1.33334;
	slope_m1:= -2.29129;
	inv_slope_m1:= 0.43644;
	slope_m2:= -0.75;
	inv_slope_m2:= 1.33334;

	Ix_0:= 0; Iy_0:=r;
	Ix_1:= 0.4*r; Iy_1:=0.9165151*r;
	Ix_2:= 0.8*r; Iy_2:=0.6*r;
	Ix_m1:= -0.4*r; Iy_m1:=0.9165151*r;
	Ix_m2:= -0.8*r; Iy_m2:=0.6*r;

	below:=-1.0cm; 
	fill (x_neg,below)--(x_neg,0)--(x_pos,0)--(x_pos,below)--cycle withcolor white;

	for i=0 upto 12: %0th order
		draw (xshift,i*wav)--(-xshift,i*wav) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %+1st order
		xshift_1:= xshift/1.091091;
		delta_x:= wav*1*0.4;
		draw (i*delta_x-xshift_1,inv_slope_1*(i*delta_x-xshift_1)+i*delta_x*(slope_1-inv_slope_1))--(i*delta_x+xshift_1,inv_slope_1*(i*delta_x+xshift_1)+i*delta_x*(slope_1-inv_slope_1)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %-1st order
		xshift_1:= xshift/1.091091;
		delta_x:= -wav*1*0.4;
		draw (i*delta_x-xshift_1,inv_slope_m1*(i*delta_x-xshift_1)+i*delta_x*(slope_m1-inv_slope_m1))--(i*delta_x+xshift_1,inv_slope_m1*(i*delta_x+xshift_1)+i*delta_x*(slope_m1-inv_slope_m1)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %+2nd order
		delta_x:= wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,inv_slope_2*(i*delta_x-xshift_2)+i*delta_x*(slope_2-inv_slope_2))--(i*delta_x+xshift_2,inv_slope_2*(i*delta_x+xshift_2)+i*delta_x*(slope_2-inv_slope_2)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %-2nd order
		delta_x:= -wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,inv_slope_m2*(i*delta_x-xshift_2)+i*delta_x*(slope_m2-inv_slope_m2))--(i*delta_x+xshift_2,inv_slope_m2*(i*delta_x+xshift_2)+i*delta_x*(slope_m2-inv_slope_m2)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	fill (x_neg,0)--(x_pos,0)--(x_pos,-0.5*y_end)--(x_neg,-0.5*y_end)--cycle withcolor white;

	for i=0 upto 8: %incident wave
		draw (xshift,-i*wav)--(-xshift,-i*wav) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	drawarrow (0,0)--(0,y_end) withpen pencircle scaled 0.5bp; label.top(btex $y$ etex scaled 1.25,(0,y_end));
	drawarrow (x_neg,0)--(x_pos,0) withpen pencircle scaled 0.5bp; label.bot(btex $x$ etex scaled 1.25,(x_pos,0));

	drawarrow (0,0)--(Ix_0,Iy_0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_1,Iy_1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_2,Iy_2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_m1,Iy_m1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_m2,Iy_m2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (Ix_0,-0.7*Iy_0)--(0,0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;

	label.urt(textext("$\vb{k}_0$") scaled 1.25,(Ix_0,Iy_0));
	label.top(textext("$\vb{k}_1$") scaled 1.25,(Ix_1,Iy_1));
	label.top(textext("$\vb{k}_2$") scaled 1.25,(Ix_2,Iy_2));
	label.top(textext("$\vb{k}_{-1}$") scaled 1.25,(Ix_m1,Iy_m1));
	label.top(textext("$\vb{k}_{-2}$") scaled 1.25,(Ix_m2,Iy_m2));
	label.rt(textext("$\vb{k}_{\text{i}}$") scaled 1.25,(Ix_0,-0.7*Iy_0));

endfig;

beginfig(8)
	r:=6.25cm;
	y_end:=7.0cm;
	x_neg:=-7.0cm; x_pos:=7.0cm;
	Ix:= 5.0cm;
	Iy:= 6.0cm;
	inc:=0.37cm;
	xshift:=1.45cm;
	slope1:=-Iy/Ix;
	inv_slope1:=-1/slope1;
	wav:=0.5cm;

	x_start:=-5.0cm;

	x_end:=5.0cm;
	%slope2:=Iy/Ix;
	inv_slope2:=-1/slope2;

	slope_1:= 2.29129;
	inv_slope_1:= -0.43644;
	slope_2:= 0.75;
	inv_slope_2:= -1.33334;
	slope_m1:= -2.29129;
	inv_slope_m1:= 0.43644;
	slope_m2:= -0.75;
	inv_slope_m2:= 1.33334;

	Ix_0:= 0; Iy_0:=r;
	Ix_1:= 0.4*r; Iy_1:=0.9165151*r;
	Ix_2:= 0.8*r; Iy_2:=0.6*r;
	Ix_m1:= -0.4*r; Iy_m1:=0.9165151*r;
	Ix_m2:= -0.8*r; Iy_m2:=0.6*r;

	below:=-1.0cm; 
	fill (x_neg,below)--(x_neg,0)--(x_pos,0)--(x_pos,below)--cycle withcolor white;

	for i=0 upto 12: %0th order
		draw (xshift,i*wav)--(-xshift,i*wav) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %+1st order
		xshift_1:= xshift/1.091091;
		delta_x:= wav*1*0.4;
		draw (i*delta_x-xshift_1,inv_slope_1*(i*delta_x-xshift_1)+i*delta_x*(slope_1-inv_slope_1))--(i*delta_x+xshift_1,inv_slope_1*(i*delta_x+xshift_1)+i*delta_x*(slope_1-inv_slope_1)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %-1st order
		xshift_1:= xshift/1.091091;
		delta_x:= -wav*1*0.4;
		draw (i*delta_x-xshift_1,inv_slope_m1*(i*delta_x-xshift_1)+i*delta_x*(slope_m1-inv_slope_m1))--(i*delta_x+xshift_1,inv_slope_m1*(i*delta_x+xshift_1)+i*delta_x*(slope_m1-inv_slope_m1)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %+2nd order
		delta_x:= wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,inv_slope_2*(i*delta_x-xshift_2)+i*delta_x*(slope_2-inv_slope_2))--(i*delta_x+xshift_2,inv_slope_2*(i*delta_x+xshift_2)+i*delta_x*(slope_2-inv_slope_2)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %-2nd order
		delta_x:= -wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,inv_slope_m2*(i*delta_x-xshift_2)+i*delta_x*(slope_m2-inv_slope_m2))--(i*delta_x+xshift_2,inv_slope_m2*(i*delta_x+xshift_2)+i*delta_x*(slope_m2-inv_slope_m2)) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	fill (x_neg,0)--(x_pos,0)--(x_pos,-0.5*y_end)--(x_neg,-0.5*y_end)--cycle withcolor white;

	for i=0 upto 8: %incident wave
		draw (xshift,-i*wav)--(-xshift,-i*wav) withpen pencircle scaled 0.2bp withcolor .6white;
	endfor;

	for i=0 upto 12: %+1st order reflected
		xshift_1:= xshift/1.091091;
		delta_x:= wav*1*0.4;
		draw (i*delta_x-xshift_1,-inv_slope_1*(i*delta_x-xshift_1)-i*delta_x*(slope_1-inv_slope_1))--(i*delta_x+xshift_1,-inv_slope_1*(i*delta_x+xshift_1)-i*delta_x*(slope_1-inv_slope_1)) withpen pencircle scaled 0.2bp withcolor .8white;
	endfor;

	for i=0 upto 12: %-1st order reflected
		xshift_1:= xshift/1.091091;
		delta_x:= -wav*1*0.4;
		draw (i*delta_x-xshift_1,-inv_slope_m1*(i*delta_x-xshift_1)-i*delta_x*(slope_m1-inv_slope_m1))--(i*delta_x+xshift_1,-inv_slope_m1*(i*delta_x+xshift_1)-i*delta_x*(slope_m1-inv_slope_m1)) withpen pencircle scaled 0.2bp withcolor .8white;
	endfor;

	for i=0 upto 12: %+2nd order reflected
		delta_x:= wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,-inv_slope_2*(i*delta_x-xshift_2)-i*delta_x*(slope_2-inv_slope_2))--(i*delta_x+xshift_2,-inv_slope_2*(i*delta_x+xshift_2)-i*delta_x*(slope_2-inv_slope_2)) withpen pencircle scaled 0.2bp withcolor .8white;
	endfor;

	for i=0 upto 12: %-2nd order reflected
		delta_x:= -wav*2*0.4;
		xshift_2:= xshift/1.66667;
		draw (i*delta_x-xshift_2,-inv_slope_m2*(i*delta_x-xshift_2)-i*delta_x*(slope_m2-inv_slope_m2))--(i*delta_x+xshift_2,-inv_slope_m2*(i*delta_x+xshift_2)-i*delta_x*(slope_m2-inv_slope_m2)) withpen pencircle scaled 0.2bp withcolor .8white;
	endfor;

	for i=0 upto 12: %0th order reflected
		draw (xshift,-i*wav)--(-xshift,-i*wav) withpen pencircle scaled 0.2bp withcolor .8white;
	endfor;

	drawarrow (0,0)--(0,y_end) withpen pencircle scaled 0.5bp; label.top(btex $y$ etex scaled 1.25,(0,y_end));
	drawarrow (x_neg,0)--(x_pos,0) withpen pencircle scaled 0.5bp; label.bot(btex $x$ etex scaled 1.25,(x_pos,0));

	drawarrow (0,0)--(Ix_0,Iy_0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_1,Iy_1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_2,Iy_2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_m1,Iy_m1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;
	drawarrow (0,0)--(Ix_m2,Iy_m2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;

	drawarrow (0,0)--(Ix_0,-Iy_0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+0.2*black+0.8*white;
	drawarrow (0,0)--(Ix_1,-Iy_1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+0.2*black+0.8*white;
	drawarrow (0,0)--(Ix_2,-Iy_2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+0.2*black+0.8*white;
	drawarrow (0,0)--(Ix_m1,-Iy_m1) withpen pencircle scaled 1.0bp withcolor 0.5*blue+0.2*black+0.8*white;
	drawarrow (0,0)--(Ix_m2,-Iy_m2) withpen pencircle scaled 1.0bp withcolor 0.5*blue+0.2*black+0.8*white;

	drawarrow (Ix_0,-0.7*Iy_0)--(0,0) withpen pencircle scaled 1.0bp withcolor 0.5*blue+black;

	label.urt(textext("$\vb{k}_0$") scaled 1.25,(Ix_0,Iy_0));
	label.top(textext("$\vb{k}_1$") scaled 1.25,(Ix_1,Iy_1));
	label.top(textext("$\vb{k}_2$") scaled 1.25,(Ix_2,Iy_2));
	label.top(textext("$\vb{k}_{-1}$") scaled 1.25,(Ix_m1,Iy_m1));
	label.top(textext("$\vb{k}_{-2}$") scaled 1.25,(Ix_m2,Iy_m2));
	label.rt(textext("$\vb{k}_{\text{i}}$") scaled 1.25,(Ix_0,-0.7*Iy_0));


endfig;

bye