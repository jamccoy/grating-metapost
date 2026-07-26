%outputtemplate:="%j%c.mps";

outputformat:="png"; 
outputtemplate:="%j-%c.%o";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath,mathtools,physics", mode=rerun);

% set some user-adjustable constants
angle_radius := 0.55cm;
smaller_angle_radius := 0.35cm;
larger_angle_radius := 2.5*angle_radius;
larger_larger_angle_radius := 4*angle_radius;
larger_larger_angle_radius_alt := 5.25*angle_radius;
larger_larger_larger_angle_radius := 5.5*angle_radius;
largest_angle_radius := 10.0*angle_radius;
%larger_larger_larger_angle_radius_alt := 5.25*angle_radius;
larger_larger_larger_angle_radius_alt := 8.0*angle_radius;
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
  pair A, B, C, D, O;
  A:=(-5.0cm,-3.0cm); B:=(5.0cm,-3.0cm);
  C:=(5.0cm,3.0cm);   D:=(-5.0cm,3.0cm);
  O:=(0,0);
  fill A--C--B--D--cycle withcolor .8white;
  draw (-5.0cm,0)--(5.0cm,0) dashed evenly withcolor 0.5*white;
  draw (0,-3.0cm)--(0,3.0cm) dashed evenly withcolor 0.5*white;
  drawarrow (0,0)--(1cm,0) withpen pencircle scaled 0.75bp;
  drawarrow (0,0)--(0,1cm) withpen pencircle scaled 0.75bp;

  draw (2.5cm,1.5cm)--(2.5cm,0) withcolor 0.5*white;;
  mark_angle(C,O,B,1);
  mark_angle(D,O,A,1);

  label.lft(textext("$2\gamma$") scaled 1,(-0.5cm,0));
  label.urt(textext("$y$") scaled 1,(0,1.0cm));
  label.rt(textext("$z$") scaled 1,(1.0cm,0));
  label.rt(textext("$r$") scaled 1,(2.5cm,0.75cm));

  draw O withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted O;
	label.lrt(textext("$x$"), O);

endfig;

beginfig(2)
  pair A, B, C, D, O;
  A:=(-5.0cm,-3.0cm); B:=(5.0cm,-3.0cm);
  C:=(5.0cm,3.0cm);   D:=(-5.0cm,3.0cm);
  O:=(0,0);
  fill A--C--B--D--cycle withcolor .8white;
  draw (-5.0cm,0)--(5.0cm,0) dashed evenly withcolor 0.5*white;
  draw (0,-3.0cm)--(0,3.0cm) dashed evenly withcolor 0.5*white;
  drawarrow (0,0)--(5cm,0) withpen pencircle scaled 0.75bp;
  drawarrow (0,0)--(0,3cm) withpen pencircle scaled 0.75bp;

  %draw (2.5cm,1.5cm)--(2.5cm,0) withcolor 0.5*white;
  draw (5.0cm,3.0cm)--(5.0cm,0) withcolor 0.5*white;
  mark_angle(C,O,B,1);
  mark_angle(D,O,A,1);

  label.lft(textext("$2\gamma$") scaled 1,(-0.5cm,0));
  label.urt(textext("$k'_{y,n}$") scaled 1,(0,1.0cm));
  label.bot(textext("$k_z$") scaled 1,(1.5cm,0));
  label.rt(textext("$k_r$") scaled 1,(5.0cm,1.5cm));

  draw O withpen pencircle scaled 2bp;
  draw fullcircle scaled 0.2cm shifted O;
	label.lrt(textext("$k'_{x,n}$"), O);

endfig;

bye