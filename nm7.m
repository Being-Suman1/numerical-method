% Gauss-Jordan Method
% Display equations first, then solve

clc;
clear;
printf('\tGauss Jordan Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% Coefficient matrix A
A = [ 2  1 -1;
     -3 -1  2;
     -2  1  2 ];

% Constant matrix B
B = [8; -11; -3];

n = length(B);

% Display equations
disp(' System of Linear Equations:');
disp(' 2x +  y -  z =  8');
disp(' -3x - y + 2z = -11');
disp(' -2x + y + 2z = -3');

disp(' ');
disp(' Coefficient Matrix A:');
disp( A);

disp(' Constant Matrix B:');
disp( B);

% Augmented matrix
Aug = [A B];

% Gauss-Jordan elimination
for i = 1:n
    % Make diagonal element 1
    Aug(i,:) = Aug(i,:) / Aug(i,i);

    % Make other elements in column zero
    for j = 1:n
        if j ~= i
            factor = Aug(j,i);
            Aug(j,:) = Aug(j,:) - factor * Aug(i,:);
        end
    end
end

% Extract solution
X = Aug(:, n+1);

% Display solution
disp(' ');
disp(' Solution of the given equations:');
for i = 1:n
    fprintf('\t x%d = %.6f\n', i, X(i));
end

