function [centros, fdp] = FdpSimulada(Y, ymin, ymax, Nbarras)
%% FDP ESTIMADA A PARTIR DE LAS MUESTRAS SIMULADAS
% Esta función estima la fdp de Y contando cuántas muestras caen en cada
% intervalo del eje y dividiendo entre (número total de muestras por el ancho).
% Esa división hace que el área total sea 1.

% Entradas:
%   Y       -> vector con las muestras recibidas (Y = X + Z)
%   ymin    -> límite izquierdo del eje donde se estima la fdp
%   ymax    -> límite derecho del eje donde se estima la fdp
%   Nbarras -> número de intervalos que son las barras del histograma



%% Ancho de cada intervalo
% Se divide el rango (ymin, ymax) en Nbarras.
ancho = (ymax - ymin) / Nbarras;

%% Bordes de los intervalos
% Hay Nbarras + 1 bordes: ymin, ymin + ancho, ymin + 2*ancho, ..., ymax.
% (0:Nbarras) es el vector 0, 1, 2, ..., Nbarras.
bordes = ymin + (0:Nbarras) * ancho;

%% Centro de cada intervalo
% El centro está medio ancho a la derecha del borde izquierdo.
% bordes(1:Nbarras) toma solo los bordes izquierdos (sin el último).
centros = bordes(1:Nbarras) + ancho/2;

%% Conteo de muestras en cada intervalo
% Se reserva el vector de conteos lleno de ceros.
conteo = zeros(1, Nbarras);

% Se recorre cada intervalo con un ciclo for.
for k = 1:Nbarras
    if k < Nbarras
        % Intervalo [borde izquierdo, borde derecho): se incluye el izquierdo
        % y se excluye el derecho para que ninguna muestra se cuente dos veces.
        conteo(k) = sum(Y >= bordes(k) & Y < bordes(k+1));
    else
        % En el último intervalo también se incluye el borde derecho (ymax),
        % para no perder las muestras que caen exactamente ahí.
        conteo(k) = sum(Y >= bordes(k) & Y <= bordes(k+1));
    end
end

%% Normalización
% Se divide entre el número TOTAL de muestras (no solo las que cayeron en el
% rango) y entre el ancho. Así cada barra aproxima el valor de la fdp:
%   fdp ~ P(muestra en el intervalo) / ancho
fdp = conteo / (length(Y) * ancho);

end