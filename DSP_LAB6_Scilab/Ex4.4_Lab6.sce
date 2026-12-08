// LAB 6 - BONUS 4.4: DTFS and Parseval for periodic sequence
// Arrow on 3 means x(0)=3, period N=6
clear; clc; close(winsid());
N = 6;
n0 = 0:N-1;
x = [3, 2, 1, 0, 1, 2];

// Fourier series coefficients ck=(1/N)*sum_n x(n)exp(-j2*pi*k*n/N)
ck = zeros(1,N);
for k = 0:N-1
    ck(k+1) = sum(x .* exp(-%i*2*%pi*k*n0/N)) / N;
end

magC = abs(ck);
phaseC = atan(imag(ck),real(ck));
for i = 1:N
    if magC(i) < 1d-10 then
        phaseC(i) = %nan; // Phase undefined if coefficient is zero
    end
end

// Reconstruct periodic sequence over multiple periods
n = -6:11;
xp = zeros(1,length(n));
for i = 1:length(n)
    xp(i) = x(pmodulo(n(i),N)+1);
end

P_time = sum(abs(x).^2)/N;
P_freq = sum(abs(ck).^2);
mprintf("BONUS 4.4 - PERIODIC SEQUENCE (N=6)\n");
disp("Coefficients ck, k=0..5:");
disp(ck);
mprintf("P_time = %.6f (expected 19/6)\n",P_time);
mprintf("P_freq = %.6f (expected 19/6)\n",P_freq);
if abs(P_time-P_freq) < 1d-10 then
    disp("PASS: Parseval identity verified.");
else
    disp("FAIL: Parseval discrepancy.");
end

scf(0); clf();
subplot(2,2,1);
plot2d3(n',xp');
xtitle("Periodic sequence x(n), N=6", "n", "x(n)");
xgrid();

subplot(2,2,2);
plot2d3(n0',magC');
xtitle("DTFS magnitude |ck|", "k", "|ck|");
xgrid();

subplot(2,2,3);
plot2d3(n0',phaseC');
xtitle("DTFS phase (undefined at k=2,4)", "k", "Phase (rad)");
xgrid();

subplot(2,2,4);
plot2d3(n0',(magC.^2)');
xtitle("DTFS power |ck|^2", "k", "|ck|^2");
xgrid();

disp("Bonus 4.4 completed.");
