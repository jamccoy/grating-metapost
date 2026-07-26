% Compile with: mpost trapezoid.mp
beginfig(1);

% Parameters
numeric d, w, delta, slope_x, v;

d := 2cm;             % height
w := 1cm;             % top width
delta := 30;          % blaze angle in degrees
slope_x := d / tan(delta);  % horizontal offset due to slope
v := w + slope_x;     % bottom width

% Points
pair A, B, C, D;
A := (0,0);           % bottom left
B := (v,0);           % bottom right
C := (w,d);           % top right
D := (0,d);           % top left

% Draw trapezoid
fill A--B--C--D--cycle withcolor (0.8,0.9,1);
draw A--B--C--D--cycle withpen pencircle scaled 0.8pt;

% Label vertices
label.lft("A", A);
label.rt("B", B);
label.rt("C", C);
label.lft("D", D);

% Height label (d)
draw (-0.3cm,0) -- (-0.3cm,d);
label.lft("$d$", 0.5[(0,-0.3cm),(0,d+0.3cm)]);

% Top width label (w)
draw (0,d+0.3cm) -- (w,d+0.3cm);
label.top("$w$", 0.5[(0,d+0.3cm),(w,d+0.3cm)]);

% Blaze angle delta
draw fullcircle scaled 0.6cm shifted (B);
label("$\delta$", B shifted (0.4cm, 0.2cm));

endfig;
end
