# iter04/zad1 — przypadek ll: minory 4×4 i GB nad Q(r)

Czas pracy: ok. 12 minut (13:23–13:35), więc tylko część planu.

## Zrobione
1. `skrypty/ll_minory.sage`: (B) rozwiązane liniowo nad Q(s,r,μ) (jak w iter03 `ll_elim.sage`), sol = x0 + t1,t2,t3·jądro.
   Wspólny mianownik parametryzacji: **c·r(r⁴+2r³+3r²+2r+1)·μ² = c·r(r²+r+1)²·μ²** (z wydruku w `tmp/ll_minory.out`).
   Parametryzacja nie działa więc tylko dla r=0 (iter03: GB=[1], brak rozwiązań nad C), dla μ=0 (zdegenerowane) i dla r²+r+1=0 (brak r wymiernych).
2. (A) jest liniowe w (g2,g1,g0). Warunek konieczny istnienia rozwiązania: wszystkie minory 4×4 macierzy 6×4 [v², v, 1, n(q)−u] znikają (15 niezerowych minorów).
   Dodano warunek w·μ·mian·det(b−s a)·det(m2−r m1) = 1. **Nie** dodano jeszcze g2≠0.
3. GB nad Q(r) (ring (0,r)) z timeoutem 230 s — **nie skończyła się** (`tmp/ll_minory.out` zawiera tylko mianownik).
4. Włókna r=2 i r=−2 (`skrypty/ll_minory_wlokno.sage`, `RV=2 sage ...`): GB = {w² + …, s = lin(w), μ = lin(w)}, a t1,t2,t3 są wolne.
   Ideał ma wymiar 3, a wielomian dla w ma niekwadratowy wyróżnik (`skrypty/disc.sage`). Zatem dla r=±2 **brak rozwiązań wymiernych**
   (s, μ niewymierne), nawet bez warunku g2≠0. Uwaga: dla tych (s,μ) minory znikają tożsamościowo w t, czyli jest to rodzina zdegenerowana
   (prawdopodobnie wymusza g2=0 albo kolizję wartości v). To trzeba sprawdzić.

## Wniosek
Dowód **nie jest kompletny**. Otwarte zostają wszystkie r ∈ Q∖{0,2,−2}.
Obserwacja (HIPOTEZA): dla ogólnego r układ minorów ma rozwiązania tylko przy dwóch sprzężonych (s,μ) zależnych od r, z wolnymi t.
Jeśli to samo zachodzi nad Q(r), wystarczy pokazać, że dyskryminanta odpowiedniego wielomianu kwadratowego D(r) nie jest kwadratem
w Q dla żadnego wymiernego r (krzywa y²=D(r)): genus/punkty wymierne. Albo pokazać, że w tej rodzinie g2=0.

## Dla następnego agenta
- Zamiast GB nad Q(r) policz eliminację s,μ przy t generycznych (np. t losowe, liczby całkowite), co daje krzywą w (r,s,μ).
- Dodaj g2≠0: g2 wyznacz z (A) regułą Cramera z jednego niezerowego minora 3×3 i nałóż g2·w'=1.

## Dopisek 13:28
Te same obliczenia (`RV=… sage skrypty/disc.sage`) dla r ∈ {3, −3, 1, −1, 1/2, −1/2} dały ten sam kształt GB:
kwadratowy wielomian w, s i μ liniowe w w, wyróżnik niekwadratowy. Brak rozwiązań wymiernych w tych 8 włóknach (r=±1,±2,±3,±1/2).
Następny krok: wyznaczyć D(r) symbolicznie, np. przez interpolację wyróżników po zrzutowaniu na s albo przez GB w porządku eliminacyjnym
nad Q(r) z wolnymi t ustalonymi losowo (wtedy szybciej). Potem zbadać punkty wymierne krzywej y² = D(r).
Uwaga: skrypt `skrypty/ll_minory_wlokno.sage` czyta r ze zmiennej środowiskowej RV.

## Dopisek 13:31
`skrypty/ll_minory_tstale.sage` liczy GB nad Q(r) z ustalonymi t=(2,−3,5), żeby ominąć wolne parametry. Nie skończyła się przed końcem limitu
(timeout 220 s, `tmp/tstale.out`). Nad Q(r) już sam etap liczenia minorów i GB jest kosztowny. Lepiej spróbować interpolacji po r z włókien:
są szybkie, ok. 20 s każde.
