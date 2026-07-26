outputformat:="png"; 
outputtemplate:="%j-%c.%o";

beginfig(1);

% Define the length of the side of the triangle
numeric side;
side = 10cm;

% Define the coordinates of the vertices of the triangle
pair A, B, C;
A = (0, 0);
B = (side, 0);
C = (0, side);

% Draw the sides of the triangle
draw A--B--C--cycle;

% Label the vertices
label.bot("A", A);
label.rt("B", B);
label.lft("C", C);

endfig;

beginfig(2);

% Define the parameters of the sawtooth grating
numeric width, height, teeth, tooth_width;
width = 8cm; % total width of the boundary
height = 4cm; % height of the boundary
teeth = 10; % number of teeth
tooth_width = width / teeth; % width of each tooth

% Define the function for the sawtooth shape
vardef sawtooth_shape(expr x) =
    save y;
    y = height * sind(360 * x / width);
    y
enddef;

% Draw the sawtooth grating boundary
path boundary;
boundary = (0, 0);
for i = 1 upto teeth:
    boundary := boundary -- (i * tooth_width, sawtooth_shape(i * tooth_width));
endfor;
boundary := boundary -- (width, 0) -- cycle;
draw boundary;

endfig;

end.

bye
