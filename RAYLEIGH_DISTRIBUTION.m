%% RAYLEIGH PDF (Manual Formula)
standard_deviation = 1;                        
x = linspace(0, 10, 100);      

rayleigh_pdf_manual = @(x, sigma) (x ./ sigma.^2) .* exp(-x.^2 ./ (2 * sigma.^2));

% Evaluate PDF
y1 = rayleigh_pdf_manual(x, standard_deviation);

figure;
plot(x, y1, 'LineWidth', 2);
title('Rayleigh Distribution (Manual Function)');
xlabel('x');
ylabel('Probability Density');
grid on;

%% RAYLEIGH PDF (Built-in raylpdf)
standard_deviation = 1;                        
x = linspace(0, 10, 100);      

y2 = raylpdf(x, standard_deviation);   % Built-in function

figure;
plot(x, y2, 'LineWidth', 2);
title('Rayleigh Distribution (Built-in raylpdf)');
xlabel('x');
ylabel('Probability Density');
grid on;
