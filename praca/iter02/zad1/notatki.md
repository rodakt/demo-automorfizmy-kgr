# iter02/zad1 — przeszukanie (2,2,2), notatki

Czas pracy: ok. 10 minut (start 13:02), więc tylko szybki wariant.

## Redukcja (inna niż w zadanie.md — odwrócona kolejność ustalania)
F = α∘T_y(f3)∘T_x(g)∘T_y(f1)∘β, β=(l,l'), α⁻¹=(n,m), u=l(p), v=l'(p)+f1(u).
Normalizacje (HIPOTEZA/szkic, nie sprawdzone formalnie): stała i część liniowa f1 wchłaniają się w l';
skalowanie v wchłania się w g, f3, m (g(kv) dalej ma stopień 2); skalowanie u — w n, g. Stąd
l = x+s·y (lub l=y, oznaczone s=inf), l' = e·x+f·y, f1(u)=u².
Przy USTALONYCH (s,e,f) oba warunki są LINIOWE:
 (A) g0+g1 v_i+g2 v_i² − c·qx_i − d·qy_i = −u_i: 5 niewiadomych (stała n wchłonięta w g0), 6 równań
     → warunek zgodności D1 = det[1,v,v²,qx,qy,u] = 0;
 (B) h0+h1 N_i+h2 N_i² − m1 qx_i − m2 qy_i = −v_i (N_i=n(q_i)) → warunek D2 = 0.
Czyli rozwiązania (2,2,2) ↔ punkty wymierne (s,e,f) na krzywej D1=D2=0 (dwa równania w 3 parametrach),
spełniające g2≠0, h2≠0, det(n,m)≠0. Nie sprawdzono formalnie, czy przypadki l=x+sy oraz l=y
wyczerpują wszystkie możliwości po normalizacji.

## Co policzono (OBLICZENIOWE)
`skrypty/szukaj222_siatka.sage`: s ∈ {a/b: |a|≤6, 1≤b≤4} ∪ {inf}, e z tego samego zbioru;
dla każdej pary szukam pierwiastków wymiernych wielomianu D1(f), potem rozwiązuję dokładnie (A) i (B)
i sprawdzam warunki niezdegenerowania. Wynik: 23 trójki (s,e,f) z wymiernym f. ŻADNA nie daje
poprawnego automorfizmu (zawodzi zgodność (A)/(B) albo niezdegenerowanie). Logi: `tmp/siatka.txt`,
`tmp/log2.txt` (brak linii KANDYDAT).
To NIE jest ograniczenie dolne: przeszukano skończoną siatkę, a punkty wymierne krzywej mogą leżeć poza nią.

`skrypty/szukaj222.sage` (eliminacja w (e,f) przy ustalonym s, z nasyceniem) okazał się za wolny
(wyznacznik nad ciałem ułamków). Przerwałem go bez żadnego wyniku.

## Dla następnego agenta
Pełne rozstrzygnięcie w tej parametryzacji: przemnożyć D2 przez mianowniki ze wzorów Cramera, nasycić
względem wyznacznika podmacierzy 5×5, rozłożyć krzywą D1=D2=0 w (s,e,f) na składowe nad Q (Singular),
policzyć genus składowych, sparametryzować składowe wymierne i sprawdzić warunki niezdegenerowania.
Trzeba też formalnie sprawdzić normalizacje (f1=u², l'=ex+fy).
