# iter02/zad3 — kontrola i spisanie dowodu deg F ≥ 8

## Obliczenia kontrolne (własny skrypt `skrypty/kontrola.py`, sympy, dokładnie nad Q; wynik `tmp/kontrola_wynik.txt`)
- (i) rząd macierzy 6×5 o wierszach [x_i, y_i, 1, −qx_i, −qy_i] = 5, jądro trywialne.
  Zatem jeśli l = ax+by+c, l' = dx+ey+e' i l(p_i) = l'(q_i) dla i=1..6, to a=b=d=e=0 (formy stałe).
  **OBLICZENIOWE** — zgodne z iter01 (afiniczne.sage, formy_afiniczne.py).
- (iv) det macierzy 6×6 [(a x+b y)², x, y, 1, −qx, −qy] (punkty p, druga część q) = −1296(a²+ab+b²);
  to samo z zamienionymi rolami p↔q. **OBLICZENIOWE** — identyczne z iter01/zad2/st6.sage.
  a²+ab+b² = (a+b/2)² + 3b²/4 > 0 dla (a,b) ≠ (0,0) (nad Q i nad R).
- Ponowne uruchomienie iter01/zad1/st4.sage, st6.sage z timeout 300 s: wyjście w `tmp/st4_rerun.txt`, `tmp/st6_rerun.txt`
  (patrz koniec pliku — czy zdążyło). Stary wynik st4: przypadek (0,0) daje ideał z 169w²+22w+1
  (wyróżnik 22²−4·169 < 0, brak punktów wymiernych i rzeczywistych), reszta baza [1]; st6: wszystkie bazy [1].
  Te przeliczenia są tylko dodatkowym potwierdzeniem; dowód poniżej z nich nie korzysta (wystarcza (iv)).

## Dowód: każdy automorfizm F z F(p_i)=q_i ma deg F ≥ 8

Oznaczenia: Aff — automorfizmy afiniczne, J — automorfizmy de Jonquières (x,y) ↦ (ax+b, cy+f(x)), B = Aff ∩ J.

**Fakt L1 (literatura, dowolne ciało k, w szczególności Q).** Jung (1942, char 0) i van der Kulk (1953, dowolna
charakterystyka): Aut(k[x,y]) = Aff *_B J (iloczyn wolny z amalgamacją). Zatem każdy F ∉ Aff ma postać
zredukowaną F = α₀ j₁ α₁ j₂ … j_k α_k, j_i ∈ J∖B, α_i ∈ Aff∖B dla 0<i<k (α₀, α_k dowolne afiniczne);
k jest jednoznaczne, multistopień (deg j₁,…,deg j_k) też.
**Fakt L2 (lemat o stopniu).** Dla takiego słowa deg F = ∏ deg j_i (każdy deg j_i ≥ 2). Friedland–Milnor 1989
(Ergodic Theory Dynam. Systems 9) — tam nad R/C, ale dowód (śledzenie form wiodących) jest czysto algebraiczny
i działa nad dowolnym ciałem; zob. też van den Essen, *Polynomial Automorphisms…* (Birkhäuser 2000), rozdz. 5,
oraz Furter (multistopień). Status: założenie literaturowe, standardowe.

**Krok 1 (k=0).** F afiniczne: biorąc
l = x∘F (niestała forma afiniczna) i l' = x, mamy l(p_i) = l'(q_i) — sprzeczne z (i). **UDOWODNIONE** (mod. OBLICZ. (i)).

**Krok 2 (k=1).** F = α j β, j = (ax+b, cy+f(x)). Wtedy x∘(α⁻¹∘F) = (a·x+b)∘β jest afiniczna niestała,
więc l := x∘β, l' := x∘α⁻¹ spełniają a·l(p_i)+b = l'(q_i) — sprzeczne z (i). Zatem wszystkie multistopnie
długości 1 (dowolny stopień) wykluczone. **UDOWODNIONE** (mod. (i)).

**Krok 3 (k=2, redukcja).** F = α j₁ a j₂ β, a ∈ Aff∖B. Rozkład Bruhata: GL₂ = B₂ ∪ B₂σB₂ (σ=(y,x)),
translacje leżą w B, więc Aff = B ∪ BσB i a = b₁σb₂ (a ∉ B). B·J·B = J, więc b₁,b₂ wchłaniamy:
F = α j₁ σ j₂ β, a σ j₁ σ jest trójkątne „zmieniające x”. Po wchłonięciu części afinicznych j-ów do α, β:
F = α' ∘ T_x(g) ∘ T_y(f) ∘ β', T_y(f)=(x, y+f(x)), T_x(g)=(x+g(y), y), deg f = deg j₂, deg g = deg j₁.
**UDOWODNIONE** (zgodne z redukcją iter01/zad2, która rozważała ogólne a i wykluczała c₂=0 przez (i)).

**Krok 4 (k=2, deg f ≤ 2 lub deg g ≤ 2 niemożliwe).** Niech β'=(l,l''), α'⁻¹=(n,m). Druga współrzędna:
l''(p_i) + f(l(p_i)) = m(q_i). Dla f = f₂t²+f₁t+f₀, l = ax+by+c: f(l) = f₂(ax+by)² + (wyrazy afiniczne),
które z l'' i stałą m wchłania się w kolumny x, y, 1. Otrzymujemy jednorodny układ 6×6 w niewiadomych
(f₂, 3 współczynniki formy afinicznej na p, 2 współczynniki liniowe m) z macierzą o wyznaczniku
−1296(a²+ab+b²) ≠ 0 (bo l niestała ⇒ (a,b)≠0). Stąd liniowa część m = 0, czyli m stała — sprzeczność z
odwracalnością α'. Symetrycznie dla g (pierwsza współrzędna, n(q_i) = l(p_i) + g(m(q_i)), role p↔q, ten sam
wyznacznik). Zatem w każdym słowie długości 2: deg j₁ ≥ 3 i deg j₂ ≥ 3. **UDOWODNIONE** (mod. OBLICZ. (iv)).
Przypadek f₂=0 (stopień ≤1) to zwykła zależność afiniczna — też wykluczona tym samym wyznacznikiem (oraz przez (i)).

**Krok 5 (wyliczanka).** deg F = ∏ d_i, d_i ≥ 2. Multistopnie o iloczynie ≤ 7: (d) dla d=2..7, (2,2), (2,3), (3,2)
— wykluczone krokami 2 i 4; stopień 1 — krokiem 1. Iloczyn = 8: (8), (2,4), (4,2), (2,2,2) (rozkłady 8=2·4=4·2=2·2·2;
długość ≥4 daje ≥16) — (8) wykluczone krokiem 2, (2,4),(4,2) krokiem 4. **UDOWODNIONE.**

**Wniosek.** deg F ≥ 8 dla każdego automorfizmu wielomianowego nad Q z F(p_i)=q_i
(**UDOWODNIONE** przy założeniu faktów literaturowych L1, L2 i obliczeń (i), (iv)). Najlepsze ZWERYFIKOWANE: stopień 9.
Do wniosku „minimum = 9” brakuje **wyłącznie** wykluczenia multistopnia (2,2,2), tzn. słów
α₀ j₁ α₁ j₂ α₂ j₃ α₃ z deg j_i = 2, α₁,α₂ ∈ Aff∖B (nad Q). Uwaga: krok 4 nie przenosi się wprost na (2,2,2),
bo środkowe odwzorowanie nie jest związane bezpośrednio z punktami p ani q.

## Znalezione błędy
Żadnych błędów w łańcuchu nie znaleziono. Drobna uwaga: L2 w pracy Friedlanda–Milnora sformułowano nad R/C;
nad Q trzeba powołać się na wersję ogólną (dowód identyczny) — odnotować w raporcie.

## Wynik ponownego uruchomienia (13:04)
st4.sage i st6.sage zakończyły się (EXIT 0) w < 1 min; wyjście identyczne z zapisanymi
iter01/zad1/skrypty/st4_wynik.txt i st6_wynik.txt (diff pusty). Potwierdza niezależnie wykluczenie (2,2),(2,3),(3,2).

## Czego nie zrobiono
Nie badano (2,2,2). Nie sprawdzano dokładnych numerów twierdzeń w monografii van den Essena (brak dostępu) —
redaktor powinien zacytować: Jung, J. reine angew. Math. 184 (1942); van der Kulk, Nieuw Arch. Wisk. (3) 1 (1953);
Friedland–Milnor, Ergodic Theory Dynam. Systems 9 (1989) 67–99.
