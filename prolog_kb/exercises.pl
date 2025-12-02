% ----------------------------------------------------------
% exercises.pl  - Base de conocimiento de ejercicios
% ----------------------------------------------------------
% exercise(Nombre, Grupo, Objetivo, NivelMin, Equipamiento, LesionContra).
%
% Grupos:      pecho, espalda, piernas, hombros, core
% Objetivos:   ganar_masa, bajar_grasa, fuerza
% Niveles:     principiante, intermedio, avanzado
% Equipamiento: peso_corporal, mancuernas, gym_completo
% LesionContra: ninguna, rodilla, espalda, hombro, muneca
% ----------------------------------------------------------


% ==========================================================
% OBJETIVO: GANAR MASA
% ==========================================================

% -------- PECHO --------

% Peso corporal
exercise(flexiones_normales, pecho, ganar_masa, principiante, peso_corporal, ninguna).
exercise(flexiones_abiertas, pecho, ganar_masa, principiante, peso_corporal, muneca).
exercise(flexiones_diamante, pecho, ganar_masa, intermedio, peso_corporal, muneca).

% Mancuernas
exercise(press_mancuernas_plano, pecho, ganar_masa, principiante, mancuernas, ninguna).
exercise(press_mancuernas_inclinado, pecho, ganar_masa, intermedio, mancuernas, hombro).
exercise(aperturas_mancuernas_banco, pecho, ganar_masa, intermedio, mancuernas, hombro).

% Gym completo
exercise(press_banca_plano_barra, pecho, ganar_masa, principiante, gym_completo, hombro).
exercise(press_banca_inclinado_barra, pecho, ganar_masa, intermedio, gym_completo, hombro).
exercise(contractora_pecho, pecho, ganar_masa, principiante, gym_completo, ninguna).

% -------- ESPALDA --------

% Peso corporal
exercise(remo_invertido, espalda, ganar_masa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(remo_mancuernas, espalda, ganar_masa, principiante, mancuernas, espalda).
exercise(pullover_mancuernas, espalda, ganar_masa, intermedio, mancuernas, hombro).

% Gym completo
exercise(jalon_pecho_polea, espalda, ganar_masa, principiante, gym_completo, hombro).
exercise(remo_barra, espalda, ganar_masa, intermedio, gym_completo, espalda).
exercise(dominadas_asistidas, espalda, ganar_masa, principiante, gym_completo, ninguna).

% -------- PIERNAS --------

% Peso corporal
exercise(sentadilla_peso_corporal, piernas, ganar_masa, principiante, peso_corporal, rodilla).
exercise(puente_gluteos, piernas, ganar_masa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(zancadas_mancuernas, piernas, ganar_masa, principiante, mancuernas, rodilla).
exercise(peso_muerto_rumano_mancuernas, piernas, ganar_masa, intermedio, mancuernas, espalda).

% Gym completo
exercise(sentadilla_barra, piernas, ganar_masa, intermedio, gym_completo, rodilla).
exercise(prensa_45, piernas, ganar_masa, principiante, gym_completo, rodilla).
exercise(curl_femoral_maquina, piernas, ganar_masa, principiante, gym_completo, ninguna).

% -------- HOMBROS --------

% Peso corporal
exercise(pike_push_up_principiante, hombros, ganar_masa, principiante, peso_corporal, hombro).
exercise(elevaciones_frontales_suelo, hombros, ganar_masa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(press_militar_mancuernas, hombros, ganar_masa, principiante, mancuernas, hombro).
exercise(elevaciones_laterales_mancuernas, hombros, ganar_masa, intermedio, mancuernas, hombro).

% Gym completo
exercise(press_militar_barra, hombros, ganar_masa, intermedio, gym_completo, hombro).
exercise(elevaciones_laterales_maquina, hombros, ganar_masa, principiante, gym_completo, hombro).
exercise(face_pull_polea, hombros, ganar_masa, principiante, gym_completo, ninguna).

% -------- CORE --------

% Peso corporal
exercise(crunch_abdominal, core, ganar_masa, principiante, peso_corporal, ninguna).
exercise(plancha_isometrica, core, ganar_masa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(russian_twist_mancuernas, core, ganar_masa, intermedio, mancuernas, espalda).

% Gym completo
exercise(crunch_maquina, core, ganar_masa, principiante, gym_completo, ninguna).
exercise(rueda_abdominal, core, ganar_masa, intermedio, gym_completo, espalda).


% ==========================================================
% OBJETIVO: BAJAR GRASA
% ==========================================================

% -------- PECHO --------

% Peso corporal
exercise(flexiones_inclinadas, pecho, bajar_grasa, principiante, peso_corporal, muneca).
exercise(flexiones_ritmo, pecho, bajar_grasa, intermedio, peso_corporal, muneca).

% Mancuernas
exercise(press_mancuernas_plano_liviano, pecho, bajar_grasa, principiante, mancuernas, ninguna).

% Gym completo
exercise(press_maquina_pecho, pecho, bajar_grasa, principiante, gym_completo, ninguna).

% -------- ESPALDA --------

% Peso corporal
exercise(remo_invertido_pies_atras, espalda, bajar_grasa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(remo_mancuernas_alternado, espalda, bajar_grasa, principiante, mancuernas, espalda).

% Gym completo
exercise(jalon_pecho_agarre_abierto, espalda, bajar_grasa, principiante, gym_completo, hombro).

% -------- PIERNAS --------

% Peso corporal
exercise(sentadilla_a_aire, piernas, bajar_grasa, principiante, peso_corporal, rodilla).
exercise(stepup_banco, piernas, bajar_grasa, principiante, peso_corporal, rodilla).

% Mancuernas
exercise(sentadilla_copa_mancuerna, piernas, bajar_grasa, principiante, mancuernas, rodilla).

% Gym completo
exercise(prensa_45_liviana, piernas, bajar_grasa, principiante, gym_completo, rodilla).

% -------- HOMBROS --------

% Peso corporal
exercise(elevaciones_frontales_sin_peso, hombros, bajar_grasa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(elevaciones_laterales_livianas, hombros, bajar_grasa, principiante, mancuernas, hombro).

% Gym completo
exercise(press_hombro_maquina, hombros, bajar_grasa, principiante, gym_completo, hombro).

% -------- CORE --------

% Peso corporal
exercise(mountain_climbers, core, bajar_grasa, intermedio, peso_corporal, rodilla).
exercise(plancha_isometrica_larga, core, bajar_grasa, principiante, peso_corporal, ninguna).

% Mancuernas
exercise(russian_twist_liviano, core, bajar_grasa, principiante, mancuernas, espalda).

% Gym completo
exercise(crunch_en_polea, core, bajar_grasa, intermedio, gym_completo, espalda).


% ==========================================================
% OBJETIVO: FUERZA
% ==========================================================

% -------- PECHO --------

% Peso corporal
exercise(flexiones_lastradas, pecho, fuerza, intermedio, peso_corporal, muneca).

% Mancuernas
exercise(press_mancuernas_pesado, pecho, fuerza, intermedio, mancuernas, hombro).

% Gym completo
exercise(press_banca_plano_pesado, pecho, fuerza, intermedio, gym_completo, hombro).

% -------- ESPALDA --------

% Peso corporal
exercise(dominadas_pronacion, espalda, fuerza, intermedio, peso_corporal, hombro).

% Mancuernas
exercise(remo_mancuernas_pesado, espalda, fuerza, intermedio, mancuernas, espalda).

% Gym completo
exercise(peso_muerto_convencional, espalda, fuerza, avanzado, gym_completo, espalda).

% -------- PIERNAS --------

% Peso corporal
exercise(sentadilla_pistol_asistida, piernas, fuerza, avanzado, peso_corporal, rodilla).

% Mancuernas
exercise(peso_muerto_rumano_pesado, piernas, fuerza, intermedio, mancuernas, espalda).

% Gym completo
exercise(sentadilla_barra_profunda, piernas, fuerza, avanzado, gym_completo, rodilla).

% -------- HOMBROS --------

% Peso corporal
exercise(pike_push_up, hombros, fuerza, intermedio, peso_corporal, hombro).

% Mancuernas
exercise(press_militar_mancuernas_pesado, hombros, fuerza, intermedio, mancuernas, hombro).

% Gym completo
exercise(press_militar_barra_pesado, hombros, fuerza, intermedio, gym_completo, hombro).

% -------- CORE --------

% Peso corporal
exercise(plancha_lastrada, core, fuerza, intermedio, peso_corporal, espalda).

% Mancuernas
exercise(farmers_walk_mancuernas, core, fuerza, intermedio, mancuernas, ninguna).

% Gym completo
exercise(good_mornings_barra, core, fuerza, avanzado, gym_completo, espalda).
