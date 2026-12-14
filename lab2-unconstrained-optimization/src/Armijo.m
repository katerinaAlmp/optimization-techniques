function gk = Armijo(f, z, d, grad, a, b, s)

mk=0;
fz=double(f(z(1), z(2)));

while true
    gk=s*b^mk;
    z_tr=z+gk*d;
    f_tr=double(f(z_tr(1), z_tr(2)));

    if fz-f_tr >= -a*gk*(d'*grad)
        break;
    else
        mk=mk+1; %βρισκω τον μικρότερο θετικό ακέραιο
    end
end
end