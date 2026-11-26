# iter04/zad2 — przypadek ll: wielomian eliminacyjny P(r)

Czas pracy był bardzo krótki (start 13:23, limit 13:35), więc zrealizowano tylko próbę kroku (2) mod p.

## Co zrobiono
- `skrypty/ll_elim_r_modp.sage p` — ten sam układ co w `praca/iter03/zad1/skrypty/ll_elim.sage`
  (rozwiązanie liniowego (B) przez x0 + t1,t2,t3·jądro, wstawienie do (A), warunek
  niezdegenerowania przez zmienną w: w·μ·g2·h2·det(β)·det(α)·mianownik = 1), zredukowany mod p,
  i eliminacja wszystkich zmiennych poza r (Singular `eliminate` przez Sage `elimination_ideal`).
  Mianownik parametryzacji: r·μ²·(r²+r+1) — saturowany przez zmienną w (r=0, μ=0 są
  wyłączone przez warunek; r²+r+1 nie ma pierwiastków wymiernych, ale przypadek r=0 trzeba
  osobno sprawdzić bez tej parametryzacji — NIE zrobiono w tej iteracji;
  iter03/zad2 sprawdzał r=0 we włóknach: GB=[1]).
- Wynik: patrz tmp/elim_32003.txt i sekcja „Wynik” poniżej.

## Czego nie zrobiono
- Minorów 4×4 zamiast (A) (redukcja zmiennych g2,g1,g0) — brak czasu.
- Eliminacji nad Q, rugowników, P(s), P(μ).
- Dowód braku stopnia 8 NIE jest kompletny.

## Wynik (13:28)
- **OBLICZENIOWE (mod p):** eliminacja do r daje niezerowy wielomian stopnia 18 zarówno mod 32003,
  jak i mod 65521 (każda ok. 30 s; tmp/elim_32003.txt, tmp/elim_65521.txt). Zatem mod p
  (dla tych p) rozwiązania istnieją co najwyżej nad skończenie wieloma r.
- Rozkład (skrypty/faktor_modp.sage, tmp/faktor_modp.txt):
  mod 32003: 3 czynniki liniowe · (r²+r+1)³ · 3 kubiki;
  mod 65521: 3 liniowe · (r²+r+1)³ (rozkłada się, bo −3 jest resztą) · 3 kubiki.
  Czynnik (r²+r+1)³ jest pozostałością mianownika parametryzacji; nie ma pierwiastków wymiernych.
- Rekonstrukcja wymierna pojedynczych pierwiastków liniowych (skrypty/rekonstr.sage) daje
  niespójne wyniki (67/99 mod 32003, 173/118 mod 65521, pozostałe brak) — HIPOTEZA: nad Q
  część stopnia 3+9 nie ma pierwiastków wymiernych (np. nierozkładalny kubik mający 3 pierwiastki
  mod obu p). To NIE jest dowód.
- Eliminacja nad Q (skrypty/ll_elim_r_Q.sage) — NIE skończyła się w 230 s (tmp/elim_Q.txt).
  wynik patrz plik (jeśli brak linii ELIM — nie skończyła się).

## Wniosek
Dowód braku stopnia 8 **nie jest kompletny**. Następny krok (najtańszy): skoro mod p eliminacja
trwa 30 s, wieloprimowa rekonstrukcja P(r) przez CRT (kilkanaście p) + rekonstrukcja wymierna,
następnie sprawdzenie nad Q (a) wymiernych pierwiastków P_Q i GB włókien nad nimi oraz
(b) certyfikatu przynależności P_Q do ideału (np. lift / NF względem GB nad Q, albo
twierdzenie o „szczęśliwych” liczbach pierwszych). Albo dokończyć eliminację nad Q z dłuższym limitem.
