function decoded_msg = decoding_freq(received_signal, bit_rate, Mapset)
    fs = 100;
    num_symbols = length(received_signal) / fs;
    
    num_freqs = 2^bit_rate;
    freqs = round(((0:num_freqs-1) + 0.5) * (48 / num_freqs));
    freq_indices = freqs + fs/2 + 1;
    
    bit_stream = '';
    for i = 1:num_symbols
        chunk = received_signal((i-1)*fs+1 : i*fs);
        Y = abs(fftshift(fft(chunk)));
        
        [~, max_idx] = max(Y(freq_indices));
        dec_val = max_idx - 1;
        
        bin_str = dec2bin(dec_val, bit_rate);
        bit_stream = [bit_stream, bin_str];
    end
    
    decoded_msg = '';
    for i = 1:5:length(bit_stream)-4
        char_bits = bit_stream(i:i+4);
        idx = find(strcmp(Mapset(2,:), char_bits));
        if ~isempty(idx)
            decoded_msg = [decoded_msg, Mapset{1, idx}];
        end
    end
end