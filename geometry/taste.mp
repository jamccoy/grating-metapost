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

beginfig(1)
	g:= 1.75cm; %scale of groove shape
	h:= 2.0cm; %height of groove
	d:= 4*g; %groove spacing
	extrasubspace:= 0.75cm; %for substrate drawing
	labelscale:=1;
	
	pair subA, subB, subC, subD; %draw the substrate
	subA:=(-extrasubspace,-1cm); subB:=(-extrasubspace,0); subC:=(d+extrasubspace+3.35*g,0); subD:=(d+extrasubspace+3.35*g,-1cm);
	fill subA--subB--subC--subD--cycle withcolor .8white; draw subA--subB--subC--subD; %draw substrate
    label.lft(btex substrate etex scaled 0.75, 0.15[subD,subC]);
    
    pair A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T; %draw a grooce to show shape and dimensions
    A:=(0,0); B:=(2*g,0); C:=(3.0*g,0); D:=(3.35*g,0); E:=(3*g,h); F:=(2*g,h); %for the groove shape
    G:=(0,-0.9cm); H:=(d,-0.9cm); %for groove period (d) measurement
    I:=(2*g,-0.05cm+h); J:=(3*g,-0.05cm+h); %for groove top width
    K:=(3.35*g,-0.5cm); L:=(d,-0.5cm); %for space between grooves
    M:=(-1cm,1.75cm); N:=(2.5cm,3.75cm); O:=(g+4.64286cm,0); %for Littrow lines on facet
    P:=(g+2*g,-0.1cm); Q:=(g+4.64286cm,-0.1cm); %w_shadow meaurement
    R:=(g+2.5cm,3.75cm); S:=(g+2*g,h); T:=(g+4.5cm,3.75cm); %for Littrow lines on top part
    fill A--B--C--D--E--F--cycle withcolor .95white; draw A--B--C--D--E--F--cycle; %draw the groove
    label.top(btex $\delta$ etex scaled labelscale, (0.75cm,-0.01cm)); 
    label.top(btex $\epsilon$ etex scaled labelscale, (-0.4cm+3.35*g,0.1cm)); label.top(btex $\epsilon_0$ etex scaled labelscale, (-1.0cm+4*g,0.1cm));
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; label.lft(btex $h_0$ etex scaled labelscale, 0.5[B,F]);
    draw C--E dashed evenly withpen pencircle scaled 0.5bp; %to show groove height
    drawdblarrow G--H withpen pencircle scaled 0.5bp; label.top(btex $d$ etex scaled labelscale, 0.5[G,H]); %groove spacing
    drawdblarrow I--J withpen pencircle scaled 0.5bp; label.bot(btex $w_{top}$ etex scaled labelscale, 0.5[I,J]);
    drawdblarrow K--L withpen pencircle scaled 0.5bp; label.bot(btex $w_{space}$ etex scaled labelscale, 0.5[K,L]);
    label.top(btex incident raditaion in Littrow etex scaled 0.75, 0.5[M,N]);
    label(btex $d = h_0 \cot(\delta) + w_{top} + h_0 \cot(\epsilon) + w_{space}$ etex scaled 1.5, (0.5*d,5cm));
    drawdblarrow M--A withcolor .5white; drawdblarrow N--F withcolor .5white; drawarrow R--S withcolor .5white; drawarrow S--T withcolor .5white; 
    draw E--O dashed evenly withcolor .5white;
    drawdblarrow P--Q withpen pencircle scaled 0.5bp; label.bot(btex $w_{shadow}$ etex scaled labelscale, 0.6[P,Q]);
    mark_angle(F,A,B,1); mark_angle(C,D,E,2); mark_angle(E,O,C,3); mark_right_angle(F,B,C);
    
    pair A, B, C, D, E, F; %draw another groove to illustrate groove spacing
    A:=(d,0); B:=(d+2*g,0); C:=(d+3.0*g,0); D:=(d+3.35*g,0); E:=(d+3*g,h); F:=(d+2*g,h); %for the groove shape
    I:=(d+2*g,-0.05cm+h); J:=(d+3*g,-0.05cm+h); %for groove top width
    M:=(d-1cm,1.75cm); N:=(d+2.5cm,3.75cm); O:=(d+g+4.64286cm,0); %for Littrow lines on facet
    R:=(d+g+2.5cm,3.75cm); S:=(d+g+2*g,h); T:=(d+g+4.5cm,3.75cm); %for Littrow lines on top part
    fill A--B--C--D--E--F--cycle withcolor .95white; draw A--B--C--D--E--F--cycle;
    label.top(btex $\delta$ etex scaled labelscale, (d+0.75cm,-0.01cm)); 
    label.top(btex $\epsilon$ etex scaled labelscale, (-0.4cm+d+3.35*g,0.1cm));
    drawdblarrow I--J withpen pencircle scaled 0.5bp; label.bot(btex $w_{top}$ etex scaled labelscale, 0.5[I,J]);
    draw B--F dashed evenly withpen pencircle scaled 0.5bp; label.lft(btex $h_0$ etex scaled labelscale, 0.5[B,F]);
    draw C--E dashed evenly withpen pencircle scaled 0.5bp; %to show groove height
    drawdblarrow M--A withcolor .5white; drawdblarrow N--F withcolor .5white; drawarrow R--S withcolor .5white; drawarrow S--T withcolor .5white; 
    mark_angle(F,A,B,1); mark_angle(C,D,E,2); mark_right_angle(F,B,C);

endfig;

beginfig(2)
	g:= 2.0cm; %scale of groove shape
	h:= 1.40cm; %height of groove
	d:= 8.33cm; %groove spacing
	extrasubspace:= 0.75cm; %for substrate drawing
	labelscale:=1;
	a:= 0.1cm;
	
	pair subA, subB, subC, subD; %draw the substrate
	subA:=(-extrasubspace,-1cm); subB:=(-extrasubspace,0); subC:=(d+extrasubspace+3.35*g,0); subD:=(d+extrasubspace+3.35*g,-1cm);
	fill subA--subB--subC--subD--cycle withcolor .8white; draw subA--subB--subC--subD; %draw substrate
    label.lft(btex substrate (silicon) etex scaled 0.75, 0.15[subD,subC]);
    
    %labeled staircase
    A:=(0,0); B:=(0,0.2*h); C:=(h,0.2*h); D:=(h,0.4*h); E:=(2*h,0.4*h); F:=(2*h,0.6*h); G:=(3*h,0.6*h); 
    H:=(3*h,0.8*h); I:=(4*h,0.8*h); J:=(4*h,h); K:=(5*h,h); L:=(5*h,0);
    fill A--B--C--D--E--F--G--H--I--J--K--L--cycle withcolor .95white; draw A--B--C--D--E--F--G--H--I--J--K--L--cycle;
    M:=(0,-0.9cm); N:=(d,-0.9cm); drawdblarrow M--N withpen pencircle scaled 0.5bp; label.top(btex $d$ = 833.33 nm (1,200 grooves/mm) etex scaled labelscale, 0.5[M,N]);
    O:=(a+5*h,h); P:=(a+5*h,0); drawdblarrow O--P withpen pencircle scaled 0.5bp; label.rt(btex $h_0$ = 140 nm etex scaled labelscale, 0.5[O,P]);
    Q:=(h,0); drawdblarrow Q--C withpen pencircle scaled 0.5bp; label.rt(btex 0.2$h_0$ etex scaled labelscale, 0.5[Q,C]);
    R:=(2*h,0); drawdblarrow R--E withpen pencircle scaled 0.5bp; label.rt(btex 0.4$h_0$ etex scaled labelscale, 0.5[R,E]);
    S:=(3*h,0); drawdblarrow S--G withpen pencircle scaled 0.5bp; label.rt(btex 0.6$h_0$ etex scaled labelscale, 0.5[S,G]);
    T:=(4*h,0); drawdblarrow T--I withpen pencircle scaled 0.5bp; label.rt(btex 0.8$h_0$ etex scaled labelscale, 0.5[T,I]);
    drawdblarrow (5*h,-a)--(d,-a) withpen pencircle scaled 0.5bp; label.bot(btex 133.33 nm etex scaled labelscale, 0.5[(5*h,-a),(d,-a)]);
    
    B:=(0,a+0.2*h); C:=(h,a+0.2*h); drawdblarrow B--C withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[B,C]);
    D:=(h,0.4*h+a); E:=(2*h,0.4*h+a); drawdblarrow D--E withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[D,E]); 
    F:=(2*h,0.6*h+a); G:=(3*h,0.6*h+a); drawdblarrow F--G withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[F,G]);
    H:=(3*h,0.8*h+a); I:=(4*h,0.8*h+a); drawdblarrow H--I withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[H,I]);
    J:=(4*h,h+a); K:=(5*h,h+a); drawdblarrow J--K withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[J,K]);
    
    %unlabled staircase
    A:=(d,0); B:=(d,0.2*h); C:=(d+h,0.2*h); D:=(d+h,0.4*h); E:=(d+2*h,0.4*h); F:=(d+2*h,0.6*h); G:=(d+3*h,0.6*h); 
    H:=(d+3*h,0.8*h); I:=(d+4*h,0.8*h); J:=(d+4*h,h); K:=(d+5*h,h); L:=(d+5*h,0);
    fill A--B--C--D--E--F--G--H--I--J--K--L--cycle withcolor .95white; draw A--B--C--D--E--F--G--H--I--J--K--L--cycle;
    
    label(btex grayscale e-beam lithography: 140 nm ZEP520A etex scaled 1.5, (0.5*d,2.5cm));

endfig;

beginfig(3)
	g:= 2.0cm; %scale of groove shape
	h:= 1.40cm; %height of groove
	d:= 8.33cm; %groove spacing
	extrasubspace:= 0.75cm; %for substrate drawing
	labelscale:=1;
	a:= 0.1cm;
	
	pair subA, subB, subC, subD; %draw the substrate
	subA:=(-extrasubspace,-1cm); subB:=(-extrasubspace,0); subC:=(d+extrasubspace+3.35*g,0); subD:=(d+extrasubspace+3.35*g,-1cm);
	fill subA--subB--subC--subD--cycle withcolor .8white; draw subA--subB--subC--subD; %draw substrate
    label.lft(btex substrate (silicon) etex scaled 0.75, 0.15[subD,subC]);
    
    %labeled staircase
    A:=(0,0); B:=(4*h,h); C:=(5*h,h); D:=(5.1*h,0);
    fill A--B--C--D--cycle withcolor .95white; draw A--B--C--D--cycle;
    M:=(0,-0.9cm); N:=(d,-0.9cm); drawdblarrow M--N withpen pencircle scaled 0.5bp; label.top(btex $d$ = 833.33 nm (1,200 grooves/mm) etex scaled labelscale, 0.5[M,N]);
    O:=(a+5*h,h); P:=(a+5*h,0); drawdblarrow O--P withpen pencircle scaled 0.5bp; label.rt(btex $h_0$ = 140 nm etex scaled labelscale, 0.5[O,P]);
    
    J:=(4*h,h+a); K:=(5*h,h+a); drawdblarrow J--K withpen pencircle scaled 0.5bp; label.top(btex $h_0$ etex scaled labelscale, 0.5[J,K]);
    
    %unlabled staircase
    A:=(d,0); B:=(d+4*h,h); C:=(d+5*h,h); D:=(d+5.1*h,0);
    fill A--B--C--D--cycle withcolor .95white; draw A--B--C--D--cycle;
    
    label(btex thermal reflow (automated hotplate) etex scaled 1.5, (0.5*d,2.5cm));

endfig;

bye
