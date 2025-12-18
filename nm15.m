clc;
clear;
printf('  newton forward difference  Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Number of data points
n = input('  Enter number of data points: ');

% Input x and y values
x = zeros(1,n);
y = zeros(1,n);

disp('  Enter x values (equally spaced):');
for i = 1:n
    x(i) = input(sprintf('x(%d) = ', i));
end

disp(' Enter corresponding y values:');
for i = 1:n
    y(i) = input(sprintf('y(%d) = ', i));
end

% Display given table
disp('----------------------------------------');
disp('  Table 1: Given Data Table');
disp('  x  y');
disp([  x' y']);
disp('----------------------------------------');

% Construct forward difference table
d = zeros(n,n);
d(:,1) = y';

for j = 2:n
    for i = 1:n-j+1
        d(i,j) = d(i+1,j-1) - d(i,j-1);
    end
end

% Display forward difference table with caption
disp('----------------------------------------');
disp('  Table 2: Forward Difference Table');
disp('   y   Δy   Δ²y   Δ³y');
disp(   d);
disp('----------------------------------------');

% Input interpolation point (not in table)
xp = input(' Enter the value of x (not in table) to find y: ');

% Step size
h = x(2) - x(1);

% Check equal spacing
for i = 2:n-1
    if abs((x(i+1) - x(i)) - h) > 1e-6
        disp(' Error: x values are not equally spaced.');
        return;
    end
end

% Calculate u
u = (xp - x(1)) / h;

% Newton Forward Interpolation formula
yp = d(1,1);
u_term = 1;
fact = 1;

for i = 2:n
    u_term = u_term * (u - (i-2));
    fact = fact * (i-1);
    yp = yp + (u_term * d(1,i)) / fact;
end

% Output
fprintf('\n  Interpolated value of y at x = %.4f is %.6f\n', xp, yp);

