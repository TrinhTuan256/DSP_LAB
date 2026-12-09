// Exercise 3: Amplitude and Phase Spectra of x1(n) and x2(n)
clear; clc;

w = linspace(-%pi, %pi, 2001);

// 1) x1(n) = (0.1)^n * u(n) => X1(w) = 1 / (1 - 0.1 * exp(-j*w))
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
magX1 = abs(X1);
phaX1 = atan(imag(X1), real(X1));

// 2) x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
X2 = 1 + exp(-%i * w) + exp(-2 * %i * w) + exp(-3 * %i * w);
magX2 = abs(X2);
phaX2 = atan(imag(X2), real(X2));

// Plot for x1(n)
scf(0); clf();
subplot(2, 1, 1);
plot(w, magX1, "b", "LineWidth", 2);
xgrid();
title("Exercise 3.1: Amplitude Spectrum |X1(w)| of x1(n) = 0.1^n u(n)");
xlabel("Frequency w (rad/sample)");
ylabel("|X1(w)|");

subplot(2, 1, 2);
plot(w, phaX1, "r", "LineWidth", 2);
xgrid();
title("Exercise 3.1: Phase Spectrum angle(X1(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");

// Plot for x2(n)
scf(1); clf();
subplot(2, 1, 1);
plot(w, magX2, "b", "LineWidth", 2);
xgrid();
title("Exercise 3.2: Amplitude Spectrum |X2(w)| of x2(n) = sum_{k=0}^3 delta(n-k)");
xlabel("Frequency w (rad/sample)");
ylabel("|X2(w)|");

subplot(2, 1, 2);
plot(w, phaX2, "r", "LineWidth", 2);
xgrid();
title("Exercise 3.2: Phase Spectrum angle(X2(w))");
xlabel("Frequency w (rad/sample)");
ylabel("Phase (rad)");
