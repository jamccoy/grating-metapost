outputtemplate:="%j%c.mps";

% set some user-adjustable constants
angle_radius := 0.25cm;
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

d:= 2.0cm; %groove spacing
extra_space_x:=1.0cm;
extra_space_y:=0.35cm;
substrate_width:=2.5*d;
substrate_thickness:=1.0cm;
%substrate_thickness:=0.8cm;
nitride_thickness:=0.2cm;
%nitride_thickness:=0.4cm;
resist_thickness:=0.5cm;
nub_thickness:=0.35*nitride_thickness;

beginfig(1)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair spaceA, spaceB;
	spaceA:=(-extra_space_x,0); spaceB:=(substrate_width+extra_space_x,0);
	draw spaceA--spaceB withcolor 1.0white;

	pair subA, subB, subC, subD, nitrideA, nitrideD, resistB, resistC;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;
	
	nitrideA:=(0,nitride_thickness); nitrideD:=(substrate_width,nitride_thickness);	
	resistB:=(0,nitride_thickness+resist_thickness); resistC:=(substrate_width,nitride_thickness+resist_thickness);
	fill nitrideA--resistB--resistC--nitrideD--cycle withcolor .5white; %draw resist
	draw nitrideA--resistB--resistC--nitrideD--cycle withcolor .5white;
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .8white; %draw more silicon
	draw nitrideA--subB--subC--nitrideD--cycle withcolor .8white;
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .2white; %draw nitride
	draw nitrideA--subB--subC--nitrideD--cycle withcolor .2white;

	pair arrowA, arrowB;
	arrowA:=(0.25*substrate_width,-0.9*substrate_thickness); arrowB:=(0.25*substrate_width,-0.3*substrate_thickness);
	%drawarrow arrowA--arrowB withpen pencircle scaled 0.5bp;
	%label.rt(btex $\langle$hkl$\rangle$ etex scaled 0.75, arrowB);

	label.top(btex Si wafer etex scaled 0.75, 0.9[subA,subD]);

	label.lft(btex Si$_x$N$_y$ etex scaled 0.75, 0.5[(substrate_width+0.45*d,0),(substrate_width+0.45*d,nitride_thickness)]);

	label.lft(btex resist etex scaled 0.75, 0.5[(substrate_width+0.45*d,nitride_thickness),(substrate_width+0.45*d,nitride_thickness+resist_thickness)]);
	
	label.bot(btex 1) Prepare wafer etex scaled 1, 0.5[subA,subD]);

endfig;

beginfig(2)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(0,nitride_thickness); resistB:=(0,nitride_thickness+resist_thickness); 
	resistC:=(0.5*d,nitride_thickness+resist_thickness); resistD:=(0.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 1

	pair resistA, resistB, resistC, resistD;
	resistA:=(d,nitride_thickness); resistB:=(d,nitride_thickness+resist_thickness); 
	resistC:=(1.5*d,nitride_thickness+resist_thickness); resistD:=(1.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 2

	pair resistA, resistB, resistC, resistD;
	resistA:=(2*d,nitride_thickness); resistB:=(2*d,nitride_thickness+resist_thickness); 
	resistC:=(2.5*d,nitride_thickness+resist_thickness); resistD:=(2.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 3

	pair subA, subB, subC, subD, nitrideA, nitrideD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	
	nitrideA:=(0,nitride_thickness); nitrideD:=(substrate_width,nitride_thickness);
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .8white; %draw more silicon
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .2white; %draw nitride 

	drawdblarrow (d,-nitride_thickness)--(2*d,-nitride_thickness);
	label.bot(btex $d$ etex scaled 0.75, (1.5*d,-nitride_thickness));

	label.bot(btex 2) Pattern groove layout in resist etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(3)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	pair resistA, resistB, resistC, resistD;
	resistA:=(0,nitride_thickness); resistB:=(0,nitride_thickness+0.65*resist_thickness); 
	resistC:=(0.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(0.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 1
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(d,nitride_thickness); resistB:=(d,nitride_thickness+0.65*resist_thickness); 
	resistC:=(1.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(1.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 2
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(2*d,nitride_thickness); resistB:=(2*d,nitride_thickness+0.65*resist_thickness); 
	resistC:=(2.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(2.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 3
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	draw (0,0)--(substrate_width,0) withpen pencircle scaled 0.75bp withcolor .7white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 1
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 2
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 3
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 3a) Transfer pattern into Si$_x$N$_y$ via RIE etex scaled 1, 0.5[subA,subD]); 

endfig;


beginfig(4)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	draw (0,0)--(substrate_width,0) withpen pencircle scaled 0.75bp withcolor .7white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 1
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 2
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 3
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 3b) Remove remaining resist with RIE etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(5)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 4) Remove native SiO$_2$ with BOE etex scaled 1, 0.5[subA,subD]); 
	
endfig;

beginfig(6)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.514; % 1/(cot(29.5 deg)+ cot(79.9 deg))
	groove_width:=0.5*d;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 1.767; %cot(29.5 deg)
	termination_x:=groove_depth*cot_delta;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ;
	SiA:=(0,-substrate_thickness); SiB:=(0,0); SiC:=(0.5*d,0); SiD:=(0.5*d+termination_x,-groove_depth); 
	SiE:=(d,0); SiF:=(1.5*d,0); SiG:=(1.5*d+termination_x,-groove_depth); 
	SiH:=(2*d,0); SiI:=(2.5*d,0); SiJ:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--cycle withcolor .8white;
	mark_angle(SiC,SiD,SiE,1);
	label.lrt(btex $\theta$ etex scaled 0.75, 0.5[SiC,SiE]);

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	label.bot(btex 5a) KOH etch exposes $\{$111$\}$ planes in Si etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(7)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
depth_factor:=0.514; % 1/(cot(29.5 deg)+ cot(79.9 deg))
	undercut_x:=0.125*d;
	groove_width:=0.5*d+2*undercut_x;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 1.767; %cot(29.5 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=5.614; %tan(79.9 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=0.5658; %tan(29.5 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.178; %cot(79.9 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x,0); nubB:=(x_prime,nub_thickness); 
	nubC:=(x_prime+top_width,nub_thickness); nubD:=(0.5*d-undercut_x,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 1
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+d,0); nubB:=(x_prime+d,nub_thickness); 
	nubC:=(x_prime+top_width+d,nub_thickness); nubD:=(0.5*d-undercut_x+d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 2
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+2*d,0); nubB:=(x_prime+2*d,nub_thickness); 
	nubC:=(x_prime+top_width+2*d,nub_thickness); nubD:=(0.5*d-undercut_x+2*d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 3
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	offset:=0.05cm;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,offset); nitrideB:=(0,nitride_thickness+offset); 
	nitrideC:=(0.5*d,nitride_thickness+offset); nitrideD:=(0.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,offset); nitrideB:=(d,nitride_thickness+offset); 
	nitrideC:=(1.5*d,nitride_thickness+offset); nitrideD:=(1.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,offset); nitrideB:=(2*d,nitride_thickness+offset); 
	nitrideC:=(2.5*d,nitride_thickness+offset); nitrideD:=(2.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	label.bot(btex 5b) Undercut Si$_x$N$_y$ with timed etch etex scaled 1, 0.5[subA,subD]); 


endfig;

beginfig(8)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.514; % 1/(cot(29.5 deg)+ cot(79.9 deg))
	undercut_x:=0.125*d;
	groove_width:=0.5*d+2*undercut_x;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 1.767; %cot(29.5 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=5.614; %tan(79.9 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=0.5658; %tan(29.5 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.178; %cot(79.9 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white;

	pair D, DE, E;
	D:=(0.5*d-undercut_x,0); DE:=(0.5*d-undercut_x,-groove_depth);E:=(0.5*d-undercut_x+termination_x,-groove_depth);
	draw D--DE--E dashed evenly withpen pencircle scaled 0.5bp withcolor .4white;
	mark_angle(D,E,DE,1);
	label.urt(btex $\delta$ etex scaled 0.75, 0.5[DE,E]);

	pair depth_top, depth_bottom;
	depth_top:=(2.6*d,0); depth_bottom:=(2.6*d,-groove_depth);
	drawdblarrow depth_top--depth_bottom withpen pencircle scaled 0.5bp;
	label.rt(btex $h$ etex scaled 0.75, 0.5[depth_top,depth_bottom]);
	
	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x,0); nubB:=(x_prime,nub_thickness); 
	nubC:=(x_prime+top_width,nub_thickness); nubD:=(0.5*d-undercut_x,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 1
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+d,0); nubB:=(x_prime+d,nub_thickness); 
	nubC:=(x_prime+top_width+d,nub_thickness); nubD:=(0.5*d-undercut_x+d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 2
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;
	draw fullcircle scaled 0.2cm shifted (x_prime+top_width+d,nub_thickness);
	label.urt(btex $\Delta h$ etex scaled 0.75, (x_prime+1.1*top_width+d,nub_thickness));

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+2*d,0); nubB:=(x_prime+2*d,nub_thickness); 
	nubC:=(x_prime+top_width+2*d,nub_thickness); nubD:=(0.5*d-undercut_x+2*d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 3
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair width_left, width_right;
	width_left:=(x_prime+2*d,2*nub_thickness); width_right:=(x_prime+top_width+2*d,2*nub_thickness);
	drawdblarrow width_left--width_right withpen pencircle scaled 0.5bp;
	label.top(btex $w$ etex scaled 0.75, 0.5[width_left,width_right]);

	label.bot(btex 6) Strip Si$_3$N$_4$ with HF etex scaled 1, 0.5[subA,subD]);

endfig;

substrate_thickness:=1.25cm;

beginfig(9)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.514; % 1/(cot(29.5 deg)+ cot(79.9 deg))
	undercut_x:=0.25*d;
	groove_width:=0.5*d+2*undercut_x;;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 1.767; %cot(29.5 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=5.614; %tan(79.9 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=0.5658; %tan(29.5 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.178; %cot(79.9 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating

	pair D, DE, E;
	D:=(0.5*d-undercut_x,0); DE:=(0.5*d-undercut_x,-groove_depth);E:=(0.5*d-undercut_x+termination_x,-groove_depth);
	draw D--DE--E dashed evenly withpen pencircle scaled 0.5bp withcolor .4white;
	mark_angle(D,E,DE,1);
	label.urt(btex $\delta$ etex scaled 0.75, 0.6[DE,E]);

endfig;

substrate_thickness:=1.3cm;
nub_thickness:=0.2*nitride_thickness;


beginfig(11)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair spaceA, spaceB;
	spaceA:=(-extra_space_x,0); spaceB:=(substrate_width+extra_space_x,0);
	draw spaceA--spaceB withcolor 1.0white;

	pair subA, subB, subC, subD, nitrideA, nitrideD, resistB, resistC;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;
	
	nitrideA:=(0,nitride_thickness); nitrideD:=(substrate_width,nitride_thickness);	
	resistB:=(0,nitride_thickness+resist_thickness); resistC:=(substrate_width,nitride_thickness+resist_thickness);
	fill nitrideA--resistB--resistC--nitrideD--cycle withcolor .5white; %draw resist
	draw nitrideA--resistB--resistC--nitrideD--cycle withcolor .5white;
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .8white; %draw more silicon
	draw nitrideA--subB--subC--nitrideD--cycle withcolor .8white;
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .2white; %draw nitride
	draw nitrideA--subB--subC--nitrideD--cycle withcolor .2white;

	pair arrowA, arrowB;
	arrowA:=(0.25*substrate_width,-0.9*substrate_thickness); arrowB:=(0.25*substrate_width,-0.3*substrate_thickness);
	drawarrow arrowA--arrowB withpen pencircle scaled 0.5bp;
	label.rt(btex $\langle$100$\rangle$ etex scaled 0.75, arrowB);

	label.top(btex Si wafer etex scaled 0.75, 0.9[subA,subD]);

	label.lft(btex Si$_x$N$_y$ etex scaled 0.75, 0.5[(substrate_width+0.45*d,0),(substrate_width+0.45*d,nitride_thickness)]);

	label.lft(btex resist etex scaled 0.75, 0.5[(substrate_width+0.45*d,nitride_thickness),(substrate_width+0.45*d,nitride_thickness+resist_thickness)]);
	
	label.bot(btex 1) Prepare wafer etex scaled 1, 0.5[subA,subD]);

endfig;

beginfig(12)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(0,nitride_thickness); resistB:=(0,nitride_thickness+resist_thickness); 
	resistC:=(0.5*d,nitride_thickness+resist_thickness); resistD:=(0.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 1

	pair resistA, resistB, resistC, resistD;
	resistA:=(d,nitride_thickness); resistB:=(d,nitride_thickness+resist_thickness); 
	resistC:=(1.5*d,nitride_thickness+resist_thickness); resistD:=(1.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 2

	pair resistA, resistB, resistC, resistD;
	resistA:=(2*d,nitride_thickness); resistB:=(2*d,nitride_thickness+resist_thickness); 
	resistC:=(2.5*d,nitride_thickness+resist_thickness); resistD:=(2.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 3

	pair subA, subB, subC, subD, nitrideA, nitrideD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	
	nitrideA:=(0,nitride_thickness); nitrideD:=(substrate_width,nitride_thickness);
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .8white; %draw more silicon
	fill nitrideA--subB--subC--nitrideD--cycle withcolor .2white; %draw nitride 

	drawdblarrow (d,-nitride_thickness)--(2*d,-nitride_thickness);
	label.bot(btex $d$ etex scaled 0.75, (1.5*d,-nitride_thickness));

	label.bot(btex 2) Pattern groove layout in resist etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(13)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	pair resistA, resistB, resistC, resistD;
	resistA:=(0,nitride_thickness); resistB:=(0,nitride_thickness+0.65*resist_thickness); 
	resistC:=(0.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(0.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 1
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(d,nitride_thickness); resistB:=(d,nitride_thickness+0.65*resist_thickness); 
	resistC:=(1.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(1.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 2
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	pair resistA, resistB, resistC, resistD;
	resistA:=(2*d,nitride_thickness); resistB:=(2*d,nitride_thickness+0.65*resist_thickness); 
	resistC:=(2.5*d,nitride_thickness+0.65*resist_thickness); resistD:=(2.5*d,nitride_thickness);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist 3
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white;

	draw (0,0)--(substrate_width,0) withpen pencircle scaled 0.75bp withcolor .7white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 1
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 2
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 3
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 3a) Transfer pattern into Si$_x$N$_y$ via RIE etex scaled 1, 0.5[subA,subD]); 

endfig;


beginfig(14)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	draw (0,0)--(substrate_width,0) withpen pencircle scaled 0.75bp withcolor .7white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 1
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 2
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .8white; %draw more silicon 3
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 3b) Remove remaining resist with RIE etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(15)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair subA, subB, subC, subD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white; %draw substrate
	draw subA--subB--subC--subD--cycle withcolor .8white;

	label.bot(btex 4) Remove native SiO$_2$ with BOE etex scaled 1, 0.5[subA,subD]); 
	
endfig;

beginfig(16)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.706175; % 1/(cot(54.7 deg)+ cot(54.7 deg))
	groove_width:=0.5*d;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 0.708039; %cot(54.7 deg)
	termination_x:=groove_depth*cot_delta;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ;
	SiA:=(0,-substrate_thickness); SiB:=(0,0); SiC:=(0.5*d,0); SiD:=(0.5*d+termination_x,-groove_depth); 
	SiE:=(d,0); SiF:=(1.5*d,0); SiG:=(1.5*d+termination_x,-groove_depth); 
	SiH:=(2*d,0); SiI:=(2.5*d,0); SiJ:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--cycle withcolor .8white;
	mark_angle(SiC,SiD,SiE,1);
	label.lrt(btex $\theta$ etex scaled 1.0, 0.35[SiC,SiE]);

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,0); nitrideB:=(0,nitride_thickness); 
	nitrideC:=(0.5*d,nitride_thickness); nitrideD:=(0.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,0); nitrideB:=(d,nitride_thickness); 
	nitrideC:=(1.5*d,nitride_thickness); nitrideD:=(1.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,0); nitrideB:=(2*d,nitride_thickness); 
	nitrideC:=(2.5*d,nitride_thickness); nitrideD:=(2.5*d,0);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	label.bot(btex 5a) KOH etch exposes $\{$111$\}$ planes in Si etex scaled 1, 0.5[subA,subD]); 

endfig;

beginfig(17)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.706175; % 1/(cot(54.7 deg)+ cot(54.7 deg))
	undercut_x:=0.1*d;
	groove_width:=0.5*d+2*undercut_x;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 0.708039; %cot(54.7 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=1.41235; %tan(54.7 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=1.41235; %tan(54.7 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.708039; %cot(54.7 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x,0); nubB:=(x_prime-0.5*undercut_x,nub_thickness); 
	nubC:=(x_prime+top_width,nub_thickness); nubD:=(0.5*d-undercut_x,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 1
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+d,0); nubB:=(x_prime-0.5*undercut_x+d,nub_thickness); 
	nubC:=(x_prime+top_width+d,nub_thickness); nubD:=(0.5*d-undercut_x+d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 2
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+2*d,0); nubB:=(x_prime-0.5*undercut_x+2*d,nub_thickness); 
	nubC:=(x_prime+top_width+2*d,nub_thickness); nubD:=(0.5*d-undercut_x+2*d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 3
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	offset:=0.05cm;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(0,offset); nitrideB:=(0,nitride_thickness+offset); 
	nitrideC:=(0.5*d,nitride_thickness+offset); nitrideD:=(0.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 1
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(d,offset); nitrideB:=(d,nitride_thickness+offset); 
	nitrideC:=(1.5*d,nitride_thickness+offset); nitrideD:=(1.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 2
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	pair nitrideA, nitrideB, nitrideC, nitrideD;
	nitrideA:=(2*d,offset); nitrideB:=(2*d,nitride_thickness+offset); 
	nitrideC:=(2.5*d,nitride_thickness+offset); nitrideD:=(2.5*d,offset);
	fill nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white; %draw nitride 3
	draw nitrideA--nitrideB--nitrideC--nitrideD--cycle withcolor .2white;

	label.bot(btex 5b) Undercut Si$_x$N$_y$ with timed etch etex scaled 1, 0.5[subA,subD]); 


endfig;

beginfig(18)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.706175; % 1/(cot(54.7 deg)+ cot(54.7 deg))
	undercut_x:=0.1*d;
	groove_width:=0.5*d+2*undercut_x;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 0.708039; %cot(54.7 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=1.41235; %tan(54.7 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=1.41235; %tan(54.7 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.708039; %cot(54.7 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white;

	pair D, DE, E;
	D:=(0.5*d-undercut_x,0); DE:=(0.5*d-undercut_x,-groove_depth);E:=(0.5*d-undercut_x+termination_x,-groove_depth);
	draw D--DE--E dashed evenly withpen pencircle scaled 0.5bp withcolor .4white;
	mark_angle(D,E,DE,1);
	label.urt(btex $\delta$ etex scaled 1, 0.3[DE,E]);

	pair depth_top, depth_bottom;
	depth_top:=(2.6*d,0); depth_bottom:=(2.6*d,-groove_depth);
	drawdblarrow depth_top--depth_bottom withpen pencircle scaled 0.5bp;
	label.rt(btex $h$ etex scaled 1, 0.5[depth_top,depth_bottom]);
	
	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x,0); nubB:=(x_prime-0.33*undercut_x,nub_thickness); 
	nubC:=(x_prime+top_width,nub_thickness); nubD:=(0.5*d-undercut_x,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 1
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;
	%draw nubA;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+d,0); nubB:=(x_prime-0.33*undercut_x+d,nub_thickness); 
	nubC:=(x_prime+top_width+d,nub_thickness); nubD:=(0.5*d-undercut_x+d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 2
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;
	draw fullcircle scaled 0.2cm shifted (x_prime+top_width+d,nub_thickness);
	label.urt(btex $\Delta h$ etex scaled 1, (x_prime+1.1*top_width+d,nub_thickness));

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+2*d,0); nubB:=(x_prime-0.33*undercut_x+2*d,nub_thickness); 
	nubC:=(x_prime+top_width+2*d,nub_thickness); nubD:=(0.5*d-undercut_x+2*d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 3
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair width_left, width_right;
	width_left:=(x_prime+2*d-0.33*undercut_x,2.5*nub_thickness); width_right:=(x_prime+top_width+2*d,2.5*nub_thickness);
	drawdblarrow width_left--width_right withpen pencircle scaled 0.5bp;
	label.top(btex $w$ etex scaled 1, 0.5[width_left,width_right]);

	label.bot(btex 6) Strip Si$_x$N$_y$ with HF etex scaled 1, 0.5[subA,subD]);

endfig;

beginfig(19)
	pair space_xA, space_xB, space_yA, space_yB;
	space_xA:=(-extra_space_x,0); space_xB:=(substrate_width+extra_space_x,0);
	draw space_xA--space_xB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,nitride_thickness+resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;
	
	depth_factor:=0.706175; % 1/(cot(54.7 deg)+ cot(54.7 deg))
	undercut_x:=0.1*d;
	groove_width:=0.5*d+2*undercut_x;
	groove_depth:=groove_width*depth_factor;
	cot_delta:= 0.708039; %cot(54.7 deg)
	termination_x:=groove_depth*cot_delta;

	tan_epsilon:=1.41235; %tan(54.7 deg)
	start_y_intersect:=undercut_x*tan_epsilon;
	tan_delta:=1.41235; %tan(54.7 deg)
	end_y_intersect:=undercut_x*tan_delta;

	cot_epsilon:=0.708039; %cot(54.7 deg)
	b:=-tan_epsilon*undercut_x;
	x_prime:=cot_epsilon*nub_thickness-cot_epsilon*b;
	top_width:=d-groove_width;

	pair SiA, SiB, SiC, SiD, SiE, SiF, SiG, SiH, SiI, SiJ, SiK, SiL;
	SiA:=(-0.5*d-undercut_x+termination_x,-substrate_thickness); SiB:=(-0.5*d-undercut_x+termination_x,-groove_depth); SiC:=(undercut_x,0); SiD:=(0.5*d-undercut_x,0);
	SiE:=(0.5*d-undercut_x+termination_x,-groove_depth); SiF:=(d+undercut_x,0); SiG:=(1.5*d-undercut_x,0); 
	SiH:=(1.5*d-undercut_x+termination_x,-groove_depth); SiI:=(2*d+undercut_x,0); SiJ:=(2.5*d-undercut_x,0); 
	SiK:=(2.5*d,-end_y_intersect); SiL:=(2.5*d,-substrate_thickness);
	fill SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white; %draw grating
	draw SiA--SiB--SiC--SiD--SiE--SiF--SiG--SiH--SiI--SiJ--SiK--SiL--cycle withcolor .8white;

	pair D, DE, E;
	D:=(0.5*d-undercut_x,0); DE:=(0.5*d-undercut_x,-groove_depth);E:=(0.5*d-undercut_x+termination_x,-groove_depth);
	%draw D--DE--E dashed evenly withpen pencircle scaled 0.5bp withcolor .4white;
	%mark_angle(D,E,DE,1);
	%label.urt(btex $\delta$ etex scaled 1, 0.3[DE,E]);

	pair depth_top, depth_bottom;
	depth_top:=(2.6*d,0); depth_bottom:=(2.6*d,-groove_depth);
	drawdblarrow depth_top--depth_bottom withpen pencircle scaled 0.5bp;
	label.rt(btex $\sim 100$ nm etex scaled 1, 0.5[depth_top,depth_bottom]);
	
	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x,0); nubB:=(x_prime-0.33*undercut_x,nub_thickness); 
	nubC:=(x_prime+top_width,nub_thickness); nubD:=(0.5*d-undercut_x,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 1
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;
	%draw nubA;

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+d,0); nubB:=(x_prime-0.33*undercut_x+d,nub_thickness); 
	nubC:=(x_prime+top_width+d,nub_thickness); nubD:=(0.5*d-undercut_x+d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 2
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;
	%draw fullcircle scaled 0.2cm shifted (x_prime+top_width+d,nub_thickness);
	%label.urt(btex $\Delta h$ etex scaled 1, (x_prime+1.1*top_width+d,nub_thickness));

	drawdblarrow (undercut_x,2.5*nub_thickness)--(undercut_x+d,2.5*nub_thickness) withpen pencircle scaled 0.5bp;
	label.top(btex $200$ nm etex scaled 1, 0.5[(undercut_x,2.5*nub_thickness),(undercut_x+d,2.5*nub_thickness)]);

	pair nubA, nubB, nubC, nubD;
	nubA:=(undercut_x+2*d,0); nubB:=(x_prime-0.33*undercut_x+2*d,nub_thickness); 
	nubC:=(x_prime+top_width+2*d,nub_thickness); nubD:=(0.5*d-undercut_x+2*d,0);
	fill nubA--nubB--nubC--nubD--cycle withcolor .8white; %draw nub 3
	draw nubA--nubB--nubC--nubD--cycle withcolor .8white;

	pair width_left, width_right;
	width_left:=(x_prime+2*d-0.33*undercut_x,2.5*nub_thickness); width_right:=(x_prime+top_width+2*d,2.5*nub_thickness);
	drawdblarrow width_left--width_right withpen pencircle scaled 0.5bp;
	label.top(btex $\sim 60$ nm etex scaled 1, 0.5[width_left,width_right]);

	%label.bot(btex 6) Strip Si$_x$N$_y$ with HF etex scaled 1, 0.5[subA,subD]);

endfig;

bye
