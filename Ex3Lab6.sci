clear; clc;


N1 = 64;
n1 = 0:N1-1;
x1 = (0.1).^n1;


X1 = fft(x1);
w1 = linspace(0, 2*%pi, N1+1); w1($) = [];
mag1 = abs(X1);
ph1  = atan(imag(X1), real(X1));

//-----------
N2 = 64;
x2 = zeros(1,N2);
x2(1:4) = 1;                

X2 = fft(x2);
mag2 = abs(X2);
ph2  = atan(imag(X2), real(X2));

scf(0); clf;
subplot(2,2,1);
plot(w1, mag1); xtitle("Biên độ |X1(e^{jω})|", "ω", "|X|");
subplot(2,2,2);
plot(w1, ph1);  xtitle("Pha X1(e^{jω})", "ω", "pha (rad)");
subplot(2,2,3);
plot(w1, mag2); xtitle("Biên độ |X2(e^{jω})|", "ω", "|X|");
subplot(2,2,4);
plot(w1, ph2);  xtitle("Pha X2(e^{jω})", "ω", "pha (rad)");
