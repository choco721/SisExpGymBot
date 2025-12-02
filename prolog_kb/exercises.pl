% ----------------------------------------------------------
% exercises.pl  - Catálogo de ejercicios
% exercise(Nombre, Grupo, Objetivo, NivelMin, Equipamiento, LesionContra)
% ----------------------------------------------------------

% =========================
% PECHO
% =========================

% Ganar masa
exercise(press_banca_plano, pecho, ganar_masa, principiante, gym_completo, ninguna).
exercise(press_banca_inclinado, pecho, ganar_masa, intermedio, gym_completo, ninguna).
exercise(aperturas_mancuernas_plano, pecho, ganar_masa, principiante, mancuernas, ninguna).
exercise(flexiones_lastradas, pecho, ganar_masa, principiante, peso_corporal, ninguna).
exercise(flexiones_diamante, pecho, ganar_masa, principiante, peso_corporal, muneca).


% Bajar grasa
exercise(flexiones_suelo, pecho, bajar_grasa, principiante, peso_corporal, ninguna).
exercise(flexiones_inclinadas, pecho, bajar_grasa, principiante, peso_corporal, muneca).

% Fuerza
exercise(press_banca_pesado, pecho, fuerza, intermedio, gym_completo, hombro).


% =========================
% ESPALDA
% =========================

% Ganar masa
exercise(remo_barra, espalda, ganar_masa, intermedio, gym_completo, espalda).
exercise(remo_mancuerna, espalda, ganar_masa, principiante, mancuernas, ninguna).
exercise(jalon_pecho, espalda, ganar_masa, principiante, gym_completo, ninguna).
exercise(remador_peso_corporal, espalda, ganar_masa, principiante, peso_corporal, espalda).


% Bajar grasa
exercise(remador_en_maquina, espalda, bajar_grasa, principiante, gym_completo, espalda).
exercise(superman_suelo, espalda, bajar_grasa, principiante, peso_corporal, espalda).

% Fuerza
exercise(peso_muerto_convencional, espalda, fuerza, intermedio, gym_completo, espalda).


% =========================
% PIERNAS
% =========================

% Ganar masa
exercise(sentadilla_libre, piernas, ganar_masa, intermedio, gym_completo, rodilla).
exercise(prensa_45, piernas, ganar_masa, principiante, gym_completo, rodilla).
exercise(zancadas_mancuernas, piernas, ganar_masa, intermedio, mancuernas, rodilla).
exercise(sentadilla_peso_corporal, piernas, ganar_masa, principiante, peso_corporal, rodilla).
exercise(sentadilla_balgariana_peso_corporal, piernas, ganar_masa, principiante, peso_corporal, rodilla).


% Bajar grasa
exercise(sentadilla_sin_peso, piernas, bajar_grasa, principiante, peso_corporal, rodilla).
exercise(step_up_banco, piernas, bajar_grasa, principiante, peso_corporal, rodilla).

% Fuerza
exercise(sentadilla_frontal_pesada, piernas, fuerza, avanzado, gym_completo, rodilla).


% =========================
% HOMBROS
% =========================

% Ganar masa
exercise(press_militar_mancuernas, hombros, ganar_masa, principiante, mancuernas, ninguna).
exercise(press_militar_barra, hombros, ganar_masa, intermedio, gym_completo, hombro).
exercise(elevaciones_laterales, hombros, ganar_masa, principiante, mancuernas, hombro).
exercise(pike_push_up, hombros, ganar_masa, intermedio, peso_corporal, hombro).


% Bajar grasa
exercise(circulos_brazos, hombros, bajar_grasa, principiante, peso_corporal, hombro).

% Fuerza
exercise(press_militar_de_pie, hombros, fuerza, intermedio, gym_completo, hombro).


% =========================
% CORE
% =========================

% Ganar masa
exercise(crunch_abdominal, core, ganar_masa, principiante, peso_corporal, espalda).
exercise(elevaciones_piernas_colgado, core, ganar_masa, intermedio, gym_completo, espalda).

% Bajar grasa
exercise(plancha_abdominal, core, bajar_grasa, principiante, peso_corporal, ninguna).
exercise(mountain_climbers, core, bajar_grasa, principiante, peso_corporal, muneca).

% Fuerza
exercise(rollout_rueda, core, fuerza, intermedio, gym_completo, espalda).
