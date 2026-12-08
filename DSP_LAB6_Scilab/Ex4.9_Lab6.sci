clear; clc;
xdel(winsid());

w = linspace(-%pi, %pi, 1000);

// ==================== CAU (a) ====================
// x(n) = u(n) - u(n-6)
Xa = zeros(w);
for n = 0:5
    Xa = Xa + exp(-%i * w * n);
end

scf(0);
subplot(2, 1, 1);
plot(w, abs(Xa), 'b-', 'LineWidth', 2);
xgrid();
title('$\text{(a) Amplitude Spectrum } |X_a(e^{j\omega})|$');
ylabel('$|X_a(e^{j\omega})|$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

subplot(2, 1, 2);
plot(w, atan(imag(Xa), real(Xa)), 'r-', 'LineWidth', 2);
xgrid();
title('$\text{(a) Phase Spectrum } \angle X_a(e^{j\omega})$');
xlabel('$\omega \text{ (rad/sample)}$');
ylabel('$\angle X_a(e^{j\omega}) \text{ (rad)}$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

// ==================== CAU (f) ====================
// x(n) = 2 - 0.5*n, |n| <= 4
Xf = zeros(w);
for n = -4:4
    Xf = Xf + (2 - 0.5 * n) * exp(-%i * w * n);
end

scf(1);
subplot(2, 1, 1);
plot(w, abs(Xf), 'b-', 'LineWidth', 2);
xgrid();
title('$\text{(f) Amplitude Spectrum } |X_f(e^{j\omega})|$');
ylabel('$|X_f(e^{j\omega})|$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

subplot(2, 1, 2);
plot(w, atan(imag(Xf), real(Xf)), 'r-', 'LineWidth', 2);
xgrid();
title('$\text{(f) Phase Spectrum } \angle X_f(e^{j\omega})$');
xlabel('$\omega \text{ (rad/sample)}$');
ylabel('$\angle X_f(e^{j\omega}) \text{ (rad)}$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

// ==================== CAU (g) ====================
// x(n) = {-2, -1, 0, 1, 2} => Xg = -j*(2*sin(w) + 4*sin(2*w))
Xg = -%i * (2 * sin(w) + 4 * sin(2 * w));

scf(2);
subplot(2, 1, 1);
plot(w, abs(Xg), 'b-', 'LineWidth', 2);
xgrid();
title('$\text{(g) Amplitude Spectrum } |X_g(e^{j\omega})|$');
ylabel('$|X_g(e^{j\omega})|$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

subplot(2, 1, 2);
plot(w, atan(imag(Xg), real(Xg)), 'r-', 'LineWidth', 2);
xgrid();
title('$\text{(g) Phase Spectrum } \angle X_g(e^{j\omega})$');
xlabel('$\omega \text{ (rad/sample)}$');
ylabel('$\angle X_g(e^{j\omega}) \text{ (rad)}$');
a = gca(); a.data_bounds(:, 1) = [-%pi; %pi]; a.tight_limits = ["on", "off"];

disp("Da ve xong 3 hinh cho cau (a), (f), (g)!");
