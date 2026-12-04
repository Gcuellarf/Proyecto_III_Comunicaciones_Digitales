function BER = BERteorica(tipo, SNR)
%% PROBABILIDAD DE ERROR DE BIT TEÓRICA
% Esta función evalúa las expresiones obtenidas en los cálculos para
% cada canal, en función de la SNR.
%
% Entradas:
%   tipo -> texto con el canal: 'Uniforme', 'Gaussiano' o 'Laplaciano'
%   SNR  -> vector con la SNR en escala LINEAL (SNR = Eb/sigma^2), no en dB
%
% Salida:
%   BER -> vector con la probabilidad de error teórica para cada SNR

switch tipo

    case 'Uniforme'
        % Resultado en los cálculos:
        %   Pe = (1/2)*(1 - sqrt(SNR/3))   si SNR < 3  (los rectángulos se traslapan)
        %   Pe = 0                         si SNR >= 3 (no hay traslape)
        % Primero se calcula la expresión para todas las SNR.
        BER = 0.5 * (1 - sqrt(SNR/3));
        % Luego, en las posiciones donde SNR >= 3, se reemplaza el valor por 0.
        % (SNR >= 3) es un vector lógico que marca esas posiciones.
        BER(SNR >= 3) = 0;

    case 'Gaussiano'
        % Resultado en los cálculos:  Pe = Q(sqrt(SNR))
        % La función Q no está en MATLAB básico, pero se relaciona con la
        % función de error complementaria erfc, que sí lo está:
        %   Q(x) = (1/2)*erfc(x/sqrt(2))
        BER = 0.5 * erfc(sqrt(SNR) / sqrt(2));

    case 'Laplaciano'
        % Resultado en los cálculos:  Pe = (1/2)*exp(-sqrt(2*SNR))
        BER = 0.5 * exp(-sqrt(2*SNR));

    otherwise
        error('Canal no reconocido. Use Uniforme, Gaussiano o Laplaciano.');
end

end