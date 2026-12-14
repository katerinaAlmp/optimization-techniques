function gk = deriv(phi, z0)

z=z0(:);

a=z(1);
b=z(2);
l=0.01;

n=ceil((log(b-a)-log(l))/log(2));

syms x;
f_sym(x) = phi(x); 

fff = diff(f_sym,x); %fff=παραγωγος
funn=matlabFunction(fff);

for k=1:n
    xk=(a+b)/2;
    g=funn(xk); 

    if g==0
        gk = xk;
    elseif g>0
        b=xk;
    else 
        a=xk;
    end

    gk=(a+b)/2;

end
end