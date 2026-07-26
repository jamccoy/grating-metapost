outputtemplate:="%j%c.mps";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath", mode=rerun);

% set some user-adjustable constants
angle_radius := 0.5cm;
angle_radius_alt := 0.7cm;
larger_angle_radius := 3.2*angle_radius;
larger_larger_angle_radius := 4.8*angle_radius;
larger_larger_larger_angle_radius := 6.8*angle_radius;
largest_angle_radius := 9*angle_radius;
%larger_larger_larger_angle_radius_alt := 5.25*angle_radius;
larger_larger_larger_angle_radius_alt := 8.0*angle_radius;
angle_delta := 0.5mm;
mark_size := 0.3cm;

def mark_angle(expr A, common, B, n) =
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, angle_radius);
	if n>1: draw_angle(A, common, B,
	angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	angle_radius+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	angle_radius+4*angle_delta); fi;
enddef;

def mark_angle_alt(expr A, common, B, n) =
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, angle_radius_alt);
	if n>1: draw_angle(A, common, B,
	angle_radius_alt+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	angle_radius_alt-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	angle_radius_alt+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	angle_radius_alt+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	angle_radius_alt+4*angle_delta); fi;
enddef;

def mark_angle_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_angle_radius+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	larger_angle_radius+4*angle_delta); fi;
enddef;

def mark_angle_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_angle_radius+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	larger_larger_angle_radius+4*angle_delta); fi;
enddef;

def mark_angle_larger_larger_larger_radius(expr A, common, B, n) =
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, larger_larger_larger_angle_radius);
	if n>1: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	larger_larger_larger_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	larger_larger_larger_angle_radius+4*angle_delta); fi;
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
	% draw 1, 2, 3, 4, 5 or 6 arcs
	draw_angle(A, common, B, largest_angle_radius);
	if n>1: draw_angle(A, common, B,
	largest_angle_radius+angle_delta); fi;
	if n>2: draw_angle(A, common, B,
	largest_angle_radius-angle_delta); fi;
	if n>3: draw_angle(A, common, B,
	largest_angle_radius+2*angle_delta); fi;
	if n>4: draw_angle(A, common, B,
	largest_angle_radius+3*angle_delta); fi;
	if n>5: draw_angle(A, common, B,
	largest_angle_radius+4*angle_delta); fi;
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

beginfig(1)
	d:= 5.0cm; %groove spacing for ideal symmetric sawtooth
	slope:=1.41235; %slope of angled facets based on 54.7 degree angle
	perpslope:=-0.708039;
	h:= 0.5*d*slope; %height of groove based on 54.7 degree angle
	extralinespace := 1cm;
	labelscale:=1;

	pair gratA, gratB, gratC, gratD, gratE, gratF, gratG, horizA, horizB, vertA, vertB, diagA, diagB, diagC, diagD, Fright;
	diagA:=(-extralinespace+1.4*d,-extralinespace*perpslope+1.4*d*perpslope-perpslope*d+h); %for {111} lines
	diagB:=(-extralinespace+1.8*d,extralinespace*perpslope-1.8*d*perpslope+2.0*perpslope*d+h); 
	diagC:=(extralinespace+1.2*d,extralinespace*perpslope+1.2*d*perpslope-perpslope*d+h); 
	diagD:=(extralinespace+1.6*d,-extralinespace*perpslope-1.6*d*perpslope+2.0*perpslope*d+h);
	drawarrow diagC--diagA dashed evenly withpen pencircle scaled 0.5bp; 
	drawarrow diagB--diagD dashed evenly withpen pencircle scaled 0.5bp; %draw diagonal lines - draw before grating to cheat adjuting line length
	label.llft(btex [1$\overline{1}$$\overline{1}$] etex, 0.05[diagA,diagC]); label.lrt(btex [111] etex, 0.05[diagD,diagB]); %label {111} planes
	gratA:=(0,0); gratB:=(0.5*d,h); gratC:=(1.0*d,0); gratD:=(1.5*d,h); gratE:=(2.0*d,0); gratF:=(2.5*d,h); gratG:=(3.0*d,0); %for the sawtooth
	fill gratA--gratB--gratC--gratD--gratE--gratF--gratG--cycle withcolor .95white; draw gratA--gratB--gratC--gratD--gratE--gratF--gratG; %draw the grating
	horizA:=(-extralinespace,h); horizB:=(3.0*d+extralinespace,h); %for horizontal {100} planes
	drawarrow horizA--horizB dashed evenly withpen pencircle scaled 0.5bp; %draw horizontal line
	label.top(btex [011] etex, 0.95[horizA,horizB]); %label [110] direction
	vertA:=(2.5*d,-extralinespace); vertB:=(2.5*d,h+extralinespace); %for vertical {110} planes
	drawarrow vertA--vertB dashed evenly withpen pencircle scaled 0.5bp; %draw verticalline
	label.rt(btex [100] etex, 0.05[vertB,vertA]); %label [001] direction

	mark_angle(gratB,gratD,gratC,1); mark_angle(gratF,gratD,gratE,1);
	label.bot(btex 54.74$^{\circ}$etex scaled labelscale,(d-1.0cm+0.5*d,h)); %angle between (100) and {111} = blaze angle
	%label.top(btex 54.74$^{\circ}$etex scaled labelscale,(d-1.5cm+0.5*d,0.15cm)); %equivalent angle
	mark_angle(gratB,gratA,gratC,1); mark_angle(gratB,gratC,gratA,1); 
	label.top(btex $\delta =$ 54.74$^{\circ}$etex scaled labelscale,(-1.2cm+0.5*d,0.15cm));%blaze angle
	mark_angle(gratD,gratC,gratE,1); mark_angle(gratD,gratE,gratC,1);
	mark_angle(gratF,gratE,gratG,1); mark_angle(gratF,gratG,gratE,1);
	Fright:=(2.5*d,0);
	mark_right_angle(gratE,Fright,gratF); mark_angle(gratE,gratF,Fright,3); %angle between (011) and {111}
	label.bot(btex $\theta / 2$ etex scaled labelscale, (-0.4cm+2.5d,h-1.0cm));
	mark_angle(gratA,gratB,gratC,2); mark_angle(gratC,gratD,gratE,2); %twice the angle between (011) and {111}
	mark_angle(gratB,gratC,gratD,2);
	label.bot(btex $\theta$ etex scaled labelscale, (1.5*d,h-0.6cm));
	
endfig;

beginfig(2)
	axes_size:=6cm;
	%sin(54.74 deg)=0.816541
	%cos(54.74 deg)=0.577288
	%sin(29.5 deg)=0.492424
	%cos(29.5 deg)=0.870356
	%sin(79.98 deg)=0.984747
	%cos(79.98 deg)=0.173992
	%sin(19.47 deg)=0.333313
	%cos(19.47 deg)=0.942816
	%sin(35.26 deg)=0.577145
	%cos(35.26 deg)=0.816642
	%sin(74.21 deg)=0.962266
	%cos(74.21 deg)=0.272112
	%sin(70.53 deg)=0.942816
	%cos(70.53 deg)=0.333313
	%sin(109.47 deg)=0.942816
	%cos(109.47 deg)=-0.333313
	%sin(38.94 deg)=0.628506
	%cos(38.94 deg)=0.777805

	pair extra, origin, oneelevena, oneelevenb, vert, onehundred, twoeleven, threeelevena, threeelevenb, fourelevena, fourelevenb,fiveeleven;
	extra:=(0.2*axes_size,0); origin:=(0,0); oneelevena:=(-axes_size,0); vert:=(0,axes_size); oneelevenb:=(axes_size*0.333313,axes_size*0.942816);
	onehundred:=(-axes_size*0.577288,axes_size*0.816541);
	twoeleven:=(-axes_size*0.942816,axes_size*0.333313);
	threeelevena:=(-axes_size*0.870356,axes_size*0.492424); threeelevenb:=(-axes_size*0.173992,axes_size*0.984747);
	fourelevena:=(-axes_size*0.816642,axes_size*0.577145); fourelevenb:=(-axes_size*0.272112,axes_size*0.962266);
	fiveeleven:=(-axes_size*0.777805,axes_size*0.628506);

	mark_angle_largest_radius(oneelevena, origin, onehundred, 2);

	drawarrow origin--twoeleven withcolor red+blue;
	drawarrow origin--threeelevena withcolor blue;
	drawarrow origin--fourelevena withcolor green;
	drawarrow origin--fiveeleven withcolor red;
	drawarrow extra--oneelevena dashed withdots;
	drawarrow origin--oneelevenb dashed withdots;
	drawarrow origin--onehundred;

	draw origin withpen pencircle scaled 2bp;
	draw fullcircle scaled 0.2cm;

	label.bot(btex $[111]$ etex scaled 0.85, oneelevena);
	label.ulft(btex $[211]$ etex scaled 0.85, twoeleven);
	label.ulft(btex $[311]$ etex scaled 0.85, threeelevena);
	label.ulft(btex $[411]$ etex scaled 0.85, fourelevena);
	label.top(btex $[511]$ etex scaled 0.85, fiveeleven);
	label.ulft(btex $[100]$ etex scaled 0.85, onehundred);
	label.top(btex $[1\overline{1}\overline{1}]$ etex scaled 0.85, oneelevenb);
	label.lrt(btex $[0\overline{1}1]$ etex scaled 0.85, origin);

	mark_angle(oneelevenb, origin, extra, 1);
	mark_angle_alt(oneelevenb, origin, onehundred, 2);
	mark_angle_alt(oneelevena, origin, twoeleven, 3);
	mark_angle_larger_radius(oneelevena, origin, threeelevena, 4);
	mark_angle_larger_larger_radius(oneelevena, origin, fourelevena, 5);
	mark_angle_larger_larger_larger_radius(oneelevena, origin, fiveeleven, 6);

	label.top(btex $\theta = 70.53^{\circ}$ etex scaled 0.75, extra);
	label.ulft(btex $19.47^{\circ}$ etex scaled 0.75, 0.11[origin,oneelevena]);
	label.ulft(btex $29.5^{\circ}$ etex scaled 0.75, 0.27[origin,oneelevena]);
	label.ulft(btex $35.26^{\circ}$ etex scaled 0.75, 0.415[origin,oneelevena]);
	label.ulft(btex $38.94^{\circ}$ etex scaled 0.75, 0.59[origin,oneelevena]);
	label.ulft(btex $54.74^{\circ}$ etex scaled 0.75, 0.75[origin,oneelevena]);

	
endfig;

beginfig(3)
	axes_size:=6cm;
	%sin(54.74 deg)=0.816541
	%cos(54.74 deg)=0.577288
	%sin(29.5 deg)=0.492424
	%cos(29.5 deg)=0.870356
	%sin(79.98 deg)=0.984747
	%cos(79.98 deg)=0.173992
	%sin(19.47 deg)=0.333313
	%cos(19.47 deg)=0.942816
	%sin(35.26 deg)=0.577145
	%cos(35.26 deg)=0.816642
	%sin(74.21 deg)=0.962266
	%cos(74.21 deg)=0.272112
	%sin(70.53 deg)=0.942816
	%cos(70.53 deg)=0.333313
	%sin(109.47 deg)=0.942816
	%cos(109.47 deg)=-0.333313
	%sin(38.94 deg)=0.628506
	%cos(38.94 deg)=0.777805

	pair extra, origin, oneelevena, oneelevenb, vert, onehundred, twoeleven, threeeleven, foureleven, fiveeleven;
	extra:=(-0.2*axes_size,0); origin:=(0,0); oneelevena:=(axes_size,0); vert:=(0,axes_size); oneelevenb:=(-axes_size*0.333313,axes_size*0.942816);
	onehundred:=(axes_size*0.577288,axes_size*0.816541);
	twoeleven:=(axes_size*0.942816,axes_size*0.333313);
	threeeleven:=(axes_size*0.870356,axes_size*0.492424);
	foureleven:=(axes_size*0.816642,axes_size*0.577145);
	fiveeleven:=(axes_size*0.777805,axes_size*0.628506);

	mark_angle_largest_radius(oneelevena, origin, onehundred, 2);

	drawarrow origin--twoeleven withcolor red+blue;
	drawarrow origin--threeeleven withcolor blue;
	drawarrow origin--foureleven withcolor green;
	drawarrow origin--fiveeleven withcolor red;
	drawarrow extra--oneelevena dashed withdots;
	drawarrow origin--oneelevenb dashed withdots;
	drawarrow origin--onehundred;

	draw origin withpen pencircle scaled 2bp;
	draw fullcircle scaled 0.2cm;

	label.bot(btex $[111]$ etex scaled 0.85, oneelevena);
	label.urt(btex $[211]$ etex scaled 0.85, twoeleven);
	label.urt(btex $[311]$ etex scaled 0.85, threeeleven);
	label.urt(btex $[411]$ etex scaled 0.85, foureleven);
	label.top(btex $[511]$ etex scaled 0.85, fiveeleven);
	label.urt(btex $[100]$ etex scaled 0.85, onehundred);
	label.top(btex $[1\overline{1}\overline{1}]$ etex scaled 0.85, oneelevenb);
	label.llft(btex $[01\overline{1}]$ etex scaled 0.85, origin);

	mark_angle(oneelevenb, origin, extra, 1);
	mark_angle_alt(oneelevenb, origin, onehundred, 2);
	mark_angle_alt(oneelevena, origin, twoeleven, 3);
	mark_angle_larger_radius(oneelevena, origin, threeeleven, 4);
	mark_angle_larger_larger_radius(oneelevena, origin, foureleven, 5);
	mark_angle_larger_larger_larger_radius(oneelevena, origin, fiveeleven, 6);

	label.top(btex $\theta = 70.53^{\circ}$ etex scaled 0.75, 0.1[extra,origin]);
	label.urt(btex $19.47^{\circ}$ etex scaled 0.75, 0.12[origin,oneelevena]);
	label.urt(btex $29.5^{\circ}$ etex scaled 0.75, 0.28[origin,oneelevena]);
	label.urt(btex $35.26^{\circ}$ etex scaled 0.75, 0.42[origin,oneelevena]);
	label.urt(btex $38.94^{\circ}$ etex scaled 0.75, 0.6[origin,oneelevena]);
	label.urt(btex $54.74^{\circ}$ etex scaled 0.75, 0.76[origin,oneelevena]);

	
endfig;


bye
