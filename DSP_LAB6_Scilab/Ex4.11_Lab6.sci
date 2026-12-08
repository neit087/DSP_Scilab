clear; clc;
xdel(winsid());

// Khai báo vector cột cho n, phần thực và phần ảo của y(n)
n = (-5:3)';
y_real = [0.5; 0; 1; 2; 1; 0; 0.5; 0; 0];
y_imag = [0; 0; -0.5; 0; 2; 0; -2; 0; 0.5];

scf(0);

// Vẽ phần thực Re{y(n)}
subplot(2, 1, 1);
plot2d3(n, y_real, 2);
e1 = gce(); e1.children.thickness = 2;
plot(n, y_real, 'bo');
m1 = gce(); m1.children.mark_size = 6; m1.children.mark_background = 2;
xgrid();
title('$\text{Real Part of } y(n): \operatorname{Re}\{y(n)\} = x_e(n+2)$');
ylabel('$\operatorname{Re}\{y(n)\}$');
a1 = gca();
a1.data_bounds = [-5.5, -0.5; 3.5, 2.5];

// Vẽ phần ảo Im{y(n)}
subplot(2, 1, 2);
plot2d3(n, y_imag, 5);
e2 = gce(); e2.children.thickness = 2;
plot(n, y_imag, 'ro');
m2 = gce(); m2.children.mark_size = 6; m2.children.mark_background = 5;
xgrid();
title('$\text{Imaginary Part of } y(n): \operatorname{Im}\{y(n)\} = -x_o(n)$');
xlabel('$n$');
ylabel('$\operatorname{Im}\{y(n)\}$');
a2 = gca();
a2.data_bounds = [-5.5, -2.5; 3.5, 2.5];

show_window();
disp("Da ve xong y(n)!");
