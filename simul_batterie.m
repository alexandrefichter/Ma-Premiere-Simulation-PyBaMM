% 1. On charge la bibliothèque PyBaMM
pybamm = py.importlib.import_module('pybamm');

% 2. On choisit un modèle mathématique de batterie (SPM)
model = pybamm.lithium_ion.SPM();

% 3. On crée la simulation à partir de ce modèle
sim = pybamm.Simulation(model);

% 4. CORRECTION : On définit la durée (de 0 à 3600 secondes)
% On utilise py.list() pour s'assurer que Python comprenne bien le format
t_eval = py.list({int32(0), int32(3600)});
sol = sim.solve(t_eval);
disp('Calcul terminé ! Extraction des données en cours...');

% 5. EXTRACTION : On récupère les résultats de Python
% On extrait les tableaux de nombres (entries) et on les force
% en format MATLAB avec la commande double()
% On charge un outil Python (operator) capable de lire dans l'objet 'sol'
op = py.importlib.import_module('operator');

% On utilise op.getitem pour extraire les variables (équivalent de sol["..."])
time_var = op.getitem(sol, 'Time [s]');
voltage_var = op.getitem(sol, 'Terminal voltage [V]');

% On récupère les valeurs (.entries) et on force en tableau MATLAB (double)
% Astuce : on ajoute .tolist() pour s'assurer que MATLAB lise bien les données NumPy
t = double(time_var.entries.tolist());
v = double(voltage_var.entries.tolist());

% 6. TRACÉ DU GRAPHIQUE
figure;
plot(t, v, 'b', 'LineWidth', 2);
xlabel('Temps (secondes)');
ylabel('Tension (Volts)');
title('Courbe de décharge d''une batterie (Modèle SPM)');
grid on;