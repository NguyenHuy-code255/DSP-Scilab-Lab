// Ham 1: Tinh tich chap vong su dung DFT (FFT/IFFT)
function y = circular_convolution_fft(x, h)
    if length(x) <> length(h) then
        error("Hai chuoi phai co cung do dai!");
    end
    X = fft(x);
    H = fft(h);
    y = ifft(X .* H);
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction

// Ham 2: Tinh tich chap vong truc tiep (khong dung DFT)
function y = circular_convolution_direct(x, h)
    N = length(x);
    if N <> length(h) then
        error("Hai chuoi phai co cung do dai!");
    end
    y = zeros(1, N);
    for n = 1:N
        s = 0;
        for m = 1:N
            idx = pmodulo(n - m, N) + 1;
            s = s + x(m) * h(idx);
        end
        y(n) = s;
    end
endfunction

// Test 1: Tin hieu tu Bai 4
g1 = [1, 2, 1, -1];
h1 = [0, 1/3, -1/3, 1/3];
y1_fft    =  circular_convolution_fft(g1, h1);
y1_direct =  circular_convolution_direct(g1, h1);
disp("Test 1 - FFT:    ", clean(y1_fft));
disp("Test 1 - Direct: ", clean(y1_direct));
disp("Sai so max Test 1:", max(abs(y1_fft - y1_direct)));

// Test 2: Hai chuoi bat ky cung do dai N = 4
g2 = [1, 2, 3, 4];
h2 = [2, 1, 0, -1];
y2_fft    = circular_convolution_fft(g2, h2);
y2_direct =  circular_convolution_direct(g2, h2);
disp("Test 2 - FFT:    ", clean(y2_fft));
disp("Test 2 - Direct: ", clean(y2_direct));
disp("Sai so max Test 2:", max(abs(y2_fft - y2_direct)));
