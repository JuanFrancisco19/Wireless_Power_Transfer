k = 0; %Coupling coefficient
N = 20; %Number of turns
x = 0.8; %Distance between layers in mm

k=N^2/(0.64*((0.184*x^3-0.525*x^2+1.038*x+1.001)*(1.67*N^2-5.84*N+65)));

L0 = 14.351; %Inductancia de una bobina en uH
M = k*L0;
L_total=2*L0+2*M; %Inductancia total en uH