// LAB 6 - BONUS 4.1: Full-wave rectified sinusoid
// No image saving. Screenshot Graphic Window and Console.
clear; clc; close(winsid());
A = 1;
tau = 1;
K = 20;                     // Harmonics from -20 to +20

// Signal: xa(t) = A*abs(sin(pi*t/tau))
t = linspace(-2*tau, 2*tau, 2001);
xa = A * abs(sin(%pi*t/tau));

// Complex Fourier series coefficients (real here)
k = -K:K;
F0 = 1/tau;
ck = (2*A) ./ (%pi*(1 - 4*(k.^2)));
magC = abs(ck);
Pk = abs(ck).^2;         // Weights of power spectral line impulses

// Parseval: partial Fourier sum tends to theoretical power
P_time = A^2/2;
P_freq = sum(Pk);
mprintf("BONUS 4.1 - FULL-WAVE RECTIFIED SINE\n");
mprintf("c0 = %.6f (expected 2/pi for A=1)\n", ck(K+1));
mprintf("P_time = %.9f\n", P_time);
mprintf("P_freq (k=-%d..%d) = %.9f\n", K, K, P_freq);
mprintf("Difference = %.9f (truncation, not an error)\n", abs(P_time-P_freq));

scf(0); clf();
subplot(2,2,1);
plot(t, xa);
xtitle("xa(t) - full-wave rectified sinusoid", "t", "xa(t)");
xgrid();

subplot(2,2,2);
plot2d3((k*F0)', magC');
xtitle("Fourier line magnitudes |ck|", "F = k/tau", "|ck|");
xgrid();

subplot(2,2,3);
plot2d3((k*F0)', ck');
xtitle("Fourier coefficients ck (signed)", "F = k/tau", "ck");
xgrid();

subplot(2,2,4);
plot2d3((k*F0)', Pk');
xtitle("Power spectral line weights |ck|^2", "F = k/tau", "|ck|^2");
xgrid();

disp("Bonus 4.1 completed.");
