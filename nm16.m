clc;
clear;
printf('  newton backward difference  Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Input number of data points
n = input('  Enter number of data points: ');

% Input x and y values
x = zeros(n,1);
y = zeros(n,n);

disp('  Enter the values of x and y:');
for i = 1:n
    x(i) = input(sprintf('  x(%d) = ', i));
    y(i,1) = input(sprintf(' y(%d) = ', i));
end

% Calculate backward difference table
for j = 2:n
    for i = n:-1:j
        y(i,j) = y(i,j-1) - y(i-1,j-1);
    end
end

% Display backward difference table
disp(' ');
disp('  Backward Difference Table');
fprintf('\tx\t\ty');
for i = 2:n
    fprintf('\t  Δ^%dy', i-1);
end
fprintf('\n');

for i = 1:n
    fprintf('  %f  ', x(i));
    for j = 1:i
        fprintf('  %f  ', y(i,j));
    end
    fprintf('\n');
end

% Input value for interpolation
xp = input('  Enter the value of x to find y: ');

% Calculate h and p
h = x(2) - x(1);
p = (xp - x(n)) / h;

% Newton backward interpolation formula
yp = y(n,1);
term = 1;

for i = 2:n
    term = term * (p + i - 2) / (i - 1);
    yp = yp + term * y(n,i);
end

% Display result
fprintf('\n  Interpolated value at x = %f is y = %f\n', xp, yp);

