function [BERsim, BERteo] = Simulacion(tipo, N, SNRdB, lambda)
%% SIMULACIÓN DEL SISTEMA BINARIO PARA UN VECTOR DE SNR
% Esta función recorre cada valor de SNR, transmite N bits por el canal
% escogido y cuenta los errores. También calcula la BER teórica para
% poder comparar las dos curvas.
%
% Entradas:
%   tipo   -> texto con el canal: 'Uniforme', 'Gaussiano' o 'Laplaciano'
%   N      -> número de bits transmitidos en cada punto de SNR
%   SNRdB  -> vector con los valores de SNR en dB
%   lambda -> amplitud de los símbolos (s0 = -lambda, s1 = +lambda)
%


%% Paso 1: Conversión de la SNR de dB a escala lineal
% SNRdB = 10*log10(SNR)  ->  SNR = 10^(SNRdB/10)

SNR = 10.^(SNRdB/10);

%% Paso 2: Energía por bit
% Eb = (1/log2(M)) * (1/2)*((-lambda)^2 + lambda^2) = lambda^2, con M = 2
Eb = lambda^2;

%% Paso 3: Desviación estándar del ruido para cada SNR
% Como SNR = Eb/sigma^2, se despeja sigma = sqrt(Eb/SNR).
% Este mismo sigma se usa para cualquiera de los tres canales.
sigma = sqrt(Eb ./ SNR);

%% Paso 4: Reserva de memoria para la BER simulada
% Se crea el vector lleno de ceros con la misma longitud que SNRdB.
% Así MATLAB no tiene que agrandar el vector en cada vuelta del ciclo.
BERsim = zeros(1, length(SNRdB));

%% Paso 5: Ciclo sobre cada valor de SNR
% En cada vuelta se simula el sistema completo para una sola SNR:
% fuente -> canal -> decisor -> conteo de errores.
for k = 1:length(SNRdB)

    % Fuente: se generan N bits nuevos y sus símbolos.
    [bits, X] = Fuente(N, lambda);

    % Canal: se suma el ruido con la sigma correspondiente a esta SNR.
    Y = Canal(X, tipo, sigma(k));

    % Decisor: se estiman los bits a partir de las muestras recibidas.
    bitsRx = Decisor(Y);

    % Conteo de errores: (bits ~= bitsRx) marca con 1 las posiciones donde
    % el bit estimado es distinto al transmitido, y sum() las cuenta.
    errores = sum(bits ~= bitsRx);

    % BER simulada: número de errores dividido entre el número de bits.
    BERsim(k) = errores / N;
end

%% Paso 6: BER teórica
% Se evalúan las expresiones de los cálculos de Pe con la SNR en escala lineal.
BERteo = BERteorica(tipo, SNR);

end