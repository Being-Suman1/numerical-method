% Lagrange Interpolation Method
% With input data table and output calculation table

clc;
clear;
printf('\tlagranges Method \n')
printf('\n\t\t')
printf(datestr(now))

printf('\n\n')
n = input('  Enter number of data points: ');

x = zeros(1, n);
y = zeros(1, n);

% Input x values
disp('  Enter the values of x:');
for i = 1:n
    x(i) = input([' x(', num2str(i), ') = ']);
end

% Input y values
disp(' Enter the corresponding values of y:');
for i = 1:n
    y(i) = input(['  y(', num2str(i), ') = ']);
end

% -------- INPUT DATA TABLE --------
disp(' ');
disp('  INPUT DATA TABLE');
disp('--------------------------------');
disp('   i      x(i)    y(i)');
disp('--------------------------------');
for i = 1:n
    fprintf('   %d     %8.4f    %8.4f\n', i, x(i), y(i));
end
disp('--------------------------------');

xp = input('  Enter the value of x at which y is required: ');

% -------- OUTPUT CALCULATION TABLE --------
yp = 0;
L = zeros(1, n);
term = zeros(1, n);

disp(' ');
disp('   OUTPUT CALCULATION TABLE');
disp('------------------------------------------------');
disp('   i        L_i(x)        y(i)*L_i(x)');
disp('------------------------------------------------');

for i = 1:n
    L(i) = 1;
    for j = 1:n
        if i ~= j
            L(i) = L(i) * (xp - x(j)) / (x(i) - x(j));
        end
    end
    term(i) = y(i) * L(i);
    yp = yp + term(i);

    fprintf('   %d     %10.6f     %10.6f\n', i, L(i), term(i));
end

disp('------------------------------------------------');

fprintf('\n Interpolated value at x = %.4f is y = %.6f\n', xp, yp);

