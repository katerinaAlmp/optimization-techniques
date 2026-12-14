clearvars; % clear workspace
clc; % clear command window
close all;

syms x [2 1]   % δημιουργεί x1 = x(1), x2 = x(2)
f(x) = (1/3)*x(1)^2 + 3*x(2)^2;

B=zeros(1,4);
tol = 0.001;
x0 = [5 2]';

gk = [0.1, 0.3, 3, 5];

for i=1:4 %το i ειναι για καθε gk(i)
    [k, x1k, x2k, fk] = Steepest_Descent (f, x0, gk(i), tol);
    B(i)=k;
    
    figure(i);
    grid on;
    kv=0:1:k;
    f0=f(x0(1), x0(2));
    plot(kv, [f0 fk], '-o');
    xlabel('επαναληψη k');
    ylabel('f(xk)');
    title(sprintf('Steepest descent - σταθερά gk=%g', gk(i)));
end

for i=1:2
    [k, x1k, x2k, fk] = Steepest_Descent(f, x0, gk(i), tol);
    B(i)=k;

    figure(i+4);
    % Ορισμός εύρους για τους άξονες
    x1_range = linspace(-10, 10, 100);
    x2_range = linspace(-10, 10, 100);
    [X1, X2] = meshgrid(x1_range, x2_range);
    
    F = (1/3)*X1.^2 + 3*X2.^2;
    
    % Σχεδιασμός ισοϋψών καμπυλών
    contour(X1, X2, F, 20, 'LineWidth', 1);
    hold on;
    
    % Σχεδιασμός της πορείας σύγκλισης
    plot(x1k, x2k, 'r-o', 'LineWidth', 1.5, 'MarkerSize', 8,'MarkerFaceColor', 'r');
    
    % Σήμανση αρχικού σημείου
    plot(x1k(1), x2k(1), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g', 'LineWidth', 1);
    
    % Σήμανση τελικού σημείου
    plot(x1k(end), x2k(end), 'mo', 'MarkerSize', 8,'MarkerFaceColor', 'm', 'LineWidth', 1);
    
    xlabel('x_1', 'FontSize', 14);
    ylabel('x_2', 'FontSize', 14);
    title(sprintf('Ισοϋψείς καμπύλες - Steepest Descent  g_k=%g', gk(i)'), 'FontSize', 12);
    legend('Ισοϋψείς', 'Πορεία', 'Αρχή', 'Τέλος', 'Location', 'best');
    colormap('jet');
    grid on;
    axis tight;
    
    hold off;
end

function [k, x1k, x2k, fk] = Steepest_Descent(f, x0, gk, tol)

x=x0(:);
fk = [];
k=1;

x1k = x(1);
x2k = x(2);
fk(end+1)=f(x(1),x(2));

syms x1s x2s %οριζω τα συμβολικα
gradf=jacobian(f(x1s,x2s), [x1s x2s])'; %συμβολικο
grad = double(subs(gradf, [x1s x2s], [x(1), x(2)])); %υπολογιζει την τιμη στο σημειο [x y]

while norm(grad)>tol
    d=-grad;
    x=x+gk*d;

    x1k(end+1) = x(1);
    x2k(end+1) = x(2);
    fk(end+1)=f(x(1),x(2));

    grad = double(subs(gradf, [x1s x2s], [x(1), x(2)]));
    k=k+1;

end
end