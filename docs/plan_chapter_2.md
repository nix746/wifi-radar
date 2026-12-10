# Plan Redakcji Rozdziału 2: Radar pasywny

Dokument stanowi kompletny, śledzony plan pisania **Rozdziału 2** pracy dyplomowej (plik źródłowy: [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex), tytuł rozdziału: **`2. Radar pasywny`**, etykieta: `\label{sec:passive_radar}`).

> [!IMPORTANT]
> **Kontekst aktualnej struktury pracy ([`thesis/main.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/main.tex) oraz [`docs/plan_structure_migration.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_structure_migration.md)):**
> Praca ma układ czterech rozdziałów numerowanych, poprzedzonych nienumerowanym Wstępem ([`03_introduction.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/03_introduction.tex)) i zwieńczonych nienumerowanymi Wnioskami końcowymi ([`50_conclusion.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/50_conclusion.tex)), Literaturą ([`bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib), 14 pozycji), Spisem rysunków oraz Spisem tabel (bez Dodatków w `main.tex`):
> - **Rozdział 1: Sygnał 802.11** ([`10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex), podrozdziały `1.1–1.2`) — zrealizowany i udokumentowany w osobnym planie [`docs/plan_chapter_1.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_1.md).
> - **Rozdział 2: Radar pasywny** ([`20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex), podrozdziały `2.1–2.5`) — **przedmiot niniejszego planu**. Wszystkie istniejące w szkielecie etykiety `\label{sec:passive_radar}` i `\label{subsec:...}` zostają zachowane, ponieważ odwołują się do nich napisane już Rozdziały 1 i 3.
> - **Rozdział 3: Opis oprogramowania** ([`30_radar_implementation.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/30_radar_implementation.tex), podrozdziały `3.1–3.6`) — zrealizowany według [`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md).
> - **Rozdział 4: Opis eksperymentów** ([`40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), podrozdziały `4.1–4.6`: eksperymenty E1–E5, SIM-6, SIM-7).

---

## 1. Tablica Śledzenia Postępów Redakcji

| Podrozdział | Tytuł docelowy (zgodny z `20_passive_radar.tex`) | Etykieta `\label` | Limit stron | Rysunki / Tabele | Równania | Status weryfikacji wzorów | Status redakcji |
| :---: | :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| **2.1** | Geometria układu i bilans mocy | `subsec:pbr_fundamentals` | 1,5–2,0 str. (ze wstępem) | 1 rys. (`fig:channel_model`), 0 tab. | 4 | [x] Zweryfikowane w PDF | [x] Napisany |
| **2.2** | Estymacja odpowiedzi kanału | `subsec:channel_estimation` | 1,5–2,0 str. | 0 rys., 1 tab. (`tab:cfr_estimators`) | ~4–5 | [ ] Do weryfikacji w PDF | [ ] Do napisania |
| **2.3** | Tłumienie ech stałych i luka DC | `subsec:clutter_filtering` | 1,2–1,5 str. | 0 rys., 0 tab. | ~2–3 | [ ] Do weryfikacji w PDF | [ ] Do napisania |
| **2.4** | Mapa odległość–prędkość | `subsec:range_doppler_map` | 1,5 str. | 0 rys., 1 tab. (`tab:window_functions`) | ~4–5 | [ ] Do weryfikacji w PDF | [ ] Do napisania |
| **2.5** | Detekcja CFAR i ekstrakcja celów | `subsec:target_detection_extraction` | 1,5–2,0 str. | 0 rys., 0–1 tab. (opc. `tab:stc_comparison`) | ~7–8 | [ ] Do weryfikacji w PDF | [ ] Do napisania |
| **SUMA** | **Rozdział 2 (całość)** | `sec:passive_radar` | **7,5–9,0 str.** | **1+ rys., 2–3 tab.** | **~21–24** | **1/5 zweryfikowanych** | **Postęp: 1/5** |

---

## 2. Zasady Redakcji Rozdziału 2 i Protokół Weryfikacji Wzorów

> [!IMPORTANT]
> **Najważniejsza zasada pisania Rozdziału 2:**
> - **Zdania mają być krótkie** (bez wielokrotnie złożonych tasiemców).
> - **Jedno zdanie wynika bezpośrednio z drugiego** (ścisły ciąg przyczynowo-skutkowy: *problem $\to$ przyczyna $\to$ rozwiązanie $\to$ skutek*).
> - **Nie lejemy wody — przechodzimy od razu do rzeczy** (każde zdanie wnosi konkretną informację fizyczną, matematyczną lub techniczną).
> - **Staramy się zmieścić poniżej docelowej objętości** (przedział **7,5–9,0 stron** traktujemy jako górny limit bezpieczeństwa; dążymy do zwięzłej formy poniżej tego progu, bez sztucznego rozciągania akapitów).

### 2.1. Bezwzględny protokół weryfikacji każdego wzoru w źródle (obowiązkowy dla Rozdziału 2)

> [!CAUTION]
> **Zakaz wpisywania wzorów „z pamięci”:** W Rozdziale 2 **każdy wzór matematyczny, stała liczbowa oraz współczynnik tabelaryczny musi zostać bezpośrednio zweryfikowany w oryginalnym pliku PDF źródła z Zotero** przed wpisaniem do pliku [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex).

Każde równanie przechodzi 4 obowiązkowe etapy kontroli (odnotowywane w Matrycy Weryfikacji w Sekcji 4):
1. **Odczyt z oryginalnego PDF:** Odnalezienie dokładnego numeru rozdziału, strony, równania lub tabeli w pliku źródłowym PDF (katalog `C:\Users\tymwo\Zotero\storage\...` lub [`references/Zotero/files/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/references/Zotero/files)).
2. **Kontrola algebraiczna i fizyczna:** Sprawdzenie znaków wykładników zespolonych ($+j$ vs. $-j$), mianowników i stałych ($2$, $4$, $(4\pi)^3$, $G^2$, $1/(K_{\mathrm{act}}M)$), jednostek oraz zakresu indeksów.
3. **Ujednolicenie notacji z Rozdziałem 1 i Rozdziałem 3:** Dopasowanie symboli źródłowych do jednolitego słownika oznaczeń pracy (np. liczba aktywnych podnośnych $N \to K_{\mathrm{act}}$, liczba symboli $M$, prędkość światła $c$ lub $c_0$, macierz kanału $\mathbf{F} \to \hat{H}/\tilde{H}$, bez zmiany sensu matematycznego równania).
4. **Konfrontacja 1:1 z kodem symulatora (`lib/`, `src/`):** Porównanie postaci analitycznej wzoru z implementacją w MATLAB-ie. Wszelkie różnice konwencji (np. obecność $G^2$ w estymacji RCS, uwzględnienie $P_{\mathrm{rx}}$, normalizacja energetyczna okna `W`, metryka PNFR w mocy vs. amplitudzie, czynnik podpróbkowania $k_{\mathrm{PRI}}$) muszą być jawnie uzgodnione i opisane jeszcze przed redakcją podrozdziału.

### 2.2. Dyscyplina objętościowa i Złota Zasada Selekcji Treści

* **Przestroga z prac referencyjnych (`references/TZ/`):** W pracy K. Szwej (2024) teoria zajęła 33 strony przy 12 stronach symulacji, opisując nieużywane elementy standardu; w pracy W. Sorbiana (2024) wprowadzono zbędne rysy historyczne. W niniejszej pracy **część praktyczna (Rozdziały 3 i 4) musi wyraźnie dominować nad teorią**. Budżet Rozdziału 2 to maksymalnie **7,5–9,0 stron** — dążymy do zwięzłego ujęcia **poniżej docelowej objętości** (wraz z Rozdziałem 1 daje to ok. 10–12 stron całej teorii przy ~24–28 stronach Rozdziałów 3–4).
* **Kryterium bezwzględne selekcji treści:** W Rozdziale 2 umieszczamy wyłącznie te pojęcia, wzory i zjawiska fizyczne, które:
  1. Mają bezpośrednią reprezentację w oprogramowaniu opisanym w Rozdziale 3 ([`lib/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/), [`src/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/)), **LUB**
  2. Stanowią aparat pojęciowy niezbędny do interpretacji wyników eksperymentów **E1–E5, SIM-6 i SIM-7** w Rozdziale 4.

### 2.3. Szablon 3-Krokowy Każdego Podrozdziału

Każdy z podrozdziałów `2.1`–`2.5` redaguje się ściśle według schematu inżynierskiego:
1. **Problem fizyczny i cel w torze radarowym:** 1 zwięzły akapit wyjaśniający, jakie zjawisko ogranicza detekcję i po co stosuje się dany etap przetwarzania.
2. **Zweryfikowany model matematyczny:** 2–8 zwartych równań o ujednoliconych oznaczeniach, bez wyprowadzania elementarnych tożsamości od zera, z pełnym objaśnieniem każdego symbolu oraz wymiarów macierzy.
3. **Most merytoryczny:** 1 akapit zamykający wskazujący przekazanie sygnału/macierzy do kolejnego etapu przetwarzania oraz zapowiadający weryfikację zjawiska w odpowiednim podrozdziale Rozdziału 4 (`\ref{subsec:sim_...}`) — **bez nazw plików `.m` i bez odwołań do Rozdziału 3**.

### 2.4. Stylistyka inżynierska, forma gramatyczna i zakaz skrótów myślowych (*Explicite Engineering Writing*)

1. **Krótkie zdania i styl „prosto z mostu”:** Stosujemy krótkie, proste zdania bez ozdobników i rozwlekłych wstępów typowych dla LLM. Przechodzimy od razu do rzeczy — każde zdanie wnosi konkretny fakt fizyczny, matematyczny lub techniczny i wynika bezpośrednio ze zdania poprzedniego.
2. **Forma gramatyczna:** Prawa fizyki, definicje i własności matematyczne zapisujemy w czasie teraźniejszym ogólnym lub w stronie biernej; przyjęte w pracy założenia modelowe, wybory metod i operacje potoku opisujemy w **formie bezosobowej czasu przeszłego** (*„przyjęto”*, *„zastosowano”*, *„wyznaczono”*, *„ograniczono”*), całkowicie unikając pierwszej osoby (*„zrobiłem”*, *„napisałem”*).
3. **Bezwzględny zakaz skrótów myślowych:** Czytelnik nie może domyślać się genezy stałych ani przejść algebraicznych:
   - Każda stała liczbowa we wzorze musi mieć jawne uzasadnienie (np. czynnik $2$ w $R = c\tau/2$ z drogi dwudrożnej; czynnik $4$ w $v_{\max} = c/(4 f_c T_{\mathrm{PRI}})$ z połączenia warunku Nyquista $|f_D| \le 1/(2T_{\mathrm{PRI}})$ i dwudrożnego efektu Dopplera $f_D = 2vf_c/c$; wykładnik mocy $2(n_{\mathrm{NLOS}} - n_{\mathrm{LOS}}) = 3$ w strefie NLOS z dwukrotnego pokonania tłumienia ścieżki; logarytm naturalny oraz wykładnik $1/(K_{\mathrm{act}}M)$ w progu $\eta$ z rozkładu wykładniczego $\chi_2^2$ i braku przyrostu niezależnych stopni swobody przy dopełnianiu zerami).
   - **Zakaz zwrotów uogólniających:** Nie wolno używać sformułowań *„jak łatwo zauważyć”*, *„z oczywistych względów”*, *„co wynika samo przez się”*, *„jak powszechnie wiadomo”*.
   - **Ciągłość operacji DSP:** Każde przekształcenie macierzowe wskazuje rozmiar wejściowy $\to$ działanie operatora $\to$ rozmiar wyjściowy $\to$ sens fizyczny obu osi.

### 2.5. Jednolita terminologia i oszczędność skrótów (spójność z Rozdziałem 3)

Zgodnie z ustaleniami z redakcji Rozdziału 3 ([`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md) oraz commity `no mti`, `mono*`):
1. **Konsekwentna terminologia monostatyczna:** System opisuje się konsekwentnie jako **układ współlokowany (konfiguracja monostatyczna z dwiema odizolowanymi antenami Tx/Rx)**. Stosujemy wyłącznie określenia *„odległość”* i *„równanie radiolokacji”* — nie używamy słów *„odległość bistatyczna”* ani *„równanie bistatyczne”* w odniesieniu do rozpatrywanego systemu (układ bistatyczny pojawia się wyłącznie w pierwszym zdaniu podrozdziału 2.1 jako klasyczny punkt odniesienia).
2. **Oszczędne użycie skrótów `MTI` i `ZF` w prozie:** W tytułach podrozdziałów oraz w bieżącym tekście unikamy nadużywania skrótów `MTI` i `ZF`. Przy pierwszym wystąpieniu podajemy termin literaturowy w nawiasie dla jednoznaczności bibliograficznej (np. *estymacja przez dzielenie podnośnych, zwana również korektorem wymuszającym zero — ang. Zero-Forcing, lub filtrem odwrotnym — ang. Reciprocal Filter*; *tłumienie ech stałych przez odjęcie średniej czasowej — filtracja typu MTI, ang. Moving Target Indication*), a w dalszej prozie i odsyłaczach posługujemy się naturalnym opisem polskim (*dzielenie podnośnych*, *odjęcie średniej czasowej*, *tłumienie ech stałych*).
3. **Nazewnictwo metod ekstrakcji celów:** W prozie stosujemy opis polski wraz z nazwą literaturową użytą na wykresach i w legendach: *wariant z maskowaniem binarnym (\textit{Binary STC})* oraz *wariant z odejmowaniem koherentnym (\textit{Coherent STC})*.

### 2.6. Zasady cytowań, hierarchia źródeł i rozdział teorii od implementacji

1. **Czyste odwołania `\cite{klucz}`:** W plikach `.tex` używamy wyłącznie prostego `\cite{klucz}` bez dopisków lokalizacyjnych `[rozdz.~X, str.~Y]`. Dokładne lokalizacje (strony, rozdziały, równania) przechowujemy wyłącznie w niniejszym planie.
2. **Zasada jednego podstawowego źródła:** Przy definicji lub wzorze podajemy jedno najbardziej podstawowe i miarodajne źródło (lub parę nierozłącznych źródeł), bez grupowania po 3–4 cytowań przy jednym zdaniu.
3. **Hierarchia autorytetu źródeł:**
   - *Podstawy DSP, FFT, przeciek widmowy, okna kosinusowe, aliasing, korekcja FEQ:* **`zielinski2007`**. Nie cytujemy prac dyplomowych ani artykułów aplikacyjnych do elementarnych praw DSP.
   - *Klasyczna radiolokacja (równanie radiolokacji, RCS, szum termiczny, podstawy CFAR):* **`skolnik2008`**, **`braun2014`**, **`sturm2011a`**.
   - *Praca Full-Duplex w Wi-Fi i tłumienie samoprzekłóceń (SIC):* **`bharadia2013`**.
   - *Dwuodcinkowy model tłumienia ścieżki i profile wielodrogowe TGn/TGax:* **`erceg2004tgn`**.
   - *Standardy IEEE 802.11:* **`1999`**, **`2021`**.
   - *Algorytmy radaru OFDM/Wi-Fi (geometria współlokowana, CFR vs. CAF, filtr odwrotny RpF, filtracja ech stałych, luka DC, periodogram 2D, Binary/Coherent STC, PNFR):* **`braun2014`**, **`sturm2011a`**, **`wypich2026`**, **`colone2014`**, **`diseglioReducingComputationalComplexity2022`**, **`bradshawAlternativeDopplerExtraction`**, **`zhuCommodityWiFiBasedWireless2024`**, **`sorbianWykorzystanieSieciWifi2025`**.
4. **Ochrona `thesis/bibliography.bib` i czystość źródeł:**
   - **Zakaz ręcznej edycji `thesis/bibliography.bib`** — jedynym źródłem zmian jest eksport z Zotero.
   - **Zakaz przepisywania 1:1:** Wszystkie opisy redagujemy własnymi słowami (parafraza inżynierska).
   - **Pakiety MATLAB-a** (*WLAN/Communications/Signal Processing Toolbox*) nie wchodzą do bibliografii jako artykuły naukowe.
   - Wszystkie **14 pozycji** w [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib) muszą zostać jawnie zacytowane w treści pracy (`\cite{...}`), aby docelowo usunąć `\nocite{*}`.
5. **Rozdział teorii od implementacji:** W Rozdziale 2 nie umieszczamy nazw plików `.m`, nazw funkcji MATLAB-a ani odwołań do Rozdziału 3 (`\ref{sec:radar_implementation}`). Ścieżki plików z `lib/` i `src/` podane w tym planie stanowią wyłącznie **referencję roboczą dla autora** do weryfikacji zgodności 1:1.

### 2.7. Wymogi formalne, obiekty, typografia LaTeX, kompilacja PDF i JSA

1. **Zasada *Single Source of Truth*:** Tekst Rozdziału 2 powstaje od razu w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex), a tabele w [`thesis/tables/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/) — bez tworzenia równoległych brudnopisów w Markdownie.
2. **Przywołanie wszystkich obiektów:** Każda tabela, rysunek i numerowane równanie użyte w rozdziale musi posiadać co najmniej jedno odwołanie w tekście (`\ref{...}`, `\eqref{...}`) oraz komentarz interpretacyjny.
3. **Polska typografia w LaTeX:** Twarda spacja `~` po spójnikach jednoliterowych (`i~`, `w~`, `z~`, `o~`, `a~`, `u~`) oraz przed jednostkami (`120~m`, `-50~dBm`), przecinek dziesiętny w trybie matematycznym jako `{,}` (`0{,}8~\mu\text{s}`), półpauzy jako `--`.
4. **Zasady kompilacji PDF i ochrony spisu treści:** Zgodnie z [`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md) stosujemy wyłącznie sekwencję **`pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2`** (nigdy pojedynczy przebieg ani `latexmk` bez konfiguracji `bibliography.bib`, gdyż opcja `autoClean.run: onFailed` usuwa pliki `.toc`, `.lof`, `.lot`).
5. **Wytyczne uczelni (JSA, stylometria, szablon WIEiT):** Tekst zredagowany jednolitym autorskim stylem inżynierskim pod kątem weryfikacji JSA; zachowana zgodność z szablonem WIEiT AGH oraz aktualną nazwą jednostki (**Instytut Telekomunikacji i Cyberbezpieczeństwa**).

### 2.8. Lekcje z redakcji 2.1 (Checklista anty-uwagowa dla kolejnych podrozdziałów)

Poniższe reguły wynikają bezpośrednio z uwag recenzenta (autora pracy) do podrozdziału `2.1` i obowiązują w podrozdziałach `2.2`–`2.5` (oraz w Rozdziale 4):

1. **Czytelność ponad przesadną naukowość:** Piszemy językiem precyzyjnej pracy magisterskiej, a nie rozprawy doktorskiej — bez przeładowanych akapitów, bez żargonu i bez wielokrotnie złożonych zdań (maks. ~20–25 słów w zdaniu; przy wielu nawiasach lub rozwinięciach angielskich rozbijamy zdanie na dwa).
2. **Wyraźna granica między teorią (Rozdz. 2) a symulatorem i wnioskami (Rozdz. 3–5):**
   - W Rozdziale 2 nie wrzucamy nazw modeli kanałowych symulatora (np. `TGax`), trików numerycznych (np. $\max(R, 1~\mathrm{m})$) ani interpretacji wyników należących do Rozdziału 4 i Wniosków (np. budżet EIRP $+3/+9~\mathrm{dB}$, opisy przeszkód detekcji przed prezentacją wyników).
   - Zostawiamy wyłącznie niezbędne wzory bazowe (w `2.1` wystarczyły 4 zamiast 8); wzory analizowane dopiero przy eksperymentach trafiają do Rozdziału 4.
3. **Pełne, intuicyjne wprowadzenie każdego pojęcia i założenia projektowego:**
   - Założenia architektoniczne (np. tryb *Full-Duplex*, izolacja + SIC) nazywamy wprost **założeniami projektowymi** i wyraźnie oddzielamy od praw fizyki.
   - Nowe zjawisko fizyczne (np. efekt Dopplera, liniowa zależność szumu termicznego od szerokości pasma $B$) najpierw tłumaczymy jednym prostym zdaniem *dlaczego działa*, dopiero potem podajemy wzór; unikamy potocznych metafor (np. *„ściska falę”* $\to$ *„skraca/wydłuża długość fali”*).
   - Nie używamy metryk ani skrótów, których nie wyjaśniamy i nie używamy dalej (np. `DPR`, `SNR_eff`).
4. **Higiena skrótów, jednostek, odwołań i liczb:**
   - **Każdy skrót** (także `PBR`, `ISAC`, `CFR`, `ADC`, `SIC`, `DPI`, `LOS`, `RCS`, `EIRP`, `SNR`) musi mieć pełne rozwinięcie przy pierwszym użyciu w rozdziale; **zakaz wprowadzania nierozwiniętych skrótów na diagramach** (np. usunięty `AWGN`).
   - **Jednolity zapis jednostek:** zawsze symbolicznie ($\mu\mathrm{s}$, $\mathrm{ms}$, $\mathrm{ns}$), nigdy raz słownie (*„milisekundy”*), raz skrótowo.
   - **Uzasadnienie przyjętych parametrów i spójność skal:** każda przyjęta stała (np. $F = 7~\mathrm{dB}$) musi mieć wiarygodne, zweryfikowane uzasadnienie w źródłach oraz jawne przeliczenie na skalę używaną we wzorze (np. $F = 10^{7/10} \approx 5{,}01$), bez błędów logicznych typu *„przyjęto na podstawie wzoru (7)”*.
   - **Zakaz stylu potocznego i sztywnych odwołań:** unikamy *„tzw.”* przy standardowych terminach, podwójnych zaimków (*„to właśnie to”*), kolokwializmów (*„jest bardzo słabe”*) oraz wpisanych na sztywno numerów rozdziałów (`w~rozdziale~\ref{...}` zamiast `w~rozdziale~4`).
5. **Rygor dla diagramów i rysunków (TikZ):**
   - Jeśli użytkownik prosi o skopiowanie istniejącego diagramu 1:1 — **nie zmieniamy jego treści, etykiet ani strzałek** bez wyraźnej zgody.
   - Diagram w Rozdziale 2 powinien pokazywać wyłącznie omawiany fragment systemu (np. sam kanał propagacyjny), bez nieomawianych nazw (`TGax`, `AWGN`).
   - **Zakaz sztucznego powiększania przez `\resizebox{\textwidth}{!}`**, który rozdmuchuje czcionkę ponad tekst główny pracy — rysujemy w naturalnej skali (`scale=1.0`) z czcionką `\footnotesize` / `\scriptsize` i ciasną ramką.

---

## 3. Kompletna Mapa 14 Źródeł Bibliograficznych (`thesis/bibliography.bib`)

Wszystkie **14 kluczy** obecnych aktualnie w [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib) musi zostać jawnie zacytowanych w pracy (0 pozycji „wiszących” przed usunięciem `\nocite{*}`).

| Klucz BibTeX | Autorzy / Dokument (Rok) | Plik PDF (`references/Zotero/files/` lub `Zotero/storage/`) | Zweryfikowany lub planowany zakres w źródle | Zastosowanie w pracy |
| :--- | :--- | :--- | :--- | :---: |
| `1999` | IEEE Std 802.11a (1999) | `references/Zotero/files/30/...` | Rozdz. 17.3: tab. 78–79, rys. 107, 109, równ. (3), (22) | Rozdz. 1 (`1.1`, `1.2`) |
| `2021` | IEEE Std 802.11ax (2021) | `references/Zotero/files/32/...` | Rozdz. 27.3.2–27.3.10, tab. 27-10–27-13, 27.5, rozdz. 27.3.18 (czułość i szum) | Rozdz. 1 (`1.1`, `1.2`), `2.1` |
| `bharadia2013` | Bharadia, McMilin, Katti (2013) | `Zotero/storage/BLEXIF3U/...` | Rozdz. 1–2 (str. 375–378): izolacja Tx–Rx oraz analogowe i cyfrowe tłumienie samoprzekłóceń (SIC) w Wi-Fi przy $P_{\mathrm{Tx}}=20\ \text{dBm}$, łącznie do $110\ \text{dB}$ do podłogi szumowej $-90\ \text{dBm}$ | `2.1` |
| `bradshawAlternativeDopplerExtraction` | Bradshaw (2021) | `references/Zotero/files/4/...` | Rozdz. 1.1.3 (str. 3, równ. 1.2), rozdz. 2.1 (str. 12–15, równ. 2.14), rozdz. 3.4 *DC Component Removal* (str. 42–44, równ. 3.9–3.10) | `2.2`, `2.3` |
| `braun2014` | Braun (2014) | `references/Zotero/files/38/...` | Rozdz. 3.1–3.2 (równ. 3.12–3.19, 3.25–3.26, rys. 3.3), rozdz. 3.3.1–3.3.8 (równ. 3.30–3.41, 3.69–3.73, tab. 3.2, równ. 3.84–3.86, 3.91–3.113, rys. 3.11a, 3.13, 3.15–3.18), rozdz. 3.5–3.6 (tab. 3.6–3.7), Dodatek A (równ. A.1–A.2, rys. A.1) | Rozdz. 1 (`1.1`, `1.2`), `2.1`–`2.5`, Rozdz. 3 (`3.4`) |
| `colone2014` | Colone et al. (2014) | `references/Zotero/files/48/...` | Rozdz. I–II (str. 3486–3489, równ. 1–7, CA-CFAR), rozdz. III–IV (str. 3490–3493, rys. 3a, równ. 8–9, rys. 4, 8, cross-shape CA-CFAR) | Rozdz. 1 (`1.1`), `2.1`, `2.2`, `2.3`, `2.5` |
| `diseglioReducingComputationalComplexity2022` | Di Seglio et al. (2022) | `references/Zotero/files/17/...` | Rozdz. I–II (scenariusz semi-kooperacyjny), rozdz. III (rys. 2, redukcja FLOP o 53%), rozdz. IV–V (równ. 11–13, rys. 3, 5: *Reciprocal Filter* RpF vs. MF) | `2.1`, `2.2`, `2.3` |
| `erceg2004tgn` | Erceg et al. (2004) | `Zotero/storage/KUMLMNPD/...` | Raport IEEE 802.11-03/940r4 (*TGn Channel Models*): str. 7, równ. (1) i tab. I — dwuodcinkowy (*dual-slope*) model tłumienia ścieżki ($n_{\mathrm{LOS}} = 2{,}0$, $n_{\mathrm{NLOS}} = 3{,}5$), odległości przełamania $d_{\mathrm{bp}} \in \{5, 10, 20, 30\}\ \text{m}$ oraz profile opóźnień A–F | `2.1`, Rozdz. 3 (`3.4`) |
| `skolnik2008` | Skolnik (ed., 2008) | `Zotero/storage/XATHAS3I/...` | *Radar Handbook* (wyd. 3): rozdz. 1, str. 1.10–1.12, równ. (1.1), (1.2)–(1.3), (1.5) — efekt Dopplera, monostatyczne równanie radiolokacji, definicja RCS $\sigma$, szum termiczny $k_B T_0 B F$; podstawy detekcji CFAR i clutteru | `2.1`, `2.5` |
| `sorbianWykorzystanieSieciWifi2025` | Sorbian (2025) | `references/Zotero/files/25/...` | Rozdz. 1.2, 1.4 (układ monostatyczny vs. bistatyczny, detekcja z CSI), rozdz. 2.2–2.4, rozdz. 3.1 (równ. 3.1–3.2) | Rozdz. 1 (`1.1`), `2.1`, `2.2` |
| `sturm2011a` | Sturm & Wiesbeck (2011) | `references/Zotero/files/65/...` | Rozdz. II (równ. 2–3, rys. 1–2), rozdz. III-D (równ. 11–12), rozdz. IV-A/B (równ. 13–27, rys. 8–10: *Modulation Symbol Domain*, $G_p$), rozdz. IV-C i VI (tab. 2–3, równ. 35–38) | Rozdz. 1 (`1.1`), `2.1`, `2.2`, `2.4`, Rozdz. 3 (`3.4`) |
| `wypich2026` | Wypich & Zieliński (2026) | `references/Zotero/files/36/...` | Rozdz. 1–2 (równ. 1–4, rys. 1), rozdz. 3.2 (str. 9, interpolacja liniowa brakujących próbek CFR), rozdz. 4.2–4.4 (POD, **sprawdzić nr równ. PNFR: 6 vs. 7**), rozdz. 5 (rys. 16: spadek PNFR dla 256-QAM) | Rozdz. 1 (`1.1`, `1.2`), `2.1`, `2.2`, `2.3`, `2.5` |
| `zhuCommodityWiFiBasedWireless2024` | Zhu et al. (2024) | `references/Zotero/files/7/...` | Rozdz. 1, 2.1 (równ. 1–4), rozdz. 4 (str. 14–15: ograniczenie zasięgu przez LOS i szum), rozdz. 5 (tab. 12, 14) | Rozdz. 1 (`1.1`), `2.1`, `2.2`, `2.3` |
| `zielinski2007` | Zieliński (2007) | `references/Zotero/files/63/...` | Rozdz. 4.3–4.5 (transformaty, widmo iloczynu/splotu), rozdz. 7.1 (aliasing), rozdz. 8.1.4, 8.3, 8.5.1, 8.6 (przeciek widmowy, okna kosinusowe tab. 8-1 równ. 8.39–8.47 rys. 8.10, zero-padding str. 206 i 224–225), rozdz. 9.5, 9.7 (FFT i 2D DFT), rozdz. 13.4, rozdz. 23.2–23.6.4 (równ. 23.13–23.14, 23.26–23.27, FEQ rys. 23.21) | Rozdz. 1 (`1.2`), `2.1`, `2.2`, `2.3`, `2.4`, Rozdz. 3 (`3.4`) |

---

## 4. Rejestr Wzorów Rozdziału 2 i Matryca Weryfikacji w Źródłach

> [!IMPORTANT]
> Poniższa tabela stanowi listę kontrolną weryfikacji źródeł przed pisaniem każdego podrozdziału (Krok **W1** w Sekcji 6.2). Wpisanie wzoru do `thesis/tex/20_passive_radar.tex` jest dozwolone dopiero po zmianie jego statusu na `[x]`.

| Sekcja | Planowana etykieta `\label` | Opis wzoru | Źródło podstawowe i miejsce do sprawdzenia w PDF | Referencja robocza w kodzie (`lib/` / `src/`) | Krytyczne detale do sprawdzenia | Status |
| :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **2.1** | `eq:two_way_delay_doppler` | Dwudrożne opóźnienie $\tau_p = 2R_p/c$ i przesunięcie Dopplera $f_{D,p} = 2v_p f_c/c$ | `braun2014` (rozdz. 3.2, str. 19, równ. 3.14–3.15), `sturm2011a` (rozdz. III-D, str. 1244, równ. 12), `skolnik2008` (rozdz. 1, str. 1.10, równ. 1.1) | [`lib/configure_targets.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m#L60-L61), [`L69`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m#L69) | Konwencja znaku prędkości ($v > 0$: zbliżanie, $f_D > 0$) i znak wykładnika fazy | [x] |
| **2.1** | `eq:ltv_channel_impulse` | Czasowo-zmienna odpowiedź impulsowa kanału $h(\tau, t)$ z DPI, clutterem i $P$ celami | `wypich2026` (rozdz. 2, str. 4, równ. 1–3), `braun2014` (rozdz. 3.2, str. 18, równ. 3.12) | [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m#L134-L147), [`lib/configure_targets.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m#L70) | Znak fazy nośnej $e^{-j2\pi f_c \tau_p}$ vs. fazy Dopplera $e^{+j2\pi f_{D,p} t}$; jawne wydzielenie DPI ($\tau=0, f_D=0$) | [x] |
| **2.1** | `eq:radar_equation_los` | Monostatyczne równanie radiolokacji dla mocy echa $P_{\mathrm{target}}$ | `skolnik2008` (rozdz. 1, str. 1.11, równ. 1.2–1.3), `sturm2011a` (rozdz. VI, str. 1256, równ. 35), `braun2014` (rozdz. 3.2, str. 18, równ. 3.13; str. 26, równ. 3.34) | [`lib/configure_targets.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m#L63-L65) | Obecność $G^2$ (nie $G$), $(4\pi)^3$, $\lambda^2 = (c/f_c)^2$ | [x] |
| **2.1** | `eq:thermal_noise_power` | Moc szumu termicznego odbiornika $P_N = k_B T_0 B F$ | `sturm2011a` (rozdz. VI, str. 1257, równ. 37), `skolnik2008` (rozdz. 1, str. 1.12, równ. 1.5), `2021` (budżet szumowy) | [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m#L51-L56) | Temperatura odniesienia $T_0 = 290\ \text{K}$, pasmo $B$, uzasadnienie $F = 7\ \text{dB}$ | [x] |
| **2.2** | `eq:received_subcarrier_matrix` | Model macierzy podnośnych w odbiorniku $Y[k,l] = H[k,l]X[k,l] + W[k,l]$ | `sturm2011a` (rozdz. IV-B, równ. 15–17), `braun2014` (równ. 3.17–3.19) | [`lib/demodulate.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/demodulate.m) | Dziedzina indeksów $k \in \mathcal{K}_{\mathrm{act}}$, $l \in \{0,\dots,M-1\}$, własności szumu $W[k,l]$ | [ ] |
| **2.2** | `eq:cfr_zf_estimator` | Estymator dzielenia podnośnych (Zero-Forcing / *Reciprocal Filter* RpF) $\hat{H}_{\mathrm{ZF}}[k,l]$ z regularyzacją $\varepsilon$ | `zielinski2007` (równ. 23.13–23.14, 23.26–23.27), `diseglioReducingComputationalComplexity2022` (równ. 12–13) | [`lib/estimate_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/estimate_channel.m#L16-L19) | Zerowanie podnośnych poza $\mathcal{K}_{\mathrm{act}}$ oraz dokładna rola $\varepsilon$ w regularyzacji | [ ] |
| **2.2** | `eq:cfr_mf_estimator` | Estymator dopasowany (Matched Filter) $\hat{H}_{\mathrm{MF}}[k,l] = Y[k,l] X^*[k,l]$ | `diseglioReducingComputationalComplexity2022` (rozdz. IV, równ. 11) | *(punkt odniesienia w tabeli porównawczej)* | Postać składnika sygnałowego $H[k,l]|X[k,l]|^2$ powodująca listki boczne modulacji | [ ] |
| **2.2** | `eq:zf_noise_enhancement` | Wariancja szumu po dzieleniu i współczynnik wzmocnienia szumu $\zeta$ | `braun2014` (Dodatek A, równ. A.1–A.2, str. 147–149), `wypich2026` (rozdz. 5) | [`lib/estimate_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/estimate_channel.m#L22-L24) | Niezależność od skali dzięki iloczynowi $\mathbb{E}[\|X\|^2]\mathbb{E}[1/\|X\|^2]$ oraz wartości liczbowe dla BPSK/QPSK/16-QAM/1024-QAM | [ ] |
| **2.3** | `eq:mti_slow_time_mean` | Tłumienie ech stałych przez odjęcie średniej czasowej $\tilde{H}_{\mathrm{st}}[k,l]$ | `bradshawAlternativeDopplerExtraction` (rozdz. 3.4, równ. 3.9–3.10), `diseglioReducingComputationalComplexity2022` (rozdz. III) | [`lib/estimate_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/estimate_channel.m#L27-L28) | Zapis bez skracania notacji, charakterystyka wycięcia w $f_D = 0$ i wpływ na wolne cele ($|v| < \Delta v$) | [ ] |
| **2.3** | `eq:dc_gap_spur_mechanism` | Wpływ wyzerowanych podnośnych DC na podłogę zakłóceń (*spur floor*) po IFFT | `braun2014` (rozdz. 3.3.8, równ. 3.104–3.113, przypis 12), `zielinski2007` (rozdz. 4.4, 8.5) | *(uzasadnienie potrzeby interpolacji)* | Sprawdzić dokładne równania Brauna 3.104–3.113 oraz wartość PSR ($\approx 27\ \text{dB}$ przy oknie Hamminga) | [ ] |
| **2.3** | `eq:dc_linear_interp` | Uogólniona wielopunktowa interpolacja liniowa na spójnych lukach $[k_L+1, k_R-1]$ | `wypich2026` (rozdz. 3.2, str. 9) | [`lib/interpolate_dc_nulls.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/interpolate_dc_nulls.m#L16-L27) | Zakres $G \in \{1, 3, 5, 23\}$ obejmujący także podwójne luki podkanałów w 160 MHz | [ ] |
| **2.4** | `eq:window_2d_sep` | Separowalne okno wagowe $W[k,l] = w_r[k]w_d[l]$ z normalizacją jednostkowej średniej energii | `braun2014` (rozdz. 3.3.4, równ. 3.70, rys. 3.11a) | [`lib/compute_range_doppler_map.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m#L48-L61) | Normalizacja $\frac{1}{L}\sum w^2[n] = 1$ oraz nakładanie $w_r[k]$ wyłącznie na pasmo aktywne `L_active` | [ ] |
| **2.4** | `eq:blackman_harris_window` | 4-wyrazowe okno Blackmana–Harrisa $w[n]$ ze współczynnikami $a_0..a_3$ | `braun2014` (rozdz. 3.3.4, równ. 3.73, tab. 3.2), `zielinski2007` (tab. 8-1, równ. 8.46–8.47) | [`lib/compute_range_doppler_map.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m#L50), [`L57`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m#L57) | Porównanie definicji periodycznej vs. symetrycznej (`N-1` vs. `N`) i dokładnych wartości PSLL / straty przetwarzania z `braun2014` tab. 3.2 i `zielinski2007` tab. 8-1 | [ ] |
| **2.4** | `eq:cper_2d` | Zespolony dwuwymiarowy periodogram $\mathrm{CPer}_{\mathbf{F}}(r,d)$ z dopełnianiem zerami ($N_{\mathrm{per}}, M_{\mathrm{per}}$) | `braun2014` (rozdz. 3.3, równ. 3.30, 3.69), `sturm2011a` (rozdz. IV-B, równ. 21–26) | [`lib/compute_range_doppler_map.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m#L68-L71) | Znaki wykładników ($+j$ dla $k \to r$ w IFFT, $-j$ dla $l \to d$ w FFT) oraz kompensacja czynnika $1/N_{\mathrm{per}}$ | [ ] |
| **2.4** | `eq:per_power_gain` | Periodogram mocy $\mathrm{Per}_{\mathbf{F}}(r,d)$ i zysk przetwarzania koherentnego $G_p$ | `braun2014` (równ. 3.31), `sturm2011a` (równ. 27) | [`lib/compute_range_doppler_map.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m#L72) | Normalizacja przez $K_{\mathrm{act}} M$ (aktywne podnośne, nie $N_{\mathrm{FFT}}$) oraz postać liniowa i decybelowa | [ ] |
| **2.4** | `eq:grid_to_physical_axes` | Odwzorowanie indeksów siatki $(r, d)$ na odległość $R_r$ i prędkość radialną $v_d$ | `braun2014` (równ. 3.32–3.33) | [`lib/calculate_physical_axes.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/calculate_physical_axes.m#L29-L33) | Asymetryczny zakres indeksów prędkości po `fftshift`: $d \in \{-M_{\mathrm{per}}/2, \dots, M_{\mathrm{per}}/2 - 1\}$ | [ ] |
| **2.5** | `eq:periodogram_noise_dist` | Rozkład wykładniczy mocy periodogramu szumu pod $\mathcal{H}_0$ i prawdopodobieństwo $P(\mathrm{Per}_{\mathbf{F}} > \eta \mid \mathcal{H}_0)$ | `braun2014` (rozdz. 3.3.6, równ. 3.91–3.92) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L67-L69) | Założenia dotyczące mocy szumu $\sigma^2$ po normalizacji przez $K_{\mathrm{act}}M$ i okna o jednostkowej średniej energii | [ ] |
| **2.5** | `eq:ml_noise_estimator` | Estymator największej wiarygodności (ML) mocy szumu $\hat{\sigma}^2$ poza $N_{\max}$ | `braun2014` (rozdz. 3.3.6, równ. 3.98) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L60-L65) | Definicja $N_{\max} = \lceil (N_{\mathrm{CP}}/N_{\mathrm{FFT}})N_{\mathrm{per}}\rceil$ oraz strefy ochronnej $n_{\mathrm{guard}}$ od zawinięcia przy $R=0$ | [ ] |
| **2.5** | `eq:cfar_threshold` | Próg CFAR $\eta$ oraz przeliczenie $p_{\mathrm{FA}}$ na pojedynczą komórkę ($p_{\mathrm{FA,bin}}$) | `braun2014` (rozdz. 3.3.6, równ. 3.95), `skolnik2008` (**sprawdzić**) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L67-L69) | Wykładnik $1/(K_{\mathrm{act}}M)$ zamiast $1/(N_{\mathrm{per}}M_{\mathrm{per}})$ | [ ] |
| **2.5** | `eq:parabolic_interp_2d` | Dwuwymiarowa interpolacja paraboliczna maksimum $(\delta_n, \delta_m, \mathrm{Per}_{\mathrm{interp}})$ | `braun2014` (rozdz. 3.3.5, równ. 3.84–3.86) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L174-L204) | Cykliczne sąsiedztwo na krawędziach i ograniczenie $\delta \in [-0{,}5;\ 0{,}5]$ | [ ] |
| **2.5** | `eq:physical_estimates_rcs` | Estymaty fizyczne $(\hat{d}, \hat{v}, \hat{\sigma}_{\mathrm{RCS}})$ z uwzględnieniem $G_{\mathrm{win}}$ i $G^2$ | `braun2014` (równ. 3.32–3.34, definicja $G_{\mathrm{win}}$) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L52`, [`L109-L112`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L109-L112) | **Krytyczna poprawka względem starego planu:** w mianowniku występuje $G^2$ (nie $G$), występuje $P_{\mathrm{rx}}$ oraz $G_{\mathrm{win}} = (\sum W)^2 / (K_{\mathrm{act}}M)^2$ | [ ] |
| **2.5** | `eq:binary_stc_ellipse` | Warunek eliptycznego maskowania binarnego (*null-to-null*) w *Binary STC* | `braun2014` (rozdz. 3.3.7, str. 56–58, rys. 3.13) | [`lib/binary_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/binary_successive_target_cancellation.m#L128-L133) | Metryka cykliczna modulo $N_{\mathrm{per}}, M_{\mathrm{per}}$ | [ ] |
| **2.5** | `eq:coherent_stc_subtraction` | Elipsa odrzucania rezyduów ($-3\ \text{dB}$) oraz koherentne odejmowanie repliki w *Coherent STC* | `braun2014` (rozdz. 3.3.7, str. 58–62, rys. 3.15, równ. 3.99–3.102) | [`lib/coherent_successive_target_cancellation.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/coherent_successive_target_cancellation.m#L119-L184) | Znak fazy repliki ($e^{-j2\pi k \hat{n}/N_{\mathrm{per}}} e^{+j2\pi l \hat{m}/M_{\mathrm{per}}}$), odjęcie średniej czasowej w replice oraz separowalna dekompozycja rzędu 1 | [ ] |
| **2.5** | `eq:pnfr_metric` | Metryka kontrastu detekcji PNFR | `wypich2026` (rozdz. 4.4 — **sprawdzić nr równ. 6 vs. 7 i postać moc/amplituda**) | [`lib/compute_pnfr.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_pnfr.m#L34-L63) | Zweryfikować definicję stosunku mocy ($10\log_{10}$) względem definicji w źródle i wykluczenia stref ochronnych $\Omega_{\mathrm{noise}}$ | [ ] |

---

## 5. Szczegółowy Plan Pisania Podrozdziałów (`2.1`–`2.5`)

### Wstęp do Rozdziału 2 i Podrozdział 2.1: Geometria układu i bilans mocy
- [x] **Status:** Napisany w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex#L14-L50) (`\label{sec:passive_radar}`, `\label{subsec:pbr_fundamentals}`).
- **Docelowa objętość:** ok. 2,0–2,5 strony (łącznie ze wstępem i schematem kanału).
- **Budżet:** 4 podstawowe równania (`eq:two_way_delay_doppler`, `eq:ltv_channel_impulse`, `eq:radar_equation_los`, `eq:thermal_noise_power`), 1 rysunek ([`fig_channel_model.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/fig_channel_model.tex), `fig:channel_model`), 0 tabel. Zagadnienia rozdzielczości, jednoznaczności ($\Delta R, R_{\max}, \Delta v, v_{\max}$) oraz wnioski o budżecie szumowym i przeszkodach detekcji przeniesiono do [`docs/plan_chapter_4.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_4.md).
- **Plan akapitów (zrealizowany zgodnie z uwagami autora):**
  - [x] **Wstęp do Rozdziału 2 (*state of the art* i układ rozdziału):** porównanie klasycznego radaru bistatycznego PBR (korelacja czasowa) z systemem ISAC przetwarzającym sygnał OFDM w dziedzinie podnośnych (CFR), wraz z zapowiedzią podrozdziałów `2.1`–`2.5`.
  - [x] **Akapit 1 (2.1): Założenia projektowe układu współlokowanego (monostatycznego z dwiema antenami Tx/Rx).**
  - [x] **Akapit 2 (2.1): Opóźnienie, efekt Dopplera, odpowiedź impulsowa kanału (`eq:two_way_delay_doppler`, `eq:ltv_channel_impulse`) i schemat blokowy (`fig:channel_model`).**
  - [x] **Akapit 3 (2.1): Bilans mocy, równanie radiolokacji oraz szum termiczny zależny od pasma $B$ z uzasadnieniem $F = 7~\mathrm{dB}$ (`eq:radar_equation_los`, `eq:thermal_noise_power`).**
  - [x] **Akapit 4 (2.1): Most merytoryczny do Rozdziału 4 (rozdzielczość/aliasing) i podrozdziału 2.2.**
- **Czego NIE pisać:** Historia radaru (Hülsmeyer, Watson-Watt), równania elips bistatycznych i trójkąty bistatyczne, parametry anten kierunkowych dla osobnego kanału referencyjnego, nazwy plików `.m` ani odwołania do Rozdziału 3.

---

### Podrozdział 2.2: Estymacja odpowiedzi kanału
- [ ] **Status:** Do napisania w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex#L17-L18) (`\label{subsec:channel_estimation}`).
- **Docelowa objętość:** 1,5–2,0 strony (~550 słów).
- **Budżet:** ~4–5 równań (`eq:received_subcarrier_matrix` – `eq:zf_noise_enhancement`), 0 rysunków, **1 tabela porównawcza** (`tab:cfr_estimators` w `thesis/tables/tab_cfr_estimators.tex`).
- **Plan akapitów (z zachowaniem wynikowości, bez skrótów myślowych):**
  - [ ] **Akapit 1: Model odebranej macierzy podnośnych.**
    - Nawiązanie do własności splotu kołowego z podrozdziału `\ref{subsec:ofdm_modulation}` (Rozdz. 1): po usunięciu prefiksu cyklicznego i wykonaniu $N_{\mathrm{FFT}}$-punktowej transformaty Fouriera sygnał odebrany tworzy macierz $Y[k,l]$ o wymiarach $N_{\mathrm{FFT}} \times M$ (`\cite{sturm2011a}`), związaną z symbolami odniesienia $X[k,l]$ zależnością $Y[k,l] = H[k,l]X[k,l] + W[k,l]$.
  - [ ] **Akapit 2: Paradygmat dziedziny podnośnych (CFR) a wzajemna funkcja niejednoznaczności (CAF).**
    - Zwięzłe porównanie z klasycznym podejściem korelacyjnym w dziedzinie czasu (wzajemna funkcja niejednoznaczności CAF, `\cite{colone2014}`): w radarze OFDM przetwarzanie w dziedzinie symboli modulacji (`\cite{sturm2011a}`) usuwa losową modulację danych przed kompresją odległościowo-prędkościową. Eliminuje to listki boczne autokorelacji sygnału komunikacyjnego oraz artefakty od powtarzalnych struktur ramki (`\cite{wypich2026}`), a dzięki algorytmom FFT (`\cite{zielinski2007}`) redukuje złożoność obliczeniową względem korelacji czasowej (`\cite{braun2014}`).
  - [ ] **Akapit 3: Estymacja przez dzielenie podnośnych i porównanie z filtrem dopasowanym.**
    - Zastosowanie dzielenia element po elemencie $\hat{H}_{\mathrm{ZF}}[k,l] = Y[k,l] / (X[k,l] + \varepsilon)$ (znanego jako korektor wymuszający zero — ang. *Zero-Forcing* — lub filtr odwrotny, ang. *Reciprocal Filter* RpF; `\cite{zielinski2007}`, `\cite{diseglioReducingComputationalComplexity2022}`) z regularyzacją $\varepsilon \ll 1$ oraz zerowaniem pasm ochronnych poza $\mathcal{K}_{\mathrm{act}}$.
    - Zestawienie z estymatorem dopasowanym (ang. *Matched Filter*, MF) $\hat{H}_{\mathrm{MF}}[k,l] = Y[k,l]X^*[k,l]$ oraz bezpośrednie odwołanie do **tabeli `tab:cfr_estimators`**.
  - [ ] **Akapit 4: Mechanizm wzmocnienia szumu (*Noise Enhancement*) dla wielopoziomowych modulacji QAM.**
    - Wyjaśnienie fizyczno-statystyczne: wariancja szumu resztkowego po dzieleniu wynosi $\sigma_W^2 / |X[k,l]|^2$ (`\cite{braun2014}`). Dla BPSK i QPSK ($|X|^2 = 1$) estymatory dzielący i dopasowany są równoważne co do modułu. Dla wyższych modulacji QAM (16-QAM do 1024-QAM) wewnętrzne punkty konstelacji o małej amplitudzie gwałtownie wzmacniają szum oraz zmieniają jego rozkład na niegaussowski.
    - Wyprowadzenie bezwymiarowego, niezależnego od skali współczynnika degradacji $\zeta = \mathbb{E}[|X|^2] \cdot \mathbb{E}[1/|X|^2]$ (oraz w skali decybelowej $\zeta_{\mathrm{dB}} = 10\log_{10}\zeta$), z przywołaniem wartości teoretycznych dla 16-QAM (`\cite{braun2014}`) oraz spadku kontrastu PNFR przy wyższych QAM obserwowanego w literaturze (`\cite{wypich2026}`). Natomiast w estymatorze dopasowanym mnożenie przez $|X[k,l]|^2$ zachowuje losową modulację amplitudy na echach celów, podnosząc listki boczne (`\cite{diseglioReducingComputationalComplexity2022}`).
  - [ ] **Akapit 5: Most merytoryczny do podrozdziału 2.3 i badań w Rozdziale 4.**
    - Przekazanie wyestymowanej macierzy $\hat{H}[k,l]$ do etapu tłumienia ech stałych w podrozdziale `\ref{subsec:clutter_filtering}` oraz zapowiedź **Eksperymentu E3** (`\ref{subsec:sim_mcs_noise_enhancement}`) badającego wzrost $\zeta$ i spadek kontrastu detekcji dla pełnej skali MCS 0–11.
- **Tabela `tab:cfr_estimators`:** Zwarte porównanie estymatora przez dzielenie podnośnych (ZF / RpF) i estymatora dopasowanego (MF): postać operatora, wpływ na listki boczne modulacji, wpływ na szum dla BPSK/QPSK vs. QAM wyższych rzędów, złożoność na element.
- **Czego NIE pisać:** Estymatory LMMSE/MMSE, korekcja błędów demodulacji BER w torze komunikacyjnym, nazwy funkcji MATLAB-a i plików `.m`.

---

### Podrozdział 2.3: Tłumienie ech stałych i luka DC
- [ ] **Status:** Do napisania w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex#L20-L21) (`\label{subsec:clutter_filtering}`).
- **Docelowa objętość:** 1,2–1,5 strony (~450 słów).
- **Budżet:** ~2–3 równania (`eq:mti_slow_time_mean` – `eq:dc_linear_interp`), 0 rysunków, 0 tabel.
- **Plan akapitów (z zachowaniem wynikowości, bez skrótów myślowych):**
  - [ ] **Akapit 1: Problem przesłuchu bezpośredniego (DPI) i stacjonarnego tła wielodrogowego.**
    - Wyjaśnienie fizyczne: resztkowy przesłuch bezpośredni z nadajnika oraz odbicia od nieruchomych ścian i przedmiotów ($f_D = 0$) przewyższają moc słabego echa ruchomego o kilkadziesiąt decybeli (`\cite{colone2014}`). Wskutek skończonego czasu obserwacji $T_{\mathrm{CPI}}$ energia składowej o zerowym przesunięciu Dopplera rozlewa się wzdłuż osi prędkości i odległości (przeciek widmowy, `\cite{zielinski2007}`), maskując obiekty ruchome.
  - [ ] **Akapit 2: Tłumienie ech stałych przez odjęcie średniej w czasie wolnym.**
    - W radarze OFDM odwrócenie kolejności operacji — tłumienie składowej stałej bezpośrednio na wyestymowanej macierzy $\hat{H}[k,l]$ przed kompresją odległościową — zmniejsza liczbę operacji zmiennoprzecinkowych w porównaniu z klasycznymi filtrami adaptacyjnymi czasu ciągłego (np. ECA/ECA-B z `\cite{colone2014}`, `\cite{diseglioReducingComputationalComplexity2022}`).
    - Zastosowanie filtru rzędu zerowego (typu MTI, ang. *Moving Target Indication*) polegającego na odjęciu średniej arytmetycznej wzdłuż osi symboli $l$ niezależnie dla każdej podnośnej (`\cite{bradshawAlternativeDopplerExtraction}`): $\tilde{H}_{\mathrm{st}}[k,l] = \hat{H}[k,l] - \frac{1}{M}\sum_{m=0}^{M-1}\hat{H}[k,m]$.
    - Konsekwencja fizyczna: głębokie wycięcie charakterystyki dokładnie przy $f_D = 0$, które tłumi DPI i statyczny clutter, przy jednoczesnym zachowaniu obiektów o wyższej prędkości; **jawne zastrzeżenie** dotyczące bardzo wolnych celów (np. pieszy o $|v| < \Delta v$), których szeroki listek główny zachodzi na $v = 0$, przez co filtracja częściowo osłabia ich energię i odsuwa pozorne maksimum od zera.
  - [ ] **Akapit 3: Mechanizm zakłóceń od luki DC i uogólniona interpolacja wielopunktowa.**
    - Mechanizm widmowy (`\cite{braun2014}`, `\cite{zielinski2007}`): wyzerowane podnośne wewnętrzne (luka DC oraz luki podkanałów w trybie 160 MHz z podrozdziału `\ref{subsec:wifi_signal}`) tworzą nieciągłość w funkcji wagowej widma, równoważną odjęciu wąskiego impulsu w dziedzinie częstotliwości. Po transformacie IFFT daje to w dziedzinie odległości niemal stałą podłogę zakłóceń (*constant spur floor*), ograniczającą dynamikę mapy.
    - Porównanie metod naprawy: decymacja co drugiej podnośnej ($U = 2$, `\cite{braun2014}`) redukuje zakłócenia kosztem utraty połowy energii użytecznej ($-3\ \text{dB}$) oraz dwukrotnego skrócenia jednoznacznego zasięgu $R_{\max}$. W pracy zastosowano **uogólnioną wielopunktową interpolację liniową** na podstawie sąsiednich aktywnych podnośnych (`\cite{wypich2026}`), zachowując pełny zasięg jednoznaczny i pełną szerokość pasma.
    - Równanie ogólne dla spójnych luk $[k_L + 1, k_R - 1]$ o szerokości $G \in \{1, 3, 5, 23\}$ obejmującej zarówno centralną lukę DC, jak i po 5 pustych podnośnych w podkanałach 80 MHz kanału 160 MHz.
  - [ ] **Akapit 4: Most merytoryczny do podrozdziału 2.4 i badań w Rozdziale 4.**
    - Przekazanie oczyszczonej i ciągłej widmowo macierzy $\tilde{H}[k,l]$ (o wymiarze $N_{\mathrm{FFT}} \times M$) do wyznaczenia mapy odległość--prędkość w podrozdziale `\ref{subsec:range_doppler_map}` oraz zapowiedź **Eksperymentu E4** (`\ref{subsec:sim_clutter_suppression}`), sprawdzającego skuteczność tłumienia clutteru w modelach propagacyjnych TGax (Model-A, Model-C, Model-E).
- **Czego NIE pisać:** Wyprowadzenia filtrów adaptacyjnych czasu ciągłego (LMS, RLS, szczegółowa algebra projekcji podprzestrzennych ECA/ECA-B), nazwy plików `.m` i odwołania do Rozdziału 3.

---

### Podrozdział 2.4: Mapa odległość–prędkość
- [ ] **Status:** Do napisania w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex#L23-L24) (`\label{subsec:range_doppler_map}`).
- **Docelowa objętość:** 1,5 strony (~450 słów).
- **Budżet:** ~4–5 równań (`eq:window_2d_sep` – `eq:grid_to_physical_axes`), 0 rysunków, **1 tabela parametrów okien wagowych** (`tab:window_functions` w `thesis/tables/tab_window_functions.tex`).
- **Plan akapitów (z zachowaniem wynikowości, bez skrótów myślowych):**
  - [ ] **Akapit 1: Dwuwymiarowa transformata Fouriera (periodogram 2D) i zysk koherentny.**
    - Przejście macierzowe: skondycjonowana macierz $\tilde{H}[k,l]$ ($N_{\mathrm{FFT}} \times M$) jest przemnażana przez okno 2D $W[k,l]$, dopełniana zerami (*zero-padding*) do wymiarów $N_{\mathrm{per}} \times M_{\mathrm{per}}$ (potęgi dwójki zwielokrotnione o współczynnik $\xi_r = \xi_d = 4$) i przekształcana w zespolony periodogram $\mathrm{CPer}_{\mathbf{F}}(r,d)$ (`\cite{braun2014}`).
    - Jawne wyjaśnienie kierunków i znaków obu transformat (`\cite{sturm2011a}`): IFFT po osi podnośnych $k$ (ze znakiem $+j$) kompensuje liniowy obrót fazy $e^{-j2\pi k \Delta f \tau_p}$ od opóźnienia celu, odwzorowując częstotliwość w odległość; FFT po osi czasu wolnego $l$ (ze znakiem $-j$) z późniejszym wycentrowaniem widma kompensuje przesunięcie dopplerowskie $e^{+j2\pi l T_{\mathrm{PRI}} f_{D,p}}$, odwzorowując czas wolny w prędkość radialną.
    - Rola dopełniania zerami (`\cite{zielinski2007}`): zagęszcza siatkę periodogramu (interpolacja funkcją Dirichleta/$\mathrm{sinc}$) i redukuje stratę prążkowania (*scalloping loss*) bez zwiększania fizycznej rozdzielczości ani liczby niezależnych stopni swobody.
    - Wyznaczenie rzeczywistego periodogramu mocy $\mathrm{Per}_{\mathbf{F}}(r,d)$ znormalizowanego przez liczbę aktywnych podnośnych $K_{\mathrm{act}}$ i symboli $M$ (dzięki czemu wariancja tła odpowiada mocy szumu pojedynczej podnośnej), zysk przetwarzania koherentnego $G_p = 10\log_{10}(K_{\mathrm{act}}M)$ (`\cite{sturm2011a}`) oraz przeliczenie dyskretnych indeksów $(r,d)$ na osie fizyczne $(R_r, v_d)$ (`\cite{braun2014}`).
  - [ ] **Akapit 2: Przeciek widmowy i dobór separowalnego okna Blackmana--Harrisa.**
    - Konstrukcja okna separowalnego $W[k,l] = w_r[k] w_d[l]$ (`\cite{braun2014}`), w której $w_r[k]$ obejmuje wyłącznie rozpiętość pasma aktywnego (bez wyzerowanych pasm ochronnych), a oba wektory podlegają normalizacji do jednostkowej średniej energii, tak aby oknowanie nie zaniżało poziomu tła szumowego względem progu detekcji.
    - Problem okna prostokątnego (najwyższy poziom listków bocznych $\mathrm{PSLL} \approx -13{,}3\ \text{dB}$, `\cite{zielinski2007}`), który przy dużej dynamice mocy w radarze Wi-Fi generuje pasy fałszywych detekcji.
    - Wzór 4-wyrazowego okna Blackmana–Harrisa (`\cite{braun2014}`, `\cite{zielinski2007}`) ze współczynnikami $a_0..a_3$, tłumiącego listki boczne poniżej $-92\ \text{dB}$.
  - [ ] **Akapit 3: Trójstronny kompromis okienkowania i morfologia plamy celu.**
    - Porównanie okien (prostokątne, Hanna, Hamminga, Blackmana–Harrisa) na podstawie **tabeli `tab:window_functions`**: tłumienie listków bocznych vs. poszerzenie listka głównego vs. strata przetwarzania koherentnego (*processing loss*, `\cite{braun2014}`, `\cite{zielinski2007}`).
    - Analityczne wyjaśnienie spłaszczonego kształtu odpowiedzi celu na mapie Range–Doppler: zgrubna bazowa rozdzielczość prędkościowa pojedynczej ramki ($\Delta v \approx 7{,}2\ \text{m/s}$) po oknowaniu Blackmana–Harrisa ulega około $2{,}5\text{--}3$-krotnemu poszerzeniu, co przy wysokiej rozdzielczości odległościowej ($\Delta R$ rzędu pojedynczych metrów) oraz wygładzeniu 4-krotnym dopełnianiem zerami daje poziomą eliptyczną smugę. Jest to świadomy kompromis inżynierski na rzecz tłumienia listków bocznych o blisko $80\ \text{dB}$.
  - [ ] **Akapit 4: Most merytoryczny do podrozdziału 2.5.**
    - Przekazanie zarówno macierzy mocy $\mathrm{Per}_{\mathbf{F}}$ (do wyszukiwania maksimów i estymacji szumu), jak i macierzy zespolonej $\mathrm{CPer}_{\mathbf{F}}$ (zachowującej fazę do koherentnego odejmowania replik) do końcowego etapu detekcji i ekstrakcji celów w podrozdziale `\ref{subsec:target_detection_extraction}`.
- **Tabela `tab:window_functions`:** Porównanie okien (Prostokątne, Hanna, Hamminga, Blackmana–Harrisa): PSLL [dB], szerokość listka głównego przy $-3\ \text{dB}$ [biny], szerokość *null-to-null* [biny], strata przetwarzania [dB] — wszystkie wartości liczbowe zweryfikowane w `braun2014` (tab. 3.2) i `zielinski2007` (tab. 8-1).
- **Czego NIE pisać:** Wyprowadzenia algorytmów superrozdzielczych (MUSIC, ESPRIT — dopuszczalna co najwyżej wzmianka w jednym zdaniu jako alternatywa, `\cite{braun2014}`), nazwy plików `.m` ani odwołania do Rozdziału 3.

---

### Podrozdział 2.5: Detekcja CFAR i ekstrakcja celów
- [ ] **Status:** Do napisania w [`thesis/tex/20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex#L26-L27) (`\label{subsec:target_detection_extraction}`).
- **Docelowa objętość:** 1,5–2,0 strony (~600 słów).
- **Budżet:** ~7–8 równań (`eq:periodogram_noise_dist` – `eq:pnfr_metric`), 0 rysunków, 0–1 tabela (opcjonalnie `tab:stc_comparison` porównująca *Binary STC* vs. *Coherent STC*).
- **Plan akapitów (z zachowaniem wynikowości, bez skrótów myślowych):**
  - [ ] **Akapit 1: Rozkład statystyczny szumu, estymator ML poza $N_{\max}$ i globalny próg CFAR.**
    - Wyjaśnienie statystyczne (`\cite{braun2014}`, `\cite{skolnik2008}`): pod hipotezą zerową $\mathcal{H}_0$ (sam zespolony szum Gaussa) znormalizowany periodogram mocy $\mathrm{Per}_{\mathbf{F}}$ ma rozkład wykładniczy ($\chi_2^2$) o średniej równej wariancji szumu $\sigma^2$, skąd $P(\mathrm{Per}_{\mathbf{F}} > \eta \mid \mathcal{H}_0) = \exp(-\eta/\sigma^2)$.
    - Estymacja największej wiarygodności (ML) mocy szumu $\hat{\sigma}^2$ w strefie odległości leżącej poza zasięgiem prefiksu cyklicznego $N_{\max} = \lceil (N_{\mathrm{CP}}/N_{\mathrm{FFT}})N_{\mathrm{per}}\rceil$ (z pasmem ochronnym $n_{\mathrm{guard}}$ chroniącym przed wyciekiem z $N_{\max}$ oraz zawinięciem cyklicznym FFT w okolicy $R = 0$, `\cite{braun2014}`).
    - Przeliczenie zadanego prawdopodobieństwa fałszywego alarmu na ramkę $p_{\mathrm{FA}}$ (domyślnie $10^{-3}$) na prawdopodobieństwo pojedynczej komórki $p_{\mathrm{FA,bin}} = 1 - (1 - p_{\mathrm{FA}})^{1/(K_{\mathrm{act}}M)}$ oraz wyznaczenie progu $\eta = -\hat{\sigma}^2 \ln(p_{\mathrm{FA,bin}})$ z jawnym uzasadnieniem użycia $K_{\mathrm{act}}M$ niezależnych stopni swobody zamiast rozmiaru po dopełnieniu zerami.
  - [ ] **Akapit 2: Ograniczenia klasycznego CA-CFAR, 2D interpolacja paraboliczna i estymacja parametrów fizycznych.**
    - Porównanie z uśredniającym detektorem przesuwnego okna (CA-CFAR, `\cite{colone2014}`): w scenach wielocelowych o dużej dynamice mocy energia silniejszego obiektu lub jego listki boczne podnoszą lokalną estymatę tła w oknie trenującym słabszego obiektu, powodując jego **maskowanie** (`\cite{braun2014}`).
    - Zastosowanie 2D interpolacji kwadratowej (parabolicznej) z czterech sąsiednich komórek wokół wykrytego maksimum siatki w celu uzyskania współrzędnych podpikselowych $(\tilde{n}, \tilde{m})$ i skorygowanej mocy piku $\mathrm{Per}_{\mathrm{interp}}$ (`\cite{braun2014}`).
    - Przeliczenie na estymaty fizyczne $(\hat{d}, \hat{v}, \hat{\sigma}_{\mathrm{RCS}})$ z uwzględnieniem wzmocnienia koherentnego okna $G_{\mathrm{win}}$ oraz pełnego dwudrożnego zysku antenowego $G^2$ w monostatycznym równaniu radiolokacji (`\cite{braun2014}`).
  - [ ] **Akapit 3: Iteracyjna ekstrakcja celów — wariant z maskowaniem binarnym (*Binary STC*) i odejmowaniem koherentnym (*Coherent STC*).**
    - Opis porównawczy obu algorytmów iteracyjnych (`\cite{braun2014}`):
      1. **Wariant z maskowaniem binarnym (*Binary STC*):** operuje na mapie mocy $\mathrm{Per}_{\mathbf{F}}$ i masce logicznej $\mathbf{B}$; po wykryciu i interpolacji piku powyżej $\eta$ wygasza w $\mathbf{B}$ elipsę o osiach odpowiadających pełnej szerokości *null-to-null* listka głównego okna $W$ w metryce cyklicznej. Metoda ma minimalną złożoność (bez powtarzania transformat Fouriera), ale tworzy strefę ślepą zasłaniającą słabsze cele w pobliżu silnego echa.
      2. **Wariant z odejmowaniem koherentnym (*Coherent STC*):** operuje na zespolonym periodogramie $\mathrm{CPer}_{\mathbf{F}}$. W każdej iteracji powyżej $\eta$ weryfikuje (Krok 4 algorytmu Brauna), czy znaleziony pik leży wewnątrz węższej elipsy na poziomie $-3\ \text{dB}$ wokół wcześniej wyekstrahowanych celów — w takim wypadku odrzuca go jako rezyduum niedokładnego dopasowania bez zapisywania na listę obiektów. Dla celu właściwego syntetyzuje zespoloną odpowiedź pojedynczego reflektora punktowego z nałożonym oknem $W$ (oraz z analogicznym odjęciem średniej w czasie wolnym, gdy w odbiorniku zastosowano tłumienie ech stałych; dla okna separowalnego dekomponowalną do dwóch szybkich transformat 1D) i odejmuje ją koherentnie od $\mathrm{CPer}_{\mathbf{F}}$. Usuwa to zarówno szczyt główny, jak i listki boczne, odsłaniając słabsze cele.
  - [ ] **Akapit 4: Metryka jakości kontrastu (PNFR) oraz most merytoryczny do Rozdziału 4.**
    - Definicja stosunku mocy szczytu do poziomu tła szumowego PNFR (*Peak-to-Noise-Floor Ratio*, `\cite{wypich2026}`) wyznaczanego poza strefami ochronnymi $\Omega_{\mathrm{noise}}$ wszystkich wykrytych obiektów jako obiektywnego kryterium porównawczego.
    - Zapowiedź weryfikacji eksperymentalnej w Rozdziale 4: porównanie wariantów *Binary STC* i *Coherent STC* w scenariuszu o dużej dynamice mocy (**E5**), wyznaczenie zasięgów granicznych dla sześciu klas celów (**SIM-6**) oraz statystyczna analiza prawdopodobieństwa detekcji $P_D(R)$ metodą Monte Carlo w otoczeniu wielodrogowym (**SIM-7**, `\ref{subsec:sim_clean_performance}`).
- **Czego NIE pisać:** Zaawansowane warianty jednoprzebiegowego CFAR (OS/GO/SO/TM-CFAR), filtry śledzenia wieloobiektowego (Kalman, JPDA, MHT) — analiza dotyczy pojedynczej ramki CPI; nazwy plików `.m` ani odwołania do Rozdziału 3.

---

## 6. Odwołania Skrośne i Plan Etapowy Pisania Rozdziału 2

### 6.1. Tabela etykiet i powiązań międzyrozdziałowych

| Kierunek odwołania | Etykiety (`\label` / `\ref` / `\eqref`) | Miejsce występowania i cel |
| :--- | :--- | :--- |
| Rozdz. 2 $\to$ Rozdz. 1 | `\ref{subsec:wifi_signal}`, `\ref{tab:wifi_params}`, `\ref{subsec:ofdm_modulation}`, `\eqref{eq:ofdm_discrete_ifft}`, `\eqref{eq:ofdm_symbol_duration}` | Parametry 802.11a/ax, luki DC, zasięg bez ISI $\Delta R_{\mathrm{CP}}$, splot kołowy na podnośnych |
| Rozdz. 1 $\to$ Rozdz. 2 *(już w tekście)* | `\ref{subsec:pbr_fundamentals}`, `\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}` | Odesłania z `1.1` i `1.2` do rozdzielczości/prędkości, wzmocnienia szumu i interpolacji luki DC |
| Rozdz. 3 $\to$ Rozdz. 2 *(już w tekście)* | `\ref{sec:passive_radar}`, `\ref{subsec:pbr_fundamentals}`, `\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}`, `\ref{subsec:range_doppler_map}`, `\ref{subsec:target_detection_extraction}` | Odesłania z `3.1`–`3.6` do modelu geometrycznego, równań estymacji, periodogramu 2D i detektorów STC/PNFR |
| Rozdz. 2 $\to$ Rozdz. 4 | `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_doppler_aliasing}`, `\ref{subsec:sim_mcs_noise_enhancement}`, `\ref{subsec:sim_clutter_suppression}`, `\ref{subsec:sim_clean_performance}` | Zapowiedzi eksperymentów E1–E5, SIM-6 i SIM-7 w mostach merytorycznych podrozdziałów `2.1`–`2.5` |

### 6.2. Kolejność realizacji pisania Rozdziału 2 (Kroki W1–W8)

1. **Krok W1 — Audyt i weryfikacja wszystkich wzorów w źródłach PDF:**
   - Otworzyć i zweryfikować wszystkie pozycje z matrycy w Sekcji 4 w oryginalnych plikach PDF (priorytet: `bharadia2013`, `erceg2004tgn`, `skolnik2008`, `braun2014` równ. 3.12–3.113 i Dodatek A, `wypich2026` równ. PNFR, `zielinski2007` tab. 8-1 i równ. 23.13–23.27).
   - Odhaczyć każde równanie w tabeli z Sekcji 4 i dopisać dokładne numery stron/równań.
2. **Krok W2 — Utworzenie tabel Rozdziału 2 w `thesis/tables/`:**
   - Utworzyć [`thesis/tables/tab_cfr_estimators.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_cfr_estimators.tex) (`\label{tab:cfr_estimators}`) oraz [`thesis/tables/tab_window_functions.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_window_functions.tex) (`\label{tab:window_functions}`) — i opcjonalnie `tab_stc_comparison.tex` — z dokładnymi, zweryfikowanymi wartościami liczbowymi ze źródeł.
3. **Krok W3 — Redakcja podrozdziału `2.1`** w `thesis/tex/20_passive_radar.tex` (kontrola wynikowości, brak odwołań do kodu, spójność z Rozdz. 3 i 4).
4. **Krok W4 — Redakcja podrozdziału `2.2`** wraz z włączeniem `tab_cfr_estimators.tex`.
5. **Krok W5 — Redakcja podrozdziału `2.3`** (weryfikacja spójności z opisem tłumienia wolnych celów w `3.5.3` i `3.6`).
6. **Krok W6 — Redakcja podrozdziału `2.4`** wraz z włączeniem `tab_window_functions.tex`.
7. **Krok W7 — Redakcja podrozdziału `2.5`** (kontrola wzorów Brauna, $G^2$ w RCS, $G_{\mathrm{win}}$, Kroku 4 i PNFR).
8. **Krok W8 — Pełna kompilacja i kontrola międzyrozdziałowa:**
   - Kompilacja `pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2`.
   - Kontrola objętości Rozdziału 2 w `thesis/build/main.pdf` (cel: **7,5–9,0 stron**), brak `[?]` / `??`, brak przepełnień marginesów, sprawdzenie odsyłaczy między Rozdziałem 1, 2, 3 i 4.

---

## 7. Checklista Weryfikacji Przed Zamknięciem Rozdziału 2

- [ ] **Weryfikacja źródeł (100%):** Wszystkie równania i wartości liczbowe w tabelach z Sekcji 4 mają status `[x]` potwierdzony bezpośrednio w oryginalnych plikach PDF z Zotero.
- [ ] **Spójność oznaczeń z Rozdziałem 1 i Rozdziałem 3:**
  - [ ] Indeks podnośnej $k \in \{0, \dots, N_{\mathrm{FFT}}-1\}$, aktywne $\mathcal{K}_{\mathrm{act}}$ o liczności $K_{\mathrm{act}}$.
  - [ ] Indeks symbolu (czas wolny) $l \in \{0, \dots, M-1\}$, krok $T_{\mathrm{PRI}} = k_{\mathrm{PRI}} T_{\mathrm{sym}}$.
  - [ ] Symbole nadane $X[k,l]$, odebrane $Y[k,l]$, estymata $\hat{H}[k,l]$, po tłumieniu ech stałych i interpolacji DC $\tilde{H}[k,l]$.
  - [ ] Okno wagowe $W[k,l]$, wymiary siatki po dopełnieniu zerami $N_{\mathrm{per}} \times M_{\mathrm{per}}$, periodogramy $\mathrm{CPer}_{\mathbf{F}}(r,d)$ i $\mathrm{Per}_{\mathbf{F}}(r,d)$.
- [ ] **Zasady stylistyczne i terminologiczne:**
  - [ ] Krótkie zdania, pełna wynikowość między zdaniami (brak lania wody i skrótów myślowych), brak pierwszej osoby oraz zakazanych zwrotów (*„jak łatwo zauważyć”*, *„z oczywistych względów”*); każda stała fizyczna i statystyczna wyjaśniona wprost.
  - [ ] Konsekwentna terminologia monostatyczna (bez „odległości bistatycznej” wobec opisywanego układu), brak nadużywania skrótów `MTI`/`ZF` w prozie, brak nazw plików `.m` i odwołań do Rozdziału 3.
  - [ ] Wszystkie równania i tabele jawnie przywołane (`\ref`, `\eqref`).
- [ ] **Czystość cytowań:** Wyłącznie czyste `\cite{klucz}`, pojedyncze źródło podstawowe przy wzorze, brak martwych kluczy; sprawdzenie kompletności cytowań wszystkich 14 pozycji z [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib) w skali całej pracy.
- [ ] **Objętość i kompilacja PDF:** Rozdział 2 mieści się poniżej lub w granicach docelowej objętości **7,5–9,0 stron** (żaden podrozdział nie przekracza 2 stron), a kompilacja `pdflatex -shell-escape` $\to$ `bibtex` $\to$ `pdflatex × 2` kończy się bez błędów i bez utraty spisu treści.
