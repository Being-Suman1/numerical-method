clc;
clear;
printf('\t Simpsons 3/8 Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Pre-defined function
f = @(x) 1 ./ (1 + x.^2);

% Input section
a = input(' Enter lower limit a: ');
b = input(' Enter upper limit b: ');
n = input(' Enter number of subintervals (multiple of 3): ');

% Check condition
if mod(n,3) ~= 0
    disp(' Error: Number of subintervals must be a multiple of 3');
    return;
end

% Step size
h = (b - a) / n;

% x values
x = a:h:b;

% Display given data
disp('-----------------------------------');
disp(' Given function: f(x) = 1 / (1 + x^2)');
disp(' x values:');
disp(x);
disp('-----------------------------------');

% Simpson 3/8 calculation
sum1 = 0;
sum2 = 0;

for i = 2:n
    if mod(i-1,3) == 0
        sum2 = sum2 + f(x(i));
    else
        sum1 = sum1 + f(x(i));
    end
end

% Final result
I = (3*h/8) * (f(x(1)) + f(x(end)) + 3*sum1 + 2*sum2);

% Output
fprintf(' Value of the integral using Simpson''s 3/8 Method = %.6f\n', I);

