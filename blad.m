function [bl] = blad(x,y)
%BLAD wyznacza blad wzgledny pomiedzy dwoma wekotrami
%WE:    x- wartosc przyblizona
%       y- wartosc dokladna
%WY:    bl- wartosc bledu wzglednego

bl = abs((x-y)./y);
end