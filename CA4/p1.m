%% 1. Create MapSet
chars = ['a':'z', ' ', ',', '.', ';', '!', ''''];
binaries = cellstr(dec2bin(0:31, 5))';
Mapset = cell(2, 32);
for i = 1:32
    Mapset{1, i} = chars(i);
    Mapset{2, i} = binaries{i};
end

%% 3. plot coded signal
msg = 'signal';
fs = 100;

figure;
for br = 1:3
    sig = coding_amp(msg, br, Mapset);
    t = (0:length(sig)-1) / fs;
    
    subplot(3, 1, br);
    plot(t, sig);
    title(['Bit Rate = ', num2str(br), ' bps']);
    xlabel('Time (s)');
    ylabel('Amplitude');
    ylim([-1.2 1.2]);
end

%% 4. test decoding
msg_original = 'signal';
for br = 1:3
    sig = coding_amp(msg_original, br, Mapset);
    msg_decoded = decoding_amp(sig, br, Mapset);
    fprintf('Bit Rate %d bps: Decoded Message = %s\n', br, msg_decoded);
end

%% 5. noise properties
noise = randn(1, 3000);

figure;
histogram(noise, 50, 'Normalization', 'pdf');
hold on;
x = -4:0.1:4;
y = normpdf(x, 0, 1);
plot(x, y, 'r', 'LineWidth', 2);
title('Gaussian Noise Distribution');
legend('Noise Data', 'Ideal Normal PDF');

noise_mean = mean(noise);
noise_var = var(noise);

fprintf('Noise Mean: %f\n', noise_mean);
fprintf('Noise Variance: %f\n', noise_var);

%% 6. add noise variance 0.0001 and decode
msg = 'signal';
noise_var = 0.0001;
noise_std = sqrt(noise_var);

fprintf('--- Testing with Noise Variance = %.4f ---\n', noise_var);
for br = 1:3
    sig = coding_amp(msg, br, Mapset);
    
    % generate noise with specific variance and add to signal
    noise = noise_std * randn(1, length(sig));
    noisy_sig = sig + noise;
    
    decoded_msg = decoding_amp(noisy_sig, br, Mapset);
    fprintf('Bit Rate %d bps: Decoded = %s\n', br, decoded_msg);
end

%% 7 test increasing noise variance
msg = 'signal';
variances = [0.01, 0.1, 0.3];

for v = 1:length(variances)
    noise_var = variances(v);
    noise_std = sqrt(noise_var);
    fprintf('\n--- Noise Variance = %.2f ---\n', noise_var);
    
    for br = 1:3
        sig = coding_amp(msg, br, Mapset);
        noise = noise_std * randn(1, length(sig));
        noisy_sig = sig + noise;
        
        decoded_msg = decoding_amp(noisy_sig, br, Mapset);
        fprintf('Bit Rate %d bps: Decoded = %s\n', br, decoded_msg);
    end
end

%% 8 test increasing noise variance
msg = 'signal';
variances = 0.01:0.01:0.80; 
max_var = zeros(1, 3);
for v = 1:length(variances)
    noise_var = variances(v);
    noise_std = sqrt(noise_var);
    
    for br = 1:3
        sig = coding_amp(msg, br, Mapset);
        noise = noise_std * randn(1, length(sig));
        noisy_sig = sig + noise;
        
        decoded_msg = decoding_amp(noisy_sig, br, Mapset);
        if strcmp(decoded_msg, msg)
            max_var(br) = noise_var;
        end
    end
end

fprintf('--- Section 8 Results ---\n');
for br = 1:3
    fprintf('Bit Rate %d bps max tolerant variance is approx: %.2f\n', br, max_var(br));
end