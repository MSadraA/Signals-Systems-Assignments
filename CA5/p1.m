%% 0. Frequency Resolution Analysis
fs = 20;
ts = 1 / fs;
t_start = 0;
t_end = 1;
t = t_start : ts : t_end - ts;

x1 = exp(1j * 2 * pi * 5 * t) + exp(1j * 2 * pi * 8 * t);
x2 = exp(1j * 2 * pi * 5 * t) + exp(1j * 2 * pi * 5.1 * t);

N = length(t);
f = -fs/2 : fs/N : fs/2 - fs/N;

y1 = fftshift(fft(x1));
y1_mag = abs(y1) / max(abs(y1));

y2 = fftshift(fft(x2));
y2_mag = abs(y2) / max(abs(y2));

figure;
subplot(2, 1, 1);
plot(f, y1_mag, 'LineWidth', 1.2);
grid on;
xlim([-fs/2, fs/2]);
ylim([0, 1.1]);
xlabel('Frequency (Hz)');
ylabel('Normalized Magnitude');
title('Normalized Magnitude of X_1(f) (5 Hz & 8 Hz)');

subplot(2, 1, 2);
plot(f, y2_mag, 'LineWidth', 1.2);
grid on;
xlim([-fs/2, fs/2]);
ylim([0, 1.1]);
xlabel('Frequency (Hz)');
ylabel('Normalized Magnitude');
title('Normalized Magnitude of X_2(f) (5 Hz & 5.1 Hz)');

%% 1-a. Plot Time-Domain Signal
fs = 50;
ts = 1 / fs;
t_start = -1;
t_end = 1;
t = t_start : ts : t_end - ts;

x1 = cos(10 * pi * t);

figure;
plot(t, x1, 'LineWidth', 1.2);
grid on;
xlim([t_start, t_end]);
ylim([-1.2, 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('x_1(t) = cos(10\pi t) in Time Domain');

%% 1-b. Fourier Magnitude of x1(t)
N = length(x1);
f = -fs/2 : fs/N : fs/2 - fs/N;

y1 = fftshift(fft(x1));
y1_mag = abs(y1) / max(abs(y1));

figure;
plot(f, y1_mag, 'LineWidth', 1.2);
grid on;
xlim([-fs/2, fs/2]);
ylim([0, 1.1]);
xlabel('Frequency (Hz)');
ylabel('Normalized Magnitude');
title('Normalized Magnitude of X_1(f)');

%% 2-a. Time-Domain Representation of x2(t)
fs2 = 100;
ts2 = 1 / fs2;
t_start2 = 0;
t_end2 = 1;
t2 = t_start2 : ts2 : t_end2 - ts2;

x2 = cos(30 * pi * t2 + pi / 4);

figure;
plot(t2, x2, 'LineWidth', 1.2);
grid on;
xlim([t_start2, t_end2]);
ylim([-1.2, 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('x_2(t) = cos(30\pi t + \pi/4) in Time Domain');

%% 2-b. Fourier Magnitude of x2(t)
N2 = length(x2);
f2 = -fs2/2 : fs2/N2 : fs2/2 - fs2/N2;

y2 = fftshift(fft(x2));
y2_mag = abs(y2) / max(abs(y2));

figure;
plot(f2, y2_mag, 'LineWidth', 1.2);
grid on;
xlim([-fs2/2, fs2/2]);
ylim([0, 1.1]);
xlabel('Frequency (Hz)');
ylabel('Normalized Magnitude');
title('Normalized Magnitude of X_2(f)');

%% 2-c. Fourier Phase of x2(t)
tol = 1e-6;
y2_clean = y2;
y2_clean(abs(y2_clean) < tol) = 0;

theta = angle(y2_clean);

figure;
plot(f2, theta / pi, 'LineWidth', 1.2);
grid on;
xlim([-fs2/2, fs2/2]);
ylim([-0.5, 0.5]);
xlabel('Frequency (Hz)');
ylabel('Phase / \pi');
title('Phase Spectrum of X_2(f)');