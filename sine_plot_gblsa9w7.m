% MATLAB script to plot a sine wave
% Generate x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x');
ylabel('sin(x)');
title('Sine Wave Plot');

% Add grid for better visualization
grid on;

% Set axis limits to make the plot look cleaner
xlim([0, 4*pi]);

% Optional: Add x-axis ticks at multiples of π
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});

% Display the plot
disp('Sine wave plot created successfully!');