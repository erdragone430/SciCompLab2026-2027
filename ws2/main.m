
clear; close all; clc
format long
addpath(fullfile(fileparts(mfilename('fullpath')), 'numericalMethods'));

%% Part A
lambda = -1;
t = linspace(0, 5, 500);
x = exp(lambda*t);

figure;
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('t'); ylabel('x(t)');
title('Analytical solution x(t) = e^{-t}');
grid on;

%% Part B/C
t_end = 5;
f = @(x) lambda*x;
dts = [1, 1/2, 1/4, 1/8];
methods = {@expl_euler, @heun, @rk4};
names = {'Explicit Euler', 'Heun', 'Runge-Kutta 4'};
markers = {'o-', 's-', '^-', 'd-'};
t_ = linspace(0, t_end, 500);
err = zeros(3,4);

for m = 1:3
    figure; hold on;
    plot(t_, exp(lambda*t_), 'b', 'LineWidth', 1.5, 'DisplayName', 'exact');
    for j = 1:4
        dt = dts(j);
        y = methods{m}(1, dt, t_end, f);
        tk = 0:dt:t_end;
        err(m,j) = sqrt(dt/t_end*sum((y - exp(lambda*tk)).^2));
        plot(tk, y, markers{j}, 'DisplayName', sprintf('dt = %g', dt));
    end
    xlabel('t'); ylabel('x');
    title(names{m});
    legend('Location', 'northeast');
    grid on;
end

dtLabel = {'1'; '1/2'; '1/4'; '1/8'};
for m = 1:3
    red = [NaN; err(m,1:3)' ./ err(m,2:4)'];
    T = table(dtLabel, err(m,:)', red, ...
        'VariableNames', {'dt', 'error', 'error_reduction'});
    fprintf('\n%s\n', names{m});
    disp(T)
end

%% Part D/E 
mu = 1;
u0 = [1; 1];        
t_end = 20;
dt = 0.1;
fvdp = @(u) [u(2); mu*(1 - u(1)^2)*u(2) - u(1)];
u = heun(u0, dt, t_end, fvdp);
tt = 0:dt:t_end;

figure
subplot(3,1,1);
plot(tt, u(1,:), 'Color', [0 0.447 0.741], 'LineWidth', 1.8, 'DisplayName', 'x(t)');
xlabel('t'); ylabel('x'); title('x vs t');
legend('Location', 'northeast'); grid on;

subplot(3,1,2);
plot(tt, u(2,:), 'Color', [0.851 0.325 0.098], 'LineWidth', 1.8, 'DisplayName', 'y(t) = dx/dt');
xlabel('t'); ylabel('y'); title('y vs t');
legend('Location', 'northeast'); grid on;

subplot(3,1,3); hold on;
plot(u(1,:), u(2,:), 'Color', [0.466 0.674 0.188], 'LineWidth', 1.8, 'DisplayName', 'trajectory');
plot(u(1,1),   u(2,1),   'ko', 'MarkerFaceColor', 'b', 'MarkerSize', 7, 'DisplayName', 'start');
plot(u(1,end), u(2,end), 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 7, 'DisplayName', 'end');
xlabel('x'); ylabel('y'); title('Phase space');
legend('Location', 'northeast'); grid on;

% Quiver Plot 
[X, Y] = meshgrid(-4:0.4:4, -6:0.6:6);
U = Y;
V = mu*(1 - X.^2).*Y - X;
figure; hold on;
quiver(X, Y, U, V, 'Color', [0.4 0.4 0.4]);
plot(u(1,:), u(2,:), 'r', 'LineWidth', 1.8);
plot(u(1,1), u(2,1), 'ko', 'MarkerFaceColor', 'b', 'MarkerSize', 7);
xlabel('x'); ylabel('y');
title('Van der Pol: phase space vector field (\mu = 1)');
legend('vector field', 'trajectory', 'start', 'Location', 'northeast');
axis tight; grid on;
