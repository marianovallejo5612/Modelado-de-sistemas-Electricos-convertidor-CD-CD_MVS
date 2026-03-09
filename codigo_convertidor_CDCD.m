T_sim = [0 0.01];
x0 = [0; 0];  
opciones = odeset('MaxStep', 1e-6);

[t, x] = ode45(@convertidor_CDCD, T_sim, x0, opciones);

figure
plot(t, x(:, 2), 'LineWidth', 1.5)
title('Voltaje en el Capacitor')
xlabel('Tiempo')
ylabel('Voltaje')
grid on

figure
plot(t, x(:, 1), 'LineWidth', 1.5)
title('Corriente en el Inductor')
xlabel('Tiempo')
ylabel('Corriente')
grid on