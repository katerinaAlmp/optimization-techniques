%η συναρτηση αυτη παιρνει τις τιμες απο το εκαστοτε χρωμοσωμα που
%φτιαχνεται στον GeneticAlgo και υπολογιζει την πρόβλεψη της f (f_hat) με
%τις αντίστοιχες τιμές

function f_hat = f_pred (chromosome, U1, U2)

gaussians = 9;
genes = 5 * gaussians;
f_hat = 0;

for i=1:5:genes
    A = chromosome(i);
    c1 = chromosome(i+1);
    c2 = chromosome(i+2);
    s1 = chromosome(i+3);
    s2 = chromosome (i+4);
    exponent = ((U1-c1).^2)./(2*(s1^2)) + ((U2-c2).^2)./(2*(s2^2));
    f_hat = f_hat + A.*exp(-exponent);  
end

end