w = linspace(-%pi, %pi, 1000);
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

scf(4); clf();
subplot(2, 1, 1);
plot(w, abs(Y), 'b');
title("Pho bien do |Y(w)|"); xlabel("w (rad)"); ylabel("|Y(w)|"); xgrid();
subplot(2, 1, 2);
plot(w, atan(imag(Y), real(Y)), 'r');
title("Pho pha angle(Y(w))"); xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();
