%συναρτηση που θα πραγματοποιει την διασταυρωση μεταξυ δυο χρωμοσωματων 

function [new_population] = crossover (population_size, genes, p, population)

Pc = 0.7; %πιθανοτητα τελεσης διασταύρωσης ειναι 0.6-0.8
new_population = zeros(population_size, genes);

for i = 1:2:population_size % Πάμε ανά δύο για να γεμίσουμε 100 θέσεις
    
    % --- ΕΥΡΕΣΗ ΓΟΝΕΑ 1 ---
    r1 = rand; acc1 = 0; idx1=1;
    for j = 1:population_size
        acc1 = acc1 + p(j);
        if r1 <= acc1, idx1 = j; break; end
    end
    parent1 = population(idx1, :);

    % --- ΕΥΡΕΣΗ ΓΟΝΕΑ 2 ---
    r2 = rand; acc2 = 0; idx2=2;
    for j = 1:population_size
        acc2 = acc2 + p(j);
        if r2 <= acc2, idx2 = j; break; end
    end
    parent2 = population(idx2, :);


if (rand<Pc)
    % τυχαίο σημείο διασταύρωσης (π.χ. το 40ό γονίδιο)
    cut_point = randi([1, genes-1]); %διάλεξε τυχαίο αριθμό από το 1 έως το 74
        
    % Το παιδί 1 παίρνει το πρωτο μερος του γονέα 1 και το δευτερο του γονέα 2
    child1 = [parent1(1:cut_point), parent2(cut_point+1:end)];
        
    % Το παιδί 2 παίρνει το πρωτο μερος του γονέα 2 και το δευτερο του γονέα 1
    child2 = [parent2(1:cut_point), parent1(cut_point+1:end)];
else
    child1 = parent1;
    child2 = parent2;
end

new_population(i, :) = child1;
new_population(i+1, :) = child2;
end

end