function coded_signal = coding_freq(msg, bit_rate, Mapset)
    bit_stream = '';
    for i = 1:strlength(msg)
        idx = find([Mapset{1,:}] == msg(i));
        bit_stream = [bit_stream, Mapset{2, idx}];
    end
    
    rem_bits = mod(length(bit_stream), bit_rate);
    if rem_bits ~= 0
        bit_stream = [bit_stream, repmat('0', 1, bit_rate - rem_bits)];
    end
    
    fs = 100;
    t = 0:1/fs:1-1/fs;
    coded_signal = [];
    
    num_freqs = 2^bit_rate;
    freqs = round(((0:num_freqs-1) + 0.5) * (48 / num_freqs));
    
    for i = 1:bit_rate:length(bit_stream)
        chunk = bit_stream(i : i+bit_rate-1);
        dec_val = bin2dec(chunk);
        f_sym = freqs(dec_val + 1);
        coded_signal = [coded_signal, sin(2*pi*f_sym*t)];
    end
end