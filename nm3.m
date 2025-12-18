% Secant Method
% To find root of f(x) = 0

clc;
clear;
printf('\n \t\t  Secant Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Define the function
f = @(x) x^3 - 2*x - 5;

% Initial guesses
x0 = 2;
x1 = 3;

% Tolerance and maximum iterations
tol = 1e-6;
max_iter = 50;

fprintf('\t Iteration\t x\n');

for i = 1:max_iter
    x2 = x1 - f(x1)*(x1 - x0)/(f(x1) - f(x0));

    fprintf('\t %d\t\t %.6f\n', i, x2);

    if abs(x2 - x1) < tol
        break;
    end

    x0 = x1;
    x1 = x2;
end

fprintf('\n \t Root = %.6f\n', x2);

