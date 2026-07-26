outputtemplate:="%j%c.mps";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath", mode=rerun);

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

w:= 2.cm; %step width
extra_space_x:=0.75cm;
extra_space_y:=0.5cm;
substrate_width:=3*w;
substrate_thickness:=1.75cm;
resist_thickness:=0.9*w;
label_scale:=1.0;

resist_area:=w*resist_thickness;

beginfig(1)

	pair subA, subB, subC, subD, resistA, resistB, resistC, resistD, arrowA, arrowB, label_point;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white;
	draw subA--subB--subC--subD--cycle withcolor .8white;
	label.top(btex substrate etex scaled label_scale, 0.8[subA,subD]);

	resistA:=(0,0); resistB:=(0,resist_thickness); resistC:=(w,resist_thickness); resistD:=(w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	arrowA:=(0.5*w,1.1*resist_thickness); arrowB:=(0.5*w,1.8*resist_thickness);
	drawarrow arrowB--arrowA withpen pencircle scaled 1bp;
	label.top(btex $D$ etex scaled label_scale, arrowB);
	drawdblarrow 0.4[resistA,resistD]--0.4[resistB,resistC] withpen pencircle scaled 0.25bp;
	label.lft(btex $h_0$ etex scaled label_scale, 0.5[0.4[resistA,resistD],0.4[resistB,resistC]]);

	resistA:=(w,0); resistB:=(w,resist_thickness); resistC:=(2*w,resist_thickness); resistD:=(2*w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%arrowA:=(1.5*w,1.1*resist_thickness); arrowB:=(1.5*w,1.8*resist_thickness);
	%drawarrow arrowB--arrowA withpen pencircle scaled 0.5bp;
	%label.top(btex $D_1$ etex scaled label_scale, arrowB); 

	resistA:=(2*w,0); resistB:=(2*w,resist_thickness); resistC:=(3*w,resist_thickness); resistD:=(3*w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	arrowA:=(2.5*w,1.1*resist_thickness); arrowB:=(2.5*w,1.8*resist_thickness);
	drawarrow arrowB--arrowA withpen pencircle scaled 1bp;
	label.top(btex $D$ etex scaled label_scale, arrowB);

	label_point:=(1.5*w,0.3*resist_thickness);
	%label.top(btex $M_{w,0}$ etex scaled label_scale, label_point);

	%resistA:=(3*w,0); resistB:=(3*w,resist_thickness); resistC:=(4*w,resist_thickness); resistD:=(4*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%arrowA:=(3.5*w,1.1*resist_thickness); arrowB:=(3.5*w,1.8*resist_thickness);
	%drawarrow arrowB--arrowA withpen pencircle scaled 1.5bp;
	%label.top(btex $D_3$ etex scaled label_scale, arrowB);

	%resistA:=(4*w,0); resistB:=(4*w,resist_thickness); resistC:=(5*w,resist_thickness); resistD:=(5*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	label.lft(btex resist etex scaled label_scale, 0.87[(0,0.15*resist_thickness),(substrate_width,0.15*resist_thickness)]);

	pair spaceA, spaceB, space_yA, space_yB;
	spaceA:=(-extra_space_x,-substrate_thickness); spaceB:=(substrate_width+extra_space_x,-substrate_thickness);
	draw spaceA--spaceB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	label.bot(btex 1) Electron exposure with a fixed dose $D$ etex, 0.5[subA,subD]);

endfig;

beginfig(2)

	pair subA, subB, subC, subD, resistA, resistB, resistC, resistD, arrowA, arrowB, label_point;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white;
	draw subA--subB--subC--subD--cycle withcolor .8white;

	resistA:=(0,0); resistB:=(0,resist_thickness); resistC:=(w,resist_thickness); resistD:=(w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	label_point:=(0.5*w,0.3*resist_thickness);
	label.top(btex $M_w'$ etex scaled label_scale, label_point);

	resistA:=(w,0); resistB:=(w,resist_thickness); resistC:=(2*w,resist_thickness); resistD:=(2*w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	label_point:=(1.5*w,0.3*resist_thickness);
	label.top(btex $M_{w,0}$ etex scaled label_scale, label_point);

	resistA:=(2*w,0); resistB:=(2*w,resist_thickness); resistC:=(3*w,resist_thickness); resistD:=(3*w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	label_point:=(2.5*w,0.3*resist_thickness);
	label.top(btex $M_w'$ etex scaled label_scale, label_point);

	%resistA:=(3*w,0); resistB:=(3*w,resist_thickness); resistC:=(4*w,resist_thickness); resistD:=(4*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%label_point:=(3.5*w,0.3*resist_thickness);
	%label.top(btex $M_{w,3}$ etex scaled label_scale, label_point);

	%resistA:=(4*w,0); resistB:=(4*w,resist_thickness); resistC:=(5*w,resist_thickness); resistD:=(5*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%label_point:=(4.5*w,0.3*resist_thickness);
	%label.top(btex $M_{w,0}$ etex scaled label_scale, label_point);

	pair spaceA, spaceB, space_yA, space_yB;
	spaceA:=(-extra_space_x,-substrate_thickness); spaceB:=(substrate_width+extra_space_x,-substrate_thickness);
	draw spaceA--spaceB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	label.bot(btex 2) Dose causes $M_w$ to be reduced from $M_{w,0}$ to $M_w'$ etex, 0.5[subA,subD]);

endfig;

beginfig(3)

	pair subA, subB, subC, subD, resistA, resistB, resistC, resistD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white;
	draw subA--subB--subC--subD--cycle withcolor .8white;

	%resistA:=(0,0); resistB:=(0,resist_thickness); resistC:=(w,resist_thickness); resistD:=(w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%drawdblarrow resistA--resistD withpen pencircle scaled 0.25bp;
	%label.bot(btex $w_0$ etex scaled label_scale, 0.5[resistA,resistD]);
	%drawdblarrow 0.5[resistA,resistD]--0.5[resistB,resistC] withpen pencircle scaled 0.25bp;
	%label.lft(btex $h_0$ etex scaled label_scale, 0.5[0.5[resistA,resistD],0.5[resistB,resistC]]);

	resistA:=(w,0); resistB:=(w,resist_thickness); resistC:=(2*w,resist_thickness); resistD:=(2*w,0);
	fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%drawdblarrow resistA--resistD withpen pencircle scaled 0.25bp;
	%label.bot(btex $w$ etex scaled label_scale, 0.5[resistA,resistD]);
	drawdblarrow 0.25[resistA,resistD]--0.25[resistB,resistC] withpen pencircle scaled 0.25bp;
	label.lft(btex $h_0$ etex scaled label_scale, 0.5[0.25[resistA,resistD],0.25[resistB,resistC]]);
	label.top(btex $T_g$ etex scaled label_scale, (1.5*w,0.3*resist_thickness));

	%resistA:=(2*w,0); resistB:=(2*w,0.33*resist_thickness); resistC:=(3*w,0.33*resist_thickness); resistD:=(3*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%drawdblarrow resistA--resistD withpen pencircle scaled 0.25bp;
	%label.bot(btex $w_2$ etex scaled label_scale, 0.5[resistA,resistD]);
	%drawdblarrow 0.5[resistA,resistD]--0.5[resistB,resistC] withpen pencircle scaled 0.25bp;
	%label.lft(btex $h_2$ etex scaled label_scale, 0.5[0.5[resistA,resistD],0.5[resistB,resistC]]);

	%resistA:=(3*w,0); resistB:=(3*w,0*resist_thickness); resistC:=(4*w,0*resist_thickness); resistD:=(4*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%drawdblarrow resistA--resistD withpen pencircle scaled 0.25bp;
	%label.bot(btex $w_3$ etex scaled label_scale, 0.5[resistA,resistD]);
	%drawdblarrow 0.5[resistA,resistD]--0.5[resistB,resistC] withpen pencircle scaled 0.25bp;

	%resistA:=(4*w,0); resistB:=(4*w,resist_thickness); resistC:=(5*w,resist_thickness); resistD:=(5*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%drawdblarrow resistA--resistD withpen pencircle scaled 0.25bp;
	%label.bot(btex $w_0$ etex scaled label_scale, 0.5[resistA,resistD]);
	%drawdblarrow 0.5[resistA,resistD]--0.5[resistB,resistC] withpen pencircle scaled 0.25bp;
	%label.lft(btex $h_0$ etex scaled label_scale, 0.5[0.5[resistA,resistD],0.5[resistB,resistC]]);

	pair spaceA, spaceB, space_yA, space_yB;
	spaceA:=(-extra_space_x,-substrate_thickness); spaceB:=(substrate_width+extra_space_x,-substrate_thickness);
	draw spaceA--spaceB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	label.bot(btex 3) Wet development leaves laminar structure etex, 0.5[subA,subD]);

endfig;

beginfig(4)

	pair subA, subB, subC, subD, resistA, resistB, resistC, resistD;
	subA:=(0,-substrate_thickness); subB:=(0,0); subC:=(substrate_width,0); subD:=(substrate_width,-substrate_thickness);
	fill subA--subB--subC--subD--cycle withcolor .8white;
	draw subA--subB--subC--subD--cycle withcolor .8white;

	path p; 
	p:=(0.5*w,0) .. (1.5*w,1.02843cm) .. (2.5*w,0) -- cycle;

	fill p withcolor .5white;
	%draw (0.5*w,0) .. (1.5*w,1.02843cm) .. (2.5*w,0) dashed evenly;

	%resistA:=(0,0); resistB:=(0,resist_thickness); resistC:=(w,resist_thickness); resistD:=(w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%label_point:=(0.5*w,0.3*resist_thickness);
	%label.top(btex $T_{g,0}$ etex scaled label_scale, label_point);

	resistA:=(w,0); resistB:=(w,resist_thickness); resistC:=(2*w,resist_thickness); resistD:=(2*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	draw resistA--resistB--resistC--resistD dashed evenly; %draw resist
	label_point:=(1.5*w,0.3*.66*resist_thickness);
	label.top(btex $T_g$ etex scaled label_scale, label_point);

	%resistA:=(2*w,0); resistB:=(2*w,0.33*resist_thickness); resistC:=(3*w,0.33*resist_thickness); resistD:=(3*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%label_point:=(2.5*w,0.005*resist_thickness);
	%label.top(btex $T_{g,2}$ etex scaled label_scale, 0.5[resistA,resistD]);

	%resistA:=(3*w,0); resistB:=(3*w,0*resist_thickness); resistC:=(4*w,0*resist_thickness); resistD:=(4*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist

	%resistA:=(4*w,0); resistB:=(4*w,resist_thickness); resistC:=(5*w,resist_thickness); resistD:=(5*w,0);
	%fill resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%draw resistA--resistB--resistC--resistD--cycle withcolor .5white; %draw resist
	%label_point:=(4.5*w,0.3*resist_thickness);
	%label.top(btex $T_{g,0}$ etex scaled label_scale, label_point);
	
	pair spaceA, spaceB, space_yA, space_yB;
	spaceA:=(-extra_space_x,-substrate_thickness); spaceB:=(substrate_width+extra_space_x,-substrate_thickness);
	draw spaceA--spaceB withcolor 1.0white;
	space_yA:=(0,-substrate_thickness-extra_space_y); space_yB:=(0,resist_thickness+extra_space_y);
	draw space_yA--space_yB withcolor 1.0white;

	label.bot(btex 4) Patterned resist can be reflowed at $T>T_g$ etex, 0.5[subA,subD]);

	%draw (0.5*substrate_width,0); draw (0.831*substrate_width,0);
	%draw (0.5*substrate_width,1.0cm);
	mark_angle((0.65*substrate_width,0),(0.831*substrate_width,0),(0.65*substrate_width,1.4cm),1);
	label.ulft(btex $\theta$ etex scaled 0.9,(0.79*substrate_width,0));

endfig;


bye