# Łańcuch dowodu: deg F ≥ 9 (z luką: przypadek ll klasy (2,2,2))

Iteracja 04, zad3. Dokument zbiera wyniki iter01–iter03 w jeden łańcuch. Twierdzenie docelowe:

> Każdy automorfizm wielomianowy F płaszczyzny Q² z F(p_i)=q_i (i=1..6, dane z zadanie.json) ma deg F ≥ 9,
> **o ile** przypadek ll klasy (2,2,2) jest pusty.
> Status całości: UDOWODNIONE/OBLICZENIOWE warunkowo; bezwarunkowe „≥ 9” to nadal **HIPOTEZA** (brakuje ll).
> Górne ograniczenie: stopień 9 jest **ZWERYFIKOWANY** (praca/iter01/zad2/rozwiazanie_st9.json; ponownie
> sprawdzony w tej iteracji: tmp/verify_st9.txt, "ok": true, "stopien": 9).

## (a) Założenia literaturowe (przyjmowane bez dowodu)
1. **Tw. Junga–van der Kulka** (van der Kulk 1953, dowolne ciało k): Aut k[x,y] = Aff *_B J — iloczyn
   amalgamowany grupy afinicznej Aff i grupy de Jonquières'a J = {(αx+β, γy+f(x)) : αγ≠0} nad ich
   przekrojem B = Aff ∩ J. Każdy element nieafiniczny ma zapis zredukowany
   F = a0 j1 a1 j2 … a_{k-1} j_k a_k, j_i ∈ J∖B, a_1..a_{k-1} ∈ Aff∖B, a0, a_k ∈ Aff.
2. **Lemat o stopniu (multistopniu)**: ciąg (deg j_1,…,deg j_k) (multistopień) nie zależy od wyboru zapisu
   zredukowanego, deg j_i ≥ 2 i deg F = ∏ deg j_i (np. Friedland–Milnor 1989, Furter; standardowy wniosek
   z JvdK — stopień „mnoży się” w słowach zredukowanych).
Etykieta: założenia literaturowe (nie sprawdzane w eksperymencie; brzmienie wg iter02/zad3/notatki.md).

## (b) Lista multistopni i wykluczenie stopni ≤ 8 poza (2,2,2)
- **Kompletność listy** (UDOWODNIONE, elementarne; odtworzone skryptem skrypty/kontrola_formy.py →
  tmp/kontrola_formy.txt): uporządkowane rozkłady n na czynniki ≥ 2:
  2:(2); 3:(3); 4:(4),(2,2); 5:(5); 6:(6),(2,3),(3,2); 7:(7); 8:(8),(2,4),(4,2),(2,2,2). Lista pełna.
- **Długość 0 i 1** (UDOWODNIONE + OBLICZENIOWE): jeśli F afiniczne albo F = α∘j∘β, j ∈ J, to po
  przekształceniu j=e∘T_y(f) pierwsza współrzędna α⁻¹∘F jest równa pierwszej współrzędnej e∘β —
  forma afiniczna. Zatem l := (e∘β)_1, l' := (α⁻¹)_1 są niestałe (α, β, e odwracalne) i l(p_i)=l'(q_i).
  Takich form brak: macierz [p_x, p_y, 1, −q_x, −q_y] (6×5) ma rząd 5 (iter01/zad1/skrypty/formy_afiniczne.py,
  iter02/zad3/skrypty/kontrola.py, ponownie tu: skrypty/kontrola_formy.py). Kontrola krytyczna: argument
  jest poprawny — wymaga tylko, by l, l' były niestałe, co wynika z odwracalności α, β, e. Wyklucza
  stopnie 1 i wszystkie multistopnie (n) — w tym (2),(3),(4),(5),(6),(7),(8).
- **Długość 2: (2,2),(2,3),(3,2),(2,4),(4,2)** (UDOWODNIONE z rachunkiem OBLICZENIOWYM): słowo α∘t1∘t2∘β
  (po wchłonięciu a1 przez Bruhat jak w (c)); jeśli któryś czynnik ma stopień 2, warunki są liniowe przy
  ustalonych formach i rozwiązalność wymaga zerowania wyznacznika −1296(a²+ab+b²) (oraz symetrycznie p↔q),
  który nie ma niezerowych rozwiązań wymiernych (ani rzeczywistych). Pliki: iter01/zad2/skrypty/afiniczne.sage,
  iter02/zad3/skrypty/kontrola.py, tmp/kontrola_wynik.txt. Niezależnie: GB dla (2,2), (2,3), (3,2):
  iter01/zad1/skrypty/st4.sage, st6.sage (powtórzone w iter02/zad3/tmp/st4_rerun.txt, st6_rerun.txt).
  (2,4),(4,2) mają czynnik stopnia 2, więc są wykluczone tym samym argumentem.
- Wniosek: deg F ≥ 8 (UDOWODNIONE modulo (a) i obliczenia wyżej), a stopień 8 może mieć tylko multistopień (2,2,2).

## (c) Redukcja (2,2,2) i normalizacje (iter03/zad3/notatki.md)
- UDOWODNIONE (modulo (a)): każde słowo (2,2,2) ma postać F = α∘T_y(f3)∘T_x(g)∘T_y(f1)∘β, deg f1=deg g=deg f3=2
  (rozkład Bruhata Aff = B ⊔ BσB, sprzężenie σ J σ, wchłanianie elementów B).
- Równania: l := β_1, l' := β_2, n := (α⁻¹)_1, m := (α⁻¹)_2; układ (A),(B) z iter02/zad2/notatki.md i k222.sage.
- Normalizacje (UDOWODNIONE, iter03/zad3): l ∈ {x+sy, y} (usunięta skala i stała l), l' bez stałej,
  f1 = u²+a1u, n ∈ {μ(x+ry), μy} bez stałej, **μ pozostaje niewiadomą**. Kontrola przypadków
  zdegenerowanych: każda niestała forma liniowa jest proporcjonalna do x+sy (s∈Q) albo do y — podział na
  4 przypadki ll, ly, yl, yy jest wyczerpujący; warunki niezdegenerowania (det α, det β, wiodące
  współczynniki ≠ 0) są wymuszone zmienną w, więc nie usuwają rozwiązań prawdziwych. Nie znalazłem
  zgubionego przypadku. Uwaga: iter03/zad3 sprawdziło, że skala n nie może być usunięta razem ze skalą l —
  skrypt tego nie robi.

## (d) Przypadki
- **ly** (l=x+sy, n=μy): GB=[1] nad Q z normalizacjami (iter02/zad2/skrypty/k222.sage). OBLICZENIOWE.
  Bez normalizacji: timeout (iter03/zad3) — brak niezależnego potwierdzenia.
- **yl**, **yy**: GB=[1] z normalizacjami (iter02/zad2) i bez normalizacji (iter03/zad3/skrypty/k222_pelne.sage). OBLICZENIOWE.
- **ll** (l=x+sy, n=μ(x+ry)): **OTWARTY**. Częściowo: r=0 → GB=[1] (iter03/zad1/skrypty/ll_r0.sage);
  121 par (s,r) i 48 wartości r, 6 wartości s → GB=[1] (iter03/zad2); GB nad GF(p)(r) = [1] dla p=32003, 65521
  (to nie jest dowód nad Q: wynik mod p dla ogólnego r nie wyklucza skończenie wielu r wymiernych/nad Q).
  Pełna GB nad Q nie skończyła się. Status: HIPOTEZA (wspierana obliczeniowo), liczona w iter04/zad1, zad2.

## Luki (wprost)
1. Przypadek ll — główna luka.
2. Założenia literaturowe (a) nie są sprawdzane; poprawne brzmienie lematu o stopniu należy zacytować w raporcie z konkretnym źródłem.
3. Przypadek ly opiera się na jednym rachunku (z normalizacjami); niezależnej powtórki bez normalizacji brak.
4. Argument długości 2 (wyznacznik −1296(a²+ab+b²)) sprawdzono rachunkowo dwukrotnie (iter01/zad2, iter02/zad3);
   w tej iteracji nie powtarzałem go (brak czasu).

Wniosek dla raportu: „najniższy znaleziony stopień = 9 (ZWERYFIKOWANE); deg ≥ 8 UDOWODNIONE (modulo JvdK
i lemat o stopniu, z rachunkami OBLICZENIOWYMI); deg ≥ 9 — HIPOTEZA, zredukowana do pustości przypadku ll”.
