clear all; close all; clc

lambda = -1;
t = linspace(1,5,500);
x = exp(lambda*t);

figure;
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('t');
ylabel('x(t)');
title('Soluzione analitica x(t) = e^{-t}');
grid on;