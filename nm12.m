clc;
clear;
printf('\t Trapezoidal Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')
% --- Define the function to integrate ---
% Example: f(x) = x^2 + 1
f = @(x) x^2 + 1;

% --- Input limits and subintervals ---
printf('\t the function to integrate is : f(x) = x^2 + 1 \n')
a = input(' Enter lower limit a: ');
b = input(' Enter upper limit b: ');
n = input(' Enter number of subintervals n: ');

h = (b - a)/n;  % Step size

% --- Trapezoidal Rule ---
sum = f(a) + f(b);

for i = 1:n-1
    x = a + i*h;
    sum = sum + 2*f(x);
end

I = (h/2) * sum;

fprintf('\n Approximate value of integral using Trapezoidal Method: %.6f\n', I);

