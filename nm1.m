% Bisection Method Program
% Works in MATLAB and GNU Octave

clc;
clear;
printf('  Bisection Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')


% Define the function
f = @(x) x^3 - 4*x - 9;


% Initial guesses
a = 2;
b = 3;

% Tolerance and maximum iterations
tol = 0.0001;
max_iter = 100;


% Check validity of interval
if f(a) * f(b) > 0
    disp('Bisection method not applicable');
    return;
end

fprintf('\t\t Iter\t a\t\t b\t\t c\t\t f(c)\n');

for i = 1:max_iter
    % Mid point
    c = (a + b) / 2;

    fprintf('\t\t%d\t %.6f\t %.6f\t %.6f\t %.6f\n', i, a, b, c, f(c));

    % Check stopping condition
    if abs(f(c)) < tol || (b - a)/2 < tol
        fprintf('\n \t Root found at x = %.6f\n', c);
        break;
    end

    % Update interval
    if f(a) * f(c) < 0
        b = c;
    else
        a = c;
    end
end

