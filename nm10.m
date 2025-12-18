clc;
clear;
printf('\t Matrix Inversion Method \n')
printf('\n \t\t')
printf(datestr(now))

printf('\n\n')

% --- Hardcoded System ---
% Example:
% 4x1 + 1x2 + 1x3 = 7
% 1x1 + 5x2 + 2x3 = -8
% 2x1 + 1x2 + 4x3 = 6

A = [4 1 1;
     1 5 2;
     2 1 4];

b = [7; -8; 6];

% --- Display Input ---
fprintf('  Coefficient Matrix A:\n');
disp( A);

fprintf('  Constants Vector b:\n');
disp( b);

% --- Check if matrix is invertible ---
if det(A) == 0
    fprintf('\t Matrix is singular. Cannot compute inverse.\n');
else
    % --- Compute solution using Matrix Inversion ---
    x = inv(A) * b;

    % --- Display Solution ---
    fprintf('\tSolution using Matrix Inversion Method:\n');
    for i = 1:length(x)
        fprintf('\t x%d = %.4f\n', i, x(i));
    end
end

