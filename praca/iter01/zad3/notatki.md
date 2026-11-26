# iter01/zad3 — słowa (2,2,2) (stopień 8)

## Metoda (skrypty/szukaj222.sage)
Ansatz: F = A2 ∘ T3 ∘ T2 ∘ T1 ∘ A1, gdzie
T1: y += a x² + b x, T2: x += c y² + d y, T3: y += e x² + g x, A2 = (M, t) dowolne afiniczne.
A1 losowane (całkowite współczynniki z [-3,3], przesunięcie z [-2,2]); dla każdego A1 układ
12 równań F(p_i)=q_i w 12 niewiadomych (a,b,c,d,e,g,M,t) nad Q, Gröbner (Singular przez Sage),
gdy ideał 0-wymiarowy — punkty wymierne (I.variety(QQ)). Uruchomiono 4 procesy (ziarna 1–4), ~5 min każdy.
Uwaga: dla ustalonego A1 jest to tylko skończona podrodzina klasy (2,2,2); brak wyniku NIE jest
ograniczeniem dolnym (etykieta co najwyżej OBLICZENIOWE dla przebadanych A1).

## Wynik
(uzupełniane poniżej)

### Wersja szybsza (skrypty/szukaj222b.sage) — tę należy używać
A2 wyeliminowane: obrazy r_i = T3T2T1A1(p_i) muszą spełniać 3 zależności afiniczne punktów q_i
(jądro macierzy [q_x; q_y; 1]) — 6 równań w 6 niewiadomych (a,b,c,d,e,g); A2 odzyskiwane liniowo.
Pierwsza wersja (szukaj222.sage, 12 niewiadomych) okazała się za wolna — w ~5 min nie zakończyła
ani jednego przypadku; porzucona.

### Wyniki (stan 12:58)
- OBLICZENIOWE: dla 3649 losowań A1 (4 procesy, ziarna 11–14; część się powtarza), we WSZYSTKICH ideał miał wymiar 1 (tmp/postepb.txt) — przypadków 0-wymiarowych nie było, więc skrypt faktycznie nie przeszukał niczego poza jednym testem saturacji;
  test (skrypty/test_dim1.sage) dla A1=[[-1,-1],[-1,0]], t=(0,2): po saturacji względem a·c·e
  ideał jest jednostkowy, tzn. wszystkie składowe wymiaru 1 są zdegenerowane (któryś czynnik
  trójkątny ma zerowy wyraz kwadratowy). Dla pozostałych przypadków wymiaru 1 NIE sprawdzono
  saturacji — mogą tam być rozwiązania (krzywe), których skrypt nie przeszukał. To główna luka.
- Przypadki 0-wymiarowe: nie znaleziono żadnego wymiernego rozwiązania niezdegenerowanego
  (licznik przypadków 0-wym. nie był logowany — błąd skryptu).
- Brak zweryfikowanego rozwiązania stopnia 8. Najlepsze znane nadal: stopień 25 (iter00).
- Ansatz symetryczny (F = L∘H, H = id na zewn., L na wewn.) — NIE zdążono (czas ok. 12 min).

### Zalecenia dla następnej iteracji
1. W szukaj222b.sage dla wymiaru >0 robić saturację względem a·c·e i szukać punktów wymiernych
   na składowych (np. dokładając losowe równanie liniowe).
2. Logować liczbę przypadków 0-wymiarowych i liczbę ich rozwiązań nad Q̄ (I.vector_space_dimension()).
3. Ansatz symetryczny: wykorzystać Q-niezmienniczość; ścinania zerujące się na trójkącie zewnętrznym
   wymagają stopnia ≥3 w jednej zmiennej (x-współrzędne 3,0,-3 różne), więc dla stopnia 2 trzeba
   najpierw zmiany afinicznej, w której zewnętrzne punkty mają dwie wspólne współrzędne — HIPOTEZA.
