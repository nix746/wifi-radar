# Plan Redakcji Rozdziału 4: Badania symulacyjne

Dokument stanowi kompletny, śledzony plan pisania **Rozdziału 4** pracy dyplomowej (docelowy plik źródłowy: [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), etykieta rozdziału: `\label{sec:simulation_results}`, aktualny tytuł roboczy w szablonie: `4. Opis eksperymentów`, proponowany tytuł docelowy po akceptacji planu: **`4. Badania symulacyjne`**). Plan zachowuje pełną spójność ze strukturą pracy ([`docs/plan_structure_migration.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_structure_migration.md)), teorią z Rozdziałów 1–2 ([`docs/plan_chapter_1.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_1.md), [`docs/plan_chapter_2.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_2.md)), opisem oprogramowania w Rozdziale 3 ([`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md)) oraz aktualnym kodem symulatora w [`src/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/), [`lib/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/) i [`scripts/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/).

> [!CAUTION]
> **OBOWIĄZUJĄCY NOWY UKŁAD ROZDZIAŁU 4 (ZAKAZ POWROTU DO `4.1 Założenia badań` / `4.2` / `4.3`):**
> Założenia badań stanowią **nienumerowany wstęp** bezpośrednio pod `\section{Badania symulacyjne}` (bez `\subsection{Założenia badań}` i bez etykiety `\label{subsec:sim_scenarios}`). Obowiązująca numeracja podrozdziałów w [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex) to wyłącznie:
> - **Wstęp** *(założenia badań bez podtytułu)*
> - **`4.1` Ograniczenia technologii** (`4.1.1`–`4.1.4`)
> - **`4.2` Wyniki detekcji** (`4.2.1`–`4.2.3`)

> [!IMPORTANT]
> **Koncepcja dwudzielna Rozdziału 4 i ochrona odwołań skrośnych:**
> Po krótkim wprowadzeniu (*Założenia badań* bezpośrednio pod nagłówkiem rozdziału) Rozdział 4 dzieli się na dwie wyraźne części merytoryczne:
> 1. **Część I — Ograniczenia technologii (`4.1`, podpodrozdziały `4.1.1`–`4.1.4`):** ujednolicona analiza fundamentalnych barier fizycznych radaru pasywnego Wi-Fi bez powtarzania wzorów z Rozdziałów 1–2 i bez przymusu symulacji dla każdego wątku:
>    - **`4.1.1`:** **rozdzielczość odległościowa i prędkościowa** (oba wymiary w jednym miejscu; symulacja `E1` potwierdza wyłącznie rozdzielczość odległościową i koszt pasma/luk DC, natomiast rozdzielczość prędkościowa omawiana jest analitycznie w powiązaniu z konsekwencjami widocznymi w `4.2`),
>    - **`4.1.2`:** **zakres jednoznaczności, rola prefiksu cyklicznego (CP) i aliasing** (granice jednoznaczności w obu wymiarach: $R_{\max}$ i zasięg wolny od ISI $\Delta R_{\mathrm{CP}}$ w osi odległości oraz $v_{\max}$ i aliasing Dopplera w osi prędkości potwierdzony w `E2`),
>    - **`4.1.3`:** **wzmocnienie szumu przy wyższych modulacjach MCS** (`E3`),
>    - **`4.1.4`:** **synteza kompromisu sygnał komunikacyjny–rezultat radarowy** (Wariant B z tabelą zbiorczą `tab:sim_signal_tradeoff`).
> 2. **Część II — Wyniki detekcji (`4.2`, podpodrozdziały `4.2.1`–`4.2.3`):** realistyczny scenariusz otoczenia WLAN (`Model-C`), teoretyczny **zasięg graniczny detekcji pojedynczego celu** (**`SIM-6`**, `rys_4_6_zasieg_graniczny.png`) oraz statystyczna **skuteczność detekcji w środowisku wielocelowym Monte Carlo** (**`SIM-7`**, nowy wariant wykresu **`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`**), z bezpośrednim porównaniem praktycznego zasięgu obu detektorów wobec granicy teoretycznej i wyników innych prac z literatury.
>
> Istniejące etykiety `\label{subsec:sim_...}` przywoływane w napisanych już Rozdziałach 1–3 (`10_wifi_signal.tex`, `20_passive_radar.tex`, `30_radar_implementation.tex`) zostają zachowane (`subsec:sim_bandwidth_resolution`, `subsec:sim_doppler_aliasing`, `subsec:sim_mcs_noise_enhancement`). Przy przeniesieniu analizy prefiksu cyklicznego do `4.1.2` zaktualizowano odwołanie w [`10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex) (linia 49) z `subsec:sim_bandwidth_resolution` na `subsec:sim_doppler_aliasing`. Pliki graficzne na dysku pozostają w katalogu [`thesis/img/ch4_sim/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/) pod dotychczasowymi nazwami, aby nie zmieniać skryptów MATLAB, natomiast w dokumencie LaTeX włączone wykresy otrzymują automatycznie ciągłą numerację.

---

## 1. Tablica Śledzenia Postępów Redakcji

| Podrozdział | Tytuł docelowy | Etykieta `\label` | Limit stron | Rysunki / Tabele | Równania | Status weryfikacji danych | Status redakcji |
| :---: | :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| **Wstęp** | Założenia badań *(bez podtytułu)* | *(brak)* | 0,8–1,0 str. | 0 rys., 0 tab. | 0 *(odwołania `\eqref`)* | [x] Zweryfikowane w kodzie | [x] Napisane |
| **4.1** | Ograniczenia technologii *(wstęp + 4.1.1–4.1.4)* | `subsec:tech_limitations` | **4,3–5,2 str.** | **3 rys.** (`rys_4_1`–`4_3`), **1 tab.** (`tab:sim_signal_tradeoff`) | **0 powtarzanych** *(odwołania `\eqref` do Rozdz. 1–2)* | [x] Zweryfikowane (E1–E3 + PDF) | [x] Napisane |
| *4.1.1* | *Rozdzielczość odległościowa i prędkościowa* | `subsec:sim_bandwidth_resolution` | 1,4–1,7 str. | **Rys.** ([`rys_4_1_przekroj_odleglosci_pasma.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_1_przekroj_odleglosci_pasma.png)) *(symulacja tylko dla osi R)* | 0 powtarzanych *(odwołanie do `\eqref{eq:grid_to_physical_axes}`, `\eqref{eq:thermal_noise_power}`, `\eqref{eq:per_power_gain}`)* | [x] Zweryfikowane w E1 | [x] Napisane |
| *4.1.2* | *Zakres jednoznaczności, prefiks cykliczny i aliasing* | `subsec:sim_doppler_aliasing` | 1,3–1,6 str. | **Rys.** ([`rys_4_2_aliasing_dopplera.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_2_aliasing_dopplera.png)) | 0 powtarzanych *(odwołanie do `\eqref{eq:grid_to_physical_axes}`, `\eqref{eq:ofdm_symbol_duration}`, `\eqref{eq:ml_noise_estimator}`)* | [x] Zweryfikowane w E2 | [x] Napisane |
| *4.1.3* | *Wzmocnienie szumu (MCS)* | `subsec:sim_mcs_noise_enhancement` | 1,2–1,4 str. | **Rys.** ([`rys_4_3_wzmocnienie_szumu_mcs.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_3_wzmocnienie_szumu_mcs.png)) | 0 powtarzanych *(odwołanie do `\eqref{eq:zf_noise_enhancement}`)* | [x] Zweryfikowane w E3 + PDF | [x] Napisane |
| *4.1.4* | *Synteza kompromisu sygnał–rezultat* | `subsec:sim_signal_radar_tradeoff` | 0,5–0,7 str. | **Tab. `tab:sim_signal_tradeoff`** *(Wariant B zatwierdzony)* | 0 | [x] Zweryfikowane (W2) | [x] Napisane |
| **4.2** | Wyniki detekcji *(wstęp + 4.2.1–4.2.3)* | `subsec:sim_results` | **4,0–5,0 str.** | **2 rys.** (`rys_4_6`, nowy `rys_4_7`), **2 tab.** (`tab:sim_results_scenario`, `tab:sim_mc_summary`) | **0 powtarzanych** *(odwołania do 2.1, 2.5)* | [x] Zweryfikowane w `.mat` | [x] Napisane |
| *4.2.1* | *Scenariusz badawczy* | `subsec:sim_results_scenario` | 1,0–1,2 str. | **Tab. `tab:sim_results_scenario`** | 0 | [x] Zweryfikowane w kodzie | [x] Napisane |
| *4.2.2* | *Zasięg graniczny* | `subsec:sim_range_limits` | 1,2–1,5 str. | **Rys.** ([`rys_4_6_zasieg_graniczny.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_6_zasieg_graniczny.png)) | 0 | [x] `exp6_range_limits.mat` | [x] Napisane |
| *4.2.3* | *Skuteczność detekcji (Monte Carlo)* | `subsec:sim_monte_carlo_results` | 1,8–2,2 str. | **Rys.** ([`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png)), **Tab. `tab:sim_mc_summary`** | 0 | [x] `exp7_mc_environment_equal_max_range.mat` | [x] Napisane |
| **SUMA** | **Rozdział 4 (całość)** | `sec:simulation_results` | **9,1–11,2 str.** | **5 rys., 3 tab.** | **0 powtarzanych** | **Postęp: W1–W7 wykonane** | **[x] Zakończone** |

---

## 2. Zasady Redakcji Rozdziału 4 (Zestawione z Planów Rozdziałów 1–3 i `plan_deliverables.md`)

> [!IMPORTANT]
> **Najważniejsza zasada pisania Rozdziału 4 — prymat wniosków i interpretacji:**
> - **Najważniejsze są wnioski oraz interpretacja fizyczna i inżynierska**, a nie samo suche podanie wyników z wykresów i tabel. Każdy wynik musi prowadzić do odpowiedzi na pytania: *dlaczego tak się dzieje*, *jaki kompromis między parametrem sygnału a rezultatem radarowym ujawnia* oraz *jakie ma to konsekwencje projektowe*.
> - **Zdania mają być krótkie i konkretne** (bez wielokrotnie złożonych tasiemców i bez ozdobników typowych dla LLM).
> - **Ścisły ciąg przyczynowo-skutkowy:** *zjawisko/parametr sygnału $\to$ obserwacja (analityczna lub z wykresu) $\to$ przyczyna fizyczna $\to$ kompromis i wniosek praktyczny*.
> - **Zero lania wody — przechodzimy od razu do rzeczy:** każde zdanie wnosi konkretną informację fizyczną, liczbową lub metodologiczną.
> - **Dyscyplina objętościowa:** celujemy w dolną połowę przedziału **8,8–10,8 stron** (wraz z Rozdziałem 3 gwarantuje to wyraźną dominację części praktycznej nad ok. 10–12 stronami teorii z Rozdziałów 1–2).

### 2.1. Forma gramatyczna i zakaz skrótów myślowych (*Explicite Engineering Writing*)
1. **Forma bezosobowa czasu przeszłego dla badań i wyników:** Opis konfiguracji eksperymentów, przebiegu symulacji oraz zaobserwowanych zależności prowadzimy wyłącznie w formie bezosobowej czasu przeszłego (*„zbadano”*, *„przeprowadzono”*, *„wyznaczono”*, *„zaobserwowano”*, *„porównano”*, *„wykazano”*), całkowicie unikając pierwszej osoby (*„zrobiłem”*, *„zbadałem”*, *„uzyskałem”*).
2. **Czas teraźniejszy dla praw fizyki:** Ogólne zależności matematyczne i prawa propagacji opisujemy w czasie teraźniejszym ogólnym lub w stronie biernej (np. *„moc szumu termicznego rośnie liniowo z pasmem”*, *„wykres przedstawia przekrój periodogramu”*).
3. **Zakaz zwrotów uogólniających:** Nie wolno używać sformułowań *„jak łatwo zauważyć”*, *„z oczywistych względów”*, *„co wynika samo przez się”*, *„jak powszechnie wiadomo”*.
4. **Jawne uzasadnienie każdej stałej liczbowej:** Czytelnik nie może domyślać się pochodzenia współczynników w równaniach i przeliczeniach:
   - czynnik $2$ w $\Delta R = c/(2B)$ i $R_{\max} = c/(2\Delta f)$ wynika z dwudrożnej drogi fali do celu i z powrotem;
   - czynnik $4$ w $v_{\max} = c/(4 f_c T_{\mathrm{PRI}})$ wynika z połączenia warunku Nyquista $|f_D| \le 1/(2T_{\mathrm{PRI}})$ oraz dwudrożnego przesunięcia Dopplera $f_D = 2vf_c/c$;
   - przyrost podłogi szumowej o ok. $3{,}01~\mathrm{dB}$ na każde podwojenie pasma wynika z $10\log_{10} 2$, a przejście $20 \to 160~\mathrm{MHz}$ daje $10\log_{10} 8 \approx 9{,}03~\mathrm{dB}$;
   - załamanie spadku mocy w strefie NLOS z $1/R^4$ na $1/R^7$ wynika z podwojenia wykładnika tłumienia ścieżki $2 n_{\mathrm{NLOS}} = 2 \cdot 3{,}5 = 7$ na drodze dwudrożnej.

### 2.2. Protokół weryfikacji danych liczbowych oraz zakaz powtarzania wzorów

> [!CAUTION]
> **Aktualizacja budżetu mocy ($P_{\mathrm{rx}} = -50~\mathrm{dBm}$) i zakaz przepisywania nieaktualnych liczb:**
> W starszych notatkach ([`docs/plan_deliverables.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_deliverables.md)) podawano historyczne wartości obliczone dla $P_{\mathrm{rx}} = -63~\mathrm{dBm}$ (np. $\mathrm{SNR}_{\mathrm{eff}} = 30{,}96\text{--}21{,}93~\mathrm{dB}$ w E1 czy wyższe $R_{\max}$ w SIM-6) oraz starszą wersję SIM-7 ($N = 120$, zakres $1\text{--}29~\mathrm{m}$). Od aktualnej rewizji kodu [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m) obowiązuje **$P_{\mathrm{rx}} = -50~\mathrm{dBm}$** (odpowiednik $70~\mathrm{dB}$ tłumienia izolacją antenową i analogowym SIC przy $P_{\mathrm{Tx}} = 20~\mathrm{dBm}$).
> **Każda wartość liczbowa** (SNR, PNFR, próg CFAR $\eta$, $R_{\max}$, $P_D$, $R_{50}$, $R_{80}$, RMSE) wpisana do [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex) **musi zostać odczytana bezpośrednio z aktualnego uruchomienia skryptów `gen_fig_4_1`–`gen_fig_4_3` oraz ze zweryfikowanych plików cache `.mat`** (`exp6_range_limits.mat`, `exp7_mc_environment_equal_max_range.mat`).

> [!IMPORTANT]
> **Zakaz powtarzania wzorów z wcześniejszych rozdziałów:**
> W Rozdziale 4 **nie powtarzamy wzorów** wprowadzonych już w Rozdziałach 1–2 (równanie radarowe `\eqref{eq:radar_equation_los}`, szum termiczny `\eqref{eq:thermal_noise_power}`, estymator CFR `\eqref{eq:cfr_zf_estimator}`, współczynnik wzmocnienia szumu `\eqref{eq:zf_noise_enhancement}`, tłumienie ech stałych `\eqref{eq:mti_slow_time_mean}`, periodogram i zysk koherentny `\eqref{eq:per_power_gain}`, przeliczenie osi `\eqref{eq:grid_to_physical_axes}`, estymator szumu `\eqref{eq:ml_noise_estimator}`, próg CFAR `\eqref{eq:cfar_threshold}`, PNFR `\eqref{eq:pnfr_metric}`). Przytaczamy wyłącznie ich użycie przez odwołania `\eqref{...}` i `\ref{...}`. Zależności na rozdzielczość i granice jednoznaczności (wynikające bezpośrednio z `\eqref{eq:grid_to_physical_axes}` oraz parametrów z Rozdziału 1) podajemy zwięźle w tekście bez rozbudowanych bloków równań i bez duplikowania wyprowadzeń, zachowując spójną notację ($K_{\mathrm{act}}$, $\Delta f$, $M$, $T_{\mathrm{PRI}}$, $k_{\mathrm{PRI}}$, $T_{\mathrm{sym}}$, $T_{\mathrm{CP}}$, $f_c$, $c$).

### 2.3. Jednolita terminologia, oszczędność skrótów i separacja od kodu
1. **Konsekwentna terminologia monostatyczna:** System opisuje się konsekwentnie jako **układ współlokowany (konfiguracja monostatyczna z dwiema odizolowanymi antenami Tx/Rx)**. Nie używamy określeń *„odległość bistatyczna”* ani *„równanie bistatyczne”*.
2. **Oszczędność skrótów `MTI` i `ZF` w prozie:** W tytułach podrozdziałów i bieżącym tekście unikamy nadużywania skrótów `MTI` oraz `ZF`. Posługujemy się opisami polskimi (*dzielenie podnośnych*, *odjęcie średniej czasowej*, *tłumienie ech stałych*), zachowując spójność z Rozdziałami 2 i 3.
3. **Nazewnictwo metod ekstrakcji celów:** W prozie stosujemy nazwy polskie wraz z nazwą z wykresów w nawiasie przy wprowadzeniu: *wariant z maskowaniem binarnym (\textit{Binary STC})* oraz *wariant z odejmowaniem koherentnym (\textit{Coherent STC})*.
4. **Separacja wyników od kodu implementacyjnego:** W Rozdziale 4 nie umieszczamy listingów kodu, list argumentów funkcji ani przedrostków katalogów (`src/`, `lib/`, `scripts/`). W przypadku odwołań do działania algorytmów odsyłamy czytelnika do odpowiednich podrozdziałów Rozdziału 2 (`\ref{subsec:...}`, `\eqref{...}`) lub Rozdziału 3 (`\ref{subsec:...}`).

### 2.4. Elastyczna struktura narracji wynikowo-interpretacyjnej (brak przymusu symulacji w `4.1`)
Zamiast sztywnego schematu wymuszającego osobne udowodnienie symulacyjne każdego zagadnienia, opis w Rozdziale 4 prowadzimy elastycznie według potrzeb merytorycznych:
1. **Brak przymusu symulacji dla analiz teoretyczno-parametrycznych:** Nie każde zjawisko w `4.1` wymaga osobnego wykresu symulacyjnego — przykładowo rozdzielczość prędkościowa w `4.1.1` oraz rola prefiksu cyklicznego i zasięg jednoznaczny w `4.1.2` omawiane są analitycznie na podstawie parametrów standardu z Rozdziału 1 i zależności z Rozdziału 2, z wyraźnym wskazaniem ich praktycznych skutków w wynikach detekcji z podrozdziału `4.2`.
2. **Nacisk na kompromis sygnał–rezultat przy prezentacji wykresów i tabel:** Tam, gdzie prezentowany jest wykres lub tabela (`E1`–`E3`, `SIM-6`, `SIM-7`), zwięźle wskazujemy jedynie parametry różnicujące względem bazy ze wstępu rozdziału, po czym główny ciężar tekstu przenosimy na **odczyt ilościowy, wyjaśnienie mechanizmu fizycznego, kompromis pomiędzy parametrem sygnału a rezultatem radarowym oraz wnioski projektowe**.

### 2.5. Obiekty, cytowania, typografia LaTeX, kompilacja PDF i wymogi uczelni (JSA / WIEiT)
1. **Zasada *Single Source of Truth*:** Tekst Rozdziału 4 powstaje od razu w [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), a tabele w [`thesis/tables/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/) — bez tworzenia równoległych brudnopisów w Markdownie.
2. **Zero „wiszących” obiektów:** Wszystkie włączone rysunki i obie tabele muszą posiadać jawne przywołanie (`\ref{...}`) oraz rozbudowany komentarz interpretacyjny i wnioski w tekście.
3. **Zasady cytowań — porównywanie wyników z literaturą i ochrona `thesis/bibliography.bib`:**
   - **Rola cytowań w Rozdziale 4:** Odwołania do literatury w Rozdziale 4 powinny **przede wszystkim porównywać uzyskane wyniki z wynikami innych prac** (np. kontrast PNFR przy wyższych QAM wobec 5G NR w `\cite{wypich2026}`, tłumienie wolnych celów i typowe zasięgi Wi-Fi PBR w `\cite{colone2014}`, ograniczenia zasięgu i clutteru w `\cite{zhuCommodityWiFiBasedWireless2024}`, `\cite{sorbianWykorzystanieSieciWifi2025}`, koszt obliczeniowy w `\cite{diseglioReducingComputationalComplexity2022}`, założenia izolacji przesłuchu w `\cite{bharadia2013}`), zamiast powtarzać ogólne definicje podręcznikowe omówione już w Rozdziałach 1–2.
   - **Obowiązek weryfikacji liczb w źródłach:** Każda konkretna liczba lub obserwacja przytaczana z pracy porównawczej musi zostać zweryfikowana bezpośrednio w odpowiednim pliku PDF z Zotero przed wpisaniem do pliku `.tex`.
   - Wyłącznie czyste `\cite{klucz}` (bez `[rozdz.~X, str.~Y]`), zakaz ręcznej edycji [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib), parafraza inżynierska własnymi słowami; pakiety MATLAB-a nie wchodzą do bibliografii.
   - Rozdział 4 pomaga domknąć wymóg zacytowania w tekście pracy wszystkich **14 pozycji** obecnych w `bibliography.bib` przed usunięciem `\nocite{*}`.
4. **Polska typografia w LaTeX:** Twarda spacja `~` po spójnikach jednoliterowych (`i~`, `w~`, `z~`, `o~`, `a~`, `u~`) oraz przed jednostkami (`40~MHz`, `-50~dBm`, `37{,}3~m`), przecinek dziesiętny w trybie matematycznym jako `{,}` (`3{,}75~\mathrm{m}`), półpauzy `--`.
5. **Zasady kompilacji PDF i ochrony spisu treści:** Zgodnie z [`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md) stosujemy wyłącznie sekwencję **`pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2`** (nigdy pojedynczy przebieg ani `latexmk`, gdyż `autoClean.run: onFailed` usuwa `.toc`, `.lof`, `.lot`).
6. **Wytyczne uczelni (JSA, stylometria, szablon WIEiT):** Spójny, autorski styl inżynierski pod kątem weryfikacji JSA; pełna zgodność z szablonem WIEiT AGH (**Instytut Telekomunikacji i Cyberbezpieczeństwa**).

### 2.6. Checklista anty-uwagowa z redakcji Rozdziału 2 (spójność stylu)
Zgodnie z doświadczeniami z redakcji podrozdziału `2.1` ([`docs/plan_chapter_2.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_2.md), sekcja 2.8) podczas pisania Rozdziału 4 obowiązują dodatkowo:
- **Czytelność ponad przesadną naukowość:** krótkie zdania (< 25 słów), rozbijanie zdań zawierających rozwinięcia skrótów lub dwa odrębne wątki, brak potocyzmów (*„tzw.”* przy znanych terminach, *„jest bardzo słabe”*, podwójne zaimki).
- **Higiena skrótów i jednostek:** każdy skrót rozwijany przy pierwszym użyciu w rozdziale (w tekście i na ewentualnych schematach); jednolite symboliczne jednostki ($\mu\mathrm{s}$, $\mathrm{ms}$, $\mathrm{ns}$, $\mathrm{m}$, $\mathrm{dB}$); jawne przeliczanie skali liniowej i decybelowej.
- **Poprawność przyczynowo-logiczna przy wzorach i założeniach:** nie pisać *„przyjęto na podstawie równania (X)”*, gdy wartość jest parametrem wejściowym; wyraźnie nazywać przyjęte założenia symulacyjne i używać dynamicznych odwołań `\ref{...}` zamiast wpisanych na sztywno numerów rozdziałów/podrozdziałów.
- **Skalowanie figur i schematów:** rysunki wektorowe/TikZ rysowane w naturalnej skali bez sztucznego rozciągania rozmiaru czcionki powyżej tekstu głównego (`12 pt`).

---

## 3. Szczegółowy Plan Wstępu i Podrozdziałów (`4.1`–`4.2`)

### Wstęp Rozdziału 4: Założenia badań *(bez osobnego podrozdziału)*
- **Docelowa objętość:** 0,8–1,0 strony (~250–300 słów).
- **Obiekty:** 0 rysunków, 0 tabel, 0 równań (odwołania do `\ref{tab:wifi_params}`, `\ref{tab:channel_tgax_rcs}`, `\eqref{eq:radar_equation_los}`, `\eqref{eq:thermal_noise_power}`).
- **Plan akapitów:**
  - **Akapit 1 — Wspólny punkt pracy symulatora:** Zdefiniowanie jednolitych warunków referencyjnych wynikających z [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m) i [`lib/configure_targets.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m): standard domyślny IEEE~802.11ax w paśmie $5~\mathrm{GHz}$ ($f_c = 5{,}5~\mathrm{GHz}$), moc nadajnika ograniczona przepisami do $P_{\mathrm{Tx}} = 20~\mathrm{dBm}$ ($100~\mathrm{mW}$ EIRP), zysk anten $G = 1$ ($0~\mathrm{dBi}$), moc resztkowego przesłuchu bezpośredniego i clutteru po izolacji antenowej i analogowym SIC równa $P_{\mathrm{rx}} = -50~\mathrm{dBm}$ (co odpowiada $70~\mathrm{dB}$ tłumienia), współczynnik szumów odbiornika $F = 7~\mathrm{dB}$ w temperaturze odniesienia $T_0 = 290~\mathrm{K}$, prefiks cykliczny $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$, stały czas trwania pojedynczej ramki $T_{\mathrm{CPI}} \approx 3{,}81~\mathrm{ms}$ ($M = 280$ symboli danych w 802.11ax przy automatycznym skalowaniu rozmiaru ładunku) oraz prawdopodobieństwo fałszywego alarmu na ramkę $p_{\mathrm{FA}} = 10^{-3}$.
  - **Akapit 2 — Dobór modeli kanału TGax (`Model-A` vs. `Model-C`):** Zwięzłe przypomnienie roli obu użytych profili z tabeli `\ref{tab:channel_tgax_rcs}` (`\cite{erceg2004tgn}`): w podrozdziale `\ref{subsec:tech_limitations}` zastosowano bezodbiiciowy kanał odniesienia `Model-A` ($\tau_{\mathrm{rms}} = 0~\mathrm{ns}$, $d_{\mathrm{BP}} = \infty$), aby odizolować pojedyncze ograniczenia warstwy fizycznej bez zakłóceń wielodrogowych; natomiast w podrozdziale `\ref{subsec:sim_results}` przyjęto realistyczny profil biurowo-mieszkalny `Model-C` ($\tau_{\mathrm{rms}} = 30~\mathrm{ns}$, $d_{\mathrm{BP}} = 5~\mathrm{m}$). Przypomnienie deterministycznej powtarzalności przez kontrolę ziarna generatora losowego.
  - **Akapit 3 — Organizacja badań w rozdziale:** Zapowiedź dwuetapowego układu: podrozdział `\ref{subsec:tech_limitations}` analizuje izolowane ograniczenia fizyczne technologii i kompromisy między parametrami sygnału Wi-Fi a wynikiem radarowym (ujednolicone ujęcie rozdzielczości w obu wymiarach, granice jednoznaczności wraz z rolą prefiksu cyklicznego i aliasingiem Dopplera oraz wzmocnienie szumu przy wyższych MCS), natomiast podrozdział `\ref{subsec:sim_results}` zestawia teoretyczną granicę zasięgu pojedynczego celu z wynikami statystycznymi Monte Carlo w realistycznym scenariuszu wielocelowym i konfrontuje je z wynikami innych prac.
- **Czego NIE pisać:** Powtarzania pełnej tabeli parametrów PHY (jest w `1.1`), powtarzania wzorów z Rozdziałów 1–2 ani szczegółów implementacji w MATLAB-ie (są w Rozdz. 3).

---

### Podrozdział 4.1: Ograniczenia technologii (`\label{subsec:tech_limitations}`)
- **Docelowa objętość:** 4,0–4,8 stron łącznie (krótki wstęp ~0,15 str. + 4 podpodrozdziały `4.1.1`–`4.1.4`).
- **Krótkie wprowadzenie (2 zdania):** Wskazanie, że radar pasywny wykorzystujący transmisję Wi-Fi podlega ograniczeniom narzuconym przez parametry sygnału komunikacyjnego IEEE~802.11. Każda próba poprawy własności komunikacyjnych lub jednej z cech detekcji (np. szersze pasmo, dłuższy symbol, wyższy rząd modulacji QAM) wiąże się z bezpośrednim kompromisem po stronie czułości, jednoznaczności albo złożoności przetwarzania.

#### 4.1.1. Rozdzielczość odległościowa i prędkościowa (`\label{subsec:sim_bandwidth_resolution}`)
- **Docelowa objętość:** 1,4–1,7 strony.
- **Obiekty:** **Rys.** ([`rys_4_1_przekroj_odleglosci_pasma.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_1_przekroj_odleglosci_pasma.png)) *(lub wariant przeprojektowany — zob. sekcja robocza poniżej)*, **0 powtarzanych wzorów** (przywołanie zależności na przeliczenie osi `\eqref{eq:grid_to_physical_axes}`, szumu termicznego `\eqref{eq:thermal_noise_power}`, zysku przetwarzania koherentnego `\eqref{eq:per_power_gain}`, okna `\eqref{eq:window_2d_sep}` oraz parametrów z `\ref{tab:wifi_params}`).
- **Część A — Rozdzielczość odległościowa (analiza + potwierdzenie symulacyjne `E1`):**
  - Zależność rozdzielczości Rayleigha od pasma aktywnego $B_{\mathrm{act}} = K_{\mathrm{act}}\Delta f$ wynikająca z `\eqref{eq:grid_to_physical_axes}` (z pominięciem wyprowadzeń): dla kanałów $20$, $40$, $80$ i $160~\mathrm{MHz}$ krok nominalny $\Delta R = c/(2B)$ wynosi $7{,}50$, $3{,}75$, $1{,}88$ i $0{,}94~\mathrm{m}$, natomiast po uwzględnieniu pasm ochronnych rzeczywista rozdzielczość $\Delta R_{\mathrm{act}}$ wynosi $9{,}23~\mathrm{m}$ w 802.11a ($K_{\mathrm{act}} = 52$) oraz $7{,}93$, $3{,}97$, $1{,}93$ i $0{,}96~\mathrm{m}$ w 802.11ax (`\cite{braun2014}`).
  - **Konfiguracja Eksperymentu E1 ([`gen_fig_4_1_bandwidth_cut.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_1_bandwidth_cut.m)):** Standard 802.11ax, MCS~0 (BPSK, stała amplituda eliminująca wpływ wzmocnienia szumu), `Model-A`, dwa obiekty o jednakowej prędkości $v = +6{,}0~\mathrm{m/s}$ oddalone o $3{,}75~\mathrm{m}$: pieszy ($R_1 = 7{,}50~\mathrm{m}$, $\sigma = 1~\mathrm{m}^2$) oraz samochód ($R_2 = 11{,}25~\mathrm{m}$, $\sigma = 10~\mathrm{m}^2$); porównanie przekrojów 1D `Per_F` dla `CBW20`–`CBW160`.
  - **Odczyt z wykresu (`rys_4_1`) — zweryfikowane w Kroku W2:**
    - `20 MHz` ($\Delta R_{\mathrm{act}} = 7{,}93~\mathrm{m}$): oba cele zlewają się w jeden szeroki listek (maksimum zbiorcze `+13,2 dB`, mediana 2D `-45,9 dB`).
    - `40 MHz` ($\Delta R = 3{,}75~\mathrm{m}$, lecz $\Delta R_{\mathrm{act}} = 3{,}97~\mathrm{m}$): zawężenie pasma przez podnośne ochronne oraz poszerzenie listka głównego oknem Blackmana–Harrisa (`\eqref{eq:window_2d_sep}`) powoduje interferencję fazową — maksima są przesunięte i spłaszczone (brak piku pieszego, wartość w okolicy $8{,}44~\mathrm{m}$ spada do $5{,}91~\mathrm{dB}$, a maksimum samochodu $+19{,}4~\mathrm{dB}$ przesuwa się poza $11{,}25~\mathrm{m}$).
    - `80 MHz` ($\Delta R_{\mathrm{act}} = 1{,}93~\mathrm{m}$): dwa wyraźnie rozdzielone maksima (`+22,05 dB` przy `6,56 m` oraz `+25,83 dB` przy `11,72 m`) z głębokim siodłem `-7,52 dB` (separacja piku słabszego celu `29,57 dB`, podłoga dalekiego pola `-39,17 dB`, mediana 2D `-39,6 dB`).
    - `160 MHz` ($\Delta R_{\mathrm{act}} = 0{,}96~\mathrm{m}$): ostre i dokładnie zlokalizowane piki w `7,50 m` (`+27,10 dB`) oraz `11,25 m` (`+30,03 dB`) z siodłem `5,26 dB` (separacja `21,84 dB` powyżej `20 dB`, mediana 2D `-36,6 dB`).
  - **Analiza budżetu szumowego i kompromis pasma:** Przy stałym limicie mocy EIRP ($P_{\mathrm{Tx}} = 20~\mathrm{dBm}$) każde podwojenie pasma $B$ podnosi moc szumu termicznego z `\eqref{eq:thermal_noise_power}` o $10\log_{10} 2 \approx 3{,}01~\mathrm{dB}$ ($P_N = -93{,}96 \to -90{,}95 \to -87{,}94 \to -84{,}93~\mathrm{dBm}$, łącznie o **$+9{,}03~\mathrm{dB}$** między $20$ a $160~\mathrm{MHz}$, redukując wejściowy $\mathrm{SNR}_{\mathrm{eff}} = P_{\mathrm{rx}} - P_N$ z $43{,}96$ do $34{,}93~\mathrm{dB}$). W pojedynczej ramce o stałym czasie $T_{\mathrm{CPI}}$ stratę tę kompensuje jednoczesny $8{,}23$-krotny wzrost liczby aktywnych podnośnych $K_{\mathrm{act}}$ ($242 \to 1992$, czyli $+9{,}15~\mathrm{dB}$ zysku koherentnego z `\eqref{eq:per_power_gain}`), lecz kosztem jest wyższa podłoga w strefie dalekiej w `160 MHz` (**`-28,07 dB`** wobec `-39,17 dB` w `80 MHz` i `-46,93 dB` w `40 MHz`) wynikająca z interpolacji szerszych przerw widmowych (23 podnośne centralne i dwie 5-podnośne luki podkanałów).
- **Część B — Rozdzielczość prędkościowa (analiza bez osobnej symulacji i powiązanie z `4.2`):**
  - Zgodnie z `\eqref{eq:grid_to_physical_axes}` rozdzielczość prędkościowa $\Delta v = c / (2 f_c T_{\mathrm{CPI}})$ zależy wyłącznie od długości fali i czasu koherentnej integracji $T_{\mathrm{CPI}} = M T_{\mathrm{PRI}}$.
  - Dla pojedynczej ramki 802.11ax ($M = 280$, $T_{\mathrm{sym}} = 13{,}6~\mu\mathrm{s}$, $T_{\mathrm{CPI}} \approx 3{,}81~\mathrm{ms}$, $f_c = 5{,}5~\mathrm{GHz}$) wynosi ona **$\Delta v \approx 7{,}16~\mathrm{m/s}$** ($25{,}8~\mathrm{km/h}$), a po zastosowaniu okna Blackmana–Harrisa szerokość listka głównego między pierwszymi zerami rozciąga się dodatkowo czterokrotnie (`\ref{subsec:range_doppler_map}`).
  - **Kluczowy wniosek i konsekwencje praktyczne:** O ile rozdzielczość odległościowa przy `CBW80/160` ($1\text{--}2~\mathrm{m}$) wystarcza do rozróżniania pojazdów i pieszych, o tyle rozdzielczość prędkościowa pojedynczej ramki jest wielokrotnie za zgrubna do separacji obiektów o zbliżonym dystansie poruszających się z miejskimi prędkościami. Bezpośrednim skutkiem tej dysproporcji (ukazanym w `4.2`) jest silne tłumienie celów wolnych ($|v| \le 2~\mathrm{m/s}$) przez filtr ech stałych i wysoki błąd estymacji prędkości $\mathrm{RMSE}_v \approx 5{,}2\text{--}6{,}2~\mathrm{m/s}$. Osiągnięcie $\Delta v < 0{,}5~\mathrm{m/s}$ wymagałoby koherentnej integracji wieloramkowej ($T_{\mathrm{CPI}} > 55~\mathrm{ms}$).

#### 4.1.2. Zakres jednoznaczności, prefiks cykliczny i aliasing (`\label{subsec:sim_doppler_aliasing}`)
- **Docelowa objętość:** 1,3–1,6 strony.
- **Obiekty:** **Rys.** ([`rys_4_2_aliasing_dopplera.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_2_aliasing_dopplera.png)) *(lub wariant przeprojektowany — zob. sekcja robocza poniżej)*, **0 powtarzanych wzorów** (odwołania do `\eqref{eq:grid_to_physical_axes}`, `\eqref{eq:ofdm_symbol_duration}`, `\eqref{eq:ml_noise_estimator}` oraz `\ref{subsec:ofdm_modulation}`).
- **Część A — Jednoznaczność odległościowa i rola prefiksu cyklicznego (CP) (analiza bez osobnej symulacji):**
  - Z `\eqref{eq:grid_to_physical_axes}` wynika zasięg jednoznaczny $R_{\max} = c/(2\Delta f)$, który wynosi $480~\mathrm{m}$ w 802.11a ($\Delta f = 312{,}5~\mathrm{kHz}$) i wzrasta czterokrotnie do **$1920~\mathrm{m}$** w 802.11ax ($\Delta f = 78{,}125~\mathrm{kHz}$).
  - Rzeczywisty użyteczny zasięg pracy wyznacza jednak nie $R_{\max}$, lecz czas trwania prefiksu cyklicznego $T_{\mathrm{CP}}$ (wprowadzonego w `\ref{subsec:ofdm_modulation}`):
    1. **Ochrona przed ISI i zasięg bezinterferencyjny:** Dopóki opóźnienie echa spełnia $\tau \le T_{\mathrm{CP}}$, prefiks całkowicie pochłania opóźnienia wielodrogowe i zapobiega interferencji międzysymbolowej. Dla domyślnego $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$ daje to granicę $\Delta R_{\mathrm{CP}} = c T_{\mathrm{CP}}/2 \approx 120~\mathrm{m}$ (wydłużaną do $240$ i $480~\mathrm{m}$ dla opcjonalnych $T_{\mathrm{CP}} = 1{,}6$ i $3{,}2~\mu\mathrm{s}$ w 802.11ax `\cite{braun2014}`), co bezpiecznie przewyższa rzeczywisty zasięg detekcji wyznaczony budżetem mocy w `4.2` ($< 45~\mathrm{m}$).
    2. **Splot kołowy i estymacja szumu:** Dzięki zachowaniu warunku $\tau \le T_{\mathrm{CP}}$ splot liniowy kanału zamienia się w splot kołowy, redukując estymację kanału do dzielenia podnośnych (`\eqref{eq:cfr_zf_estimator}`), a komórki leżące powyżej $\Delta R_{\mathrm{CP}}$ na mapie stanowią strefę $\Omega_N$ do estymacji tła szumowego `\eqref{eq:ml_noise_estimator}`.
- **Część B — Jednoznaczność prędkościowa i aliasing Dopplera (kompromis numerologii + `E2`):**
  - **Kompromis numerologii 802.11ax vs. 802.11a:** Czterokrotne zagęszczenie podnośnych w 802.11ax, korzystne dla $R_{\max}$ i odporności na rozmycie opóźnieniowe, wydłuża czas symbolu $3{,}4$-krotnie ($13{,}6~\mu\mathrm{s}$ wobec $4{,}0~\mu\mathrm{s}$ przy $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$, `\eqref{eq:ofdm_symbol_duration}`). Z warunku Nyquista $|f_D| \le 1/(2T_{\mathrm{PRI}})$ i dwudrożnego przesunięcia Dopplera (`\eqref{eq:two_way_delay_doppler}`) prędkość jednoznaczna $|v| \le v_{\max} = c/(4 f_c T_{\mathrm{PRI}})$ maleje w 802.11ax przy $f_c = 5{,}5~\mathrm{GHz}$ z $\pm 3409{,}1$ do $\pm 1002{,}7~\mathrm{m/s}$ dla ciągłych symboli ($k_{\mathrm{PRI}} = 1$).
  - W transmisji z przerwami między pakietami lub przy podpróbkowaniu czasu wolnego ($k_{\mathrm{PRI}} = 60$, co odpowiada $T_{\mathrm{PRI}} = 240~\mu\mathrm{s}$ w 802.11a i $816~\mu\mathrm{s}$ w 802.11ax) granica jednoznaczności w 802.11ax spada z $\pm 56{,}82~\mathrm{m/s}$ do zaledwie **$\pm 16{,}71~\mathrm{m/s}$** ($60{,}2~\mathrm{km/h}$), czyli poniżej prędkości ruchu podmiejskiego i autostradowego.
  - **Konfiguracja i odczyt Eksperymentu E2 ([`gen_fig_4_2_doppler_aliasing.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_2_doppler_aliasing.m)) — zweryfikowane w Kroku W2:** `CBW20`, MCS~0, `Model-A`, $f_c = 5{,}5~\mathrm{GHz}$, $k_{\mathrm{PRI}} = 60$, samochód ($R = 12{,}0~\mathrm{m}$, $v = +20{,}0~\mathrm{m/s} = 72~\mathrm{km/h}$). Na wykresie (`rys_4_2`) 802.11a ($v_{\max} = \pm 56{,}82~\mathrm{m/s}$) poprawnie wskazuje $+20{,}00~\mathrm{m/s}$ (`Peak = +19,6 dB`), natomiast w 802.11ax ($v_{\max} = \pm 16{,}71~\mathrm{m/s}$) pik zawija się okresowo do wartości ujemnej $v_{\mathrm{alias}} = -13{,}41~\mathrm{m/s}$ (teor. $20{,}00 - 2 \cdot 16{,}71 = -13{,}42~\mathrm{m/s}$, `Peak = +20,9 dB`).
  - **Wniosek:** W nowszym standardzie 802.11ax zysk w jednoznaczności i odporności odległościowej został osiągnięty kosztem znacznie węższego okna jednoznaczności prędkościowej przy rzadkim próbkowaniu ramkowym — przekroczenie $v_{\max}$ powoduje nie tylko zaniżenie prędkości, ale i **odwrócenie oszacowanego zwrotu ruchu** (pojazd zbliżający się jest klasyfikowany jako oddalający się).

#### 4.1.3. Wzmocnienie szumu przy wyższych modulacjach (MCS) (`\label{subsec:sim_mcs_noise_enhancement}`)
- **Docelowa objętość:** 1,2–1,4 strony.
- **Obiekty:** **Rys.** ([`rys_4_3_wzmocnienie_szumu_mcs.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_3_wzmocnienie_szumu_mcs.png)) *(lub wariant przeprojektowany — zob. sekcja robocza poniżej)*, **0 powtarzanych wzorów** (odwołanie do `\eqref{eq:zf_noise_enhancement}` w `\ref{subsec:channel_estimation}` oraz `\ref{subsec:ofdm_modulation}`).
- **Konfiguracja Eksperymentu E3 ([`gen_fig_4_3_noise_enhancement.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_3_noise_enhancement.m)):** 802.11ax, `CBW40`, `Model-A`, samochód ($R = 12{,}0~\mathrm{m}$, $v = +14{,}0~\mathrm{m/s}$), indeksy `MCS 0–11` (BPSK–1024-QAM), stały czas trwania ramki ($M \approx 280$ symboli), uśrednienie po $N = 10$ losowaniach na MCS.
- **Odczyt z wykresu (`rys_4_3`), porównanie z literaturą i wnioski:**
  - **Charakterystyka schodkowa $\zeta$ — zweryfikowana w Kroku W2 (`M = 281`, `N = 10`):** Sprawność kodowania kanałowego w obrębie jednej konstelacji (np. MCS~5–7 dla 64-QAM) nie zmienia rozkładu amplitud $X[k,l]$, więc wzmocnienie szumu z `\eqref{eq:zf_noise_enhancement}` pozostaje stałe. Skoki występują wyłącznie przy wzroście rzędu modulacji: zmierzone wartości średnie $\zeta$ wynoszą `0,00 dB` (BPSK/QPSK, MCS~0–2, `PNFR = 65,14; 65,14; 65,13 dB`), `2,69–2,70 dB` (16-QAM, MCS~3–4, `PNFR = 62,47; 62,41 dB`), `4,19–4,21 dB` (64-QAM, MCS~5–7, `PNFR = 60,96; 60,94; 60,94 dB`), `5,25–5,27 dB` (256-QAM, MCS~8–9, `PNFR = 59,89; 59,88 dB`) oraz `6,14 dB` (1024-QAM, MCS~10–11, `PNFR = 58,98; 59,10 dB`).
  - **Przełożenie na kontrast PNFR i porównanie z innymi pracami:** Kontrast PNFR spada niemal dokładnie symetrycznie do wzrostu $\zeta$ (wzrost $\zeta$ o **$+6{,}14~\mathrm{dB}$** i spadek PNFR o **$-6{,}05~\mathrm{dB}$** między MCS~0 a MCS~11). Wynik dla 16-QAM (`2,69–2,70 dB`) jest w pełni zgodny z analizą teoretyczną Brauna (`approx. 2,7 dB`, `\cite{braun2014}`), a degradacja kontrastu dla 256-QAM (`5,25–5,27 dB` straty $\zeta$, ok. `5,25 dB` spadku PNFR w naszych badaniach przy pełnej wiedzy o symbolach w 802.11ax) koresponduje z wynikami eksperymentalno-symulacyjnymi dla pasywnego radaru 5G NR w pracy Wypicha i Zielińskiego (`\cite{wypich2026}` — ok. `4,5 dB` różnicy PNFR między 4-QAM a 256-QAM przy znanych symbolach PDSCH w wariancie *GA-Radar*).
  - **Wniosek (kompromis komunikacja vs. radar):** W warunkach dobrego kanału komunikacyjnego punkt dostępowy automatycznie podnosi MCS w celu maksymalizacji przepływności, co **obniża budżet detekcji radarowej o ponad $6~\mathrm{dB}$** bez zmiany mocy nadawania — przekładając się przy wykładniku tłumienia $1/R^7$ (strefa NLOS) na skrócenie zasięgu detekcji o ok. $18\%$.

#### 4.1.4. Synteza kompromisu sygnał–rezultat (`\label{subsec:sim_signal_radar_tradeoff}`) *(Wariant B zatwierdzony w W1)*
- **Docelowa objętość:** 0,5–0,7 strony.
- **Obiekty:** **Tabela `tab:sim_signal_tradeoff`** ([`thesis/tables/tab_sim_signal_tradeoff.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_signal_tradeoff.tex)).
- **Treść:** Zwięzłe podsumowanie relacji między parametrami transmisji komunikacyjnej ($B$, $\Delta f$/$T_{\mathrm{sym}}$, $T_{\mathrm{CP}}$, $T_{\mathrm{CPI}}$ i oknowanie 2D z tłumieniem listków $-92{,}1~\mathrm{dB}$ oraz stratą SNR ok. $6{,}1~\mathrm{dB}$ zgodną z `\cite{braun2014}` — ok. $-3{,}02~\mathrm{dB}$ w jednym wymiarze dla okna Blackmana–Harrisa, `MCS 0–11`) a zyskiem i kosztem radarowym, prowadzące bezpośrednio do scenariusza wieloparametrycznego `4.2`.

> [!NOTE]
> **Decyzja z Kroku W1:** Wykresy `rys_4_1`–`4_3` pozostają w dotychczasowej postaci diagnostycznej; jako podpodrozdział `4.1.4` przyjęto **Wariant B** (synteza kompromisów z tabelą zbiorczą `tab:sim_signal_tradeoff`).

---

### Podrozdział 4.2: Wyniki detekcji (`\label{subsec:sim_results}`)
- **Docelowa objętość:** 4,0–5,0 stron łącznie (3 podpodrozdziały `4.2.1`–`4.2.3`).

#### 4.2.1. Scenariusz badawczy (`\label{subsec:sim_results_scenario}`)
- **Docelowa objętość:** 1,0–1,2 strony.
- **Obiekty:** **Tabela `tab:sim_results_scenario`** ([`thesis/tables/tab_sim_results_scenario.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_results_scenario.tex)).
- **Treść i struktura:**
  - **Realistyczne środowisko testowe:** Posesja / otoczenie biurowo-mieszkalne modelowane profilem `Model-C` ($\tau_{\mathrm{rms}} = 30~\mathrm{ns}$, $d_{\mathrm{BP}} = 5~\mathrm{m}$), przy założeniach budżetu mocy ze wstępu rozdziału ($P_{\mathrm{Tx}} = 20~\mathrm{dBm}$, $P_{\mathrm{rx}} = -50~\mathrm{dBm}$, $F = 7~\mathrm{dB}$, $p_{\mathrm{FA}} = 10^{-3}$). Wskazanie na obecność silnego resztkowego przesłuchu DPI (założone $70~\mathrm{dB}$ tłumienia na tle rozwiązań aktywnego usuwania samoodbicia jak `\cite{bharadia2013}`) i statycznego clutteru wielodrogowego (`\cite{zhuCommodityWiFiBasedWireless2024}`), usuwanego w odbiorniku przez odjęcie średniej czasowej (`\ref{subsec:clutter_filtering}`).
  - **Uzasadnienie dwuetapowego zestawienia (granica teoretyczna vs. statystyka wielocelowa):**
    1. *Eksperyment zasięgu granicznego (`SIM-6`, `rys_4_6_zasieg_graniczny.png`)* wyznacza górną granicę wykrywalności odizolowanego pojedynczego celu w reprezentatywnych nastawach sieci (`802.11ax`, `CBW40`, `MCS 5` — 64-QAM, $r = 2/3$) na gęstej siatce odległości $R \in [1, 42]~\mathrm{m}$ z krokiem $0{,}5~\mathrm{m}$ ($N_{\mathrm{MC}} = 4$ realizacje kanału na punkt).
    2. *Symulacja Monte Carlo (`SIM-7`, nowy wykres [`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png))* weryfikuje tę granicę w realistycznym scenariuszu wielocelowym ($N = 240$ niezależnych prób losowych), w którym w każdej próbie losuje się nie tylko nową realizację clutteru `Model-C` i szumu AWGN, ale także szerokość kanału (`CBW20/40/80/160`), schemat modulacji (`MCS 0–8`, od BPSK do 256-QAM) oraz losową liczbę i ruch różnych klas obiektów w jednolitym zakresie odległości do $50~\mathrm{m}$ (prezentowanym na wykresie do $45~\mathrm{m}$), porównując wariant z maskowaniem binarnym (*Binary STC*) i wariant z odejmowaniem koherentnym (*Coherent STC*).
  - **Tabela `tab:sim_results_scenario`:** Parametry 6 profili w SIM-6 oraz 5 klas obiektów w SIM-7: typ celu, $\sigma_{\mathrm{RCS}}$ ($\mathrm{m}^2$), zakres odległości $R$ ($\mathrm{m}$), przedział prędkości $|v|$ ($\mathrm{m/s}$, znak losowy $\pm$ w SIM-7) oraz zbiór losowanych liczności w klatce (`count_set` w SIM-7: szybki samochód `[0,1,2]`, wolny samochód `[0,1,2]`, rowerzysta `[0,1,2,3]`, pieszy `[1,2,3,4]`, zwierzę `[0,1,2,3]`).
  - **Metodyka oceny statystycznej (`run_detection_monte_carlo.m`):** Kryterium poprawnej asocjacji 1-do-1 w pojedynczej komórce rozdzielczości Rayleigha ($\delta_R = c/(2B) \in [0{,}94;\ 7{,}50]~\mathrm{m}$ zależnie od wylosowanego `CBW`, $\delta_v = \Delta v_{\mathrm{Rayleigh}} = 7{,}16~\mathrm{m/s}$), przedziały ufności Wilsona na poziomie $95\%$ dla przedziałów odległości ($1\text{--}5~\mathrm{m}$ oraz dalej co $5~\mathrm{m}$) oraz kalibracja fałszywych alarmów w pustym kanale ($K = 0$).

> [!NOTE]
> **Wybór wykresu 4.7 (zatwierdzony):**
> W podrozdziale `4.2.3` wykorzystujemy nowy wariant **`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`** ([`gen_fig_4_7_stat_environment_equal_max_range.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_7_stat_environment_equal_max_range.m), $N = 240$, 5 klas wraz z wolnym samochodem, spójny zakres $0\text{--}45~\mathrm{m}$ z `rys_4_6`, $P_{\mathrm{FA}}(K=0) = 0{,}0\%$) zamiast starszego [`rys_4_7_statystyka_otoczenie_wlan.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan.png) ($N = 120$, 4 klasy, zakres $1\text{--}29~\mathrm{m}$). Spójna oś odległości i rozbicie na samochód szybki i wolny umożliwiają bezpośrednie, ilościowe porównanie $R_{50}$ z granicami $R_{\max}$ z `rys_4_6` (`0–42 m`). W Kroku `W1` zsynchronizowano to wywołanie w [`scripts/figures/run_all_figures.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/run_all_figures.m).

#### 4.2.2. Zasięg graniczny (`\label{subsec:sim_range_limits}`)
- **Docelowa objętość:** 1,2–1,5 strony.
- **Obiekty:** **Rys.** ([`rys_4_6_zasieg_graniczny.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_6_zasieg_graniczny.png)), **0 powtarzanych wzorów** (odwołanie do `\eqref{eq:radar_equation_los}` oraz definicji PNFR `\eqref{eq:pnfr_metric}` i progu CFAR `\eqref{eq:cfar_threshold}` w `\ref{subsec:target_detection_extraction}`).
- **Zweryfikowane dane z [`results/exp6_range_limits.mat`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/results/exp6_range_limits.mat):**
  - Rzeczywisty próg detekcji CFAR (wyznaczony ponad estymatą poziomu szumu dla $p_{\mathrm{FA}} = 10^{-3}$): **$12{,}72~\mathrm{dB}$**.
  - Zasięg graniczny $R_{\max}$ (przecięcie średniej krzywej $\mathrm{PNFR}(R)$ z progiem $12{,}72~\mathrm{dB}$):
    - Samochód – szybki ($\sigma = 10~\mathrm{m}^2$, $15~\mathrm{m/s}$): **$37{,}3~\mathrm{m}$** (`37,3021 m`),
    - Rowerzysta ($\sigma = 1~\mathrm{m}^2$, $5{,}5~\mathrm{m/s}$): **$25{,}3~\mathrm{m}$** (`25,2855 m`),
    - Samochód – wolny ($\sigma = 10~\mathrm{m}^2$, $2~\mathrm{m/s}$): **$24{,}4~\mathrm{m}$** (`24,4453 m`),
    - Zwierzę – bieg ($\sigma = 0{,}1~\mathrm{m}^2$, $6~\mathrm{m/s}$): **$18{,}7~\mathrm{m}$** (`18,6568 m`),
    - Pieszy ($\sigma = 1~\mathrm{m}^2$, $1{,}4~\mathrm{m/s}$): **$15{,}3~\mathrm{m}$** (`15,3484 m`),
    - Zwierzę – chód ($\sigma = 0{,}1~\mathrm{m}^2$, $1{,}5~\mathrm{m/s}$): **$11{,}4~\mathrm{m}$** (`11,3648 m`).
- **Wnioski, interpretacja fizyczna i porównanie z literaturą:**
  - **Rola zysku koherentnego przy ujemnym SNR próbki:** Wskutek tłumienia $1/R^4$–$1/R^7$ w pojedynczej próbce czasowej echo celu na dystansie kilkunastu lub kilkudziesięciu metrów znajduje się poniżej podłogi szumu termicznego ($\mathrm{SNR} < 0~\mathrm{dB}$); detekcję powyżej progu $12{,}72~\mathrm{dB}$ umożliwia dopiero zysk koherentnego całkowania z $K_{\mathrm{act}} = 484$ podnośnych aktywnych i $M = 280$ symboli (`CBW40`), przekraczający $51~\mathrm{dB}$.
  - **Załamanie na granicy LOS/NLOS ($d_{\mathrm{BP}} = 5~\mathrm{m}$):** Wyraźny wzrost nachylenia spadku $\mathrm{PNFR}(R)$ powyżej $5~\mathrm{m}$, gdzie do straty swobodnej przestrzeni $1/R^4$ dochodzi dwudrożne tłumienie przesłonięcia $1/R^3$ (łącznie $1/R^7$). Tłumaczy to krótkodystansowy charakter radaru Wi-Fi wskazywany także w pracach przeglądowych (`\cite{zhuCommodityWiFiBasedWireless2024}`, `\cite{sorbianWykorzystanieSieciWifi2025}`).
  - **Dominacja prędkości radialnej nad RCS w strefie wycięcia przy $v = 0~\mathrm{m/s}$:** Najistotniejszy wniosek fizyczny z wykresu `rys_4_6` — wolny samochód o $\sigma = 10~\mathrm{m}^2$ ($2~\mathrm{m/s}$) osiąga krótszy zasięg ($24{,}4~\mathrm{m}$) niż $10$-krotnie mniejszy rowerzysta ($1~\mathrm{m}^2$, $5{,}5~\mathrm{m/s}$, $25{,}3~\mathrm{m}$), a pieszy ($1~\mathrm{m}^2$, $1{,}4~\mathrm{m/s}$, $15{,}3~\mathrm{m}$) ustępuje biegnącemu zwierzęciu o $10$-krotnie mniejszym przekroju skutecznym ($0{,}1~\mathrm{m}^2$, $6~\mathrm{m/s}$, $18{,}7~\mathrm{m}$). Dzieje się tak, ponieważ filtr odjęcia średniej czasowej silnie tłumi składowe bliskie $v = 0~\mathrm{m/s}$ wewnątrz szerokiego listka głównego ($\Delta v \approx 7{,}16~\mathrm{m/s}$). Zjawisko to bezpośrednio potwierdza obserwacje eksperymentalne Colone i in. (`\cite{colone2014}` — testy samochodów przy $4{,}5~\mathrm{m/s}$ w zakresie $30\text{--}50~\mathrm{m}$), gdzie wykazano, że strefa wycięcia filtra clutteru ECA-B (ok. $20~\mathrm{Hz}$ dla bloków $50~\mathrm{ms}$) przerywa detekcję celów wolnych oraz obiektów przecinających zerową prędkość radialną.

#### 4.2.3. Skuteczność detekcji (Monte Carlo) (`\label{subsec:sim_monte_carlo_results}`)
- **Docelowa objętość:** 1,8–2,2 strony.
- **Obiekty:** **Rys.** ([`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png)), **Tabela `tab:sim_mc_summary`** ([`thesis/tables/tab_sim_mc_summary.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_mc_summary.tex)).
- **Zweryfikowane wyniki z [`results/exp7_mc_environment_equal_max_range.mat`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/results/exp7_mc_environment_equal_max_range.mat) ($N = 240$ prób, 0 nieudanych, $P_{\mathrm{FA}}(K=0) = 0{,}0\%$ dla obu metod):**

| Klasa celu | Teor. $R_{\max}$ (SIM-6) | *Binary STC*: $P_D$ [95% CI] | *Binary STC*: $R_{50}$ / $R_{80}$ | *Binary STC*: $\mathrm{RMSE}_R$ / $\mathrm{RMSE}_v$ | *Coherent STC*: $P_D$ [95% CI] | *Coherent STC*: $R_{50}$ / $R_{80}$ | *Coherent STC*: $\mathrm{RMSE}_R$ / $\mathrm{RMSE}_v$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Samochód – szybki** ($N=235$) | $37{,}3~\mathrm{m}$ | $57{,}0\%$ $[50{,}6;\ 63{,}2]$ | $38{,}1$ / $11{,}0~\mathrm{m}$ | $1{,}12~\mathrm{m}$ / $1{,}91~\mathrm{m/s}$ | $66{,}8\%$ $[60{,}6;\ 72{,}5]$ | $38{,}9$ / $32{,}1~\mathrm{m}$ | $1{,}09~\mathrm{m}$ / $1{,}37~\mathrm{m/s}$ |
| **Samochód – wolny** ($N=244$) | $24{,}4~\mathrm{m}$ | $20{,}9\%$ $[16{,}3;\ 26{,}4]$ | $12{,}5$ / $<1~\mathrm{m}$ | $0{,}62~\mathrm{m}$ / $5{,}39~\mathrm{m/s}$ | $31{,}1\%$ $[25{,}7;\ 37{,}2]$ | $24{,}6$ / $<1~\mathrm{m}$ | $1{,}43~\mathrm{m}$ / $5{,}23~\mathrm{m/s}$ |
| **Rowerzysta** ($N=346$) | $25{,}3~\mathrm{m}$ | $33{,}2\%$ $[28{,}5;\ 38{,}4]$ | $21{,}5$ / $<1~\mathrm{m}$ | $1{,}10~\mathrm{m}$ / $2{,}03~\mathrm{m/s}$ | $41{,}9\%$ $[36{,}8;\ 47{,}2]$ | $24{,}9$ / $17{,}9~\mathrm{m}$ | $1{,}14~\mathrm{m}$ / $1{,}57~\mathrm{m/s}$ |
| **Pieszy** ($N=583$) | $15{,}3~\mathrm{m}$ | $12{,}0\%$ $[9{,}6;\ 14{,}9]$ | $4{,}8$ / $<1~\mathrm{m}$ | $0{,}50~\mathrm{m}$ / $6{,}18~\mathrm{m/s}$ | $19{,}6\%$ $[16{,}5;\ 23{,}0]$ | $13{,}6$ / $<1~\mathrm{m}$ | $1{,}34~\mathrm{m}$ / $6{,}00~\mathrm{m/s}$ |
| **Zwierzę** ($N=346$) | $11{,}4\text{--}18{,}7~\mathrm{m}$ | $12{,}4\%$ $[9{,}4;\ 16{,}3]$ | $5{,}8$ / $<1~\mathrm{m}$ | $0{,}54~\mathrm{m}$ / $3{,}74~\mathrm{m/s}$ | $22{,}5\%$ $[18{,}5;\ 27{,}2]$ | $13{,}3$ / $3{,}0~\mathrm{m}$ | $1{,}43~\mathrm{m}$ / $3{,}72~\mathrm{m/s}$ |

Metryki ramkowe (średnio na klatkę):
- **Wariant z maskowaniem binarnym (*Binary STC*):** `2,41` detekcji/ramkę, **`0,69` FA/ramkę**, `2,4` iteracji, `0,0` rezyduów.
- **Wariant z odejmowaniem koherentnym (*Coherent STC*):** `5,01` detekcji/ramkę, **`2,64` FA/ramkę**, `32,6` iteracji (`27,6` odrzuconych rezyduów w Kroku 4).

- **Wnioski, interpretacja i porównanie z literaturą (zestawienie `rys_4_7` i Tab. `tab:sim_mc_summary` z `rys_4_6`):**
  1. **Osiąganie teoretycznej granicy zasięgu dzięki *Coherent STC*:** W wariancie z odejmowaniem koherentnym (panel b) praktyczny zasięg połowicznej detekcji $R_{50}$ niemal dokładnie pokrywa się z teoretycznym zasięgiem pojedynczego celu $R_{\max}$ z wykresu `rys_4_6` dla wszystkich klas obiektów: samochód szybki $38{,}9$ wobec $37{,}3~\mathrm{m}$ (a w strefie $1\text{--}25~\mathrm{m}$ utrzymuje $P_D = 81\text{--}100\%$, osiągając $R_{80} = 32{,}1~\mathrm{m}$), rowerzysta $24{,}9$ wobec $25{,}3~\mathrm{m}$, samochód wolny $24{,}6$ wobec $24{,}4~\mathrm{m}$, a pieszy $13{,}6$ wobec $15{,}3~\mathrm{m}$. Uzyskane zasięgi rzędu kilkunastu metrów dla pieszych oraz ok. $35\text{--}40~\mathrm{m}$ dla pojazdów pozostają spójne z rzędami wielkości raportowanymi w literaturze dla pasywnego radaru Wi-Fi przy ograniczonej mocy nadajnika (`\cite{colone2014}`, `\cite{sorbianWykorzystanieSieciWifi2025}`, `\cite{zhuCommodityWiFiBasedWireless2024}`).
  2. **Straty maskowania w *Binary STC*:** W wariancie z maskowaniem binarnym (panel a) silne cele i bliskie obiekty zasłaniają słabsze lub wolniejsze echa w kolejnych iteracjach — zasięg $R_{50}$ spada ponaddwukrotnie dla pieszego ($4{,}8$ wobec $13{,}6~\mathrm{m}$), zwierzęcia ($5{,}8$ wobec $13{,}3~\mathrm{m}$) oraz wolnego samochodu ($12{,}5$ wobec $24{,}6~\mathrm{m}$), a w przedziale $1\text{--}25~\mathrm{m}$ nawet szybki samochód traci stabilność niezawodnej detekcji ($R_{80} = 11{,}0$ wobec $32{,}1~\mathrm{m}$).
  3. **Kompromis fałszywych alarmów i kosztu obliczeniowego:** Wyższa czułość *Coherent STC* ma wyraźną cenę w gęstym otoczeniu wielocelowym — średnia liczba fałszywych alarmów rośnie blisko czterokrotnie (`2,64` wobec `0,69` FA/ramkę) wskutek niedokładnego dopasowania replik przy interferencji wielu bliskich obiektów oraz listków bocznych zniekształconych przez wycięcie w $v = 0$, a liczba iteracji rośnie ponad $13$-krotnie (`32,6` wobec `2,4`). W kontekście wymagań czasu rzeczywistego podnoszonych przez Di Seglio i in. (`\cite{diseglioReducingComputationalComplexity2022}`) dla przetwarzania z filtrem odwrotnym, narzut iteracyjny *Coherent STC* wskazuje na potrzebę stosowania tej metody selektywnie (np. dla obiektów przekraczających dynamiczny margines kontrastu).
  4. **Potwierdzenie błędu estymacji prędkości wolnych obiektów:** Dokładność odległości dla obu metod pozostaje na poziomie ok. $0{,}5\text{--}1{,}4~\mathrm{m}$ ($\mathrm{RMSE}_R$), natomiast błąd prędkości $\mathrm{RMSE}_v$ dla wolnego samochodu ($5{,}23\text{--}5{,}39~\mathrm{m/s}$) i pieszego ($6{,}00\text{--}6{,}18~\mathrm{m/s}$) jest około trzykrotnie wyższy niż dla szybkiego samochodu ($1{,}37\text{--}1{,}91~\mathrm{m/s}$) i rowerzysty ($1{,}57\text{--}2{,}03~\mathrm{m/s}$) — co potwierdza efekt wypychania szczytu przez filtrację ech stałych przy zgrubnej rozdzielczości $\Delta v \approx 7{,}16~\mathrm{m/s}$ z `4.1.1`.

---

## 4. Proponowany Szkielet LaTeX i Odwołania Skrośne

### 4.1. Szkielet [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex)

```latex
% !TeX root = ../main.tex
\section{Badania symulacyjne}
\label{sec:simulation_results}

% Wstęp (założenia badań bez osobnego podrozdziału)

\subsection{Ograniczenia technologii}
\label{subsec:tech_limitations}

\subsubsection{Rozdzielczość odległościowa i~prędkościowa}
\label{subsec:sim_bandwidth_resolution}

\subsubsection{Zakres jednoznaczności, prefiks cykliczny i~aliasing}
\label{subsec:sim_doppler_aliasing}

\subsubsection{Wzmocnienie szumu przy wyższych modulacjach (MCS)}
\label{subsec:sim_mcs_noise_enhancement}

\subsubsection{Synteza kompromisu sygnał--rezultat}
\label{subsec:sim_signal_radar_tradeoff}

\subsection{Wyniki detekcji}
\label{subsec:sim_results}

\subsubsection{Scenariusz badawczy}
\label{subsec:sim_results_scenario}

\subsubsection{Zasięg graniczny}
\label{subsec:sim_range_limits}

\subsubsection{Skuteczność detekcji (Monte Carlo)}
\label{subsec:sim_monte_carlo_results}
```

### 4.2. Mapa odwołań skrośnych oraz porównawcza rola źródeł z `bibliography.bib`

| Kierunek odwołania | Etykiety (`\label` / `\ref` / `\eqref`) | Zastosowanie |
| :--- | :--- | :--- |
| Rozdz. 1 $\to$ Rozdz. 4 *(już w `10_wifi_signal.tex`)* | `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_doppler_aliasing}`, `\ref{subsec:sim_mcs_noise_enhancement}` | Odesłania z `1.1` i `1.2` (odesłanie do CP w `10_wifi_signal.tex:49` zaktualizowane w W1 do `subsec:sim_doppler_aliasing`) |
| Rozdz. 2 (`2.1`) $\to$ Rozdz. 4 *(już w `20_passive_radar.tex`)* | `\ref{sec:simulation_results}`, `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_doppler_aliasing}` | Odesłania z `2.1` do rozdzielczości i aliasingu Dopplera |
| Rozdz. 2 (`2.2`–`2.5`, planowane) $\to$ Rozdz. 4 | `\ref{subsec:sim_mcs_noise_enhancement}`, `\ref{subsec:sim_range_limits}`, `\ref{subsec:sim_monte_carlo_results}` | Planowane odesłania z `2.2` (MCS), `2.3` (tłumienie wolnych celów przy $v=0$) oraz `2.5` (zasięg graniczny i porównanie metod STC) |
| Rozdz. 3 $\to$ Rozdz. 4 *(już w `30_radar_implementation.tex`)* | `\ref{sec:simulation_results}`, `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_mcs_noise_enhancement}` | Odesłania z `3.1`, `3.3`, `3.4`, `3.5.2`, `3.6` do badań symulacyjnych |
| Rozdz. 4 $\to$ Rozdz. 1–3 | `\ref{tab:wifi_params}`, `\ref{subsec:ofdm_modulation}`, `\eqref{eq:ofdm_symbol_duration}`, `\eqref{eq:two_way_delay_doppler}`, `\eqref{eq:radar_equation_los}`, `\eqref{eq:thermal_noise_power}`, `\ref{subsec:channel_estimation}`, `\eqref{eq:cfr_zf_estimator}`, `\eqref{eq:zf_noise_enhancement}`, `\ref{subsec:clutter_filtering}`, `\eqref{eq:mti_slow_time_mean}`, `\ref{subsec:range_doppler_map}`, `\eqref{eq:per_power_gain}`, `\eqref{eq:grid_to_physical_axes}`, `\eqref{eq:window_2d_sep}`, `\ref{subsec:target_detection_extraction}`, `\eqref{eq:ml_noise_estimator}`, `\eqref{eq:cfar_threshold}`, `\eqref{eq:pnfr_metric}`, `\ref{tab:channel_tgax_rcs}`, `\ref{subsec:detection_implementation}` | Zwięzłe przywołanie wzorów i definicji bez ich powtarzania w Rozdziale 4 |
| Rozdz. 4 $\to$ Rozdz. 5 | `\ref{sec:conclusion}` | Przekazanie syntezy kompromisów, ograniczeń i rekomendacji kierunków rozwoju |

> [!NOTE]
> **Weryfikacja spójności:** W napisanych już plikach [`10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex), [`20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex) oraz [`30_radar_implementation.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/30_radar_implementation.tex) nie występuje żadne odwołanie do usuniętych etykiet `subsec:sim_clutter_suppression` ani `subsec:sim_clean_performance` (ani `subsec:sim_scenarios`). Przy przeniesieniu analizy CP do `4.1.2` skorygowano odwołanie w `10_wifi_signal.tex:49` (`subsec:sim_bandwidth_resolution` $\to$ `subsec:sim_doppler_aliasing`).

**Porównanie uzyskanych wyników z literaturą ([`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib)):**

| Źródło (`\cite{...}`) | Podrozdział Rozdz. 4 | Zestawienie naszych wyników z wynikami pracy |
| :--- | :---: | :--- |
| `braun2014` | `4.1.1`–`4.1.3` | Porównanie wartości wzmocnienia szumu $\zeta$ dla 16-QAM ($2{,}76$ wobec ok. $2{,}7~\mathrm{dB}$) oraz wpływu przerw widmowych i pasm ochronnych na rozdzielczość rzeczywistą i tło |
| `wypich2026` | `4.1.3` | Porównanie degradacji kontrastu PNFR przy wyższych konstelacjach (256-QAM/1024-QAM w Wi-Fi vs. 256-QAM wobec QPSK w pasywnym radarze 5G NR) |
| `colone2014` | `4.2.2`, `4.2.3` | Zestawienie efektu maskowania wolnych pojazdów przez filtrację clutteru oraz typowego zasięgu detekcji pojazdów i pieszych w pasywnym radarze Wi-Fi |
| `zhuCommodityWiFiBasedWireless2024`, `sorbianWykorzystanieSieciWifi2025` | `4.2.1`–`4.2.3` | Konfrontacja wyznaczonych zasięgów granicznych ($11\text{--}39~\mathrm{m}$) i dominacji clutteru z ograniczeniami raportowanymi w przeglądach systemów *Wi-Fi sensing* |
| `diseglioReducingComputationalComplexity2022` | `4.2.3` | Ocena kosztu iteracyjnego *Coherent STC* (`32,6` vs. `2,4` iteracji) w kontekście złożoności przetwarzania z filtrem odwrotnym |
| `bharadia2013` | `Wstęp`, `4.2.1` | Odniesienie założonego tłumienia przesłuchu ($70~\mathrm{dB}$, $P_{\mathrm{rx}} = -50~\mathrm{dBm}$) do osiągów układów aktywnego tłumienia samoodbicia w paśmie Wi-Fi |
| `erceg2004tgn` | `Wstęp`, `4.2.1` | Kontekst zastosowania modeli propagacji `Model-A` i `Model-C` (granica $d_{\mathrm{BP}} = 5~\mathrm{m}$, wykładnik NLOS) |

---

## 5. Kluczowe Wnioski Przekazywane do Rozdziału 5 ([`thesis/tex/50_conclusion.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/50_conclusion.tex))

1. **Kompromis pasmo–budżet mocy i luki DC:** Przy ustawowym limicie $P_{\mathrm{Tx}} = 20~\mathrm{dBm}$ poszerzenie kanału z $20$ do $160~\mathrm{MHz}$ poprawia rozdzielczość z $7{,}93$ do $0{,}96~\mathrm{m}$, ale podnosi szum termiczny o $9{,}03~\mathrm{dB}$ (kompensowany w pojedynczej ramce zyskiem $K_{\mathrm{act}}$, lecz wymagający wielopunktowej interpolacji szerszych luk DC).
2. **Bariera osi prędkości w 802.11ax i potrzeba integracji wieloramkowej:** Pojedyncza ramka $T_{\mathrm{CPI}} \approx 3{,}81~\mathrm{ms}$ zapewnia zgrubną rozdzielczość $\Delta v \approx 7{,}16~\mathrm{m/s}$, a $3{,}4\times$ dłuższy symbol w 802.11ax zawęża $v_{\max}$ do $\pm 16{,}71~\mathrm{m/s}$ przy $k_{\mathrm{PRI}} = 60$ — poprawa rozdzielczości i jednoznaczności wymaga przejścia na przetwarzanie wieloramkowe (*multi-frame CPI*).
3. **Konflikt komunikacja vs. radar (MCS):** Wzrost rzędu modulacji do 1024-QAM podnosi współczynnik wzmocnienia szumu $\zeta$ o $6{,}14~\mathrm{dB}$ i obniża kontrast PNFR o ok. $6{,}05~\mathrm{dB}$, ograniczając zasięg detekcji w silnie obciążonych sieciach.
4. **Prymat prędkości radialnej nad RCS przy tłumieniu ech stałych:** Odjęcie średniej czasowej usuwa stacjonarny clutter w środowisku wielodrogowym `Model-C`, lecz wraz z szerokim listkiem głównym osi prędkości ogranicza zasięg obiektów wolnych ($|v| \le 2~\mathrm{m/s}$) i wprowadza błąd $\mathrm{RMSE}_v \approx 5{,}2\text{--}6{,}2~\mathrm{m/s}$.
5. **Skuteczność *Coherent STC* i kompromis fałszywych alarmów:** Odejmowanie koherentne pozwala zachować w środowisku wielocelowym zasięg $R_{50}$ zbliżony do granicy teoretycznej pojedynczego celu ($38{,}9$ wobec $37{,}3~\mathrm{m}$ dla szybkiego samochodu, $24{,}6$ wobec $24{,}5~\mathrm{m}$ dla wolnego, $24{,}9$ wobec $25{,}3~\mathrm{m}$ dla rowerzysty, $13{,}6$ wobec $15{,}4~\mathrm{m}$ dla pieszego), przewyższając maskowanie binarne ponaddwukrotnie dla celów słabych kosztem większej liczby fałszywych alarmów i iteracji.
6. **Świadome uproszczenia modelu symulacyjnego:** Brak geometrycznego *ray-tracingu* 3D (kąty AoA/AoD, wzajemne przesłanianie celów), brak losowego przesłaniania (*shadow fading*) powyżej $d_{\mathrm{BP}}$ oraz przyjęcie stałej wartości tłumienia przesłuchu $70~\mathrm{dB}$ ($P_{\mathrm{rx}} = -50~\mathrm{dBm}$) bez fizycznego modelu toru RF — weryfikacja eksperymentalna na rzeczywistym odbiorniku SDR lub karcie sieciowej z ekstrakcją CSI stanowi naturalny kolejny etap prac.

---

## 6. Plan Etapowy Realizacji (`W1`–`W7`) i Checklista Kontrolna

### 6.1. Kolejność realizacji Rozdziału 4
1. **[x] Krok W1 — Zatwierdzenie struktury i decyzja o wykresach `4.1`:** Zatwierdzono układ *Wstęp + `4.1`–`4.2`* (`4.1.1` rozdzielczość w obu wymiarach, `4.1.2` jednoznaczność + CP + aliasing, `4.1.3` MCS, `4.1.4` Wariant B z tabelą `tab:sim_signal_tradeoff`, zachowanie wykresów `rys_4_1`–`4_3`); zaktualizowano nagłówki w [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), skorygowano odwołanie do CP w [`10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex) oraz zsynchronizowano wywołanie nowego `rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png` w [`scripts/figures/run_all_figures.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/run_all_figures.m).
2. **[x] Krok W2 — Audyt liczbowy E1–E3 w MATLAB i weryfikacja liczb z literatury:** Uruchomiono `gen_fig_4_1`–`gen_fig_4_3` (`show_figure = false, save_png = false`) dla $P_{\mathrm{rx}} = -50~\mathrm{dBm}$ oraz zweryfikowano pliki `.mat` (`exp6_range_limits.mat`, `exp7_mc_environment_equal_max_range.mat`) i dokładne wartości w plikach PDF (`wypich2026`, `braun2014`, `colone2014`).
3. **[x] Krok W3 — Utworzenie tabel Rozdziału 4 w `thesis/tables/`:** Utworzono [`thesis/tables/tab_sim_results_scenario.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_results_scenario.tex) (`\label{tab:sim_results_scenario}`), [`thesis/tables/tab_sim_mc_summary.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_mc_summary.tex) (`\label{tab:sim_mc_summary}`) oraz [`thesis/tables/tab_sim_signal_tradeoff.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_signal_tradeoff.tex) (`\label{tab:sim_signal_tradeoff}`).
4. **[x] Krok W4 — Redakcja wstępu Rozdziału 4** (*Założenia badań* bez podtytułu).
5. **[x] Krok W5 — Redakcja podrozdziału `4.1` (`4.1.1`–`4.1.4`)** (ograniczenia rozdzielczości w obu wymiarach, jednoznaczności/CP/aliasingu, wzmocnienia szumu MCS oraz synteza kompromisu z `tab:sim_signal_tradeoff`, bez powtarzania wzorów z Rozdz. 1–2).
6. **[x] Krok W6 — Redakcja podrozdziału `4.2` (`4.2.1`–`4.2.3`)** (scenariusz, `rys_4_6`, nowy `rys_4_7` i obie tabele z porównaniem teorii, statystyki Monte Carlo i literatury oraz pogłębionymi wnioskami).
7. **[x] Krok W7 — Pełna kompilacja i kontrola międzyrozdziałowa:** Kompilacja `pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2`, weryfikacja objętości, brak `??` / `[?]`, brak przepełnień marginesów w Rozdz. 4 oraz audyt kompletności cytowań wszystkich 14 pozycji w `bibliography.bib`.

### 6.2. Checklista kontrolna Rozdziału 4
- [x] **Spójność struktury i etykiet:** Wszystkie etykiety przywoływane z Rozdziałów 1–3 (`sec:simulation_results`, `subsec:sim_bandwidth_resolution`, `subsec:sim_doppler_aliasing`, `subsec:sim_mcs_noise_enhancement`) obecne i poprawne; odesłanie do CP w `10_wifi_signal.tex:49` zaktualizowane do `subsec:sim_doppler_aliasing`.
- [x] **Zakaz powtarzania wzorów:** Brak powielonych bloków równań z Rozdziałów 1–2; wszystkie odwołania do zależności realizowane przez `\eqref{...}` i `\ref{...}`.
- [x] **Siła wniosków i porównanie z literaturą:** Każdy podrozdział zawiera wyraźną interpretację fizyczną, omówienie kompromisu sygnał–rezultat oraz wnioski projektowe; cytowania w Rozdziale 4 zestawiają nasze wyniki z wynikami innych prac (zweryfikowanymi w PDF).
- [x] **Weryfikacja 100% liczb:** Wszystkie wartości liczbowe w tekście planu i tabelach pochodzą z aktualnych logów `gen_fig_4_1`–`gen_fig_4_3` oraz plików `.mat` (`exp6_range_limits.mat`, `exp7_mc_environment_equal_max_range.mat`) dla $P_{\mathrm{rx}} = -50~\mathrm{dBm}$ oraz zweryfikowanych PDF-ów.
- [x] **Rysunki i tabele:** Wszystkie włączone wykresy (w tym nowy `rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`) i wszystkie trzy tabele jawnie przywołane (`\ref`) i zinterpretowane.
- [x] **Stylistyka i terminologia:** Krótkie zdania, pełna wynikowość, forma bezosobowa czasu przeszłego, brak zakazanych zwrotów i pierwszej osoby, konsekwentna terminologia monostatyczna, brak nadużywania skrótów `MTI`/`ZF` w prozie, brak nazw plików `.m` w treści rozdziału.
- [x] **Typografia, cytowania i PDF:** Polska typografia LaTeX (`~`, `{,}`, `--`), czyste `\cite{klucz}`, kompilacja `pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2` bez błędów i z zachowanym spisem treści.
