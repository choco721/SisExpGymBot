% ----------------------------------------------------------
% exercises.pl  - Catálogo de ejercicios
% exercise(Nombre, Grupo, Objetivo, Munecain, Equipamiento, LesionContra)
% ----------------------------------------------------------

% =========================
% PECHO
% =========================

% Ganar masa
exercise(Press_banca_plano, Pecho, Ganar_masa, Principiante, Gym_completo, Ninguna).
exercise(Press_banca_inclinado, Pecho, Ganar_masa, Intermedio, Gym_completo, Ninguna).
exercise(Aperturas_mancuernas_plano, Pecho, Ganar_masa, Principiante, Mancuernas, Ninguna).
exercise(Flexiones_lastradas, Pecho, Ganar_masa, Principiante, Peso_corporal, Ninguna).
exercise(Flexiones_diamante, Pecho, Ganar_masa, Principiante, Peso_corporal, Muneca).


% Bajar grasa
exercise(Flexiones_suelo, Pecho, Bajar_grasa, Principiante, Peso_corporal, Ninguna).
exercise(Flexiones_inclinadas, Pecho, Bajar_grasa, Principiante, Peso_corporal, Muneca).

% Fuerza
exercise(Press_banca_pesado, Pecho, Fuerza, Intermedio, Gym_completo, Hombro).


% =========================
% ESPALDA
% =========================

% Ganar masa
exercise(Remo_barra, Espalda, Ganar_masa, Intermedio, Gym_completo, Espalda).
exercise(Remo_mancuerna, Espalda, Ganar_masa, Principiante, Mancuernas, Ninguna).
exercise(Jalon_pecho, Espalda, Ganar_masa, Principiante, Gym_completo, Ninguna).
exercise(Remador_peso_corporal, Espalda, Ganar_masa, Principiante, Peso_corporal, Espalda).


% Bajar grasa
exercise(Remador_en_maquina, Espalda, Bajar_grasa, Principiante, Gym_completo, Espalda).
exercise(Superman_suelo, Espalda, Bajar_grasa, Principiante, Peso_corporal, Espalda).

% Fuerza
exercise(Peso_muerto_convencional, Espalda, Fuerza, Intermedio, Gym_completo, Espalda).


% =========================
% PIERNAS
% =========================

% Ganar masa
exercise(Sentadilla_libre, Piernas, Ganar_masa, Intermedio, Gym_completo, Rodilla).
exercise(Prensa_45, Piernas, Ganar_masa, Principiante, Gym_completo, Rodilla).
exercise(Zancadas_mancuernas, Piernas, Ganar_masa, Intermedio, Mancuernas, Rodilla).
exercise(Sentadilla_peso_corporal, Piernas, Ganar_masa, Principiante, Peso_corporal, Rodilla).
exercise(Sentadilla_balgariana_peso_corporal, Piernas, Ganar_masa, Principiante, Peso_corporal, Rodilla).


% Bajar grasa
exercise(Sentadilla_sin_peso, Piernas, Bajar_grasa, Principiante, Peso_corporal, Rodilla).
exercise(Step_up_banco, Piernas, Bajar_grasa, Principiante, Peso_corporal, Rodilla).

% Fuerza
exercise(Sentadilla_frontal_pesada, Piernas, Fuerza, Avanzado, Gym_completo, Rodilla).


% =========================
% HOMBROS
% =========================

% Ganar masa
exercise(Press_militar_mancuernas, Hombros, Ganar_masa, Principiante, Mancuernas, Ninguna).
exercise(Press_militar_barra, Hombros, Ganar_masa, Intermedio, Gym_completo, Hombro).
exercise(Elevaciones_laterales, Hombros, Ganar_masa, Principiante, Mancuernas, Hombro).
exercise(Pike_push_up, Hombros, Ganar_masa, Intermedio, Peso_corporal, Hombro).


% Bajar grasa
exercise(Circulos_brazos, Hombros, Bajar_grasa, Principiante, Peso_corporal, Hombro).

% Fuerza
exercise(Press_militar_de_pie, Hombros, Fuerza, Intermedio, Gym_completo, Hombro).


% =========================
% CORE
% =========================

% Ganar masa
exercise(Crunch_abdominal, Core, Ganar_masa, Principiante, Peso_corporal, Espalda).
exercise(Elevaciones_piernas_colgado, Core, Ganar_masa, Intermedio, Gym_completo, Espalda).

% Bajar grasa
exercise(Plancha_abdominal, Core, Bajar_grasa, Principiante, Peso_corporal, Ninguna).
exercise(Mountain_climbers, Core, Bajar_grasa, Principiante, Peso_corporal, Muneca).

% Fuerza
exercise(Rollout_rueda, Core, Fuerza, Intermedio, Gym_completo, Espalda).