# iter03/zad1 — przypadek ll klasy (2,2,2)

Czas pracy: ok. 12 minut (13:13–13:25). Normalizacje i układ (A),(B) są takie same jak w praca/iter02/zad2 (k222.sage):
l = x+s·y, n = μ(x+r·y), v_i = a·px+b·py+u_i²+a1·u_i.

## Co zrobiono
1. `skrypty/ll_elim.sage`: układ (B) jest liniowy w (a,b,a1,h2,h1,h0,m1,m2,m0) przy ustalonych (s,r,μ).
   Macierz 6×9 ma rząd 6 nad Q(s,r,μ), więc jądro jest 3-wymiarowe (parametry t1,t2,t3).
   **OBLICZENIOWE:** ideał minorów 6×6 ma radykał (r²+r+1)∩(μ). Rząd spada więc tylko przy μ=0
   (to wykluczone przez niezdegenerowanie) albo przy r²+r+1=0 (brak pierwiastków wymiernych; nad C to osobny,
   NIEZBADANY podprzypadek).
   Mianownik parametryzacji ze `solve_right`/`right_kernel` to stała·r·μ²·(r²+r+1). Czynnik r bierze się
   z wybranej bazy jądra, a nie ze spadku rzędu. Przypadek r=0 sprawdzono więc osobno.
   Po podstawieniu do (A) zostaje ideał w (s,r,μ,t1,t2,t3,g2,g1,g0,w), z warunkiem
   w·μ·g2·h2·detβ·detα⁻¹·mianownik = 1. GB nad Q (Singular std) NIE skończyła się w 230 s.
   Wynik jest w tmp/ll_elim.out.
2. `skrypty/ll_r0.sage`: pełny układ k222 w przypadku ll z dodanym r=0. **OBLICZENIOWE:** GB = [1]
   (brak rozwiązań nad C), tmp/ll_r0.out.
3. `skrypty/ll_modp_full.sage`: pełny ideał przypadku ll nad GF(32003), jako sprawdzenie heurystyczne.
   GB NIE skończyła się w ok. 120 s, więc nawet mod p brak rozstrzygnięcia. Wynik mod p i tak nie byłby dowodem nad Q/C.
4. `skrypty/ll_elim_modp.sage`: nieudana próba (błąd koercji Sage QQ→GF(p)). Do poprawienia.

## Czego nie zdążono
- Eliminacji g2,g1,g0 przez minory 4×4 macierzy [v_i², v_i, 1, n(q_i)−u_i] (rząd ≤ 3) w zmiennych (s,r,μ,t1,t2,t3).
  To następny naturalny krok i powinien być znacznie lżejszy niż pełna GB.
- Podprzypadku r²+r+1=0 (istotny tylko nad C, bo dla rozwiązań wymiernych nie ma znaczenia).

## Wskazówka dla następnego agenta
Po parametryzacji v_i są afiniczne w (t1,t2,t3), ze współczynnikami wymiernymi w (s,r,μ). Warto policzyć GB
ideału minorów 4×4 (15 minorów) razem z warunkiem g2≠0, najpierw mod p, a potem nad Q.
Można też ustalić s albo r na wartościach z siatki, żeby szybko szukać punktów wymiernych.
