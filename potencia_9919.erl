-module(potencia_9919).
-export([potencia/2]).

%% Función recursiva para calcular la potencia
%% potencia(Base, Exponente)
potencia(_Base, 0) ->
    1;
potencia(Base, Exponente) when Exponente > 0 ->
    Base * potencia(Base, Exponente - 1).
