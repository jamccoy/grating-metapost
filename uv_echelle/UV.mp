outputtemplate:="%j%c.mps";

% set some user-adjustable constants
angle_radius := 0.5cm;
angle_delta := 0.5mm;
mark_size := 0.35cm;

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
	slopeA:=0.565773; %slope of angled facets based on 29.5 degree angle
	perpslopeA:=-1.767;
	perpslopeB:=-0.1763;
	h:= 0.514*d; %height of groove based on 54.7 degree angle
	extralinespace := 1cm;
	labelscale:=1;
	offset_x := 1cm;
	offset_y := 1cm;
	b:=0.5*h+0.19393*d;
	pointx:=0.9*d;

	pair gratA, gratB, gratC, gratD, gratE, gratF, gratG, horizA, horizB, vertA, vertB, diagA, diagB, diagC, diagD, Fright;

	diagA:=(1.1*d,0.5*h); diagC:=(pointx,perpslopeB*pointx+b);
	draw diagA withpen pencircle scaled 4bp;
	%draw diagC withpen pencircle scaled 4bp;
	%diagA:=(-extralinespace+1.4*d,-extralinespace*perpslopeB+1.4*d*perpslopeB-perpslopeB*d+h); %for {111} lines
	%diagC:=(extralinespace+1.2*d,extralinespace*perpslopeB+1.2*d*perpslopeB-perpslopeB*d+h); 
	drawarrow diagA--diagC dashed evenly withpen pencircle scaled 0.5bp; 

	diagB:=(-extralinespace+1.8*d+offset_x,extralinespace*perpslopeA-1.8*d*perpslopeA+2.0*perpslopeA*d+h+offset_y); 
	diagD:=(extralinespace+1.6*d+offset_x,-extralinespace*perpslopeA-1.6*d*perpslopeA+2.0*perpslopeA*d+h+offset_y);
	drawarrow diagB--diagD dashed evenly withpen pencircle scaled 0.5bp; %draw diagonal lines - draw before grating to cheat adjuting line length
	
	gratA:=(0,0); gratB:=(0.092*d,h); gratC:=(1.0*d,0); gratD:=(1.092*d,h); gratE:=(2.0*d,0); gratF:=(2.092*d,h); gratG:=(3.0*d,0); %for the sawtooth
	fill gratA--gratB--gratC--gratD--gratE--gratF--gratG--cycle withcolor .95white; draw gratA--gratB--gratC--gratD--gratE--gratF--gratG; %draw the grating
	horizA:=(-extralinespace,h); horizB:=(3.0*d+extralinespace,h); %for horizontal {100} planes
	drawarrow horizA--horizB dashed evenly withpen pencircle scaled 0.5bp; %draw horizontal line
	label.top(btex [$\overline{2}$33] etex, 0.95[horizA,horizB]); 
	%label.top(btex [110] etex, 0.95[horizA,horizB]); %label [110] direction
	vertA:=(2.092*d,-extralinespace); vertB:=(2.092*d,h+extralinespace); %for vertical {110} planes
	drawarrow vertA--vertB dashed evenly withpen pencircle scaled 0.5bp; %draw verticalline
	label.rt(btex $[$311$]$ etex, 0.05[vertB,vertA]); %label [001] direction
	label.ulft(btex $[$111$]$ etex, 0.05[diagD,diagB]); %label {111} planes
	label.ulft(btex $[$1$\overline{1}$$\overline{1}$$]$ etex, 0.6[diagA,diagC]); %label {111} planes

	mark_angle(gratB,gratD,gratC,3); mark_angle(gratF,gratD,gratE,1);
	%label.bot(btex 54.74$^{\circ}$etex scaled labelscale,(d-1.0cm+0.5*d,h)); %angle between (100) and {111} = blaze angle
	%label.top(btex 54.74$^{\circ}$etex scaled labelscale,(d-1.5cm+0.5*d,0.15cm)); %equivalent angle
	mark_angle(gratB,gratA,gratC,3); 
	%label.top(btex $\delta =$ 54.74$^{\circ}$etex scaled labelscale,(-1.2cm+0.5*d,0.15cm));%blaze angle
	mark_angle(gratD,gratC,gratE,3); 
	%mark_angle(gratF,gratE,gratG,3);
	mark_angle(gratB,gratC,gratA,1);
	mark_angle(gratD,gratE,gratC,1);
	mark_angle(gratF,gratG,gratE,1);
	Fright:=(2.092*d,0);
	mark_right_angle(gratG,Fright,gratF); %mark_angle(gratE,gratF,Fright,3); %angle between (011) and {111}
	mark_angle(gratA,gratB,gratC,2); mark_angle(gratC,gratD,gratE,2); %twice the angle between (011) and {111}
	mark_angle(gratB,gratC,gratD,2);
	label.bot(btex $\theta$ etex scaled labelscale, (.16*d,h-0.5cm));
	label.top(btex $\bar{\delta} = 79.98^{\circ}$ etex scaled labelscale, (.28*d,h-2.6cm));
	label.top(btex $\delta = 29.5^{\circ}$ etex scaled labelscale, (.74*d,h-2.6cm));
	
endfig;

bye
