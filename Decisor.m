function bitsRx = Decisor(Y)
%% DECISOR DE DISTANCIA MÍNIMA
% Esta función decide qué símbolo se transmitió a partir de cada muestra
% recibida Y, usando el criterio de distancia mínima.
%
% Entrada:
%   Y -> vector fila con las muestras recibidas (Y = X + Z)
%
% Salida:
%   bitsRx -> vector fila con los bits estimados (0 o 1)

%% Umbral de decisión
% Con símbolos equiprobables s0 = -lambda y s1 = +lambda, el criterio de
% distancia mínima pone el umbral en el punto medio entre los dos símbolos
%   umbral = (-lambda + lambda)/2 = 0
umbral = 0;

%% Decisión
% Si la muestra cae a la derecha del umbral (Y > 0), está más cerca de +lambda
% y se decide s1 (bit 1).
% Si cae a la izquierda o justo en el umbral, se decide s0 (bit 0).
% El caso Y = 0 exacto tiene probabilidad cero con ruido continuo, así que
% no afecta la BER.
% double() pasa el resultado lógico (true/false) a números (1/0).
bitsRx = double(Y > umbral);

end