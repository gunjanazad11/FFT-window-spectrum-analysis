%% Rectangular vs Hamming Windows in FFT Spectrum Analysis
% GitHub implementation of the DSP case study.
%
% N = 128 is used so that 50 Hz and 100 Hz are not exactly aligned with
% FFT bins. This makes spectral leakage clearly visible.

clc;
clear;
close all;

%% Signal parameters
fs = 1000;
N = 128;
t = (0:N-1) / fs;

f1 = 50;
f2 = 100;
A1 = 1.0;
A2 = 0.5;

x = A1*sin(2*pi*f1*t) + A2*sin(2*pi*f2*t);

%% Window definitions
rectWindow = ones(1, N);
hammingWindow = 0.54 - 0.46*cos(2*pi*(0:N-1)/(N-1));

xRect = x .* rectWindow;
xHamming = x .* hammingWindow;

%% FFT computation
nFFT = 4096;

XRect = fft(xRect, nFFT);
XHamming = fft(xHamming, nFFT);

rectGain = sum(rectWindow);
hammingGain = sum(hammingWindow);

rectMagnitude = 2*abs(XRect(1:nFFT/2+1)) / rectGain;
hammingMagnitude = 2*abs(XHamming(1:nFFT/2+1)) / hammingGain;

frequency = (0:nFFT/2) * (fs/nFFT);

epsilon = 1e-12;
rectDb = 20*log10(rectMagnitude / max(rectMagnitude) + epsilon);
hammingDb = 20*log10(hammingMagnitude / max(hammingMagnitude) + epsilon);

%% Plot results
figure('Name', 'Rectangular vs Hamming Window FFT Analysis', ...
       'NumberTitle', 'off', 'Position', [100 100 1100 750]);

subplot(3,2,1);
plot(t, x, 'LineWidth', 1.1);
title('Input Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,2,2);
plot(0:N-1, rectWindow, 'LineWidth', 1.1);
title('Rectangular Window');
xlabel('Sample Number');
ylabel('Amplitude');
ylim([0 1.1]);
grid on;

subplot(3,2,3);
plot(0:N-1, hammingWindow, 'LineWidth', 1.1);
title('Hamming Window');
xlabel('Sample Number');
ylabel('Amplitude');
ylim([0 1.1]);
grid on;

subplot(3,2,4);
plot(frequency, rectMagnitude, 'LineWidth', 1.1);
title('Rectangular-Window Spectrum');
xlabel('Frequency (Hz)');
ylabel('Corrected Magnitude');
xlim([0 200]);
grid on;

subplot(3,2,5);
plot(frequency, hammingMagnitude, 'LineWidth', 1.1);
title('Hamming-Window Spectrum');
xlabel('Frequency (Hz)');
ylabel('Corrected Magnitude');
xlim([0 200]);
grid on;

subplot(3,2,6);
plot(frequency, rectDb, 'LineWidth', 1.1);
hold on;
plot(frequency, hammingDb, 'LineWidth', 1.1);
hold off;
title('Normalized Spectrum Comparison');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
legend('Rectangular', 'Hamming', 'Location', 'best');
xlim([0 200]);
ylim([-100 5]);
grid on;

sgtitle('FFT Spectrum Analysis: Rectangular vs Hamming Window');

%% Save result image
scriptFolder = fileparts(mfilename('fullpath'));
repoFolder = fileparts(scriptFolder);
resultsFolder = fullfile(repoFolder, 'results');

if ~exist(resultsFolder, 'dir')
    mkdir(resultsFolder);
end

outputPath = fullfile(resultsFolder, 'fft_window_comparison.png');
exportgraphics(gcf, outputPath, 'Resolution', 300);

fprintf('FFT bin spacing: %.4f Hz\n', fs/N);
fprintf('Input frequencies: %.1f Hz and %.1f Hz\n', f1, f2);
fprintf('Result saved to: %s\n', outputPath);
