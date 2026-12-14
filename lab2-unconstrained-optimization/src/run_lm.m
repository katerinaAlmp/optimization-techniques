clearvars; % clear workspace
clc; % clear command window
close all;

syms x y;
f(x,y)=(x^3)*exp(-x^2-y^4);

A=zeros(2,3);
B=zeros(2,3);
C=zeros(2,3);
D=zeros(1,3);
E=zeros(1,3);
H=zeros(1,3);

tol=0.005;

z{1}=[0; 0];
z{2}=[-1; -1];
z{3}=[1; 1];

%gk=g σταθερό
for i=1:3 %το i ειναι για καθε z(i)
    [k, xk, yk, fk] = LM (f, z{i}, tol, "const");
    A(:,i)=[xk; yk];
    D(i)=k;
    figure(i);
    grid on;
    kv=0:1:k;
    f0(i)=f(z{i}(1), z{i}(2));
        if k == 1
            plot([0 2], [0 0], 'LineWidth', 0.5);  % ευθεία στο 0
        else
            plot(kv,[f0(i) fk]);
        end
    xlabel('επαναληψη k');
    ylabel('f(x,y)');
    title(sprintf('Levenberg-Marquardt (const) - αρχικό σημείο (%g,%g)', z{i}(1), z{i}(2)));
end


%%
%gk που ελαχιστοποιει την f(xk+gk*dk)
for i=1:3
    [k, xk, yk, fk] = LM (f, z{i}, tol, "deriv");
    B(:,i)=[xk; yk];
    E(i)=k;
    figure(i+3);
    grid on;
    kv=0:1:k;
    f0(i)=f(z{i}(1), z{i}(2));
        if k == 1
            plot([0 2], [0 0], 'LineWidth', 0.5);  % ευθεία στο 0
        else
            plot(kv,[f0(i) fk]);
        end
    xlabel('επαναληψη k');
    ylabel('f(x,y)');
    title(sprintf('Levenberg-Marquardt (deriv) - αρχικό σημείο (%g,%g)', z{i}(1), z{i}(2)));
end

%%
%gk βάση του κανόνα του Armijo
for i=1:3
    [k, xk, yk, fk] = LM (f, z{i}, tol, "armijo");
    C(:,i)=[xk; yk];
    H(i)=k;
    figure(i+6);
    grid on;
    kv=0:1:k;
    f0(i)=f(z{i}(1), z{i}(2));
        if k == 1
            plot([0 2], [0 0], 'LineWidth', 0.5);  % ευθεία στο 0
        else
            plot(kv,[f0(i) fk]);
        end
    xlabel('επαναληψη k');
    ylabel('f(x,y)');
    title(sprintf('Levenberg-Marquardt (armijo) - αρχικό σημείο (%g,%g)', z{i}(1), z{i}(2)));
end


function [k, xk, yk, fk] = LM (f, z0, tol, method)

%tol=σταθερα τερματισμου 
z=z0(:); %το (:) απλως "ισιωνει" το σχημα του z0 σε στηλη 
fk=[];
k=1;
I=eye(2);

xk = z(1);
yk = z(2);
fk(end+1)=f(z(1),z(2));

syms xs ys %οριζω τα συμβολικα
gradf=jacobian(f(xs,ys), [xs ys])'; %συμβολικο
grad = double(subs(gradf, [xs ys], [z(1), z(2)])); %υπολογιζει την τιμη στο σημειο [x y]

graddf=hessian(f(xs,ys), [xs ys])';
gradd = double(subs(graddf, [xs ys], [z(1), z(2)]));

while norm(grad)>tol
    mk=0.1;
    %mk=4;
    while true 
        J=gradd+mk*I;
        e=eig(J);
        
        if all(e>0)
            break;
        else
            mk=mk*5;
            %mk=mk*2;
        end
    end
    
    d=linsolve(J,-grad);

    switch method
        case "const"
            gk=0.7;

        case "deriv"
            %phi(g)=f(z(1)+g*d(1), z(2)+g*d(2));
            phi = @(g) f(z(1) + g*d(1), z(2) + g*d(2));
            gk=deriv(phi, [0,10]);

        case "armijo"
            a=0.001;
            b=0.4;
            s=1; %μπορω να το βαλω οσο μεγαλο θελω και αυτο θα συγκλινει σωστα 
            
            %phi(g)=f(z(1)+g*d(1), z(2)+g*d(2));
            phi = @(g) f(z(1) + g*d(1), z(2) + g*d(2));
            gk=Armijo(f, z, d, grad, a, b, s);
            
        otherwise
            error('Άγνωστη μέθοδος για γ');
    end 

    z=z+gk*d;

    xk=z(1);
    yk=z(2);
    fk(end+1)=f(z(1),z(2));

    grad = double(subs(gradf, [xs ys], [z(1), z(2)]));
    gradd = double(subs(graddf, [xs ys], [z(1), z(2)]));
    k=k+1;
end
end 