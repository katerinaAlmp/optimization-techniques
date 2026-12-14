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
    l = [0.005, 0.01, 0.05, 0.2];
    for j=1:4
        [k, calc, ak, bk] = derivatives(f{i}, a1, b1, l(j));
        C(i,j)=calc;
    end
end

for i=1:3
   figure(i);
   hold on;
   grid on;
   plot(l,C(i,:), '-o');
   xlabel('ακρίβεια εύρους(l)');
   ylabel('αριθμός υπολογισμών της f');
   title(sprintf('Συνάρτηση f_%d', i));
end

%2η
for i=1:3
    figure(i+3);
    grid on;
    hold on;
    l = [0.005, 0.01, 0.05, 0.2];
    for j=1:4
        [k, calc, ak, bk] = derivatives(f{i}, a1, b1, l(j));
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

function [k, calc, ak, bk] = derivatives(f, a1, b1, l)

ak = [];
bk = [];

a=a1;
b=b1;
calc=0;
n=ceil((log(b1-a1)-log(l))/log(2));
syms x;

ff = diff(f,x);
funn=matlabFunction(ff);

for k=1:n
    xk=(a+b)/2;
    g=funn(xk); 
    calc=calc+1;

    if g>0
        b=xk;
    else 
        a=xk;
    end

    ak(k) = a;
    bk(k) = b;

end

end