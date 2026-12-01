function coded_signal = coding_amp(msg, bit_rate, Mapset)
    bit_stream = '';
    for i = 1:strlength(msg)
        idx = find([Mapset{1,:}] == msg(i));
        bit_stream = [bit_stream, Mapset{2,idx}];
    end
    
    fs = 100;
    t = 0:1/fs:1-1/fs;
    base_sig = sin(2*pi*t);
    
    coded_signal = [];
    num_levels = 2^bit_rate - 1;
    
    for i = 1:bit_rate:length(bit_stream)
        chunk = bit_stream(i : i+bit_rate-1);
        dec_val = bin2dec(chunk);
        amp = dec_val / num_levels;
        coded_signal = [coded_signal, amp * base_sig];
    end
end