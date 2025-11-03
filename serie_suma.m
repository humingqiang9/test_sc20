% Bucle en MATLAB para calcular la suma de la serie 1/n^2
% La serie converge a pi^2/6

N = 1000; % Número de términos
suma = 0; % Inicializar la suma

for n = 1:N
    suma = suma + 1/(n^2);
end

fprintf('La suma de la serie es: %f\n', suma);
fprintf('Valor teórico aproximado (pi^2/6): %f\n', pi^2/6);