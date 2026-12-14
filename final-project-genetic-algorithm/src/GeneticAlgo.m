function [best_chromosome_global, best_error_gen] = GeneticAlgo (U1, U2, Y, max_generations)

population_size = 100; % αριθμος των χρωμοσωματων 
gaussians = 9;
genes = 5 * gaussians; % = 75 γονιδια, 5 (w, c1, c2, s1, s2) για καθε μια απο τις 15 gaussians = 1χρ
c1_limits = [-1, 2];
c2_limits = [-2, 1];
population = zeros(population_size, genes);
error = zeros(1, population_size);
fitness = zeros(1, population_size);
p = zeros(1, population_size);

% Κάθε γραμμή του πίνακα 'population' αποτελεί ένα χρωμόσωμα (100 γραμμές)
% Κάθε στοιχείο της γραμμής είναι ένα γονίδιο (75 στήλες)


%-----1H ΓΕΝΙΑ - ΤΥΧΑΙΕΣ ΤΙΜΕΣ ΓΙΑ ΑΡΧΙΚΟΠΟΙΗΣΗ------
for i=1:population_size
    for j=1:5:genes
        population(i, j) = -1+2*rand; %απο διαγραμμα fmin=-1, fmax=1 , A
        population(i, j+1) = c1_limits(1) + (c1_limits(2)-c1_limits(1))*rand; %c1
        population(i, j+2) = c2_limits(1) + (c2_limits(2)-c2_limits(1))*rand; %c2
        population(i, j+3) = 0.1 + 1.4*rand; %min=0.1, max=1.5 s1
        population(i, j+4) = 0.1 + 1.4*rand; %s2
    end
end



%----ΕΔΩ ΞΕΚΙΝΑΕΙ ΤΟ LOOP ΤΩΝ ΓΕΝΕΩΝ-----
for gen=1:max_generations
    for i=1:population_size
        f_hat = f_pred(population(i,:), U1, U2);
        squared_diff = (Y - f_hat).^2;
        error(i) = mean(squared_diff(:)); %mse
        fitness(i) = 1./(error(i));
    end

    %αθροισμα συναρτησεων ικανοτητας ολων των χρωμοσωματων
    fitness_sum = sum(fitness(:));

    %υπολογισμός Πιθανοτήτων 
    p = fitness / fitness_sum; %πινακας 100 πιθ. - μια για καθε χρωμ

    %ελιτισμος: θα βρουμε το καλυτερο χρωμοσωμα και θα το περασουμε
    %κατευθειαν στην επομενη γενια. Ετσι εξασφαλιζουμε μονο φθινουσα πορεια
    %στο κλαυτερο σφαλμα
    [min_err, best_idx] = min(error); % Βρες το μικρότερο σφάλμα
    best_chromosome = population(best_idx, :); % Αποθήκευσε τη "χρυσή" λύση

    %διασταυρωση με βάση τον τροχο της τυχης
    new_population = crossover(population_size, genes, p, population); 
    
    %μεταλλάξεις 
    population = mutation(population_size, genes, new_population);
    population(1, :) = best_chromosome;

    best_error_gen(gen) = min(error);

end

[min_err, best_idx] = min(error); 
best_chromosome_global = population(best_idx, :);

end