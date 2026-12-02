function y = expl_euler(y0, dt, t_end, f)
N = round(t_end/dt);
y = zeros(1,N+1);
y(1) = y0;
for k = 2:N+1
    y(k) = y(k-1) + dt*f(y(k-1));
end
end