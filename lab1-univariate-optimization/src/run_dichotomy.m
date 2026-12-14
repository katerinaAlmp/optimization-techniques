clearvars; % clear workspace
clc; % clear command window
close all;

f{1} = @(x) 5.^x + (2-cos(x)).^2;
f{2} = @(x) (x-1).^2 + exp(x-5)*sin(x+3);
f{3} = @(x) exp(-3*x) - (sin(x-2)-2).^2;

a1=-1;
b1=3;
A=cell(3,4);
B=cell(3,4);
C=zeros(3,4);

%1η
for i=1:3
    l=0.01; %σταθερο
    d = [0.001, 0.002, 0.003, 0.004];

    for j=1:4
        [k, calc, ak, bk] = dichotomy(f{i}, a1, b1, l, d(j));
        C(i,j)=calc;
    end
end

for i=1:3
    figure(i);
    plot(d,C(i,:), '-o');
    grid on;
    xlabel('απόσταση απο την διχοτόμο (ε)')
    ylabel('αριθμός υπολογισμών της f');
    title(sprintf('Συνάρτηση f_%d', i));
end

%2η
for i=1:3
    d = 0.001; %σταθερο
    l = [0.005, 0.01, 0.05, 0.2];
    for j=1:4
        [k, calc, ak, bk] = dichotomy(f{i}, a1, b1, l(j), d);
        C(i,j)=calc;

    end
end

for i=1:3
    figure(i+3);
    plot(l, C(i,:), '-o');
    grid on;
    xlabel('ακρίβεια ευρους(l)');
    ylabel('αριθμός υπολογισμών της f');
    title(sprintf('Συνάρτηση f_%d', i));
end

%3η

for i=1:3
    d = 0.001; %σταθερο
    l = [0.005, 0.01, 0.05, 0.2];
    figure(i+6);
    hold on;
    grid on;
    for j=1:4
        [k, calc, ak, bk] = dichotomy(f{i}, a1, b1, l(j), d);
        C(i,j)=calc;
        ak_ex=[a1, ak];
        bk_ex=[b1, bk];
        A{i,j}=ak_ex;
        B{i,j}=bk_ex;
        n=0:length(ak_ex)-1;
        plot(n,A{i,j},'DisplayName', sprintf('a_k, l = %.3f', l(j)));
        hold on;
        plot(n,B{i,j}, 'DisplayName', sprintf('b_k, l = %.3f', l(j)));
        title(sprintf('Συνάρτηση f_%d', i));
        xlabel('αριθμός επαναλήψεων k');
        ylabel('άκρα διαστημάτων σε κάθε επανάληψη (ak, bk)');
    end

legend show;
end

function [k, calc, ak, bk] = dichotomy(f, a1, b1, l, d)

ak=[];
bk=[];

a=a1;
b=b1;
k=1;
calc=0;

while (b-a)>l  
        x1 = (a+b)/2 - d;
        x2 = (a+b)/2 + d;

        f1=f(x1);
        f2=f(x2);
    
        if f1<f2
            b=x2;
        else
            a=x1;
        end

       ak(k)=a;
       bk(k)=b;
       k=k+1;
       calc=calc+2;
end
end