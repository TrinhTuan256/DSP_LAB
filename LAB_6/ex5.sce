// Exercise 5: LTI system h(n) = delta(n) + delta(n-1), input x(n) = 0.5^n u(n)
clear; clc;

w = linspace(-%pi, %pi, 2001);

H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

magH = abs(H); phaH = atan(imag(H), real(H));
magX = abs(X); phaX = atan(imag(X), real(X));
magY = abs(Y); phaY = atan(imag(Y), real(Y));

// Plot H(w), X(w), and Y(w) spectra
scf(0); clf();
subplot(3, 2, 1);
plot(w, magH, "b", "LineWidth", 2); xgrid();
title("|H(w)|"); xlabel("w (rad/sample)"); ylabel("Magnitude");

subplot(3, 2, 2);
plot(w, phaH, "r", "LineWidth", 2); xgrid();
title("angle(H(w))"); xlabel("w (rad/sample)"); ylabel("Phase (rad)");

subplot(3, 2, 3);
plot(w, magX, "b", "LineWidth", 2); xgrid();
title("|X(w)|"); xlabel("w (rad/sample)"); ylabel("Magnitude");

subplot(3, 2, 4);
plot(w, phaX, "r", "LineWidth", 2); xgrid();
title("angle(X(w))"); xlabel("w (rad/sample)"); ylabel("Phase (rad)");

subplot(3, 2, 5);
plot(w, magY, "b", "LineWidth", 2); xgrid();
title("|Y(w)|"); xlabel("w (rad/sample)"); ylabel("Magnitude");

subplot(3, 2, 6);
plot(w, phaY, "r", "LineWidth", 2); xgrid();
title("angle(Y(w))"); xlabel("w (rad/sample)"); ylabel("Phase (rad)");
