% ----------------------------------------------------------
% rules.pl  - Motor experto de selección de rutinas
% ----------------------------------------------------------

:- discontiguous exercise/6.

% ===========================
% NIVELES
% ===========================

nivel_orden(principiante, 1).
nivel_orden(intermedio,  2).
nivel_orden(avanzado,    3).

nivel_suficiente(NivelUsuario, NivelMin) :-
    nivel_orden(NivelUsuario, NU),
    nivel_orden(NivelMin, NM),
    NU >= NM.

% ===========================
% EQUIPAMIENTO
% ===========================

% gym_completo sirve para todo
equip_compatible(gym_completo, _).
equip_compatible(E, E).

% ===========================
% LESIONES
% ===========================

compatible_lesion(LesionUsuario, LesionContra) :-
    LesionContra == ninguna ;
    LesionUsuario \= LesionContra.

% ===========================
% SELECCIÓN DE EJERCICIOS
% ===========================
% exercise(Nombre, Grupo, Objetivo, NivelMin, Equipamiento, LesionContra)

ejercicio_apto(Objetivo, Nivel, Equip, Lesion, Grupo, Nombre) :-
    exercise(Nombre, Grupo, Objetivo, NivelMin, EquipReq, LesionContra),
    nivel_suficiente(Nivel, NivelMin),
    equip_compatible(Equip, EquipReq),
    compatible_lesion(Lesion, LesionContra).

elige_ejercicio(Objetivo, Nivel, Equip, Lesion, Grupo, Nombre) :-
    ejercicio_apto(Objetivo, Nivel, Equip, Lesion, Grupo, Nombre),
    !.

% ===========================
% PLANTILLAS DE RUTINA
% Todas usan sólo grupos que existen en exercises.pl:
%   pecho, espalda, piernas, hombros, core
% ===========================

% ----- Fullbody -----
rutina_fullbody(O,N,E,L, [
    [pecho,   E1],
    [espalda, E2],
    [piernas, E3],
    [hombros, E4],
    [core,    E5]
]) :-
    elige_ejercicio(O,N,E,L, pecho,   E1),
    elige_ejercicio(O,N,E,L, espalda, E2),
    elige_ejercicio(O,N,E,L, piernas, E3),
    elige_ejercicio(O,N,E,L, hombros, E4),
    elige_ejercicio(O,N,E,L, core,    E5).

% ----- Push (empuje: pecho + hombros + core) -----
rutina_push(O,N,E,L, [
    [pecho,   E1],
    [hombros, E2],
    [core,    E3]
]) :-
    elige_ejercicio(O,N,E,L, pecho,   E1),
    elige_ejercicio(O,N,E,L, hombros, E2),
    elige_ejercicio(O,N,E,L, core,    E3).

% ----- Pull (tirón: espalda + core) -----
rutina_pull(O,N,E,L, [
    [espalda, E1],
    [core,    E2]
]) :-
    elige_ejercicio(O,N,E,L, espalda, E1),
    elige_ejercicio(O,N,E,L, core,    E2).

% ----- Legs (piernas + core) -----
rutina_legs(O,N,E,L, [
    [piernas, E1],
    [core,    E2]
]) :-
    elige_ejercicio(O,N,E,L, piernas, E1),
    elige_ejercicio(O,N,E,L, core,    E2).

% ----- Upper (tren superior) -----
rutina_upper(O,N,E,L, [
    [pecho,   E1],
    [espalda, E2],
    [hombros, E3]
]) :-
    elige_ejercicio(O,N,E,L, pecho,   E1),
    elige_ejercicio(O,N,E,L, espalda, E2),
    elige_ejercicio(O,N,E,L, hombros, E3).

% ----- Lower (tren inferior) -----
rutina_lower(O,N,E,L, [
    [piernas, E1],
    [core,    E2]
]) :-
    elige_ejercicio(O,N,E,L, piernas, E1),
    elige_ejercicio(O,N,E,L, core,    E2).

% ===========================
% PLANIFICACIÓN SEGÚN DÍAS
% ===========================
% Definimos qué tipo de día corresponde según
% la cantidad total de días (Dias) y el número de día (DiaNum).

rutina_para_dia(O,N,1,L,E, 1, R) :-
    rutina_fullbody(O,N,E,L,R).

rutina_para_dia(O,N,2,L,E, 1, R) :-
    rutina_fullbody(O,N,E,L,R).
rutina_para_dia(O,N,2,L,E, 2, R) :-
    rutina_fullbody(O,N,E,L,R).

rutina_para_dia(O,N,3,L,E, 1, R) :-
    rutina_push(O,N,E,L,R).
rutina_para_dia(O,N,3,L,E, 2, R) :-
    rutina_pull(O,N,E,L,R).
rutina_para_dia(O,N,3,L,E, 3, R) :-
    rutina_legs(O,N,E,L,R).

rutina_para_dia(O,N,4,L,E, 1, R) :-
    rutina_upper(O,N,E,L,R).
rutina_para_dia(O,N,4,L,E, 2, R) :-
    rutina_lower(O,N,E,L,R).
rutina_para_dia(O,N,4,L,E, 3, R) :-
    rutina_upper(O,N,E,L,R).
rutina_para_dia(O,N,4,L,E, 4, R) :-
    rutina_lower(O,N,E,L,R).

rutina_para_dia(O,N,5,L,E, 1, R) :-
    rutina_push(O,N,E,L,R).
rutina_para_dia(O,N,5,L,E, 2, R) :-
    rutina_pull(O,N,E,L,R).
rutina_para_dia(O,N,5,L,E, 3, R) :-
    rutina_legs(O,N,E,L,R).
rutina_para_dia(O,N,5,L,E, 4, R) :-
    rutina_upper(O,N,E,L,R).
rutina_para_dia(O,N,5,L,E, 5, R) :-
    rutina_fullbody(O,N,E,L,R).

rutina_para_dia(O,N,6,L,E, 1, R) :-
    rutina_push(O,N,E,L,R).
rutina_para_dia(O,N,6,L,E, 2, R) :-
    rutina_pull(O,N,E,L,R).
rutina_para_dia(O,N,6,L,E, 3, R) :-
    rutina_legs(O,N,E,L,R).
rutina_para_dia(O,N,6,L,E, 4, R) :-
    rutina_push(O,N,E,L,R).
rutina_para_dia(O,N,6,L,E, 5, R) :-
    rutina_pull(O,N,E,L,R).
rutina_para_dia(O,N,6,L,E, 6, R) :-
    rutina_legs(O,N,E,L,R).

% ===========================
% GENERACIÓN FINAL
% ===========================
% generar_rutina(+Obj,+Nivel,+Dias,+Lesion,+Equip,-RutinaSemana)
% RutinaSemana = lista de [DiaNum, RutinaDia]

generar_rutina(O,N,Dias,L,E,RutinaSemana) :-
    integer(Dias),
    Dias >= 1,
    Dias =< 6,
    findall(
        [D, RutinaDia],
        (
            between(1, Dias, D),
            rutina_para_dia(O,N,Dias,L,E,D,RutinaDia)
        ),
        RutinaSemana
    ).
