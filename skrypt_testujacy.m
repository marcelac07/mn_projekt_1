max_iter = 40; %przykladowa liczba iteracji
%w kazdym przykladzie jako punkt startowy bedziemy wybierac x0 = (0.4 + 0.9i) oraz jego kolejne potegi (od 0 do n-1)
%gdzie n to stopien wielomianu
%jest on dobry bo jest zespolony (gdyby byl rzeczywisty to nigdy nie dostalibysmy zespolonego wyniku)
%oraz dlatego, poniewaz jego kolejne potegi sa rozne i nie bedzie dzielenia przez zero w wywolaniu funkcji

% 1. pierwiastki pojedyncze, rzeczywiste (T4 jako przyklad)
a1 = [0, 0, 0, 0, 1];
z_dok1 = sort(cos((2*(1:4)' - 1) * pi / 8), 'ComparisonMethod', 'real'); % sortujemy zeby dobre pierwiastki ze soba porownywac (bo funkcja weierstrass nie zwraca ich w jakiejs ustalonej kolejnosci)
%w sort zmieniamy domyslny parametr ComparisonMethod na real, oznacza to, ze sort porownuje najpierw czesci rzeczywiste liczb zespolonych, a dopiero potem czesc zespolona (domyslnie porownuje modul)
x0_1 = (0.4 + 0.9i).^(0:3)';
z1 = sort(weierstrass(x0_1, max_iter, a1), 1, 'ComparisonMethod', 'real'); %posortowane pierwiastki zwrocone przez nasza funkcje
bl_bezwzgl1 = max(abs(z1 - z_dok1));
bl_wzgl1 = max(blad(z1, z_dok1));

% 2. pierwiastki zespolone (8*(x^4 + 1) jako przyklad)
%    w(x) = 11*T_0(x) + 4*T_2(x) + T_4(x) - zapis w bazie Czebyszewa
a2 = [11, 0, 4, 0, 1];
z_dok2 = sort(exp(1i * pi * (2*(0:3)' + 1) / 4), 'ComparisonMethod', 'real');
x0_2 = (0.4 + 0.9i).^(0:3)';
z2 = sort(weierstrass(x0_2, max_iter, a2), 1, 'ComparisonMethod', 'real');
bl_bezwzgl2 = max(abs(z2 - z_dok2));
bl_wzgl2 = max(blad(z2, z_dok2));

% 3. pierwiastek podwojny (8*(x - 0.5)^2*(x + 0.5) jako przyklad)
%    w(x) = -T_0(x) + 4*T_1(x) - 2*T_2(x) + 2*T_3(x)
a3 = [-1, 4, -2, 2];
z_dok3 = sort([0.5; 0.5; -0.5], 'ComparisonMethod', 'real');
x0_3 = (0.4 + 0.9i).^(0:2)';
z3 = sort(weierstrass(x0_3, max_iter, a3), 1, 'ComparisonMethod', 'real');
bl_bezwzgl3 = max(abs(z3 - z_dok3));
bl_wzgl3 = max(blad(z3, z_dok3));

% 4. pierwiastek poczworny (16*(x - 0.5)^4 jako przyklad)
%    w(x) = 19*T_0(x) - 32*T_1(x) + 20*T_2(x) - 8*T_3(x) + 2*T_4(x)
a4 = [19, -32, 20, -8, 2];
z_dok4 = sort([0.5; 0.5; 0.5; 0.5], 'ComparisonMethod', 'real');
x0_4 = (0.4 + 0.9i).^(0:3)';
z4 = sort(weierstrass(x0_4, max_iter, a4), 1, 'ComparisonMethod', 'real');
bl_bezwzgl4 = max(abs(z4 - z_dok4));
bl_wzgl4 = max(blad(z4, z_dok4));

% 5. bliskie sobie pierwiastki (2*(x - delta)*(x + delta) jako przyklad)
%    w(x) = (1 - 2*delta^2)*T_0(x) + T_2(x)
delta = 1e-3;
a5 = [1 - 2*delta^2, 0, 1];
z_dok5 = sort([-delta; delta], 'ComparisonMethod', 'real');
x0_5 = (0.4 + 0.9i).^(0:1)';
z5 = sort(weierstrass(x0_5, max_iter, a5), 1, 'ComparisonMethod', 'real');
bl_bezwzgl5 = max(abs(z5 - z_dok5));
bl_wzgl5 = max(blad(z5, z_dok5));

% 6. wielomian wyzszego stopnia (T14 jako przyklad)
%    w(x) = T_14(x)
a6 = zeros(1, 15);
a6(15) = 1;
z_dok6 = sort(cos((2*(1:14)' - 1) * pi / 28), 'ComparisonMethod', 'real');
x0_6 = (0.4 + 0.9i).^(0:13)';
z6 = sort(weierstrass(x0_6, max_iter, a6), 1, 'ComparisonMethod', 'real');
bl_bezwzgl6 = max(abs(z6 - z_dok6));
bl_wzgl6 = max(blad(z6, z_dok6));


Przypadek    = ["T_4(x)"; "x^4 + 1"; "Podwojny"; "Poczworny"; "Bliskie Sobie"; "T_14(x)"];
Blad_Bezwzgl = [bl_bezwzgl1; bl_bezwzgl2; bl_bezwzgl3; bl_bezwzgl4; bl_bezwzgl5; bl_bezwzgl6];
Blad_Wzgl    = [bl_wzgl1; bl_wzgl2; bl_wzgl3; bl_wzgl4; bl_wzgl5; bl_wzgl6];

Tabela = table(Przypadek, Blad_Bezwzgl, Blad_Wzgl)

