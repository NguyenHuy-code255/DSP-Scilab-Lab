w = linspace(-%pi, %pi, 1000);

// Tin hieu x1(n) = (0.1)^n u(n)
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
pha_X1 = atan(imag(X1), real(X1));

scf(1); clf();
subplot(2, 1, 1);
plot(w, mag_X1, 'b');
title("Pho bien do |X1(w)|"); xlabel("w (rad)"); ylabel("|X1(w)|"); xgrid();
subplot(2, 1, 2);
plot(w, pha_X1, 'r');
title("Pho pha angle(X1(w))"); xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();

// Tin hieu x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
pha_X2 = atan(imag(X2), real(X2));

scf(2); clf();
subplot(2, 1, 1);
plot(w, mag_X2, 'b');
title("Pho bien do |X2(w)|"); xlabel("w (rad)"); ylabel("|X2(w)|"); xgrid();
subplot(2, 1, 2);
plot(w, pha_X2, 'r');
title("Pho pha angle(X2(w))"); xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid();
