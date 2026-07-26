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

input latexmp;
setupLaTeXMP(packages="amssymb,fixmath", mode=rerun);

beginfig(1)
	g:= 2.75cm; %sets symmetry of blazed grating
	h:= 2.0cm; %height of groove
	d:= 4.0cm; %groove spacing
	labelscale:=1;
    
	pair origin,def_y_axis,def_x_axis;
	origin:=(0,-1cm); def_y_axis:=(0,3.5cm); def_x_axis:=(9.0cm,-1cm);
	drawarrow origin--def_y_axis withpen pencircle scaled 0.5bp;
	label.lft(btex $y$ etex, 0.9[origin,def_y_axis]);
	drawarrow origin--def_x_axis withpen pencircle scaled 0.5bp;
	label.bot(btex $x$ etex, 0.95[origin,def_x_axis]);
	draw fullcircle scaled 0.2cm shifted origin withpen pencircle scaled 0.5bp;
	draw origin withpen pencircle scaled 2bp;
	label.llft(btex $z$ etex, origin);

	pair A,B,C,D,E;
	A:=(0,0); B:=(g,h); C:=(d,0); D:=(d+g,h); E:=(2*d,0);
	draw A--B--C--D--E withpen pencircle scaled 1bp;
	label.rt(btex $\Sigma$ etex, E);
	label.ulft(btex $f(x)$ etex, 0.5[A,B]);

	pair nA,nB;
	%nA:=0.5[B,C];
	nA:=(3.375cm,1cm); nB:=(4cm,1.391cm);
	drawarrow nA--nB withpen pencircle scaled 0.5bp scaled 1bp;
	label.urt(textext("$\mathbf{\hat{n}}$"), nB);

	pair dA,dB;
	dA:=(d,-0.5cm); dB:=(2*d,-0.5cm);
	drawdblarrow dA--dB withpen pencircle scaled 0.5bp dashed evenly;
	label.bot(btex $d$ etex, 0.5[dA,dB]);

	pair maxA,maxB;
	maxA:=(0,h); maxB:=(2*d,h);
	draw maxA--maxB withpen pencircle scaled 0.5bp dashed evenly withcolor .5*white;
	label.rt(btex $f(x)_{max}$ etex, maxB);
	
	%pair ktail,khead,k_xcomp,k_ycomp;
	%ktail:=(1.0cm,3.0cm); khead:=(1.7cm,2.2cm); k_xcomp:=(1.0cm,2.2cm); k_ycomp:=(1.7cm,3.0cm);
	%draw khead--k_ycomp withpen pencircle scaled 0.5bp dashed evenly;
	%draw khead--k_xcomp withpen pencircle scaled 0.5bp dashed evenly;
	%drawarrow ktail--khead withpen pencircle scaled 0.5bp;
	%mark_angle(ktail,khead,k_ycomp,1);
	%label.llft(btex $\hat{k}$ etex, 0.5[ktail,khead]);
	%label.lft(btex $\theta$ etex scaled 0.75, 0.5[khead,k_ycomp]);
	
	%label(btex $\epsilon_+$, $\mu_+$ etex, (6.0cm,3.0cm));
	%label(btex $\epsilon_-$, $\mu_-$ etex, (6.0cm,0));
	
endfig;

beginfig(2)
	g:= 2.75cm; %sets symmetry of blazed grating
	h:= 2.0cm; %height of groove
	d:= 4.0cm; %groove spacing
	labelscale:=1;
    
	pair origin,def_y_axis,def_x_axis;
	origin:=(0,-1cm); def_y_axis:=(0,3.5cm); def_x_axis:=(9.0cm,-1cm);
	drawarrow origin--def_y_axis withpen pencircle scaled 0.5bp;
	label.lft(btex $y$ etex, 0.9[origin,def_y_axis]);
	drawarrow origin--def_x_axis withpen pencircle scaled 0.5bp;
	label.bot(btex $x$ etex, 0.95[origin,def_x_axis]);
	draw fullcircle scaled 0.2cm shifted origin withpen pencircle scaled 0.5bp;
	draw origin withpen pencircle scaled 2bp;
	label.llft(btex $z$ etex, origin);

	pair A,B,C,D,E;
	A:=(0,0); B:=(g,h); C:=(d,0); D:=(d+g,h); E:=(2*d,0);
	draw A--B--C--D--E withpen pencircle scaled 1bp;
	label.rt(btex $\Sigma$ etex, E);
	label.ulft(btex $f(x)$ etex, 0.5[A,B]);

	pair nA,nB;
	%nA:=0.5[B,C];
	nA:=(3.375cm,1cm); nB:=(4cm,1.391cm);
	drawarrow nA--nB withpen pencircle scaled 0.5bp scaled 1bp;
	label.urt(textext("$\mathbf{\hat{n}}$"), nB);

	label(btex region 1 etex, (6.0cm,3.0cm));
	label(btex region 2 etex, (6.0cm,0));
	
endfig;

beginfig(3)
	g:= 2.75cm; %sets symmetry of blazed grating
	h:= 2.0cm; %height of groove
	d:= 4.0cm; %groove spacing
	labelscale:=1;

	pair A,AB,B,BC,C,CD,D,DA;
	A:=(0,0); AB:=(0.2*g,0.4*h); B:=(g,h); BC:=(g+0.6*d,0.9*h); 
	C:=(d+g,h); CD:=(g+0.4*d,0.3*h); D:=(d,0); DA:=(0.5*d,0.4cm);
	draw A .. tension 2 .. AB .. B;
	draw B .. tension 2 .. BC .. C;
	draw C .. tension 2 .. CD .. D;
	draw D .. tension 2 .. DA .. A;
	label.lrt(btex $\Sigma$ etex, D);
	label(btex medium 1 etex, (5.5cm,2.25cm));
	label(btex medium 2 etex, (2.0cm,0));

	pair nA,nB;
	nA:=(4cm,1cm); nB:=(4cm,1.5cm);
	drawarrow nA--nB withpen pencircle scaled 0.5bp scaled 1bp;
	label.urt(textext("$\mathbf{\hat{n}}$"), nB);
	
endfig;


beginfig(4)
	L:= 4cm;
	right_edge:= 1.2*L; left_edge:= 0;
	bottom_edge:= -0.2*L; top_edge:= L;

	drawarrow (right_edge,0.8*L)--(left_edge,0.8*L) withpen pencircle scaled 0.5bp; label.lft(textext("$\mathbold{H}_0$"), (left_edge,0.8*L));
	drawarrow (right_edge,0.6*L)--(left_edge,0.6*L) withpen pencircle scaled 0.5bp; label.lft(textext("$\mathbold{H}_0$"), (left_edge,0.6*L));
	drawarrow (right_edge,0.4*L)--(left_edge,0.4*L) withpen pencircle scaled 0.5bp; label.lft(textext("$\mathbold{H}_0$"), (left_edge,0.4*L));
	drawarrow (right_edge,0.2*L)--(left_edge,0.2*L) withpen pencircle scaled 0.5bp; label.lft(textext("$\mathbold{H}_0$"), (left_edge,0.2*L));
	drawarrow (right_edge,0)--(left_edge,0) withpen pencircle scaled 0.5bp; label.lft(textext("$\mathbold{H}_0$"), (0,0));

	drawarrow (0.2*L,bottom_edge)--(0.2*L,top_edge) withpen pencircle scaled 0.5bp; label.top(textext("$\mathbold{E}_0$"), (0.2*L,top_edge));
	drawarrow (0.4*L,bottom_edge)--(0.4*L,top_edge) withpen pencircle scaled 0.5bp; label.top(textext("$\mathbold{E}_0$"), (0.4*L,top_edge));
	drawarrow (0.6*L,bottom_edge)--(0.6*L,top_edge) withpen pencircle scaled 0.5bp; label.top(textext("$\mathbold{E}_0$"), (0.6*L,top_edge));
	drawarrow (0.8*L,bottom_edge)--(0.8*L,top_edge) withpen pencircle scaled 0.5bp; label.top(textext("$\mathbold{E}_0$"), (0.8*L,top_edge));
	drawarrow (L,bottom_edge)--(L,top_edge) withpen pencircle scaled 0.5bp; label.top(textext("$\mathbold{E}_0$"), (L,L));

	draw (right_edge,bottom_edge) withpen pencircle scaled 1.5bp;
    draw fullcircle scaled 0.2cm shifted (right_edge,bottom_edge);
    label.lrt(textext("$\mathbold{k}$"), (right_edge,bottom_edge))
	
endfig;

beginfig(5)
	g:= 2.75cm; %sets symmetry of blazed grating
	h:= 2.0cm; %height of groove
	d:= 4.0cm; %groove spacing
	labelscale:=1;
    
	pair origin,def_y_axis,def_x_axis;
	origin:=(0,-1cm); def_y_axis:=(0,3.5cm); def_x_axis:=(9.0cm,-1cm);
	drawarrow origin--def_y_axis withpen pencircle scaled 0.5bp;
	label.lft(btex $y$ etex, 0.9[origin,def_y_axis]);
	drawarrow origin--def_x_axis withpen pencircle scaled 0.5bp;
	label.bot(btex $x$ etex, 0.95[origin,def_x_axis]);
	draw fullcircle scaled 0.2cm shifted origin withpen pencircle scaled 0.5bp;
	draw origin withpen pencircle scaled 2bp;
	label.llft(btex $z$ etex, origin);

	pair A,B,C,D,E;
	A:=(0,0.5*h); B:=(g,h); C:=(d,0); D:=(d+g,h); E:=(2.25*d,0.5*h);
	draw A--E withpen pencircle scaled 1bp;
	label.rt(btex $\Sigma$ etex, E);
	label(btex vacuum etex, (2.0cm,2.0cm));
	label(btex dispersive medium etex, (2.0cm,0));

	pair nA,nB;
	%nA:=0.5[B,C];
	nA:=(1.5*d,0.5*h); nB:=(1.5*d,h);
	drawarrow nA--nB withpen pencircle scaled 0.5bp scaled 1bp;
	label.urt(textext("$\mathbf{\hat{n}}$"), nB);

endfig;

bye
