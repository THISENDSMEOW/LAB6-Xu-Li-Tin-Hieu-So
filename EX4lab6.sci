clear; clc;

N = 512;
w = linspace(0, 2*%pi, N+1); w($) = [];


num = ones(1,N);
den = 1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w);
H = num ./ den;

mag = abs(H);
pha = atan(imag(H), real(H));


scf(0); clf;
subplot(2,1,1);
plot(w, mag);
xtitle("Phổ biên độ |H(e^{jω})|", "ω (rad/sample)", "|H|");
xgrid;

subplot(2,1,2);
plot(w, pha);
xtitle("Phổ pha H(e^{jω})", "ω (rad/sample)", "pha (rad)");
xgrid;
