% Gauss Elimination Method
% Display equations first, then solution

clc;
clear;
printf('\tGauss Elimination Method \n')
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
disp('  System of Linear Equations:');
disp('  2x +  y -  z =  8');
disp('  -3x - y + 2z = -11');
disp('  -2x + y + 2z = -3');

disp(' ');
disp(' Coefficient Matrix A:');
disp( A);

disp(' Constant Matrix B:');
disp( B);

% Augmented matrix
Aug = [A B];

% Forward elimination
for i = 1:n-1
    for j = i+1:n
        factor = Aug(j,i) / Aug(i,i);
        Aug(j,:) = Aug(j,:) - factor * Aug(i,:);
    end
end

% Back substitution
X = zeros(n,1);
X(n) = Aug(n,n+1) / Aug(n,n);

for i = n-1:-1:1
    X(i) = (Aug(i,n+1) - Aug(i,i+1:n)*X(i+1:n)) / Aug(i,i);
end

% Display solution
disp(' ');
disp(' Solution of the given equations:');
for i = 1:n
    fprintf('\t x%d = %.6f\n', i, X(i));
end

