function fY = FdpTeorica(y, tipo, lambda, sigma)
%% FUNCIÓN DE DENSIDAD DE PROBABILIDAD TEÓRICA DE Y
% Esta función evalúa la fdp de las muestras antes del decisor, Y = X + Z.
% Como los símbolos son equiprobables, la fdp de Y es el promedio de las
% dos fdp condicionadas:
%   fY(y) = (1/2)*f(y|s0) + (1/2)*f(y|s1)
% donde f(y|s0) es la fdp del ruido centrada en -lambda y f(y|s1) es la fdp
% del ruido centrada en +lambda.
%
% Entradas:
%   y      -> vector con los puntos del eje donde se evalúa la fdp
%   tipo   -> texto con el canal: 'Uniforme', 'Gaussiano' o 'Laplaciano'
%   lambda -> amplitud de los símbolos
%   sigma  -> desviación estándar del ruido
%
% Salida:
%   fY -> vector con el valor de la fdp de Y en cada punto de y

switch tipo

    case 'Uniforme'
        % a sale de sigma^2 = a^2/3
        a = sqrt(3) * sigma;
        % f(y|s0) vale 1/(2a), es decir en [-lambda-a, -lambda+a],
        % y vale 0 por fuera. (abs(y + lambda) <= a) es un vector
        % que hace el papel de la función rect.
        fs0 = (1/(2*a)) * (abs(y + lambda) <= a);
        % f(y|s1) es lo mismo pero centrada en +lambda: intervalo [lambda-a, lambda+a].
        fs1 = (1/(2*a)) * (abs(y - lambda) <= a);

    case 'Gaussiano'
        % f(y|s0): gaussiana de media -lambda y varianza sigma^2
        fs0 = (1/sqrt(2*pi*sigma^2)) * exp(-(y + lambda).^2 / (2*sigma^2));
        % f(y|s1): gaussiana de media +lambda y varianza sigma^2
        fs1 = (1/sqrt(2*pi*sigma^2)) * exp(-(y - lambda).^2 / (2*sigma^2));

    case 'Laplaciano'
        % b sale de sigma^2 = 2*b^2
        b = sigma / sqrt(2);
        % f(y|s0): laplaciana centrada en -lambda
        fs0 = (1/(2*b)) * exp(-abs(y + lambda) / b);
        % f(y|s1): laplaciana centrada en +lambda
        fs1 = (1/(2*b)) * exp(-abs(y - lambda) / b);

    otherwise
        error('Canal no reconocido. Use Uniforme, Gaussiano o Laplaciano.');
end

%% Promedio de las dos fdp condicionadas (símbolos equiprobables)
fY = 0.5*fs0 + 0.5*fs1;

end