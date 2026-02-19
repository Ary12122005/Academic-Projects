clc;
clear;
close all;

% Read input as strings and convert to numeric vectors
s1 = input('Enter the first sequence (e.g. 1 2 3 4): ','s');
s2 = input('Enter the second sequence (e.g. 1 2 3 4): ','s');

% str2num converts a string like '1 2 3 4' into a numeric array [1 2 3 4]
x1 = str2num(s1); %#ok<ST2NM>
x2 = str2num(s2);

% isempty(x1) || isempty(x2) checks if user entered an empty or invalid sequence
% If true, MATLAB throws an error message
if isempty(x1) || isempty(x2)
    error('Invalid input. Enter numeric sequences like: 1 2 3 4');
end

N1 = length(x1);
N2 = length(x2);
N = max(N1, N2);

% Zero padding to make lengths equal
x1 = [x1, zeros(1, N - N1)];
x2 = [x2, zeros(1, N - N2)];

y = zeros(1, N);

% Circular convolution (direct method)
for n = 1:N
    for m = 1:N
        k = mod(n - m, N);
        if k == 0
            k = N;
        end
        y(n) = y(n) + x1(m) * x2(k);
    end
end

disp('Circular Convolution result: ');
disp(y);

% Plotting
figure;
subplot(3,1,1);
stem(x1);
title('Input Sequence x1(n)');

subplot(3,1,2);
stem(x2);
title('Input Sequence x2(n)');

subplot(3,1,3);
stem(y);
title('Output Sequence y(n)');