clear; clc; clf;

// Khai báo vector tần số góc omega trong khoảng [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// Tính phổ ngõ ra Y(e^{jw}) = X(e^{jw}) * H(e^{jw})
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = X .* H;

// Tính phổ biên độ và phổ pha (đơn vị: rad)
mag = abs(Y);
phase = atan(imag(Y), real(Y));

// Vẽ phổ biên độ
subplot(2, 1, 1);
plot(w, mag, 'b-', 'LineWidth', 2);
xgrid();
title('$\text{Amplitude Spectrum } |Y(e^{j\omega})|$');
ylabel('$|Y(e^{j\omega})|$');
a1 = gca();
a1.data_bounds(:, 1) = [-%pi; %pi];
a1.tight_limits = ["on", "off"];

// Vẽ phổ pha
subplot(2, 1, 2);
plot(w, phase, 'r-', 'LineWidth', 2);
xgrid();
title('$\text{Phase Spectrum } \angle Y(e^{j\omega})$');
xlabel('$\omega \text{ (rad/sample)}$');
ylabel('$\angle Y(e^{j\omega}) \text{ (rad)}$');
a2 = gca();
a2.data_bounds(:, 1) = [-%pi; %pi];
a2.tight_limits = ["on", "off"];
