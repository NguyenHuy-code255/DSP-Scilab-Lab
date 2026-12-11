// Ham tinh tich chap tuyen tinh bang FFT (su dung zero-padding)
function y =linear_convolution_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    Lx = length(x);
    Lh = length(h);
    N = Lx + Lh - 1;

    x_pad = [x, zeros(1, N - Lx)];
    h_pad = [h, zeros(1, N - Lh)];

    y = ifft(fft(x_pad) .* fft(h_pad));
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction

// --- Kiem chung so sanh voi lenh conv() ---
x = [1, 2, 3];
h = [4, 5, 6, 7];
y_fft  =linear_convolution_fft(x, h);
y_conv = conv(x, h);

disp("Ket qua linconv_fft:", clean(y_fft));
disp("Ket qua conv():     ", y_conv);
disp("Sai so max:         ", max(abs(y_fft - y_conv)));
