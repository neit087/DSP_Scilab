clear; clc; close(winsid());

// 1. Frequency axis: 2001 points from -pi to pi
omega = linspace(-%pi, %pi, 2001);

// 2. DTFT: x1(n) = (0.1)^n * u(n)
X1 = 1 ./ (1 - 0.1 * exp(-%i * omega));

// 3. DTFT: x2(n) = delta(n)+delta(n-1)+delta(n-2)+delta(n-3)
X2 = 1 + exp(-%i * omega) + exp(-2*%i * omega) ...
     + exp(-3*%i * omega);

// 4. Amplitude and principal phase (radians)
ampX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));
ampX2 = abs(X2);
phaseX2 = atan(imag(X2), real(X2));

// Phase is undefined when the amplitude is zero
for k = 1:length(omega)
    if ampX2(k) < 1d-8 then
        phaseX2(k) = %nan;
    end
end

// 5. Simple numerical checks at omega = 0
mid = 1001;
mprintf("Lab 6 - Exercise 3\n");
mprintf("At omega = 0: |X1| = %.6f (expected 1.111111)\n", ampX1(mid));
mprintf("At omega = 0: |X2| = %.6f (expected 4.000000)\n", ampX2(mid));

// 6. Plot four graphs together (same layout as Lab 4)
scf(0);
clf();

subplot(2,2,1);
plot(omega/%pi, ampX1);
xtitle("Amplitude spectrum |X1|", "omega / pi", "Magnitude");
xgrid();

subplot(2,2,2);
plot(omega/%pi, phaseX1);
xtitle("Phase spectrum of X1", "omega / pi", "Phase (rad)");
xgrid();

subplot(2,2,3);
plot(omega/%pi, ampX2);
xtitle("Amplitude spectrum |X2|", "omega / pi", "Magnitude");
xgrid();

subplot(2,2,4);
plot(omega/%pi, phaseX2);
xtitle("Phase spectrum of X2", "omega / pi", "Phase (rad)");
xgrid();

disp("Exercise 3 completed.");
