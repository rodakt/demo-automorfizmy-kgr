# iter01/zad1 — ograniczenie dolne (notatki)

## Wynik główny
Żaden automorfizm wielomianowy Q² stopnia 1, 2, 3, 4, 5 nie spełnia F(p_i)=q_i.
Zatem **każde rozwiązanie ma stopień ≥ 6** (UDOWODNIONE (część a) + OBLICZENIOWE (część b, baza Gröbnera)).
Najlepsze znane górne ograniczenie pozostaje 25 (iter00/baza). Brak nowych rozwiązań.

## (a) Słowa długości ≤ 1 (stopnie 1, 2, 3, 5, 7, … oraz każde słowo długości 1)
Fakty (znane, cytowane):
- Tw. Junga–van der Kulka (dowolne ciało, tu Q): Aut(Q²) = Aff *_B Tr (produkt amalgamowany grupy afinicznej i trójkątnej nad ich przecięciem B). Każdy automorfizm nieafiniczny to zredukowane słowo α t_1 a_1 t_2 … a_{k-1} t_k β, t_i trójkątne stopnia ≥2 postaci (x, y+f_i(x)), a_i afiniczne nie trójkątne (nie w B), α, β afiniczne.
- Stopień (całkowity) takiego słowa = ∏ deg t_i (multistopień; Friedland–Milnor 1989, „Dynamical properties of plane polynomial automorphisms”, Ergodic Theory Dynam. Systems 9; także monografia van den Essena „Polynomial Automorphisms”, 2000, rozdz. 5). Stopień całkowity jest tu właściwy: afiniczne α, β nie zmieniają stopnia całkowitego, a w słowie zredukowanym składowe najwyższego stopnia nie skracają się (to dokładnie treść lematu Friedlanda–Milnora). Uwaga: nie sprawdzałem dowodu tego lematu samodzielnie w tej iteracji — przyjmuję go jako znany wynik literaturowy.
- Wniosek: jeśli deg F = d jest liczbą pierwszą (lub d=1), to k ≤ 1, więc F = α∘(x, y+f(x))∘β (f=0 dla afinicznych; wariant „zmienia x” sprowadza się przez zamianę zmiennych wchłoniętą w α, β).

Dowód braku: niech β(x,y) = (l(x,y), …), α^{-1}(x,y) = (l'(x,y), …), l, l' afiniczne niestałe (bo α, β odwracalne). Odwzorowanie trójkątne zachowuje pierwszą współrzędną, więc z F(p_i)=q_i: l(p_i) = l'(q_i) dla i=1..6. Skrypt `skrypty/formy_afiniczne.py` (sympy, linsolve, dokładnie nad Q) daje tylko rozwiązania l = l' = stała. Sprzeczność. ⇒ Brak rozwiązań stopnia 1, 2, 3, 5 (i każdego stopnia pierwszego), a także brak rozwiązań z multistopniem długości 1 (np. (4)).

## (b) Stopień 4
Multistopnie o iloczynie 4: (4) — wykluczony w (a); (2,2). Zostaje F = α∘t_1∘a∘t_2∘β, t_i(x,y)=(x, y+f_i(x)), deg f_i = 2, a, α, β afiniczne odwracalne.

Normalizacja (bez utraty ogólności, wszystko nad Q):
1. f(x)=c x²+bx+e: (x,y+f(x)) = (x,y+cx²)∘(x,y+bx+e), część afiniczna do sąsiedniego czynnika afinicznego. Dalej (x,y+cx²) = D^{-1}∘t∘D, t=(x,y+x²), D=(x, y/c)… (dowolne c≠0 osiągalne przez skalowanie y), D wchłaniamy w afiniczne. Więc t_1 = t_2 = t.
2. t^{-1} = S∘t∘S, S=(x,−y). Warunek F(p_i)=q_i ⇔ a(t(β(p_i))) = t(γ(q_i)) dla γ = S∘α^{-1} (S wchłonięte w a).
3. β = (l, m). Zamiany β ↦ E∘β z E ∈ {(x,y+bx+e), (x+e,y), (rx, r²y)} nie zmieniają rozwiązywalności, bo t∘E = E'∘t z E' afinicznym (wchłoniętym w a). Stąd: l = x + s·y albo l = y; m = k·y (w 1. przypadku) albo m = k·x (w 2.), k ≠ 0. Tak samo γ = (l', m') z parametrami s2, k2.
4. Niewiadome: s, k, s2, k2, a = (A, T) (6 liczb), oraz w z w·k·k2·det A = 1 (odwracalność).
   Równania: A·U_i + T = V_i, U_i = (l(p_i), m(p_i)+l(p_i)²), V_i = (l'(q_i), m'(q_i)+l'(q_i)²), i=1..6 (12 równań).

Wynik (`skrypty/st4.sage`, Sage/Singular, wyjście `skrypty/st4_wynik.txt`, czas < 1 min):
- przypadki (l=y, ·), (·, l'=y): baza Gröbnera = [1] — brak rozwiązań nawet nad C.
- przypadek (x+sy, x+s2 y): ideał 0-wymiarowy, pierwszy, zawiera 169w² + 22w + 1, wyróżnik 22² − 4·169 = −192 < 0 ⇒ brak rozwiązań rzeczywistych, w szczególności wymiernych. (Ciekawostka: rozwiązania istnieją nad Q(√−3) — związek z obrotem rzędu 3, por. L z zadania.)
⇒ Brak automorfizmów stopnia 4 nad Q (nawet nad R).

## Stopień 5: pierwszy ⇒ wykluczony w (a). Zatem stopień ≥ 6.

## Czego nie zrobiono / dla następnych
- Stopień 6: multistopnie (6) [wykluczony], (2,3), (3,2). Ten sam schemat co w (b): t_1 stopnia 2 i t_2 stopnia 3 (lub odwrotnie); przy stopniu 3 normalizacja f = x³ + b x² (po translacji x można usunąć x², zostaje x³ + c x... uwaga: translacja x usuwa wyraz x², część liniowa do afinicznego; skalowanie (rx, r³y) i (x, y/c) daje f = x³). Układ podobnej wielkości — powinien być szybki w Singularze.
- Stopnie 8 = (8),(2,4),(4,2),(2,2,2); 9 = (3,3), (9).
- Rozwiązania nad Q(√−3) w stopniu 4 mogą sugerować konstrukcje nad Q wyższego stopnia (HIPOTEZA).
- Lemat o stopniu iloczynowym przyjęty z literatury, nie przeprowadzono własnego sprawdzenia.

## AKTUALIZACJA 12:53 — stopień 6 też wykluczony ⇒ stopień ≥ 8
`skrypty/st6.sage` (wyjście `skrypty/st6_wynik.txt`): multistopnie (3,2) i (2,3).
Normalizacja czynnika sześciennego: f = cx³+bx²+dx+e; sprzężenie translacją x usuwa x², część liniowa do afinicznego, skalowanie y daje f = x³. Po stronie β dozwolone E: (x,y+bx+e) i (rx, r³y) (komutują z t3), translacja x NIE — stąd parametr c0: l = x+sy+c0 lub y+c0. Strona kwadratowa jak w (b). (2,3) = (3,2) dla F^{-1} (zamiana p↔q). Wszystkie 8 przypadków: baza Gröbnera = [1] (brak rozwiązań nawet nad C).
Stopień 6 ma multistopnie (6),(2,3),(3,2) — wszystkie wykluczone. 7 pierwsze. **Wniosek: deg F ≥ 8** (OBLICZENIOWE + lemat literaturowy).
Dalej: stopień 8 = (8),(2,4),(4,2),(2,2,2).

## 12:57 — próba (4,2)/(2,4) NIEROZSTRZYGNIĘTA
`skrypty/st8_42.sage` (t4 = (x, y+x⁴+b4·x²), 13 niewiadomych): pierwsza baza Gröbnera nie skończyła się w ~4 min (przerwano). Do zrobienia: dłuższy limit albo wcześniejsza eliminacja A, T — wchodzą liniowo, więc można je wyznaczyć z 3 punktów i podstawić do pozostałych 3 (6 równań zamiast 12). Potem (2,2,2).
Weryfikator: nie zgłoszono żadnego rozwiązania (brak plików rozwiazanie_*.json).
