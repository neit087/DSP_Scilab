// LAB 6 - BONUS 4.3: Triangle CTFT and periodic Fourier coefficients
// tau=1, Tp=4 satisfy Tp >= 2*tau
clear; clc; close(winsid());
tau = 1;
Tp = 4;
K = 20;

// Original triangle x_a(t)
t = linspace(-2*Tp, 2*Tp, 4001);
xa = zeros(1,length(t));
for i = 1:length(t)
    if abs(t(i)) <= tau then
        xa(i) = 1 - abs(t(i))/tau;
    end
end

// Periodic extension, centered in each period
xp = zeros(1,length(t));
for i = 1:length(t)
    tc = t(i) - Tp*floor((t(i)+Tp/2)/Tp);
    if abs(tc) <= tau then
        xp(i) = 1 - abs(tc)/tau;
    end
end

// CTFT Xa(F)=tau*(sin(pi*F*tau)/(pi*F*tau))^2
F = linspace(-5, 5, 2001);
Xa = zeros(1,length(F));
phaseXa = zeros(1,length(F));
for i = 1:length(F)
    q = %pi*F(i)*tau;
    if abs(q) < 1d-12 then
        Xa(i) = tau;
    else
        Xa(i) = tau * (sin(q)/q)^2;
    end
    if Xa(i) < 1d-10 then
        phaseXa(i) = %nan; // Phase undefined at spectral zeros
    end
end

// Fourier series coefficients of periodic extension
k = -K:K;
ck = zeros(1,length(k));
for i = 1:length(k)
    q = %pi*k(i)*tau/Tp;
    if abs(q) < 1d-12 then
        ck(i) = tau/Tp;
    else
        ck(i) = (tau/Tp) * (sin(q)/q)^2;
    end
end

// Check c0 and first harmonic
mprintf("BONUS 4.3 - TRIANGULAR SIGNAL\n");
mprintf("Xa(0) = %.6f (expected tau)\n",Xa(1001));
mprintf("c0 = %.6f (expected tau/Tp)\n",ck(K+1));
mprintf("c1 = %.6f\n",ck(K+2));

scf(0); clf();
subplot(2,2,1);
plot(t,xa);
xtitle("Original triangle xa(t)", "t", "xa(t)");
xgrid();

subplot(2,2,2);
plot(F,abs(Xa));
xtitle("Amplitude spectrum |Xa(F)|", "F (Hz)", "Magnitude");
xgrid();

subplot(2,2,3);
plot(F,phaseXa);
xtitle("Phase of Xa(F) (zeros excluded)", "F (Hz)", "Phase (rad)");
xgrid();

subplot(2,2,4);
plot(t,xp);
xtitle("Periodic extension xp(t), Tp=4", "t", "xp(t)");
xgrid();

scf(1); clf();
plot2d3((k/Tp)',ck');
xtitle("Fourier coefficients ck = Xa(k/Tp)/Tp", "F = k/Tp", "ck");
xgrid();

disp("Bonus 4.3 completed: figures 0 and 1.");
