function [z] = proj(y)
x=y(:);

x(1) = max(-10, min(x(1), 5));
x(2) = max(-8, min(x(2), 12));

z = [x(1) x(2)]';
end