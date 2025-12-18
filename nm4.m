% False Position (Regula-Falsi) Method
% To find root of f(x) = 0

clc;
clear;
printf('\n \t\t  False position Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Define the function
f = @(x) x^3 - 2*x - 5;

% Initial interval [a, b]
a = 2;
b = 3;

% Tolerance and maximum iterations
tol = 1e-6;
max_iter = 50;

fprintf('\t Iteration\t a\t\t b\t\t x\n');

for i = 1:max_iter
    fa = f(a);
    fb = f(b);

    x = (a*fb - b*fa) / (fb - fa);
    fx = f(x);

    fprintf('\t %d\t\t %.6f\t %.6f\t %.6f\n', i, a, b, x);

    if abs(fx) < tol
        break;
    end

    if fa * fx < 0
        b = x;
    else
        a = x;
    end
end

fprintf('\n \t Root = %.6f\n', x);

