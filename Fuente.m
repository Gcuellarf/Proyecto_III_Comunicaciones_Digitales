function [bits, X] = Fuente(N, lambda)
%% FUENTE BINARIA Y MAPEO A SÍMBOLOS REALES
% Esta función genera los bits de información y los convierte en los
% símbolos reales que se transmiten por el canal.
%
% Entradas:
%   N      -> número de bits que se van a transmitir
%   lambda -> amplitud de los símbolos (s0 = -lambda, s1 = +lambda)
%
% Salidas:
%   bits -> vector con los bits transmitidos (0 o 1)
%   X    -> vector con los símbolos transmitidos (-lambda o +lambda)

%% Generación de los bits equiprobables
% rand(1, N) entrega un vector de N números aleatorios uniformes entre 0 y 1.
% Con probabilidad 1/2 en 0 y en 1 con probabilidad 1/2.
% Así se cumple la condición de símbolos equiprobables: P(s0) = P(s1) = 1/2.
bits = randi([0 1], 1, N);

%% Mapeo de bits a símbolos
% Se usa X = lambda*(2*bit - 1), que asigna:
%   bit 0 -> 2*0 - 1 = -1 -> X = -lambda que es s0 
%   bit 1 -> 2*1 - 1 = +1 -> X = +lambda  que es s1

X = lambda * (2*bits - 1);

end