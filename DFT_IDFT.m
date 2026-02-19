% DFT and IDFT of a Discrete-Time Signal using MATLAB

clc;
clear;
close all;

x = [1 2 3 4];      % Discrete-time input signal
N = length(x);     % Signal length
n = 0:N-1;

% ----- COMPUTE DFT -----
X = fft(x, N);     % Using built-in FFT function

% ----- COMPUTE IDFT -----
x_reconstructed = ifft(X, N);   % Using built-in IFFT

% ----- DISPLAY RESULTS -----
disp('Input Sequence x[n]:');
disp(x);

disp('DFT X[k]:');
disp(X);

disp('Reconstructed x[n] from IDFT:');
disp(x_reconstructed);

% ----- PLOT RESULTS -----
figure;

subplot(3,1,1);
stem(n, x, 'filled');
title('Input Sequence x[n]');
xlabel('n');
ylabel('Amplitude');

subplot(3,1,2);
stem(n, abs(X), 'filled');
title('Magnitude Spectrum |X[k]|');
xlabel('k');
ylabel('Magnitude');

subplot(3,1,3);
stem(n, angle(X), 'filled');
title('Phase Spectrum ∠X[k]');
xlabel('k');
ylabel('Phase (radians)');
