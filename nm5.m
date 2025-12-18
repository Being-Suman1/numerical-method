% Fixed Point Iteration Method
% To find root of f(x) = 0

clc;
clear;
printf('\n \t\t  fixed point iteration Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Define g(x)
g = @(x) (2*x + 5)^(1/3);

% Initial guess
x0 = 2;

% Tolerance and maximum iterations
tol = 1e-6;
max_iter = 50;

fprintf('\tIteration\t x\n');

for i = 1:max_iter
    x1 = g(x0);

    fprintf('\t%d\t\t %.6f\n', i, x1);

    if abs(x1 - x0) < tol
        break;
    end

    x0 = x1;
end

fprintf('\n \t Root = %.6f\n', x1);

