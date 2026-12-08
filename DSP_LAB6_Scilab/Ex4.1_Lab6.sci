clear; clc;
xdel(winsid()); // Đóng hết các cửa sổ hình cũ đang bị ẩn

k = (-4:4)';
ck_sq = [0; 1/16; 1/4; 1; 4; 1; 1/4; 1/16; 0];

scf(0); // Tạo cửa sổ đồ họa mới
plot2d3(k, ck_sq, 2);
e = gce();
e.children.thickness = 2;

plot(k, ck_sq, 'bo');
e2 = gce();
e2.children.mark_size = 6;
e2.children.mark_background = 2;

xgrid();
title('$\text{Power Density Spectrum } |c_k|^2 \text{ (} N = 8 \text{)}$');
xlabel('$k$');
ylabel('$|c_k|^2$');

a = gca();
a.data_bounds = [-4.5, 0; 4.5, 4.5];

show_window(); // Ép đưa cửa sổ hình lên trên cùng
disp("Da ve xong!");
