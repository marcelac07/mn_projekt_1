function y = weierstarss(x,k,w)
%WEIERSTRASS
%dla danego
%wektora przybliżeń początkowych pierwsiastków wielomianu wyznacza ciag
%koljenych przyblizen
%WE:
%   x - wektor pionowy [x1, x2, ... , xn], gdzie xi to początkowe
%   przybliżenie i-tego pierwsiastka wielomianu
%   k - liczba wykonanych iteracji
%   w (@w) - wielomian, ktorego pierwiastkow szukamy
%WY:
%   y - wektor pionowy [y1, y2, ... , yn], gdzie yi to k-te przyblizenie
%   i-tego pierwiastka wieomianu

x = x(:);
n = length(x);

for j = 1:k
   M = x - x.'
   M(1:n+1:n^2) = 1;
   x = x - w(x) ./ prod(M, 2);

end
y = x

end
