clear all; close all; clc
format long
x0 = 3;
y0 = 3;
u0 = [x0 y0]';
mu = 1;
t_end = 20;
dt = 0.1;
f = @(u) [u(2) ; mu*(1 - u(1)^2)*u(2) - u(1)];
u = heun(u0,dt,t_end,f);

t = 0:dt:t_end;
figure

subplot(3,1,1);
plot(t, u(1,:), 'Color', [0 0.447 0.741], 'LineWidth', 1.8, 'DisplayName', 'x(t)');
xlabel('t'); ylabel('x'); title(' x vs t');
legend('Location', 'northeast'); grid on;

subplot(3,1,2);
plot(t, u(2,:), 'Color', [0.851 0.325 0.098], 'LineWidth', 1.8, 'DisplayName', 'y(t) = dx/dt');
xlabel('t'); ylabel('y'); title('y vs t');
legend('Location', 'northeast'); grid on;

subplot(3,1,3); hold on;
plot(u(1,:), u(2,:), 'Color', [0.466 0.674 0.188], 'LineWidth', 1.8, 'DisplayName', 'trajectory');
plot(u(1,1),   u(2,1),   'ko', 'MarkerFaceColor', 'b', 'MarkerSize', 7, 'DisplayName', 'start');
plot(u(1,end), u(2,end), 'rs', 'MarkerFaceColor', 'r', 'MarkerSize', 7, 'DisplayName', 'end');
xlabel('x'); ylabel('y'); title('Space of phases');
legend('Location', 'northeast'); grid on;

