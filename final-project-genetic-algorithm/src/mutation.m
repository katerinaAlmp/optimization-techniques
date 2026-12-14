function [new_population] = mutation (population_size, genes, population)

%η πιθανοτητα να πραγματοποιηθει μεταλλαξη ειναι 0.001-0.01
Pm = 0.01;
new_population = population;

for i = 1:population_size
    for j = 1:5:genes
        % Μετάλλαξη A
        if rand < Pm
            change = 0.1 * randn();  % Μικρότερη διακύμανση
            new_population(i, j) = population(i, j) + change;
        end
        
        % Μετάλλαξη c1
        if rand < Pm
            change = 0.2 * randn();
            new_population(i, j+1) = population(i, j+1) + change;
        end

        % Μετάλλαξη c2      
        if rand < Pm
            change = 0.2 * randn();
            new_population(i, j+2) = population(i, j+2) + change;
        end
        
        
        % Μετάλλαξη s1
        if rand < Pm
            change = 0.1 * randn();
            new_population(i, j+3) = population(i, j+3) + change;
        end


        % Μετάλλαξη s2
        if rand < Pm
            change = 0.1 * randn();
            new_population(i, j+4) = population(i, j+4) + change;
        end
    end
end
end