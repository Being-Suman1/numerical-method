clc;
clear;

% --- Hardcoded System ---
% Example:
% 4x1 + 1x2 + 1x3 = 7
% 1x1 + 5x2 + 2x3 = -8
% 2x1 + 1x2 + 4x3 = 6
printf('\tGauss Seidal Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

A = [4 1 1;
     1 5 2;
     2 1 4];

b = [7; -8; 6];

n = length(b);           % Number of equations
max_iter = 100;          % Maximum iterations
tol = input('Enter tolerance error: ');

% --- Display Equations ---
fprintf('\nGiven System of Equations:\n');
for i = 1:n
    for j = 1:n
        fprintf('\t %.2fx%d ', A(i,j), j);
        if j ~= n
            fprintf('+ ');
        end
    end
    fprintf('= %.2f\n', b(i));
end

% --- Initial Guess ---
x = zeros(n,1);
error = tol + 1;
iter = 0;

fprintf('\n\tIteration-by-Iteration Convergence:\n');
fprintf('\tIter\tx1\t\tx2\t\tx3\t\tError\n');

% --- Gauss-Seidel Iteration ---
while error > tol && iter < max_iter
    x_old = x;
    for i = 1:n
        sum = b(i);
        for j = 1:n
            if j ~= i
                sum = sum - A(i,j)*x(j);
            end
        end
        x(i) = sum / A(i,i);
    end
    error = max(abs(x - x_old));
    iter = iter + 1;
    fprintf('\t%d\t%.4f\t\t%.4f\t\t%.4f\\tt%.6f\n', iter, x(1), x(2), x(3), error);
end

% --- Final Solution ---
fprintf('\n\tFinal Solution after %d iterations:\n', iter);
for i = 1:n
    fprintf('\t x%d = %.4f\n', i, x(i));
end

