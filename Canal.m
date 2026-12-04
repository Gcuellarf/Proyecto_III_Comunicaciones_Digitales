function [Y, Z] = Canal(X, tipo, sigma)
%% CANAL ADITIVO
% Esta función le suma al vector de símbolos X un ruido Z con media cero
% y varianza sigma^2. El tipo de distribución del ruido depende del canal
% escogido. Los tres canales usan la MISMA varianza sigma^2

% Entradas:
%   X     -> vector fila con los símbolos transmitidos (-lambda o +lambda)
%   tipo  -> texto con el canal: 'Uniforme', 'Gaussiano' o 'Laplaciano'
%   sigma -> desviación estándar del ruido (raíz de la varianza)
%
% Salidas:
%   Y -> vector fila con las muestras recibidas antes del decisor 
%  (Y = X + Z)
%   Z -> vector con las muestras de ruido generadas

%% Número de muestras de ruido
% Se necesita una muestra de ruido por cada símbolo transmitido,
% así que el ruido debe tener la misma longitud que X.
N = length(X);

%% Generación del ruido según el canal escogido

switch tipo

    case 'Uniforme'
        % Ruido uniforme en el intervalo (-a, a).
        % De la varianza del uniforme tenemos que: sigma^2 = a^2/3  ->  a = sqrt(3)*sigma
        a = sqrt(3) * sigma;
        % rand(1, N) está entre 0 y 1.
        % Al multiplicar por 2 queda entre 0 y 2, al restar 1 queda entre -1 y 1,
        % y al multiplicar por a queda entre -a y a.
        Z = a * (2*rand(1, N) - 1);

    case 'Gaussiano'
        % Ruido gaussiano de media 0 y varianza sigma^2.
        % randn(1, N) genera muestras gaussianas de media 0 y varianza 1.
        % Al multiplicar por sigma, la varianza pasa a ser sigma^2.
        Z = sigma * randn(1, N);

    case 'Laplaciano'
        % Ruido laplaciano de media 0 y varianza sigma^2.
        % De la varianza de la laplaciana: sigma^2 = 2*b^2  ->  b = sigma/sqrt(2)
        b = sigma / sqrt(2);
        % Se genera como la RESTA de dos variables exponenciales independientes
        % con la misma media b. Esa resta tiene distribución laplaciana con
        % parámetro b.
        % Cada exponencial se obtiene con E = -b*log(U), donde U es uniforme
        % entre 0 y 1 (rand).
        E1 = -b * log(rand(1, N));
        E2 = -b * log(rand(1, N));
        % La resta de las dos exponenciales da el ruido laplaciano.
        Z = E1 - E2;

    otherwise

        error('Canal no reconocido. Use Uniforme, Gaussiano o Laplaciano.');
end

%% Canal aditivo
% La salida del canal es la señal transmitida más el ruido.
Y = X + Z;

end