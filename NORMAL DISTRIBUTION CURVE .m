%NORMAL DISTRIBUTION CURVE
clc;
mean= 0;
standard_deviation= 1;
x = linspace(-5 ,5 , 100);
pdf = normpdf(x , mean ,standard_deviation);
plot(x, pdf , LineWidth=2);
title('NORMAL DISTRIBUTION CURVE');
xlabel('x');
ylabel('Probability Density');
grid on;


%% 
%METHOD 2

mean = 0;          
standard_deviation = 1;        
x = linspace(-5, 5, 100); 

normal_pdf = @(x, mean, standard_deviation) (1 / (standard_deviation * sqrt(2 * pi))) * exp(-(x - mean).^2 / (2 * standard_deviation^2));

y = normal_pdf(x, mean, standard_deviation);


figure;
plot(x, y, 'LineWidth', 2);
title('Normal Distribution (Manual Function)');
xlabel('x');
ylabel('Probability Density');
grid on;
