clearvars; % clear workspace
clc; % clear command window
close all;

rng(42);
max_generations = 400;

%----ΔΕΔΟΜΕΝΑ ΓΙΑ TRAINING----
u1_train = linspace(-1, 2, 100);
u2_train = linspace(-2, 1, 100);
[U1_train, U2_train] = meshgrid(u1_train, u2_train);
Y_train = sin(U1_train + U2_train) .* sin(U2_train.^2);

[best_chromosome, best_error_gen] = GeneticAlgo(U1_train, U2_train, Y_train, max_generations);


%----ΔΕΔΟΜΕΝΑ ΓΙΑ TEST----
u1_test = linspace(-1, 2, 80); 
u2_test = linspace(-2, 1, 80);
[U1_test, U2_test] = meshgrid(u1_test, u2_test);


Y_test = sin(U1_test + U2_test) .* sin(U2_test.^2);
Y_pred = f_pred(best_chromosome, U1_test, U2_test);

final_MSE = mean((Y_test(:) - Y_pred(:)).^2);
fprintf('Τελικό MSE στο Test Set: %f\n', final_MSE);


% Σχεδίαση της πραγματικής συνάρτησης
figure(1);
surf(U1_train, U2_train, Y_train); 
zlim([-1 1]);
title('Πραγματική Συνάρτηση Y');
shading interp; % Για να φαίνεται πιο "λεία"

% Σχεδιαση της προσεγγισης 
figure(2);
surf(U1_test, U2_test, Y_pred);
zlim([-1 1]);
title('Προσέγγιση του Γενετικού Αλγορίθμου'); 
shading interp;

% Σχεδιαση της πορειας του καλυτερου σφάλματος συναρτήσει των γενεών
figure(3);
plot(1:max_generations, best_error_gen, 'LineWidth', 2, 'Color', 'r');
grid on;
xlabel('Γενιά (Generation)');
ylabel('Καλύτερο Σφάλμα (Best MSE)');
title('Πορεία Σύγκλισης Γενετικού Αλγορίθμου');


% Υπολογισμός της απόλυτης διαφοράς
residuals = abs(Y_test - Y_pred);

% Δημιουργία του γραφήματος
figure('Name', 'Residual Analysis');
surf(U1_test, U2_test, residuals);
shading interp; % Για να είναι λείο
colorbar;       % Προσθέτει τη μπάρα χρωμάτων (το κίτρινο είναι το μεγάλο σφάλμα)
grid on;

title('Χάρτης Απόλυτου Σφάλματος στο Test Set');
xlabel('u1');
ylabel('u2');
zlabel('Απόλυτο Σφάλμα |Y_{true} - Y_{pred}|');



%ΙΣΟΒΑΡΗΣ ΚΑΜΠΥΛΗ ΓΙΑ ΤΗΝ ΠΡΑΓΜΑΤΙΚΗ
figure(5);
contour(U1_test, U2_test, Y_pred, 20, 'LineWidth', 1); 
axis tight; 

title('Ισοβαρείς Καμπύλες Πραγματικής Συνάρτησης f(u_1, u_2)');
xlabel('u_1');
ylabel('u_2');
grid on;

