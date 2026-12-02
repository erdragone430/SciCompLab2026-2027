clear all; close all; clc
format long
lambda = -1; t_end = 5;
f = @(x) lambda*x;
dts = [1, 1/2, 1/4, 1/8];
methods = {@expl_euler, @heun, @rk4};
names = {'Euler explicit', 'Heun', 'Runge-Kutta 4'};   
markers = {'o-', 's-', '^-', 'd-'};                        
t_ = linspace(0, t_end, 500);
err = zeros(3,4);

for m = 1:3
    figure; hold on;
    plot(t_, exp(lambda*t_), 'b', 'LineWidth', 1.5, 'DisplayName', 'exact');   
    for j = 1:4
        dt = dts(j);
        y = methods{m}(1, dt, t_end, f);
        t = 0:dt:t_end;
        err(m,j) = sqrt(dt/t_end*sum((y - exp(lambda*t)).^2));
        plot(t, y, markers{j}, 'DisplayName', sprintf('dt = %g', dt));         
    end
    xlabel('t'); ylabel('x');                             
    title(names{m});                                       
    legend('Location', 'northeast');                       
    grid on;                                               
end

red = err(:, 1:3) ./ err(:, 2:4);
dtLabel = {'1'; '1/2'; '1/4'; '1/8'};
for m = 1:3
    red = [NaN; err(m,1:3)' ./ err(m,2:4)'];
    T = table(dtLabel, err(m,:)', red, ...
        'VariableNames', {'dt', 'error', 'error_reduction'});
    fprintf('\n%s\n', names{m});
    disp(T)
end
