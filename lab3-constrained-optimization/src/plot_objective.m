syms x [2 1]   % δημιουργεί x1 = x(1), x2 = x(2)
f(x) = (1/3)*x(1)^2 + 3*x(2)^2;


figure(1);
fsurf(f);
xlabel('x1','FontSize',18);
ylabel('x2','FontSize',18);
zlabel('z','FontSize',22);
title('σχεδίαση της f(x)', 'FontSize',12); 
hold on;


figure(2);
% Ορισμός εύρους για τους άξονες
x1_range = linspace(-10, 10, 100);
x2_range = linspace(-10, 10, 100);
[X1, X2] = meshgrid(x1_range, x2_range);
    
% Υπολογισμός τιμών συνάρτησης
F = (1/3)*X1.^2 + 3*X2.^2;
    
% Σχεδιασμός ισοϋψών καμπυλών
contour(X1, X2, F, 20, 'LineWidth', 1);
axis tight; 

xlabel('x1','FontSize',18);
ylabel('x2','FontSize',18);
title('ισοβαρείς καμπύλες της f(x)', 'FontSize',12);
    