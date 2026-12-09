// Exercise 4: Frequency Response H(w) of y(n) + 0.1*y(n-1) + 0.2*y(n-2) = x(n)
clear; clc;

w = linspace(-%pi, %pi, 2001);

// H(w) = 1 / (1 + 0.1*exp(-j*w) + 0.2*exp(-j*2*w))
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-2 * %i * w));
magH = abs(H);
phaH = atan(imag(H), real(H));

scf(0); clf();
subplot(2, 1, 1);
plot(w, magH, "b", "LineWidth", 2);
xgrid();
title("Exercise 4: Amplitude Spectrum |H(w)|");
xlabel("Frequency w (rad/sample)");
ylabel("|H(w)|");

subplot(2, 1, 2);
plot(w, phaH, "r", "LineWidth", 2);
xgrid();
title("Exercise 4: Phase Spectrum angle(H(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
