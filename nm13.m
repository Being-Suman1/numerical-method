clc;
clear;
printf('\t Simpsons 1/3 Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')
% --- Define the function to integrate ---
% Example: f(x) = x^2 + 1
f = @(x) x^2 + 1;

% --- Input limits and number of subintervals ---
printf('\t the function to integrate is : f(x) = x^2 + 1 \n')
a = input(' Enter lower limit a: ');
b = input(' Enter upper limit b: ');
n = input(' Enter number of subintervals n (must be even): ');

if mod(n,2) ~= 0
    error(' Number of subintervals n must be even for Simpson 1/3 rule');
end

h = (b - a)/n;  % Step size

% --- Simpson 1/3 Formula ---
sum = f(a) + f(b);

for i = 1:n-1
    x = a + i*h;
    if mod(i,2) == 0
        sum = sum + 2*f(x);  % Even index
    else
        sum = sum + 4*f(x);  % Odd index
    end
end

I = (h/3) * sum;

fprintf('\n Approximate value of integral using Simpson 1/3 Method: %.6f\n', I);

