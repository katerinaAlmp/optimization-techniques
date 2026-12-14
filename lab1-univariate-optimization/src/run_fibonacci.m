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
        [k, calc, ak, bk] = fibonacci(f{i}, a1, b1, l(j));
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
        [k, calc, ak, bk] = fibonacci (f{i}, a1, b1, l(j));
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

function [k, calc, ak, bk] = fibonacci(f, a1, b1, l)

ak=[];
bk=[];

a=a1;
b=b1;
k=1;
calc=2;
d=0.001; %σταθερα ε

%συνολικος αριθμος υπολογισμων αντικειμενικης συν
F=[1 1];
N=2;
while F(N)<(b-a)/l
    F(N+1)=F(N)+F(N-1);
    N=N+1;
end 

x1=a+(F(N-2)/F(N))*(b-a);
x2=a+(F(N-1)/F(N))*(b-a);

f1=f(x1);
f2=f(x2);

for n=N:-1:3

    if f1>f2
        a=x1;
        x1=x2;
        f1=f2;
        x2=a+(F(n-1)/F(n))*(b-a);
        f2=f(x2);
        calc=calc+1;

    else 
        b=x2;
        x2=x1;
        f2=f1;
        x1=a+(F(n-2)/F(n)*(b-a));
        f1=f(x1);
        calc=calc+1;

    end

    ak(k) = a;
    bk(k) = b;
    k=k+1;
end

x22=x1+d; %x2 τελικο με μικρή μετατόπιση απο το x1
f22=f(x22);
calc=calc+1;

if f1>f22
   a=x1;
else
   b=x1;
end
ak(end+1) = a;
bk(end+1) = b;

end