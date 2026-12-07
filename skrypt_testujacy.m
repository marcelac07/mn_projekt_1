max_iter = 40;
iter = 1:max_iter;

% 1. pierwiastki pojedyncze, rzeczywiste (T4 jako przyklad)
a1 = [0, 0, 0, 0, 1];
z_dok1 = sort(cos((2*(1:4)' - 1) * pi / 8), 'ComparisonMethod', 'real'); % sortujemy zeby dobre pierwiastki ze soba porownywac
x0_1 = (0.4 + 0.9i).^(0:3)';
z1 = sort(weierstrass(x0_1, iter, a1), 1, 'ComparisonMethod', 'real');
bl1 = max(abs(z1 - z_dok1), [], 1); % szukanie najwiekszego elementu w pionie
bl_bezwzgl1 = bl1(max_iter);
bl_wzgl1 = max(blad(z1(:, max_iter), z_dok1));

% 2. pierwiastki zespolone (8*(x^4 + 1) jako przyklad)
%    w(x) = 11*T_0(x) + 4*T_2(x) + T_4(x)
a2 = [11, 0, 4, 0, 1];
z_dok2 = sort(exp(1i * pi * (2*(0:3)' + 1) / 4), 'ComparisonMethod', 'real');
x0_2 = (0.4 + 0.9i).^(0:3)';
z2 = sort(weierstrass(x0_2, iter, a2), 1, 'ComparisonMethod', 'real');
bl2 = max(abs(z2 - z_dok2), [], 1);
bl_bezwzgl2 = bl2(max_iter);
bl_wzgl2 = max(blad(z2(:, max_iter), z_dok2));

% 3. pierwiastek podwojny (8*(x - 0.5)^2*(x + 0.5) jako przyklad)
%    w(x) = -T_0(x) + 4*T_1(x) - 2*T_2(x) + 2*T_3(x)
a3 = [-1, 4, -2, 2];
z_dok3 = sort([0.5; 0.5; -0.5], 'ComparisonMethod', 'real');
x0_3 = (0.4 + 0.9i).^(0:2)';
z3 = sort(weierstrass(x0_3, iter, a3), 1, 'ComparisonMethod', 'real');
bl3 = max(abs(z3 - z_dok3), [], 1);
bl_bezwzgl3 = bl3(max_iter);
bl_wzgl3 = max(blad(z3(:, max_iter), z_dok3));

% 4. pierwiastek poczworny (16*(x - 0.5)^4 jako przyklad)
%    w(x) = 19*T_0(x) - 32*T_1(x) + 20*T_2(x) - 8*T_3(x) + 2*T_4(x)
a4 = [19, -32, 20, -8, 2];
z_dok4 = sort([0.5; 0.5; 0.5; 0.5], 'ComparisonMethod', 'real');
x0_4 = (0.4 + 0.9i).^(0:3)';
z4 = sort(weierstrass(x0_4, iter, a4), 1, 'ComparisonMethod', 'real');
bl4 = max(abs(z4 - z_dok4), [], 1);
bl_bezwzgl4 = bl4(max_iter);
bl_wzgl4 = max(blad(z4(:, max_iter), z_dok4));

% 5. bliskie sobie pierwiastki (2*(x - delta)*(x + delta) jako przyklad)
%    w(x) = (1 - 2*delta^2)*T_0(x) + T_2(x)
delta = 1e-3;
a5 = [1 - 2*delta^2, 0, 1];
z_dok5 = sort([-delta; delta], 'ComparisonMethod', 'real');
x0_5 = (0.4 + 0.9i).^(0:1)';
z5 = sort(weierstrass(x0_5, iter, a5), 1, 'ComparisonMethod', 'real');
bl5 = max(abs(z5 - z_dok5), [], 1);
bl_bezwzgl5 = bl5(max_iter);
bl_wzgl5 = max(blad(z5(:, max_iter), z_dok5));

% 6. wielomian wyzszego stopnia (T14 jako przyklad)
%    w(x) = T_14(x)
a6 = zeros(1, 15);
a6(15) = 1;
z_dok6 = sort(cos((2*(1:14)' - 1) * pi / 28), 'ComparisonMethod', 'real');
x0_6 = (0.4 + 0.9i).^(0:13)';
z6 = sort(weierstrass(x0_6, iter, a6), 1, 'ComparisonMethod', 'real');
bl6 = max(abs(z6 - z_dok6), [], 1);
bl_bezwzgl6 = bl6(max_iter);
bl_wzgl6 = max(blad(z6(:, max_iter), z_dok6));


Przypadek    = ["T_4(x)"; "x^4 + 1"; "Podwojny"; "Poczworny"; "Bliskie Sobie"; "T_14(x)"];
Blad_Bezwzgl = [bl_bezwzgl1; bl_bezwzgl2; bl_bezwzgl3; bl_bezwzgl4; bl_bezwzgl5; bl_bezwzgl6];
Blad_Wzgl    = [bl_wzgl1; bl_wzgl2; bl_wzgl3; bl_wzgl4; bl_wzgl5; bl_wzgl6];

Tabela = table(Przypadek, Blad_Bezwzgl, Blad_Wzgl)

