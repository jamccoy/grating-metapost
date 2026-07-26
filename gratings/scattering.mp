outputtemplate:="%j%c.mps";

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath", mode=rerun);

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

beginfig(1)
    fill fullcircle scaled 6cm withcolor .9white;
    draw fullcircle scaled 6cm;

    draw (0,0)--(0,4cm) dashed evenly;
    draw (-4cm,0)--(4cm,0) dashed evenly;

    drawarrow (-4cm,3.5cm)--(0,1.5cm) withpen pencircle scaled 0.5bp;
    drawarrow (0,1.5cm)--(4cm,3.5cm) withpen pencircle scaled 0.5bp;

    drawarrow (-4cm,2cm)--(0,0) withpen pencircle scaled 0.5bp;
    drawarrow (0,0)--(4cm,2cm) withpen pencircle scaled 0.5bp;

    drawarrow (0,0)--(0,1.5cm) withpen pencircle scaled 1bp;

    %mark_angle((0,4cm),(0,1.5cm),(-4cm,3.5cm),1);
    mark_angle((-4cm,0),(0,0),(-4cm,2cm),1);
    mark_angle((4cm,0),(0,0),(4cm,2cm),1);

    draw (0,0) withpen pencircle scaled 2bp;
    label.bot(textext("$+ \mathcal{Z} q_e$"),(0,0));
    draw (0,1.5cm) withpen pencircle scaled 2bp;
    label.llft(textext("$-q_e$"),(0,1.5cm));

    label.rt(textext("$\Delta \mathbold{r}_j$"),0.5[(0,0),(0,1.5cm)]);
    label.top(textext("$\mathbold{k}$"),0.5[(-4cm,3.5cm),(0,1.5cm)]);
    label.ulft(textext("$\theta_{sc}$"),0.82[(-4cm,0),(0,0)]);
    label.top(textext("$\mathbold{k}'$"),0.5[(0,1.5cm),(4cm,3.5cm)]);
  
endfig;

beginfig(2)
  slope:=1.3;
  u:=1cm;
  path p;
  p = (0,u);
  for i=5.5 step .001 until 19:
    hide( pair A; A = ((i-5)*u, 7*(sind (i*180/3.14))/i *u);
          draw A withpen pencircle scaled 1pt );
  endfor;
  draw p;
  drawdblarrow (0,-0.65cm)--(0,0.9cm) withpen pencircle scaled 0.5bp;
  label.lft(textext("$\sigma$"),0.5[(0,-0.65cm),(0,0.9cm)]);
  
  draw (0,4.41cm)--(2.7cm,0.9cm) withpen pencircle scaled 0.5bp;
  draw (2.008cm,4.41cm)--(5.9cm,-0.65cm) withpen pencircle scaled 0.5bp;

  draw (2.7cm,0.9cm)--(5.4cm,4.41cm) withpen pencircle scaled 0.5bp;
  draw (5.9cm,-0.65cm)--(9.792cm,4.41cm) withpen pencircle scaled 0.5bp;

  draw (0,0.9cm)--(14cm,0.9cm) dashed evenly withpen pencircle scaled 0.5bp;
  draw (0,-0.65cm)--(14cm,-0.65cm) dashed evenly withpen pencircle scaled 0.5bp;

  mark_angle((0,4.41cm),(2.7cm,0.9cm),(0,0.9cm),1);
  mark_angle((5.4cm,4.41cm),(2.7cm,0.9cm),(14cm,0.9cm),1);

  mark_angle((2.008cm,4.41cm),(5.9cm,-0.65cm),(0,-0.65cm),1);
  mark_angle((9.792cm,4.41cm),(5.9cm,-0.65cm),(14cm,-0.65cm),1);
  label.top(textext("$\zeta$"),0.72[(0,0.9cm),(2.7cm,0.9cm)]);

endfig;

beginfig(3)
    drawarrow (0,0)--(0,3cm) dashed evenly;
    label.top(textext("$\mathbold{E}_0$"),(0,3cm));

    drawarrow (0,0)--(2.772cm,-1.148cm) dashed evenly;
    label.rt(textext("$\mathbold{H}_0$"),(2.772cm,-1.148cm));

    %draw (-4cm,0)--(4cm,0) dashed evenly;

    %drawarrow (-4cm,3.5cm)--(0,1.5cm) withpen pencircle scaled 0.5bp;
    %drawarrow (0,1.5cm)--(4cm,3.5cm) withpen pencircle scaled 0.5bp;

    drawarrow (-3cm,-1.24cm)--(0,0) withpen pencircle scaled 0.5bp;
    label.ulft(textext("$\mathbold{k}$"),0.5[(-3cm,-1.24cm),(0,0)]);

    drawarrow (0,0)--(2cm,2cm) withpen pencircle scaled 0.5bp;
    label.top(textext("$\mathbold{k}'$"),0.5[(0,0),(2cm,2cm)]);

    drawarrow (0,0)--(0,1.5cm) withpen pencircle scaled 1bp;

    draw (0,0) withpen pencircle scaled 2bp;
    label.bot(textext("$-q_e$"),(0,0));

    mark_angle((0,3cm),(0,0),(2cm,2cm),1);
    label.rt(textext("$\Theta$"),(0.075cm,0.75cm));

    label.lft(textext("$\Delta \mathbold{X}_j$"),0.5[(0,0),(0,1.5cm)]);
    %label.top(textext("$\mathbold{k}$"),0.5[(-4cm,3.5cm),(0,1.5cm)]);
    
  
endfig;
bye