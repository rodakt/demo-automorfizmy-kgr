# iter01/zad2 — złożenia dwóch odwzorowań trójkątnych

## Redukcja (UDOWODNIONE, krótkie rozumowanie)
Klasa: F = α∘t1∘a∘t2∘β, α,a,β afiniczne, t2:(x,y)↦(x,y+f(x)), t1:(x,y)↦(x+g(y),y)
(każde słowo z dwoma czynnikami trójkątnymi da się do tego sprowadzić, sprzęgając zamianą zmiennych).
Niech β=(l,l'), α^{-1}=(n,m). Druga współrzędna a·(t2∘β(p)) to c1·l(p)+c2·(l'(p)+f(l(p)))+c3 i musi być = m(q),
bo t1 nie zmienia y. Gdy c2=0, dostajemy afiniczną zależność l(p_i)=m(q_i) (po przeskalowaniu), a ta ma tylko
rozwiązania stałe (OBLICZENIOWE: skrypty/afiniczne.sage, rząd macierzy [x,y,1,-qx,-qy] = 5) — sprzeczność z det α≠0.
Zatem c2≠0 i po wchłonięciu stałych istnienie F w klasie ⇔ istnieją afiniczne l,l'' (niezależne) na p
oraz m,n (niezależne) na q, wielomiany f,g, takie że
  (A) f(l(p_i)) + l''(p_i) = m(q_i),   (B) g(m(q_i)) + l(p_i) = n(q_i)   dla i=1..6.
Wtedy można przyjąć a = id, β=(l,l''), α=(n,m)^{-1}. Stopień F = deg f · deg g (c2≠0, wiodący wyraz g_top·(c2 f_top x^k)^j ≠ 0).

## Stopień 2 dla f lub g niemożliwy (OBLICZENIOWE + rozumowanie)
Dla deg f ≤ 2: kolumny 1 i t=l(p) wchłania l'', zostaje macierz 6×6 [t², x, y, 1, -qx, -qy];
niezerowe rozwiązanie wymaga det=0 (gdy f₂=0 zostaje zależność afiniczna l''(p)=m(q), tylko trywialna).
skrypty/st6.sage: det = -1296·(a²+ab+b²) dla l=ax+by, analogicznie dla (B). a²+ab+b²>0 dla (a,b)≠0 (rzeczywiście!),
więc brak l — nawet nad R. Zatem w tej klasie deg f ≥ 3 i deg g ≥ 3: stopnie (2,3),(3,2),(2,4),(4,2) niemożliwe,
najniższy stopień w klasie = 9.

## Konstrukcja stopnia 9 (zweryfikowana lokalnie)
skrypty/szukaj.sage — przegląd l,m o współczynnikach w [-3,3]: najmniejsze deg f·deg g = 9 (np. l=y, m=2x-y).
skrypty/zbuduj.sage buduje rozwiazanie_st9.json; verify.py: ok, stopień 9.

## Czego nie zrobiono
Słowa z ≥3 czynnikami trójkątnymi i klasa (2,2) — inne zadania. Ograniczenie 9 dotyczy TYLKO klasy dwóch trójkątnych.
