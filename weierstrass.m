<<<<<<< HEAD
function y = weierstarss(x,k,a)
=======
function y = weierstrass(x,k,a)
>>>>>>> 23f1af4 (skrypt testujacy i wektoryzacja par. k)
%WEIERSTRASS
%dla danego
%wektora przybliżeń początkowych pierwsiastków wielomianu wyznacza ciag
%koljenych przyblizen
%WE:
%   x - wektor pionowy [x1, x2, ... , xn], gdzie xi to początkowe
%   przybliżenie i-tego pierwsiastka wielomianu
%   k - liczba wykonanych iteracji
%   a - wektor wspolczynnikow [a0, a1, ..., an]
%WY:
%   y - wektor pionowy [y1, y2, ... , yn], gdzie yi to k-te przyblizenie
%   k - liczba wykonanych iteracji lub wektor liczb iteracji
%   a - wektor wspolczynnikow [a0, a1, ..., an]
%WY:
%   y - wektor pionowy [y1, y2, ... , yn], gdzie yi to k-te przyblizenie
%   lub macierz złożona z takich wektorów dla różnych k
%   i-tego pierwiastka wieomianu

x = x(:);
n = length(x);

wsp_wiodacy = a(n+1) * 2^(n-1);

y = zeros(n, length(k));
k_max = max(k);

for j = 1:k_max
    T_prev2 = ones(size(x));
    T_prev1 = x;

    w_val = a(1) * T_prev2 + a(2) * T_prev1;

    for m = 2:n
        T_p = 2 * x .* T_prev1 - T_prev2;
        w_val = w_val + a(m+1) * T_p;

        T_prev2 = T_prev1;
        T_prev1 = T_p;
    end

    M = x - x.';
    M(1:n+1:n^2) = 1;
    x = x - (w_val/wsp_wiodacy) ./ prod(M, 2);

    % Zapisujemy wynik do odpowiedniej kolumny macierzy y
    for idx = 1:length(k)
        if k(idx) == j
            y(:, idx) = x;
        end
    end
end

end
