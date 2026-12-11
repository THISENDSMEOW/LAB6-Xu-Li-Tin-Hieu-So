clear; clc;

N = 512;
w = linspace(0, 2*%pi, N+1); w($) = [];


num = 1 + exp(-%i*w);
den = 1 - 0.5*exp(-%i*w);
Y = num ./ den;

mag = abs(Y);
pha = atan(imag(Y), real(Y));


scf(0); clf;
subplot(2,1,1);
plot(w, mag);
xtitle("Phổ biên độ |Y(e^{jω})|", "ω (rad/sample)", "|Y|");
xgrid;

subplot(2,1,2);
plot(w, pha);
xtitle("Phổ pha Y(e^{jω})", "ω (rad/sample)", "pha (rad)");
xgrid;
