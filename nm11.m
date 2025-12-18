clc;
clear;
printf('\t Runga Kutta Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')
% --- Define the ODE dy/dx = f(x, y) ---
% Example: dy/dx = x + y
f = @(x, y) x + y;

% --- Input parameters ---
x0 = input(' Enter initial x value (x0): ');
y0 = input(' Enter initial y value (y0): ');
xn = input(' Enter final x value (xn): ');
h = input(' Enter step size h: ');

% --- Initialization ---
x = x0;
y = y0;

fprintf('\n \t Step\tx\t\ty\n');
fprintf('\t0\t%.4f\t%.4f\n', x, y);

n = ceil((xn - x0)/h); % number of steps

% --- Runge-Kutta 4th Order Iteration ---
for i = 1:n
    k1 = h * f(x, y);
    k2 = h * f(x + h/2, y + k1/2);
    k3 = h * f(x + h/2, y + k2/2);
    k4 = h * f(x + h, y + k3);

    y = y + (k1 + 2*k2 + 2*k3 + k4)/6;
    x = x + h;

    fprintf('\t%d\t%.4f\t%.4f\n', i, x, y);
end

fprintf('\n\tApproximate solution at x = %.4f is y = %.4f\n', x, y);

