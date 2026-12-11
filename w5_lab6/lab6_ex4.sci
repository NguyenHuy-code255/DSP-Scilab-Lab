w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

scf(3); clf();
subplot(2, 1, 1);
plot(w, abs(H), 'b');
title("Pho bien do |H(w)|"); xlabel("w (rad)"); ylabel("|H(w)|"); xgrid();
subplot(2, 1, 2);
plot(w, atan(imag(H), real(H)), 'r');
title("Pho pha angle(H(w))"); xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();
