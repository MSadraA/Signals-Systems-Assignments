%% 1. Create Mapset
chars = ['a':'z', ' ', ',', '.', ';', '!', ''''];
binaries = cellstr(dec2bin(0:31, 5))';

Mapset = cell(2, 32);
for i = 1:32
    Mapset{1, i} = chars(i);
    Mapset{2, i} = binaries{i};
end

%% 3. Plot Coded Signals for 'signal' at 1 bps and 5 bps
msg = 'signal';
fs = 100;

sig_1bps = coding_freq(msg, 1, Mapset);
t_1bps = (0 : length(sig_1bps) - 1) / fs;

figure;
plot(t_1bps, sig_1bps);
grid on;
xlim([0, length(sig_1bps) / fs]);
ylim([-1.2, 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('Frequency-Coded Signal for ''signal'' (Bit Rate = 1 bps)');

sig_5bps = coding_freq(msg, 5, Mapset);
t_5bps = (0 : length(sig_5bps) - 1) / fs;

figure;
plot(t_5bps, sig_5bps);
grid on;
xlim([0, length(sig_5bps) / fs]);
ylim([-1.2, 1.2]);
xlabel('Time (s)');
ylabel('Amplitude');
title('Frequency-Coded Signal for ''signal'' (Bit Rate = 5 bps)');

%% 4. Test Frequency Decoding on 'signal'
decoded_1bps = decoding_freq(sig_1bps, 1, Mapset);
decoded_5bps = decoding_freq(sig_5bps, 5, Mapset);

fprintf('Bit Rate 1 bps: Decoded Message = %s\n', decoded_1bps);
fprintf('Bit Rate 5 bps: Decoded Message = %s\n', decoded_5bps);

%% 5. Testing with Gaussian Noise (Variance = 0.0001)
msg = 'signal';
noise_var = 0.0001;
noise_std = sqrt(noise_var);

fprintf('--- Testing with Noise Variance = %.4f ---\n', noise_var);
for br = [1, 5]
    sig = coding_freq(msg, br, Mapset);
    noise = noise_std * randn(1, length(sig));
    noisy_sig = sig + noise;
    decoded_msg = decoding_freq(noisy_sig, br, Mapset);
    fprintf('Bit Rate %d bps: Decoded = %s\n', br, decoded_msg);
end

%% 6. Increasing Noise Power Gradually
msg = 'signal';
variances = [0.1, 0.5, 1, 2, 3, 5, 8];

for v = 1:length(variances)
    noise_var = variances(v);
    noise_std = sqrt(noise_var);
    fprintf('\n--- Noise Variance = %.2f ---\n', noise_var);
    for br = [1, 5]
        sig = coding_freq(msg, br, Mapset);
        noise = noise_std * randn(1, length(sig));
        noisy_sig = sig + noise;
        decoded_msg = decoding_freq(noisy_sig, br, Mapset);
        fprintf('Bit Rate %d bps: Decoded = %s\n', br, decoded_msg);
    end
end