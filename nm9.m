clc;
clear;

% --- Hardcoded System ---
% Example:
% 4x1 + 1x2 + 1x3 = 7
% 1x1 + 5x2 + 2x3 = -8
% 2x1 + 1x2 + 4x3 = 6
printf('\tGauss Jacobi Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

A = [4 1 1;
     1 5 2;
     2 1 4];

b = [7; -8; 6];

n = length(b);          % Number of equations
max_iter = 100;         % Maximum iterations
tol = input(' Enter tolerance error: ');

% --- Display Equations ---
fprintf('\n\t Given System of Equations:\n');
for i = 1:n
    for j = 1:n
        fprintf('\t %.2fx%d ', A(i,j), j);
        if j ~= n
            fprintf('+ ');
        end
    end
    fprintf('\t = %.2f\n', b(i));
end

% --- Initial Guess ---
x = zeros(n,1);         % Current values
x_old = x;              % Previous values
error = tol + 1;
iter = 0;

fprintf('\n\t Iteration-by-Iteration Convergence:\n');
fprintf('\t Iter\tx1\t\tx2\t\tx3\t\tError\n');

% --- Jacobi Iteration ---
while error > tol && iter < max_iter
    x_new = zeros(n,1);
    for i = 1:n
        sum = b(i);
        for j = 1:n
            if j ~= i
                sum = sum - A(i,j) * x_old(j);
            end
        end
        x_new(i) = sum / A(i,i);
    end

    error = max(abs(x_new - x_old));
    x_old = x_new;
    iter = iter + 1;

    fprintf('\t %d\t%.4f\t\t%.4f\t\t%.4f\t\t%.6f\n', iter, x_new(1), x_new(2), x_new(3), error);
end

% --- Final Solution ---
fprintf('\n\t Final Solution after %d iterations:\n', iter);
for i = 1:n
    fprintf('\t x%d = %.4f\n', i, x_new(i));
end

