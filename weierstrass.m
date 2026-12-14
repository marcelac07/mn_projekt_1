function y = weierstrass(x,k,a)
%WEIERSTRASS
%dla danego
%wektora przyblizen poczatkowych pierwiastkow wielomianu wyznacza ciag
%kolejnych przyblizen
%WE:
%   x - wektor pionowy [x1, x2, ... , xn], gdzie xi to początkowe
%   przyblizenie i-tego pierwiastka wielomianu
%   k - liczba wykonanych iteracji
%   a - wektor wspolczynnikow [a0, a1, ..., an]
%WY:
%   y - wektor pionowy [y1, y2, ... , yn], gdzie yi to k-te przyblizenie
%   lub macierz złożona z takich wektorów dla różnych k
%   i-tego pierwiastka wielomianu
%Przykladowe wywolanie:
%   y = weierstrass((0.4 + 0.9i).^(0:3)', 40, [0, 0, 0, 0, 1])
%Autor: 
%Marcela Ciborowska

%funkcja odrazu obsluguje k bedace wektorem, co moze zostac wykorzystane przy robieniu GUI (do wykresow)
x = x(:); %chcemy miec postac kolumnowa x
n = length(x);

wsp_wiodacy = a(n+1) * 2^(n-1);

y = zeros(n, length(k)); %tworzymy macierz wynikowa, ktora bedzie uzupelniana w petli
k_max = max(k);

for j = 1:k_max
%obliczamy wn(x) z wlasnosci rekurencyjnej wielomianow Czebyszewa
    T_prev2 = ones(size(x));
    T_prev1 = x;

    w_val = a(1) * T_prev2 + a(2) * T_prev1;

    for m = 2:n
        T_p = 2 * x .* T_prev1 - T_prev2;
        w_val = w_val + a(m+1) * T_p;

        T_prev2 = T_prev1;
        T_prev1 = T_p;
    end

%krok iteracyjny metody weierstrassa:
    M = x - x.';
    M(1:n+1:n^2) = 1; %na przekatnej dajemy 1, tak zeby na pewno nie dzielic przez 0
    x = x - (w_val/wsp_wiodacy) ./ prod(M, 2);


    for idx = 1:length(k)
        if k(idx) == j
            y(:, idx) = x;
        end
    end
end

end
