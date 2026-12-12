%% Geometric Applications of Definite Integrals - MATLAB Demo
% Project No. 5 | Math 1 (Fall 2026) - E-JUST
% Computes and visualizes:
%   1. Area Between Two Curves
%   2. Volume of Revolution (Disk Method around x-axis)
%   3. Arc Length of a Plane Curve

clc; clear; close all;

syms x
f = sqrt(x);          % Upper curve / radius function
g = x^2 / 4;          % Lower curve
a = 0;                % Lower integration limit
b = 2;                % Upper integration limit

% 1. Area between f(x) and g(x) on [a, b]
area_sym = int(f - g, x, a, b);
area_val = double(area_sym);

% 2. Volume of revolution of f(x) around x-axis (Disk Method)
vol_sym = pi * int(f^2, x, a, b);
vol_val = double(vol_sym);

% 3. Arc length of f(x) on [a, b]
df = diff(f, x);
arc_sym = int(sqrt(1 + df^2), x, a, b);
arc_val = double(arc_sym);

fprintf('--- Geometric Applications of Definite Integrals ---\n');
fprintf('Interval: [%.2f, %.2f]\n', a, b);
fprintf('1. Area between f(x) and g(x) = %.4f\n', area_val);
fprintf('2. Volume (Disk around x-axis) = %.4f\n', vol_val);
fprintf('3. Arc length of f(x)          = %.4f\n', arc_val);

% --- Visualization 1: Area Between Two Curves ---
f_num = matlabFunction(f, 'Vars', x);
g_num = matlabFunction(g, 'Vars', x);
x_vals = linspace(a, b, 400);
y1 = f_num(x_vals);
y2 = g_num(x_vals);

figure('Name', 'Area Between Two Curves', 'Color', 'w');
hold on; grid on; box on;
fill([x_vals, fliplr(x_vals)], [y1, fliplr(y2)], [0.70 0.85 1.0], ...
    'EdgeColor', 'none', 'FaceAlpha', 0.65, 'DisplayName', 'Enclosed Area');
plot(x_vals, y1, 'b-', 'LineWidth', 2, 'DisplayName', 'f(x) = sqrt(x)');
plot(x_vals, y2, 'r--', 'LineWidth', 2, 'DisplayName', 'g(x) = x^2 / 4');
title('Area Between Two Curves on [0, 2]');
xlabel('x'); ylabel('y');
legend('Location', 'northwest');
hold off;

% --- Visualization 2: 3D Surface of Revolution around x-axis ---
theta = linspace(0, 2*pi, 60);
[X_grid, THETA] = meshgrid(x_vals, theta);
R = f_num(X_grid);
Y_grid = R .* cos(THETA);
Z_grid = R .* sin(THETA);

figure('Name', 'Volume of Revolution (x-axis)', 'Color', 'w');
surf(X_grid, Y_grid, Z_grid, 'EdgeColor', 'none', 'FaceAlpha', 0.85);
colormap turbo; colorbar; axis equal; grid on;
title('3D Solid of Revolution Around x-axis');
xlabel('x'); ylabel('y'); zlabel('z');
view(35, 25);
