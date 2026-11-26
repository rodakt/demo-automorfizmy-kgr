# iter03/zad2 — przypadek ll klasy (2,2,2): GB modularny, włókna

Układ: identyczny z `praca/iter02/zad2/skrypty/k222.sage ll` (l = x+s·y, n = μ(x+r·y), równania (A),(B)
dla 6 punktów, plus w·μ·g2·h2·det β·det α − 1 = 0). Sage + Singular, dokładnie nad Q.

## Co zrobiono
1. **Pełna GB mod p** (32003, 65521, 2^31−1; zmienne liniowe a,b,a1,g0,h0,m* pierwsze, degrevlex),
   `skrypty/ll_mod.sage p std` — **nie skończyła się w 200 s** (tmp/mod_*.txt puste). Także nad Q
   (std i slimgb, 230 s) — bez wyniku. Wniosek: trudność nie wynika ze wzrostu współczynników
   nad Q, tylko z samej struktury (wysoki stopień regularności przy wolnych s, r, μ).
2. **Włókna (s, r) ustalone**: `skrypty/ll_wlokna.sage` — 121 par (s,r) ∈ {0,±1,±2,±1/2,±3,±1/3}²:
   **wszystkie dają GB = [1] nad Q, każda w < 0,1 s** (tmp/wlokna.txt).
3. **Włókna po r (s wolne)**: `skrypty/ll_wlokna_r.sage 0,1,-1,2,-1/2,1/3,5/7,-4/9` — wszystkie [1],
   natychmiast (tmp/wlokna_r.txt).
4. **Włókna po s (r wolne)**: `skrypty/ll_wlokna_s.sage 0,1,-1,2,1/2,-3` — wszystkie [1] (tmp/wlokna_s.txt).
5. **Włókna po μ (r, s wolne)**: μ = 1, −1: timeout 25 s. Czyli trudny jest układ z wolnymi
   OBIEMA zmiennymi r, s; ustalenie jednej z nich (r lub s) czyni go trywialnym.
6. Próby generycznego włókna: GB nad Q(r) (`skrypty/ll_frac.sage`) i porządek blokowy z r w osobnym
   bloku (`skrypty/ll_blok.sage 0|32003`) — uruchomione z timeout 180 s; wynik w tmp/frac.txt,
   tmp/blok_*.txt (patrz niżej, sekcja „stan końcowy”).

## Wnioski (z etykietami)
- OBLICZENIOWE: dla każdego z 8 wymienionych r (oraz 6 wymienionych s) przypadek ll nie ma rozwiązań
  nawet nad C. To NIE wyklucza innych wartości r.
- HIPOTEZA (silna przesłanka): przypadek ll nie ma rozwiązań dla żadnego r, a więc (przy redukcji z
  iter02/zad2) klasa (2,2,2) nie ma rozwiązań i stopień 8 jest nieosiągalny ⇒ najniższy stopień = 9.
  Brak dowodu — pełna GB nie została policzona ani mod p, ani nad Q.
- Nie znaleziono żadnego rozwiązania stopnia 8.

## Sugestie dla następnego agenta
- Skoro włókno po r jest natychmiastowe, liczyć GB nad Q(r) (albo GF(p)(r)) z zapisem śladu: jeśli
  generyczne włókno = [1], to rozwiązania mogą istnieć tylko dla r będących pierwiastkami
  mianowników/współczynników wiodących użytych w obliczeniu (comprehensive Gröbner / ślad
  przez `lift`): wyrazić 1 = Σ c_i(r)·f_i z c_i ∈ Q(r)[…]; zbiór złych r = zera mianowników c_i;
  dla nich (skończenie wielu, algebraicznych) sprawdzić osobno. To daje dowód OBLICZENIOWY nad C.
- Alternatywnie: interpolacja po r — dla r = r_0 policzyć certyfikat 1 = Σ c_i f_i i odtworzyć
  zależność wymierną od r.
- Pamiętać, że r może być algebraiczne niewymierne tylko jeśli dopuszczamy C; nad Q wystarczą
  wymierne r, ale zbiór „złych” r trzeba i tak wyznaczyć.

## Stan końcowy (13:19)
- **GB nad GF(p)(r) = [1]** dla p = 32003 (9 s) i p = 65521 (11 s): `skrypty/ll_frac_p.sage`,
  `skrypty/ll_frac_p65521.sage`; wyniki tmp/frac_p*.txt. Czyli mod p generyczne włókno po r jest
  puste (rozwiązania mod p tylko dla skończenie wielu r). Etykieta: OBLICZENIOWE dla rachunku mod p,
  HIPOTEZA w odniesieniu do Q.
- GB nad Q(r) (`skrypty/ll_frac.sage`), porządek blokowy (`ll_blok.sage`) i pełne GB mod p / nad Q
  (`ll_mod.sage`) — timeout 180–230 s, bez wyniku.
- **Najbardziej obiecujący następny krok**: GB nad Q(r) przez modStd/rekonstrukcję wymierną albo
  certyfikat 1 = Σ c_i(r) f_i liczony mod p i podnoszony; potem zbadać skończony zbiór złych r
  (zera mianowników / współczynników wiodących) — np. GB z r jako zmienną po dodaniu równania
  „mianownik(r) = 0”. To dałoby wynik OBLICZENIOWY nad Q dla całego przypadku ll.
