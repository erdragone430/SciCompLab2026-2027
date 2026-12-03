function y = rk4(y0,dt,t_end,f)
N = round(t_end/dt);
y = zeros(1,N+1);
y(1) = y0;
for k = 2:N+1
    k1 = f(y(k-1));
    k2 = f(y(k-1) + dt*k1/2);
    k3 = f(y(k-1) + dt*k2/2);
    k4 = f(y(k-1) + dt*k3);
    y(k) = y(k-1) + dt*(k1+2*k2+2*k3+k4)/6;
end
end