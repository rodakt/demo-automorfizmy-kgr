# Dziennik eksperymentu

Start: 26.11.2026 12:48

## Etap 0

Znana konstrukcja (dwa odwzorowania trójkątne z interpolacji) zapisana w praca/iter00/baza/.


## Iteracja 01 — plan

Znamy tylko zweryfikowane rozwiązanie bazowe stopnia 25. Planista zauważył, że zewnętrzny trójkąt przechodzi na swój obraz przez liniowe L(x,y)=(-y,x-y) rzędu 3, a wewnętrzny przez L⁻¹, oraz (krótkie sprawdzenie, HIPOTEZA do potwierdzenia) że nie ma niestałych form afinicznych l, l' z l(pᵢ)=l'(qᵢ) — to wyklucza automorfizmy postaci α∘(trójkątne)∘β, a przez tw. Junga–van der Kulka wszystkie stopnie pierwsze. Kandydatem na minimum jest więc stopień 4 (multistopień (2,2)). Zad1: staranny dowód ograniczenia dolnego i rozstrzygnięcie Gröbnerem klasy (2,2). Zad2: konstrukcje z dwoma czynnikami trójkątnymi stopni (2,3)…(3,3), (2,4). Zad3: konstrukcje z trzema czynnikami stopnia 2 (stopień 8) z użyciem symetrii rzędu 3. Kierunki są rozłączne, by równolegle dać i ograniczenie dolne, i poprawę górnego.

## Iteracja 02 — plan

Najlepsze zweryfikowane rozwiązanie ma stopień 9 (iter01/zad2: dwa trójkątne stopnia 3). Iter01 dało ograniczenie dolne deg ≥ 8 (OBLICZENIOWE, przy lemacie literaturowym o stopniu iloczynowym), a analiza słów długości 2 z iter01/zad2 wyklucza dodatkowo multistopnie (2,4) i (4,2). Jedynym otwartym przypadkiem stopnia 8 jest więc (2,2,2); szacowany wymiar tej rodziny nad C to ok. 3, więc kluczowe jest istnienie punktów wymiernych. Planista proponuje redukcję liniową F = α∘T_y(f3)∘T_x(g)∘T_y(f1)∘β (bez afinicznych czynników w środku), która zamienia problem na mały układ (A),(B) — zamiast nieudanego losowania pełnych afinicznych z iter01/zad3. Zad1 szuka konstrukcji stopnia 8 przeszukaniem po formach l, n; zad2 próbuje symbolicznie rozstrzygnąć całą klasę (2,2,2) (dałoby to minimum 9 albo rozwiązanie stopnia 8); zad3 niezależnie sprawdza i spisuje dowód deg ≥ 8.

## Iteracja 03 — plan

Stopień 9 jest ZWERYFIKOWANY (iter01/zad2), a deg ≥ 8 UDOWODNIONE (iter02/zad3, przy twierdzeniach Junga–van der Kulka i lemacie o stopniu). Do rozstrzygnięcia minimum brakuje tylko multistopnia (2,2,2): iter02/zad2 wykluczyło przypadki ly, yl, yy (GB = [1]), a ogólny przypadek ll (l=x+sy, n=μ(x+ry)) nie skończył się w czasie. Iter02/zad1 przeszukało tylko siatkę parametrów, bez rozstrzygnięcia. Zad1 atakuje ll przez ręczną eliminację: (B) jest liniowe w zmiennych, a (A) daje minory. Zad2 rozstrzyga ll inaczej: GB modularny jako szybki test, modStd nad Q i szukanie punktów wymiernych. Zad3 sprawdza redukcję do α∘T_y∘T_x∘T_y∘β i normalizacje oraz powtarza ly/yl/yy bez normalizacji, bo bez tego wynik negatywny nie byłby dowodem. Wszystkie trzy zadania celują w zamknięcie pytania „8 czy 9”.

## Iteracja 04 — plan

Stopień 9 jest ZWERYFIKOWANY, a deg ≥ 8 UDOWODNIONE (przy JvdK). Redukcja i normalizacje dla (2,2,2) są sprawdzone, przypadki ly/yl/yy wykluczone, otwarty jest tylko przypadek ll. Wszystkie sprawdzone włókna ll są puste, ale pełne bazy Gröbnera nie kończyły się w czasie. Nowy pomysł: (A) jest liniowe w (g2,g1,g0), a (B) w 9 innych niewiadomych. Podwójna eliminacja liniowa daje układ minorów 4×4 w 6 zmiennych (s,r,μ,t1,t2,t3). Zad1 rozstrzyga go nad Q(r) z certyfikatem i analizą mianowników. Zad2 niezależnie szuka wielomianu eliminacyjnego P(r) i sprawdza włókna nad jego wymiernymi pierwiastkami. Zad3 spisuje i krytycznie sprawdza cały łańcuch dowodu deg ≥ 9 dla raportu, z jawnie zaznaczoną luką ll. To prawdopodobnie ostatnia iteracja obliczeniowa, więc wszystkie trzy zadania celują w zamknięcie pytania „8 czy 9”.

## Raport — wersja końcowa

Napisano sekcje metody, przebiegu, wniosków, streszczenie i literaturę: stopień 9 jest ZWERYFIKOWANY, a deg ≥ 8 UDOWODNIONE (przy JvdK i lemacie o stopniu). Minimum 9 pozostaje HIPOTEZĄ, bo przypadek ll klasy (2,2,2) nie został rozstrzygnięty.
