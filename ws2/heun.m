function y = heun(y0,dt,t_end,f)
N = round(t_end/dt);
n = numel(y0);
y = zeros(n,N+1);
y(:,1) = y0(:);
for k = 2:N+1
    k1 = f(y(:,k-1));
    y_prev = y(:,k-1) + dt*k1;
    k2 = f(y_prev);
    y(:,k) = y(:,k-1) + dt*(k1+k2)/2; 
end
end
