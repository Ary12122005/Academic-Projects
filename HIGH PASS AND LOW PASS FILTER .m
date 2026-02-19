% Program : Frequency Response of Analog LPF and HPF
clc; clear; close all;

%% ----------- Low Pass Filter (LPF) -----------
% Transfer Function: H(s) = 1 / (s + 1)
num_lpf = [1];              % Numerator coefficients
den_lpf = [1 1];            % Denominator coefficients

% Define frequency range (0.1 to 100 rad/s)
w = logspace(-1, 2, 500);

% Compute frequency response using freqs()
[mag_lpf, phase_lpf] = freqs(num_lpf, den_lpf, w);

% ----- Plot LPF Magnitude and Phase -----
figure;
subplot(2,1,1);
semilogx(w, 20*log10(abs(mag_lpf)), 'LineWidth', 1.2); grid on;
title('Analog Low Pass Filter');
ylabel('Magnitude (dB)');
xlabel('Frequency (rad/s)');

subplot(2,1,2);
semilogx(w, (angle(mag_lpf))*180/pi, 'LineWidth', 1.2); grid on;
ylabel('Phase (degrees)');
xlabel('Frequency (rad/s)');

%% ----------- High Pass Filter (HPF) -----------
% Transfer Function: H(s) = s / (s + 1)
num_hpf = [1 0];             % Numerator coefficients
den_hpf = [1 1];             % Denominator coefficients

% Compute frequency response using freqs()
[mag_hpf, phase_hpf] = freqs(num_hpf, den_hpf, w);

% ----- Plot HPF Magnitude and Phase -----
figure;
subplot(2,1,1);
semilogx(w, 20*log10(abs(mag_hpf)), 'LineWidth', 1.2); grid on;
title('Analog High Pass Filter');
ylabel('Magnitude (dB)');
xlabel('Frequency (rad/s)');

subplot(2,1,2);
semilogx(w, (angle(mag_hpf))*180/pi, 'LineWidth', 1.2); grid on;
ylabel('Phase (degrees)');
xlabel('Frequency (rad/s)');