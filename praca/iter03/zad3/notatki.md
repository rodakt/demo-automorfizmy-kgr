# iter03/zad3 — kontrola redukcji (2,2,2), normalizacji; ly/yl/yy bez normalizacji

Czas: 13:13–13:23.

## (1) Redukcja do postaci α∘T_y(f3)∘T_x(g)∘T_y(f1)∘β — UDOWODNIONE (przy Jung–van der Kulk nad Q)
Oznaczenia: J = {(x,y)↦(αx+β, γy+f(x))}, B = Aff∩J, σ=(y,x). Słowo zredukowane multistopnia (2,2,2):
F = a0 j1 a1 j2 a2 j3 a3, j_i ∈ J∖B, deg j_i=2, a1,a2 ∈ Aff∖B, a0,a3 ∈ Aff.
- Bruhat dla grupy afinicznej: Aff = B ⊔ BσB (translacje leżą w B, a GL2 = B ⊔ BσB dla B dolnotrójkątnej). Więc a_k = c_k σ d_k, c_k,d_k ∈ B.
- F = a0 (j1c1) σ (d1 j2 c2) σ (d2 j3) a3; nawiasy j1':=j1c1, j2':=d1j2c2, j3':=d2j3 są w J∖B (B podgrupa), stopnia 2.
- σ j σ dla j=(αx+β, γy+f(x)) to (γx+f(y), αy+β) = T_x(g)∘D, D=(γx, αy+β) diagonalne afiniczne, g(t)=f((t−β)/α), deg g = 2.
  Zatem F = a0 j1' T_x(g) (D j3') a3, D j3' ∈ J∖B.
- Każde j ∈ J∖B stopnia 2: j = e∘T_y(f) = T_y(f')∘e' z e,e' ∈ B (diagonalne+translacja), deg f = deg f' = 2.
  j1' = e1 T_y(f3), D j3' = T_y(f1) e3 ⇒ F = (a0 e1) T_y(f3) T_x(g) T_y(f1) (e3 a3) = α T_y(f3) T_x(g) T_y(f1) β.
- Kolejność T_x,T_y,T_x nie daje nic nowego: σ T_y T_x T_y σ = T_x T_y T_x, a σ wchłania się w α, β. (Zresztą wyżej nie wybieraliśmy kolejności — wynika z J.)
Luka: tylko założenie literaturowe (JvdK nad dowolnym ciałem + jednoznaczność multistopnia i deg = iloczyn), jak w iter02/zad3.

## (2) Normalizacje z iter02/zad2 — sprawdzone, POPRAWNE (UDOWODNIONE, szkic poniżej)
Swobody zapisu: (a) wstawienie D D⁻¹, D = (λx+c, κy+e) — D przechodzi przez T_y, T_x (zmieniając f-y na wielomiany tego samego stopnia) aż do α lub β; daje α↦αD, β↦D⁻¹β: 4 parametry łącznie (JEDNO D, nie po jednym na każde miejsce, bo D wstawione gdziekolwiek przepycha się do brzegu).
(b) elementy (x, y+δx+ε) są wchłaniane przez T_y(·) (część liniowa f), (x+δy+ε, y) przez T_x(g).
- l bez stałej i skali (x+sy lub y): używa λ, c z D. Przypadek l ∝ y: l=λy+c → y. OK.
- l' bez stałej, f1 = u²+a1u: κ i e z D (stała l' i f1 sumują się w jedną stałą v, e ją zabija; κ daje wiodący 1). Zachowanie a1 i pełnego l' to nadmiar parametrów, nie strata. OK.
- n bez stałej: translacja (x+d,y) wstawiona między T_y(f3) a T_x(g) — z prawej wchłania się w g0, z lewej przechodzi przez T_y(f3) (zmiana f3) do α. To swoboda niezależna od D. OK.
- Skala n: NIE można jej usuwać razem ze skalą l (skalowanie x między T_x(g) i T_y(f1) przechodzi przez T_y(f1) do β i zmienia skalę l). Skrypt usuwa skalę l, a μ zostawia jako niewiadomą — POPRAWNIE, żaden stopień swobody nie ginie.
- m pełne, g, f3 pełne, warunek det≠0 i g2,h2≠0 przez zmienną w. OK.

## (3) Obliczenia bez normalizacji — skrypty/k222_pelne.sage (OBLICZENIOWE)
Niewiadome: l=λ(x+sy)+c lub λy+c; l'=ax+by+e; f1=k2u²+k1u+k0; g, f3 pełne; n=μ(x+ry)+d lub μy+d; m=m1x+m2y+m0;
w·k2·g2·h2·detβ·detα⁻¹=1. Baza Gröbnera nad Q (Singular przez Sage), timeout 240 s. Wyniki w tmp/out_*.txt:
- yl: GB = [1] (brak rozwiązań nad C) — po ~1 min.
- yy: GB = [1] — po <45 s.
- ly: TIMEOUT 240 s (exit 124), brak wyniku. Wersja z normalizacjami (iter02/zad2) dała [1], a normalizacje uznaję za poprawne (2), więc ly jest wykluczony, ale tylko przez tamten rachunek, bez niezależnego potwierdzenia.

## Wniosek
Łańcuch „brak (2,2,2) ⇒ stopień ≥ 9” jest kompletny poza przypadkiem ll (przy założeniu JvdK i lematu o stopniu z iter02/zad3).
Etykieta: OBLICZENIOWE (część rachunkowa) + UDOWODNIONE (redukcja, normalizacje).

## Czego nie zdążono
- ly bez normalizacji: można przyspieszyć, dodając tylko część normalizacji (np. c=0, k0=0, e=0), albo dłuższy timeout/slimgb.
- Przypadek ll (robią go inni).
- ly z c=e=k0=0 (skale niewiadome), skrypty/k222_ly_bezstalych.sage: przerwane po ~2 min bez wyniku (tmp/out_ly2.txt puste).
