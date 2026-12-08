// LAB 6 - BONUS 4.2: Fourier spectra of exponential signals
// Demonstration values: A=1 (>0), a=2 (>0)
clear; clc; close(winsid());
A = 1;
a = 2;
F = linspace(-10, 10, 2001);

// (a) xa(t)=A*exp(-a*t)*u(t)
X1 = A ./ (a + %i*2*%pi*F);
ampX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));

// (b) xb(t)=A*exp(-a*abs(t))
X2 = 2*A*a ./ (a^2 + (2*%pi*F).^2);
ampX2 = abs(X2);
phaseX2 = zeros(1,length(F)); // Since A>0 and X2(F)>0

mid = 1001; // F(mid)=0
mprintf("BONUS 4.2 - EXPONENTIAL CTFT\n");
mprintf("|X1(0)| = %.6f (expected A/a=%.6f)\n",ampX1(mid),A/a);
mprintf("|X2(0)| = %.6f (expected 2A/a=%.6f)\n",ampX2(mid),2*A/a);

scf(0); clf();
subplot(2,2,1);
plot(F,ampX1);
xtitle("(a) Amplitude |X1(F)|", "F (Hz)", "Magnitude");
xgrid();

subplot(2,2,2);
plot(F,phaseX1);
xtitle("(a) Phase X1(F)", "F (Hz)", "Phase (rad)");
xgrid();

subplot(2,2,3);
plot(F,ampX2);
xtitle("(b) Amplitude |X2(F)|", "F (Hz)", "Magnitude");
xgrid();

subplot(2,2,4);
plot(F,phaseX2);
xtitle("(b) Phase X2(F) = 0", "F (Hz)", "Phase (rad)");
xgrid();

disp("Bonus 4.2 completed.");
