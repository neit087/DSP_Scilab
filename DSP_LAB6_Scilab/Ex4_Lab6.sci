clear; clc; clf;

w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

mag = abs(H);
phase = atan(imag(H), real(H));

// Phổ biên độ
subplot(2, 1, 1);
plot(w, mag, 'b-', 'LineWidth', 2);
xgrid();
title('$\text{Amplitude Spectrum } |H(e^{j\omega})|$');
ylabel('$|H(e^{j\omega})|$');
a1 = gca();
a1.data_bounds(:, 1) = [-%pi; %pi];

// Phổ pha
subplot(2, 1, 2);
plot(w, phase, 'r-', 'LineWidth', 2);
xgrid();
title('$\text{Phase Spectrum } \angle H(e^{j\omega})$');
xlabel('$\omega \text{ (rad/sample)}$');
ylabel('$\angle H(e^{j\omega}) \text{ (rad)}$');
a2 = gca();
a2.data_bounds(:, 1) = [-%pi; %pi];
