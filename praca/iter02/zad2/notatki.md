# iter02/zad2 — klasa (2,2,2)

Czas pracy: ~11 minut (13:02–13:13), więc tylko jedno podejście obliczeniowe.

## Parametryzacja (skrypty/k222.sage, argument przypadku ll|ly|yl|yy)
F = α∘T_y(f3)∘T_x(g)∘T_y(f1)∘β (redukcja z zadanie.md; NIE sprawdzałem jej samodzielnie
szczegółowo — przyjęta z iter01/zad2 i zadanie.md).
- β=(l,l'), l = x+s·y (przypadek „l”) albo l = y (przypadek „y”), l' = a·x+b·y (bez stałej);
- u = l(p), v = l'(p) + u² + a1·u  (f1 unormowane: współczynnik wiodący 1, bez stałej);
- α⁻¹=(n,m): n = μ(x+r·y) albo n = μ·y (skala μ zostawiona jako niewiadoma, bez stałej), m = m1x+m2y+m0;
- g = g2 v²+g1 v+g0, f3 = h2 w²+h1 w+h0 (pełne);
- warunek: w·μ·g2·h2·det β·det α⁻¹ = 1.
Uzasadnienie normalizacji (szkic, do sprawdzenia):
- stała w l: przesunięcie u o c zmienia f1 (przeliczenie), stałą l' oraz g0 — pochłonięte;
- skala l: dzieląc (A) przez λ, g/λ i n/λ są znów dowolne — dlatego skala n (μ) zostaje niewiadoma;
- stała w n: pochłonięta przez g0 i h0/m0;
- skala i przesunięcie v (v ↦ κv + c): zmienia l', f1, g, f3, m zgodnie — pozwala dać f1 wiodący 1
  i l' bez stałej (stała f1 przechodzi w stałą l').
UWAGA: przypadek „l = y” powinien formalnie być l = λy; po podzieleniu jak wyżej to samo — OK.
Przypadek n = μy: n proporcjonalne do y, μ niewiadoma — OK.

## Wyniki (tmp/out_*.txt)
- ly, yl, yy: baza Gröbnera = [1] ⇒ brak rozwiązań nad C (OBLICZENIOWE, przy powyższych normalizacjach).
- ll (l=x+sy, n=μ(x+ry), ogólny): timeout 300 s, brak wyniku.

## Do zrobienia (następna iteracja)
- Przypadek ll: wyeliminować ręcznie zmienne liniowe (B jest liniowe w a,b,a1?? — nie: v zawiera u²,
  ale (B) przy ustalonych s,r,μ jest liniowe w a,b,a1,h*,m*), podstawić do (A), potem GB w s,r,μ,g*.
  Ewentualnie rozbić na podprzypadki/użyć msolve lub kolejności eliminacyjnej.
- Niezależnie sprawdzić redukcję podwójnych warstw i normalizacje.
- ll ponownie z singular:slimgb (skrypty/k222_slim.sage): timeout 220 s, brak wyniku.
