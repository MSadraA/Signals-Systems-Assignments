function decoded_msg = decoding_amp(received_signal, bit_rate, Mapset)
    fs = 100;
    t = 0:1/fs:1-1/fs;
    corr_base = 2 * sin(2*pi*t);
    
    num_symbols = length(received_signal) / fs;
    num_levels = 2^bit_rate - 1;
    bit_stream = '';
    
    for i = 1:num_symbols
        chunk = received_signal((i-1)*fs+1 : i*fs);
        corr_val = 0.01 * sum(chunk .* corr_base);
        
        dec_val = round(corr_val * num_levels);
        dec_val = max(0, min(num_levels, dec_val));
        
        bin_str = dec2bin(dec_val, bit_rate);
        bit_stream = [bit_stream, bin_str];
    end
    
    decoded_msg = '';
    for i = 1:5:length(bit_stream)-4
        char_bits = bit_stream(i:i+4);
        idx = find(strcmp(Mapset(2,:), char_bits));
        if ~isempty(idx)
            decoded_msg = [decoded_msg, Mapset{1,idx}];
        end
    end
end