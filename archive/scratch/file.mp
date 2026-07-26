outputtemplate:="%j%c.mps";

beginfig(1)
	pair A, B, C;
	A:=(0,0); B:=(4cm,4cm); C:=(8cm,0); 
    draw A .. B .. C--cycle;
    pair D, E, F, G;
	D:=(2cm,0);
	E:=(2cm,3.464102cm); 
	F:=(4cm,0); 
	G:=(6cm,8cm);
    draw D--E--F--cycle withpen pencircle scaled 2bp withcolor red;
    draw D--E--G--cycle withpen pencircle scaled 2bp withcolor blue;
    draw E--F--G--cycle withpen pencircle scaled 2bp withcolor green;
    draw D withpen pencircle scaled 2bp;
    draw E withpen pencircle scaled 2bp;
    draw F withpen pencircle scaled 2bp;
    draw G withpen pencircle scaled 2bp;
endfig;

beginfig(2)
  pair A,B;
  A:=(-1.5cm,12cm); B:=(1.5cm,12cm);
  numeric alpha;
  alpha = angle(A) - angle(B);
  path p; p:=(origin--A);
  for i=0 upto 21:
    drawarrow p rotated -(i*alpha/21) withpen pencircle scaled 0.5bp withcolor 0.5white;
  endfor;
  	
  pair C,D,E,F;
  C:=(-1.375cm,7cm); D:=(1.375cm,7cm); E:=(-1.375cm,11cm); F:=(1.375cm,11cm);
  draw C--D--F--E--cycle withpen pencircle scaled 0.75bp;
  
  pair G,H;
  G:=(-10cm,7cm); H:=(-10cm,11cm);
  path o; o:=(G--H);
  a:=2cm;
  for i=0 upto 21:
    draw o shifted (i*a/21,0) withpen pencircle scaled 0.5bp withcolor 0.5white;
  endfor;
	
  pair I,J,K,L;
  I:=(-10.375cm,7cm); J:=(-7.625cm,7cm); K:=(-10.375cm,11cm); L:=(-7.625cm,11cm);
  draw I--J--L--K--cycle withpen pencircle scaled 0.75bp;
  
  pair M,N,O;
  M:=(-5cm,5cm); N:=(-8.5cm,7.1cm); O:=(-0.5cm,7.1cm);
  drawarrow M--N; drawarrow M--O;
  label.bot(btex initial grooved width, intial groove density etex scaled 0.75, M);
  
  pair P,Q;
  P:=(3.5cm,5cm); Q:=(1cm,10.9cm);
  drawarrow P--Q;
  label.bot(btex elongated grooved width, fanned groove density etex scaled 0.75, P);
  
  label.urt(btex initial X-PDMS pattern etex scaled 1.0, (-10.375cm, 12.5cm));
  label.urt(btex stretched X-PDMS pattern etex scaled 1.0, (-1.375cm, 12.5cm));
endfig;

bye
