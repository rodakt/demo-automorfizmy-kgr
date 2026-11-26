# iter04/zad3 — spisanie łańcucha dowodu deg ≥ 9 (z luką ll)

Czas: 13:23–13:26 (bardzo mało czasu, ok. 12 min).

Zrobione:
- Przeczytano wynik.json iter01–iter03 oraz notatki iter03/zad3. Główny dokument: **dowod.md**.
- verify.py na iter01/zad2/rozwiazanie_st9.json: ok, stopień 9 (tmp/verify_st9.txt).
- skrypty/kontrola_formy.py (sympy): rząd macierzy [p_x,p_y,1,−q_x,−q_y] = 5, więc brak niestałych
  form l, l' z l(p_i)=l'(q_i); wypisuje wszystkie multistopnie o iloczynie 2..8 (tmp/kontrola_formy.txt).
  Lista dla 8: (2,2,2),(2,4),(4,2),(8) — kompletna.
- Kontrola krytyczna: argument form afinicznych poprawnie wyklucza długość 0 i 1 (pierwsza współrzędna
  α⁻¹∘F jest afiniczna dla F=α∘e∘T_y(f)∘β). (2,4),(4,2) wykluczone argumentem „czynnik stopnia 2 w słowie
  długości 2” (iter01/zad2). Podział ll/ly/yl/yy wyczerpujący; nie znalazłem zgubionych przypadków zdegenerowanych.

Luki: ll (główna); założenia literaturowe bez konkretnego cytatu; ly bez niezależnej powtórki bez normalizacji;
wyznacznika −1296(a²+ab+b²) nie powtarzałem w tej iteracji.
Uwaga redakcyjna: GB=[1] nad GF(p)(r) nie wyklucza skończenie wielu r — nie wolno tego przedstawiać jako dowodu nad Q.
