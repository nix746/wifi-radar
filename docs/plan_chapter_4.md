# Plan Redakcji Rozdziału 4: Badania symulacyjne

Dokument stanowi kompletny, śledzony plan pisania **Rozdziału 4** pracy dyplomowej (docelowy plik źródłowy: [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), etykieta rozdziału: `\label{sec:simulation_results}`, aktualny tytuł roboczy w szablonie: `4. Opis eksperymentów`, proponowany tytuł docelowy po akceptacji planu: **`4. Badania symulacyjne`**). Plan zachowuje pełną spójność ze strukturą pracy ([`docs/plan_structure_migration.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_structure_migration.md)), teorią z Rozdziałów 1–2 ([`docs/plan_chapter_1.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_1.md), [`docs/plan_chapter_2.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_2.md)), opisem oprogramowania w Rozdziale 3 ([`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md)) oraz aktualnym kodem symulatora w [`src/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/), [`lib/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/) i [`scripts/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/).

> [!IMPORTANT]
> **Koncepcja dwudzielna Rozdziału 4 i ochrona odwołań skrośnych:**
> Po krótkim podrozdziale wprowadzającym **4.1** (*Założenia badań*) Rozdział 4 dzieli się na dwie wyraźne części merytoryczne:
> 1. **Część I — Ograniczenia technologii (`4.2`, podpodrozdziały `4.2.1`–`4.2.3`):** izolowana analiza fundamentalnych barier fizycznych radaru pasywnego Wi-Fi — **rozdzielczości odległościowej** (w zestawieniu z budżetem szumowym pasma), **rozdzielczości prędkościowej i aliasingu Dopplera** oraz **wzmocnienia szumu** dla wyższych modulacji MCS (`E1`–`E3`).
> 2. **Część II — Wyniki detekcji (`4.3`, podpodrozdziały `4.3.1`–`4.3.3`):** realistyczny scenariusz otoczenia WLAN (`Model-C`), teoretyczny **zasięg graniczny detekcji pojedynczego celu** (**`SIM-6`**, `rys_4_6_zasieg_graniczny.png`) oraz statystyczna **skuteczność detekcji w środowisku wielocelowym Monte Carlo** (**`SIM-7`**, `rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`), z bezpośrednim porównaniem praktycznego zasięgu obu detektorów wobec granicy teoretycznej.
>
> Wszystkie istniejące etykiety `\label{subsec:sim_...}` przywoływane w napisanych już Rozdziałach 1–3 (`10_wifi_signal.tex`, `20_passive_radar.tex`, `30_radar_implementation.tex`) zostają zachowane bez zmian (`subsec:sim_bandwidth_resolution`, `subsec:sim_doppler_aliasing`, `subsec:sim_mcs_noise_enhancement`). Pliki graficzne na dysku pozostają w katalogu [`thesis/img/ch4_sim/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/) pod dotychczasowymi nazwami, aby nie zmieniać skryptów MATLAB, natomiast w dokumencie LaTeX 5 włączonych wykresów otrzyma automatycznie ciągłą numerację `Rys. 4.1`–`4.5`.

---

## 1. Tablica Śledzenia Postępów Redakcji

| Podrozdział | Tytuł docelowy | Etykieta `\label` | Limit stron | Rysunki / Tabele | Równania | Status weryfikacji danych | Status redakcji |
| :---: | :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| **4.1** | Założenia badań | `subsec:sim_scenarios` | 0,8–1,0 str. | 0 rys., 0 tab. | 0 | [x] Zweryfikowane w kodzie | [ ] Do napisania |
| **4.2** | Ograniczenia technologii *(wstęp + 4.2.1–4.2.3)* | `subsec:tech_limitations` | **4,0–4,7 str.** | **3 rys.** (`rys_4_1`–`4_3`), 0 tab. | **6** | [ ] Do weryfikacji konsoli E1–E3 | [ ] Do napisania |
| *4.2.1* | *Rozdzielczość odległościowa* | `subsec:sim_bandwidth_resolution` | 1,5–1,8 str. | **Rys.** ([`rys_4_1_przekroj_odleglosci_pasma.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_1_przekroj_odleglosci_pasma.png)) | 3 ($\Delta R, \Delta R_{\mathrm{act}}, R_{\max}$) | [ ] E1 do odczytu z konsoli | [ ] Do napisania |
| *4.2.2* | *Rozdzielczość prędkościowa i aliasing* | `subsec:sim_doppler_aliasing` | 1,2–1,5 str. | **Rys.** ([`rys_4_2_aliasing_dopplera.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_2_aliasing_dopplera.png)) | 3 ($\Delta v, v_{\mathrm{unamb}}, v_{\max}$) | [ ] E2 do odczytu z konsoli | [ ] Do napisania |
| *4.2.3* | *Wzmocnienie szumu (MCS)* | `subsec:sim_mcs_noise_enhancement` | 1,2–1,4 str. | **Rys.** ([`rys_4_3_wzmocnienie_szumu_mcs.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_3_wzmocnienie_szumu_mcs.png)) | 0 *(odwołanie do 2.2)* | [ ] E3 do odczytu z konsoli | [ ] Do napisania |
| **4.3** | Wyniki detekcji *(wstęp + 4.3.1–4.3.3)* | `subsec:sim_results` | **4,0–5,0 str.** | **2 rys.** (`rys_4_6`, `rys_4_7`), **2 tab.** (`tab:sim_results_scenario`, `tab:sim_mc_summary`) | 0 *(odwołanie do 2.1, 2.5)* | [x] Zweryfikowane w `.mat` | [ ] Do napisania |
| *4.3.1* | *Scenariusz badawczy* | `subsec:sim_results_scenario` | 1,0–1,2 str. | **Tab. `tab:sim_results_scenario`** | 0 | [x] Zweryfikowane w kodzie | [ ] Do napisania |
| *4.3.2* | *Zasięg graniczny* | `subsec:sim_range_limits` | 1,2–1,5 str. | **Rys.** ([`rys_4_6_zasieg_graniczny.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_6_zasieg_graniczny.png)) | 0 | [x] `exp6_range_limits.mat` | [ ] Do napisania |
| *4.3.3* | *Skuteczność detekcji (Monte Carlo)* | `subsec:sim_monte_carlo_results` | 1,8–2,2 str. | **Rys.** ([`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png)), **Tab. `tab:sim_mc_summary`** | 0 | [x] `exp7_mc_environment_equal_max_range.mat` | [ ] Do napisania |
| **SUMA** | **Rozdział 4 (całość)** | `sec:simulation_results` | **8,8–10,7 str.** | **5 rys., 2 tab.** | **6** | **Postęp: 0/3 (szkielet)** | **Do napisania** |

---

## 2. Zasady Redakcji Rozdziału 4 (Zestawione z Planów Rozdziałów 1–3 i `plan_deliverables.md`)

> [!IMPORTANT]
> **Najważniejsza zasada pisania Rozdziału 4:**
> - **Zdania mają być krótkie i konkretne** (bez wielokrotnie złożonych tasiemców i bez ozdobników typowych dla LLM).
> - **Ścisły ciąg przyczynowo-skutkowy:** *ograniczenie fizyczne $\to$ konfiguracja testu $\to$ obserwacja na wykresie $\to$ przyczyna $\to$ konsekwencja praktyczna*.
> - **Zero lania wody — przechodzimy od razu do rzeczy:** każde zdanie wnosi konkretną informację fizyczną, liczbową lub metodologiczną.
> - **Dyscyplina objętościowa:** celujemy w dolną połowę przedziału **8,8–10,7 stron** (wraz z Rozdziałem 3 gwarantuje to wyraźną dominację części praktycznej nad ok. 10–12 stronami teorii z Rozdziałów 1–2).

### 2.1. Forma gramatyczna i zakaz skrótów myślowych (*Explicite Engineering Writing*)
1. **Forma bezosobowa czasu przeszłego dla badań i wyników:** Opis konfiguracji eksperymentów, przebiegu symulacji oraz zaobserwowanych zależności prowadzimy wyłącznie w formie bezosobowej czasu przeszłego (*„zbadano”*, *„przeprowadzono”*, *„wyznaczono”*, *„zaobserwowano”*, *„porównano”*, *„wykazano”*), całkowicie unikając pierwszej osoby (*„zrobiłem”*, *„zbadałem”*, *„uzyskałem”*).
2. **Czas teraźniejszy dla praw fizyki:** Ogólne zależności matematyczne i prawa propagacji opisujemy w czasie teraźniejszym ogólnym lub w stronie biernej (np. *„moc szumu termicznego rośnie liniowo z pasmem”*, *„wykres przedstawia przekrój periodogramu”*).
3. **Zakaz zwrotów uogólniających:** Nie wolno używać sformułowań *„jak łatwo zauważyć”*, *„z oczywistych względów”*, *„co wynika samo przez się”*, *„jak powszechnie wiadomo”*.
4. **Jawne uzasadnienie każdej stałej liczbowej:** Czytelnik nie może domyślać się pochodzenia współczynników w równaniach i przeliczeniach:
   - czynnik $2$ w $\Delta R = c/(2B)$ i $R_{\max} = c/(2\Delta f)$ wynika z dwudrożnej drogi fali do celu i z powrotem;
   - czynnik $4$ w $v_{\max} = c/(4 f_c T_{\mathrm{PRI}})$ wynika z połączenia warunku Nyquista $|f_D| \le 1/(2T_{\mathrm{PRI}})$ oraz dwudrożnego przesunięcia Dopplera $f_D = 2vf_c/c$;
   - przyrost podłogi szumowej o ok. $3{,}01~\mathrm{dB}$ na każde podwojenie pasma wynika z $10\log_{10} 2$, a przejście $20 \to 160~\mathrm{MHz}$ daje $10\log_{10} 8 \approx 9{,}03~\mathrm{dB}$;
   - załamanie spadku mocy w strefie NLOS z $1/R^4$ na $1/R^7$ wynika z podwojenia wykładnika tłumienia ścieżki $2 n_{\mathrm{NLOS}} = 2 \cdot 3{,}5 = 7$ na drodze dwudrożnej.

### 2.2. Protokół weryfikacji danych liczbowych i wzorów (Zakaz wpisywania „z pamięci”)

> [!CAUTION]
> **Aktualizacja budżetu mocy ($P_{\mathrm{rx}} = -50~\mathrm{dBm}$) i zakaz przepisywania nieaktualnych liczb:**
> W starszych notatkach ([`docs/plan_deliverables.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_deliverables.md)) podawano historyczne wartości obliczone dla $P_{\mathrm{rx}} = -63~\mathrm{dBm}$ (np. $\mathrm{SNR}_{\mathrm{eff}} = 30{,}96\text{--}21{,}93~\mathrm{dB}$ w E1 czy wyższe $R_{\max}$ w SIM-6) oraz starszą wersję SIM-7 ($N = 120$, zakres $1\text{--}29~\mathrm{m}$). Od aktualnej rewizji kodu [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m) obowiązuje **$P_{\mathrm{rx}} = -50~\mathrm{dBm}$** (odpowiednik $70~\mathrm{dB}$ tłumienia izolacją antenową i analogowym SIC przy $P_{\mathrm{Tx}} = 20~\mathrm{dBm}$).
> **Każda wartość liczbowa** (SNR, PNFR, próg CFAR $\eta$, $R_{\max}$, $P_D$, $R_{50}$, $R_{80}$, RMSE) wpisana do [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex) **musi zostać odczytana bezpośrednio z aktualnego uruchomienia skryptów `gen_fig_4_1`–`gen_fig_4_3` oraz ze zweryfikowanych plików cache `.mat`** (`exp6_range_limits.mat`, `exp7_mc_environment_equal_max_range.mat`).

Wszystkie **6 równań** przeniesionych z Rozdziału 2 (podpodrozdziały `4.2.1` i `4.2.2`) musi zachować ujednoliconą notację pracy ($K_{\mathrm{act}}$, $\Delta f$, $M$, $T_{\mathrm{PRI}}$, $k_{\mathrm{PRI}}$, $T_{\mathrm{sym}}$, $f_c$, $c$) oraz weryfikację ze źródłami (`braun2014`, `sturm2011a`, `zielinski2007`).

### 2.3. Jednolita terminologia, oszczędność skrótów i separacja od kodu
1. **Konsekwentna terminologia monostatyczna:** System opisuje się konsekwentnie jako **układ współlokowany (konfiguracja monostatyczna z dwiema odizolowanymi antenami Tx/Rx)**. Nie używamy określeń *„odległość bistatyczna”* ani *„równanie bistatyczne”*.
2. **Oszczędność skrótów `MTI` i `ZF` w prozie:** W tytułach podrozdziałów i bieżącym tekście unikamy nadużywania skrótów `MTI` oraz `ZF`. Posługujemy się opisami polskimi (*dzielenie podnośnych*, *odjęcie średniej czasowej*, *tłumienie ech stałych*), zachowując spójność z Rozdziałami 2 i 3.
3. **Nazewnictwo metod ekstrakcji celów:** W prozie stosujemy nazwy polskie wraz z nazwą z wykresów w nawiasie przy wprowadzeniu: *wariant z maskowaniem binarnym (\textit{Binary STC})* oraz *wariant z odejmowaniem koherentnym (\textit{Coherent STC})*.
4. **Separacja wyników od kodu implementacyjnego:** W Rozdziale 4 nie umieszczamy listingów kodu, list argumentów funkcji ani przedrostków katalogów (`src/`, `lib/`, `scripts/`). W przypadku odwołań do działania algorytmów odsyłamy czytelnika do odpowiednich podrozdziałów Rozdziału 2 (`\ref{subsec:...}`, `\eqref{...}`) lub Rozdziału 3 (`\ref{subsec:...}`).

### 2.4. Szablon 4-krokowy opisu każdego eksperymentu (`E1`–`E3`, `SIM-6`, `SIM-7`)
Każdy eksperyment w podrozdziałach `4.2.1`–`4.2.3` oraz `4.3.2`–`4.3.3` opisuje się według stałego, zwięzłego schematu:
1. **Cel i badane ograniczenie** (1–2 zdania wskazujące, jakie ograniczenie fizyczne lub algorytmiczne izoluje dany test).
2. **Konfiguracja scenariusza** (wyłącznie parametry specyficzne dla testu względem wspólnej bazy z `4.1` — bez powtarzania stałych założeń).
3. **Prezentacja wykresu/tabeli i odczyt ilościowy** (jawne odwołanie `\ref{fig:...}` / `\ref{tab:...}` oraz konkretne, zmierzone wartości liczbowe).
4. **Interpretacja fizyczna i wniosek technologiczny** (wyjaśnienie mechanizmu zjawiska oraz konsekwencja dla projektowania i zasięgu radaru Wi-Fi).

### 2.5. Obiekty, cytowania, typografia LaTeX, kompilacja PDF i wymogi uczelni (JSA / WIEiT)
1. **Zasada *Single Source of Truth*:** Tekst Rozdziału 4 powstaje od razu w [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex), a tabele w [`thesis/tables/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/) — bez tworzenia równoległych brudnopisów w Markdownie.
2. **Zero „wiszących” obiektów:** Wszystkie **5 rysunków**, obie tabele oraz wszystkie 6 numerowanych równań muszą posiadać jawne przywołanie (`\ref{...}`, `\eqref{...}`) oraz komentarz interpretacyjny w tekście.
3. **Zasady cytowań i ochrona `thesis/bibliography.bib`:**
   - Wyłącznie czyste `\cite{klucz}` (bez `[rozdz.~X, str.~Y]`) oraz pojedyncze źródło podstawowe przy przywoływanej zależności.
   - Zakaz ręcznej edycji [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib) (jedynym źródłem jest eksport z Zotero).
   - Parafraza inżynierska własnymi słowami; pakiety MATLAB-a nie wchodzą do bibliografii.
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

## 3. Szczegółowy Plan Podrozdziałów (`4.1`–`4.3`)

### Podrozdział 4.1: Założenia badań (`\label{subsec:sim_scenarios}`)
- **Docelowa objętość:** 0,8–1,0 strony (~250–300 słów).
- **Obiekty:** 0 rysunków, 0 tabel, 0 równań (odwołania do `\ref{tab:wifi_params}`, `\ref{tab:channel_tgax_rcs}`, `\eqref{eq:radar_equation_los}`, `\eqref{eq:thermal_noise_power}`).
- **Plan akapitów:**
  - **Akapit 1 — Wspólny punkt pracy symulatora:** Zdefiniowanie jednolitych warunków referencyjnych wynikających z [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m) i [`lib/configure_targets.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/configure_targets.m): standard domyślny IEEE~802.11ax w paśmie $5~\mathrm{GHz}$ ($f_c = 5{,}5~\mathrm{GHz}$), moc nadajnika ograniczona przepisami do $P_{\mathrm{Tx}} = 20~\mathrm{dBm}$ ($100~\mathrm{mW}$ EIRP), zysk anten $G = 1$ ($0~\mathrm{dBi}$), moc resztkowego przesłuchu bezpośredniego i clutteru po izolacji antenowej i analogowym SIC równa $P_{\mathrm{rx}} = -50~\mathrm{dBm}$ (co odpowiada $70~\mathrm{dB}$ tłumienia), współczynnik szumów odbiornika $F = 7~\mathrm{dB}$ w temperaturze odniesienia $T_0 = 290~\mathrm{K}$, prefiks cykliczny $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$, stały czas trwania pojedynczej ramki $T_{\mathrm{CPI}} \approx 3{,}81~\mathrm{ms}$ ($M = 280$ symboli danych w 802.11ax przy automatycznym skalowaniu rozmiaru ładunku) oraz prawdopodobieństwo fałszywego alarmu na ramkę $p_{\mathrm{FA}} = 10^{-3}$.
  - **Akapit 2 — Dobór modeli kanału TGax (`Model-A` vs. `Model-C`):** Zwięzłe przypomnienie roli obu użytych profili z tabeli `\ref{tab:channel_tgax_rcs}` (`\cite{erceg2004tgn}`): w podrozdziale `\ref{subsec:tech_limitations}` zastosowano bezodbiiciowy kanał odniesienia `Model-A` ($\tau_{\mathrm{rms}} = 0~\mathrm{ns}$, $d_{\mathrm{BP}} = \infty$), aby odizolować pojedyncze ograniczenia warstwy fizycznej bez zakłóceń wielodrogowych; natomiast w podrozdziale `\ref{subsec:sim_results}` przyjęto realistyczny profil biurowo-mieszkalny `Model-C` ($\tau_{\mathrm{rms}} = 30~\mathrm{ns}$, $d_{\mathrm{BP}} = 5~\mathrm{m}$). Przypomnienie deterministycznej powtarzalności przez kontrolę ziarna generatora losowego.
  - **Akapit 3 — Organizacja badań w rozdziale:** Zapowiedź dwuetapowego układu: podrozdział `\ref{subsec:tech_limitations}` bada izolowane ograniczenia fizyczne technologii (rozdzielczość odległościową i prędkościową oraz wzmocnienie szumu), natomiast podrozdział `\ref{subsec:sim_results}` zestawia teoretyczną granicę zasięgu pojedynczego celu z wynikami statystycznymi Monte Carlo w realistycznym scenariuszu wielocelowym.
- **Czego NIE pisać:** Powtarzania pełnej tabeli parametrów PHY (jest w `1.1`) ani szczegółów implementacji w MATLAB-ie (są w Rozdz. 3).

---

### Podrozdział 4.2: Ograniczenia technologii (`\label{subsec:tech_limitations}`)
- **Docelowa objętość:** 4,0–4,7 stron łącznie (krótki wstęp ~0,15 str. + 3 podpodrozdziały `4.2.1`–`4.2.3`).
- **Krótkie wprowadzenie (2 zdania):** Wskazanie, że radar pasywny wykorzystujący transmisję Wi-Fi podlega ograniczeniom narzuconym przez parametry sygnału IEEE~802.11. Najważniejsze bariery dotyczą skończonej rozdzielczości w osi odległości i prędkości, zjawiska aliasingu Dopplera oraz wzmocnienia szumu przy wyższych rzędach modulacji QAM.

#### 4.2.1. Rozdzielczość odległościowa (`\label{subsec:sim_bandwidth_resolution}`)
- **Docelowa objętość:** 1,5–1,8 strony.
- **Obiekty:** **Rys.** ([`rys_4_1_przekroj_odleglosci_pasma.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_1_przekroj_odleglosci_pasma.png)), **3 równania** przeniesione z Rozdziału 2 (`eq:range_resolution`, `eq:range_resolution_act`, `eq:unambiguous_range`).
- **Wzory przeniesione z Rozdziału 2 (`docs/plan_chapter_4.md` sekcja C):**
  $$\Delta R = \frac{c}{2 B}, \qquad \Delta R_{\mathrm{act}} = \frac{c}{2 B_{\mathrm{act}}} = \frac{c}{2 K_{\mathrm{act}} \Delta f}, \qquad R_{\max} = \frac{c}{2 \Delta f}$$
  - Dla kanałów $20$, $40$, $80$ i $160~\mathrm{MHz}$ krok siatki nominalnej $\Delta R$ wynosi $7{,}50$, $3{,}75$, $1{,}88$ i $0{,}94~\mathrm{m}$. Po uwzględnieniu pasm ochronnych rzeczywista rozdzielczość Rayleigha $\Delta R_{\mathrm{act}}$ wynosi $9{,}23~\mathrm{m}$ w 802.11a ($K_{\mathrm{act}} = 52$) oraz $7{,}93$, $3{,}97$, $1{,}93$ i $0{,}96~\mathrm{m}$ w 802.11ax (`\cite{braun2014}`).
  - Zasięg jednoznaczny $R_{\max}$ wynosi $480~\mathrm{m}$ w 802.11a ($\Delta f = 312{,}5~\mathrm{kHz}$) oraz $1920~\mathrm{m}$ w 802.11ax ($\Delta f = 78{,}125~\mathrm{kHz}$), wyraźnie przekraczając zasięg wolny od interferencji międzysymbolowej ($\Delta R_{\mathrm{CP}} \approx 120~\mathrm{m}$ dla $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$).
  - **Wnioski przeniesione z Rozdziału 1 (`1.2`) — rola prefiksu cyklicznego (CP) w radarze pasywnym:**
    1. Ochrona przed interferencją międzysymbolową (ISI), dopóki opóźnienia ech spełniają warunek $\tau_{\max} \le T_{\mathrm{CP}}$: dla $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$ daje to zasięg wolny od ISI $\Delta R_{\mathrm{CP}} = c T_{\mathrm{CP}}/2 \approx 120~\mathrm{m}$, a dłuższe prefiksy $1{,}6$ i $3{,}2~\mu\mathrm{s}$ w 802.11ax wydłużają go do $240$ i $480~\mathrm{m}$ (`\cite{braun2014}`).
    2. Zamiana splotu liniowego z kanałem wielodrogowym na splot kołowy (`\cite{zielinski2007}`), dzięki czemu po odrzuceniu prefiksu i wykonaniu transformaty FFT wpływ kanału upraszcza się do mnożenia podnośnych przez zespoloną transmitancję $H[k,l]$ (`\cite{braun2014}`).
- **Konfiguracja Eksperymentu E1 ([`gen_fig_4_1_bandwidth_cut.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_1_bandwidth_cut.m)):**
  - Standard 802.11ax, MCS~0 (BPSK, stała amplituda symboli eliminująca wpływ wzmocnienia szumu), `Model-A`, dwa obiekty o jednakowej prędkości $v = +6{,}0~\mathrm{m/s}$ oddalone o $3{,}75~\mathrm{m}$: pieszy ($R_1 = 7{,}50~\mathrm{m}$, $\sigma = 1~\mathrm{m}^2$) oraz samochód ($R_2 = 11{,}25~\mathrm{m}$, $\sigma = 10~\mathrm{m}^2$); porównanie przekrojów 1D `Per_F` dla pasm `CBW20`, `CBW40`, `CBW80`, `CBW160`.
- **Analiza budżetu szumowego i pułapka interpretacyjna (obowiązkowe doprecyzowanie fizyczne!):**
  - **Degradacja wejściowego SNR na podnośnej:** Przy stałym limicie mocy nadajnika EIRP ($P_{\mathrm{Tx}} = 20~\mathrm{dBm}$) każde podwojenie szerokości pasma $B$ podnosi moc szumu termicznego $P_N = k_B T_0 B F$ o ok. $3{,}01~\mathrm{dB}$ ($10\log_{10} 2$), zmieniając $P_N$ z $-93{,}96~\mathrm{dBm}$ ($20~\mathrm{MHz}$) przez $-90{,}95$ ($40~\mathrm{MHz}$) i $-87{,}94$ ($80~\mathrm{MHz}$) do $-84{,}93~\mathrm{dBm}$ ($160~\mathrm{MHz}$), czyli łącznie o **$+9{,}03~\mathrm{dB}$**. Efektywny wejściowy stosunek sygnału do szumu $\mathrm{SNR}_{\mathrm{eff}} = P_{\mathrm{rx}} - P_N$ spada tym samym z $43{,}96~\mathrm{dB}$ do $34{,}93~\mathrm{dB}$.
  - **Kompensacja zyskiem koherentnym na mapie przy stałym $T_{\mathrm{CPI}}$ i koszt luki DC w 160 MHz:** Wzrost pasma przy stałym odstępie $\Delta f$ zwiększa jednocześnie liczbę aktywnych podnośnych $K_{\mathrm{act}}$ z $242$ do $1992$ ($8{,}23\times$, czyli ok. $+9{,}15~\mathrm{dB}$ dodatkowego zysku przetwarzania koherentnego $G_p = 10\log_{10}(K_{\mathrm{act}}M)$). Ponieważ całkowita energia ramki ($P_{\mathrm{Tx}} T_{\mathrm{CPI}}$) jest stała, na znormalizowanym periodogramie `Per_F` szczyt odizolowanego celu oraz tło szumowe podnoszą się równolegle, kompensując stratę wejściowego SNR. Natomiast w najszerszym kanale `160 MHz` podłoga między pikami ($15\text{--}45~\mathrm{m}$) kształtuje się wyraźnie wyżej (ok. $-25$ do $-30~\mathrm{dB}$) wskutek szerszych przerw widmowych interpolowanych liniowo ($23$ podnośne centralne oraz dwie $5$-podnośne luki podkanałów $80~\mathrm{MHz}$).
- **Odczyt z wykresu (`rys_4_1`):**
  - `20 MHz` ($\Delta R_{\mathrm{act}} = 7{,}93~\mathrm{m}$): oba cele zlewają się w jeden szeroki listek bez żadnego rozdzielenia.
  - `40 MHz` ($\Delta R = 3{,}75~\mathrm{m}$, lecz $\Delta R_{\mathrm{act}} = 3{,}97~\mathrm{m}$): mimo nominalnego kroku równego odstępowi celów, zawężenie przez pasma ochronne oraz poszerzenie listka głównego oknem Blackmana–Harrisa powoduje wzajemną interferencję fazową — maksima są przesunięte i spłaszczone (widoczne głębokie wcięcie przy $7{,}5~\mathrm{m}$ zamiast piku pieszego).
  - `80 MHz` ($\Delta R_{\mathrm{act}} = 1{,}93~\mathrm{m}$): dwa wyraźne, rozdzielone maksima z głębokim siodłem między celami.
  - `160 MHz` ($\Delta R_{\mathrm{act}} = 0{,}96~\mathrm{m}$): ostre i dokładnie zlokalizowane piki na $7{,}50~\mathrm{m}$ i $11{,}25~\mathrm{m}$ z wyraźnym rozdzieleniem przekraczającym $20~\mathrm{dB}$ (dokładne wartości z konsoli E1 do weryfikacji w Kroku `W2`).

#### 4.2.2. Rozdzielczość prędkościowa i aliasing (`\label{subsec:sim_doppler_aliasing}`)
- **Docelowa objętość:** 1,2–1,5 strony.
- **Obiekty:** **Rys.** ([`rys_4_2_aliasing_dopplera.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_2_aliasing_dopplera.png)), **3 równania** przeniesione z Rozdziału 2 (`eq:velocity_resolution`, `eq:unambiguous_velocity_span`, `eq:max_unambiguous_velocity`).
- **Wzory przeniesione z Rozdziału 2 (`docs/plan_chapter_4.md` sekcja C):**
  $$\Delta v = \frac{c}{2 f_c M T_{\mathrm{PRI}}}, \qquad v_{\mathrm{unamb}} = \frac{c}{2 f_c T_{\mathrm{PRI}}}, \qquad v_{\max} = \frac{v_{\mathrm{unamb}}}{2} = \frac{c}{4 f_c T_{\mathrm{PRI}}}$$
  przy $T_{\mathrm{PRI}} = k_{\mathrm{PRI}} T_{\mathrm{sym}}$ oraz $T_{\mathrm{CPI}} = M T_{\mathrm{PRI}}$ (mianownik $4$ z warunku Nyquista $|f_D| \le 1/(2T_{\mathrm{PRI}})$ i dwudrożnego efektu Dopplera $f_D = 2vf_c/c$).
- **Dwa ograniczenia osi prędkości:**
  1. **Zgrubna rozdzielczość prędkościowa pojedynczej ramki:** Dla pojedynczej ramki 802.11ax ($M = 280$, $T_{\mathrm{sym}} = 13{,}6~\mu\mathrm{s}$, $T_{\mathrm{CPI}} \approx 3{,}81~\mathrm{ms}$, $f_c = 5{,}5~\mathrm{GHz}$) rozdzielczość $\Delta v \approx 7{,}16~\mathrm{m/s}$ ($25{,}8~\mathrm{km/h}$) jest wielokrotnie bardziej zgrubna od rozdzielczości odległościowej ($\Delta R$ rzędu $1\text{--}8~\mathrm{m}$). Osiągnięcie $\Delta v < 0{,}5~\mathrm{m/s}$ wymagałoby koherentnej integracji wielu kolejnych ramek przez co najmniej $T_{\mathrm{CPI}} > 55~\mathrm{ms}$, co wykracza poza pojedynczą transmisję pakietową.
  2. **Zawężenie jednoznaczności w 802.11ax i aliasing Dopplera:** Czterokrotnie mniejszy odstęp podnośnych w 802.11ax wydłuża symbol $3{,}4$-krotnie względem 802.11a ($13{,}6~\mu\mathrm{s}$ wobec $4{,}0~\mu\mathrm{s}$ przy $T_{\mathrm{CP}} = 0{,}8~\mu\mathrm{s}$). Obniża to $v_{\max}$ przy $f_c = 5{,}5~\mathrm{GHz}$ z $\pm 3409{,}1$ do $\pm 1002{,}7~\mathrm{m/s}$ ($k_{\mathrm{PRI}} = 1$). W praktycznych transmisjach z przerwami między pakietami lub przy podpróbkowaniu czasu wolnego ($k_{\mathrm{PRI}} = 60$, $T_{\mathrm{PRI}} = 240~\mu\mathrm{s}$ w 802.11a oraz $816~\mu\mathrm{s}$ w 802.11ax) granica jednoznaczności spada z $\pm 56{,}82~\mathrm{m/s}$ do zaledwie **$\pm 16{,}71~\mathrm{m/s}$** ($60{,}2~\mathrm{km/h}$), co leży poniżej prędkości ruchu drogowego.
- **Konfiguracja i odczyt Eksperymentu E2 ([`gen_fig_4_2_doppler_aliasing.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_2_doppler_aliasing.m)):**
  - `CBW20`, MCS~0, `Model-A`, $f_c = 5{,}5~\mathrm{GHz}$, $k_{\mathrm{PRI}} = 60$, samochód ($R = 12{,}0~\mathrm{m}$, $v = +20{,}0~\mathrm{m/s} = 72~\mathrm{km/h}$).
  - Na wykresie (`rys_4_2`): 802.11a wyznacza poprawnie prędkość $+20{,}0~\mathrm{m/s}$, natomiast w 802.11ax prędkość celu przekracza granicę $\pm 16{,}71~\mathrm{m/s}$ i zawija się okresowo do wartości ujemnej $v_{\mathrm{alias}} = 20{,}0 - 2 \cdot 16{,}71 = -13{,}42~\mathrm{m/s}$ (dokładny odczyt z konsoli E2 do potwierdzenia w Kroku `W2`). W efekcie szybki obiekt zbliżający się do radaru jest błędnie interpretowany jako wolniejszy i oddalający się.

#### 4.2.3. Wzmocnienie szumu (MCS) (`\label{subsec:sim_mcs_noise_enhancement}`)
- **Docelowa objętość:** 1,2–1,4 strony.
- **Obiekty:** **Rys.** ([`rys_4_3_wzmocnienie_szumu_mcs.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_3_wzmocnienie_szumu_mcs.png)), 0 równań (odwołanie do równania współczynnika $\zeta$ w podrozdziale `\ref{subsec:channel_estimation}` oraz rozdziału `\ref{subsec:ofdm_modulation}`).
- **Konfiguracja Eksperymentu E3 ([`gen_fig_4_3_noise_enhancement.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_3_noise_enhancement.m)):**
  - 802.11ax, `CBW40`, `Model-A`, samochód ($R = 12{,}0~\mathrm{m}$, $v = +14{,}0~\mathrm{m/s}$), wszystkie 12 indeksów `MCS 0–11` (od BPSK do 1024-QAM), stały czas trwania ramki ($M \approx 280$ symboli przy automatycznym skalowaniu długości PSDU), uśrednienie po $N = 10$ niezależnych losowaniach danych i szumu dla każdego MCS.
- **Odczyt z wykresu (`rys_4_3`) i interpretacja:**
  - Charakterystyka schodkowa współczynnika $\zeta$ (`\cite{braun2014}`): w obrębie jednej konstelacji zmiana sprawności kodowania kanałowego (np. MCS~5, 6, 7 dla 64-QAM) nie wpływa na rozkład amplitud symboli $X[k,l]$, więc $\zeta$ pozostaje stałe.
  - Przeskok następuje wyłącznie przy wzroście rzędu modulacji: wartości teoretyczne z definicji $\zeta = \mathrm{E}[|X|^2]\cdot\mathrm{E}[1/|X|^2]$ wynoszą kolejno $0{,}00~\mathrm{dB}$ dla modulacji stałoamplitudowych BPSK i QPSK (MCS~0–2), $2{,}76~\mathrm{dB}$ dla 16-QAM (MCS~3–4; ok. $2{,}7~\mathrm{dB}$ w `braun2014`), $4{,}29~\mathrm{dB}$ dla 64-QAM (MCS~5–7), $5{,}36~\mathrm{dB}$ dla 256-QAM (MCS~8–9) oraz $6{,}20~\mathrm{dB}$ dla 1024-QAM (MCS~10–11; ok. $6{,}14~\mathrm{dB}$ w estymacie z próbek ramki — dokładne odczyty z konsoli E3 do potwierdzenia w Kroku `W2`).
  - Kontrast detekcji PNFR spada niemal dokładnie symetrycznie do wzrostu $\zeta$ (o ok. $6{,}0\text{--}6{,}1~\mathrm{dB}$ w całym zakresie MCS~0–11 — dokładne wartości z konsoli E3 do potwierdzenia w Kroku `W2`), co potwierdza obserwacje literaturowe (`\cite{wypich2026}`, gdzie dla 256-QAM zaobserwowano spadek kontrastu o ok. $4{,}5~\mathrm{dB}$ względem 4-QAM) i ujawnia bezpośredni konflikt między maksymalizacją przepływności komunikacyjnej Wi-Fi a czułością detekcji radarowej.

---

### Podrozdział 4.3: Wyniki detekcji (`\label{subsec:sim_results}`)
- **Docelowa objętość:** 4,0–5,0 stron łącznie (3 podpodrozdziały `4.3.1`–`4.3.3`).

#### 4.3.1. Scenariusz badawczy (`\label{subsec:sim_results_scenario}`)
- **Docelowa objętość:** 1,0–1,2 strony.
- **Obiekty:** **Tabela `tab:sim_results_scenario`** ([`thesis/tables/tab_sim_results_scenario.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_results_scenario.tex)).
- **Treść i struktura:**
  - **Realistyczne środowisko testowe:** Posesja / otoczenie biurowo-mieszkalne modelowane profilem `Model-C` ($\tau_{\mathrm{rms}} = 30~\mathrm{ns}$, $d_{\mathrm{BP}} = 5~\mathrm{m}$), przy założeniach budżetu mocy z `4.1` ($P_{\mathrm{Tx}} = 20~\mathrm{dBm}$, $P_{\mathrm{rx}} = -50~\mathrm{dBm}$, $F = 7~\mathrm{dB}$, $p_{\mathrm{FA}} = 10^{-3}$). Wskazanie na obecność silnego resztkowego przesłuchu DPI i statycznego clutteru wielodrogowego (`\cite{zhuCommodityWiFiBasedWireless2024}`), usuwanego w odbiorniku przez odjęcie średniej czasowej (`\ref{subsec:clutter_filtering}`).
  - **Uzasadnienie dwuetapowego zestawienia (granica teoretyczna vs. statystyka wielocelowa):**
    1. *Eksperyment zasięgu granicznego (`SIM-6`, `rys_4_6_zasieg_graniczny.png`)* wyznacza górną granicę wykrywalności odizolowanego pojedynczego celu w reprezentatywnych nastawach sieci (`802.11ax`, `CBW40`, `MCS 5` — 64-QAM, $r = 2/3$) na gęstej siatce odległości $R \in [1, 42]~\mathrm{m}$ z krokiem $0{,}5~\mathrm{m}$ ($N_{\mathrm{MC}} = 4$ realizacje kanału na punkt).
    2. *Symulacja Monte Carlo (`SIM-7`, `rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`)* weryfikuje tę granicę w realistycznym scenariuszu wielocelowym ($N = 240$ niezależnych prób losowych), w którym w każdej próbie losuje się nie tylko nową realizację clutteru `Model-C` i szumu AWGN, ale także szerokość kanału (`CBW20/40/80/160`), schemat modulacji (`MCS 0–8`, od BPSK do 256-QAM) oraz losową liczbę i ruch różnych klas obiektów w jednolitym zakresie odległości do $50~\mathrm{m}$ (prezentowanym do $45~\mathrm{m}$), porównując wariant z maskowaniem binarnym (*Binary STC*) i wariant z odejmowaniem koherentnym (*Coherent STC*).
  - **Tabela `tab:sim_results_scenario`:** Parametry 6 profili w SIM-6 oraz 5 klas obiektów w SIM-7: typ celu, $\sigma_{\mathrm{RCS}}$ ($\mathrm{m}^2$), zakres odległości $R$ ($\mathrm{m}$), przedział prędkości $|v|$ ($\mathrm{m/s}$, znak losowy $\pm$ w SIM-7) oraz zbiór losowanych liczności w klatce (`count_set` w SIM-7: szybki samochód `[0,1,2]`, wolny samochód `[0,1,2]`, rowerzysta `[0,1,2,3]`, pieszy `[1,2,3,4]`, zwierzę `[0,1,2,3]`).
  - **Metodyka oceny statystycznej (`run_detection_monte_carlo.m`):** Kryterium poprawnej asocjacji 1-do-1 w pojedynczej komórce rozdzielczości Rayleigha ($\delta_R = c/(2B) \in [0{,}94;\ 7{,}50]~\mathrm{m}$ zależnie od wylosowanego `CBW`, $\delta_v = \Delta v_{\mathrm{Rayleigh}} = 7{,}16~\mathrm{m/s}$), przedziały ufności Wilsona na poziomie $95\%$ dla przedziałów odległości ($1\text{--}5~\mathrm{m}$ oraz dalej co $5~\mathrm{m}$) oraz kalibracja fałszywych alarmów w pustym kanale ($K = 0$).

> [!NOTE]
> **Decyzja dotycząca wariantu Rysunku 4.7 (do potwierdzenia przy zatwierdzaniu planu):**
> W katalogu `thesis/img/ch4_sim/` znajdują się dwa warianty wykresu `4_7`: starszy [`rys_4_7_statystyka_otoczenie_wlan.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan.png) ($N = 120$, 4 klasy o nierównych zakresach $1\text{--}29~\mathrm{m}$, puste klatki $P_{\mathrm{FA}}(K=0) = 10\%$) oraz nowszy [`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png) ([`gen_fig_4_7_stat_environment_equal_max_range.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch4_sim/gen_fig_4_7_stat_environment_equal_max_range.m), $N = 240$, 5 klas wraz z wolnym samochodem, spójny zakres $0\text{--}45~\mathrm{m}$ z `rys_4_6`, $P_{\mathrm{FA}}(K=0) = 0{,}0\%$).
> Plan zakłada użycie wariantu **`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`**, ponieważ jego oś odległości ($0\text{--}45~\mathrm{m}$) i rozbicie na samochód szybki i wolny pozwalają na bezpośrednie, ilościowe porównanie $R_{50}$ z teoretycznymi granicami $R_{\max}$ z **`rys_4_6_zasieg_graniczny.png`** (`0–42 m`). Po zatwierdzeniu planu warto zsynchronizować wywołanie w [`scripts/figures/run_all_figures.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/run_all_figures.m).

#### 4.3.2. Zasięg graniczny (`\label{subsec:sim_range_limits}`)
- **Docelowa objętość:** 1,2–1,5 strony.
- **Obiekty:** **Rys.** ([`rys_4_6_zasieg_graniczny.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_6_zasieg_graniczny.png)), 0 równań (odwołanie do `\eqref{eq:radar_equation_los}` i definicji PNFR oraz progu CFAR z `\ref{subsec:target_detection_extraction}`).
- **Zweryfikowane dane z [`results/exp6_range_limits.mat`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/results/exp6_range_limits.mat):**
  - Rzeczywisty próg detekcji CFAR (wyznaczony ponad estymatą poziomu szumu dla $p_{\mathrm{FA}} = 10^{-3}$): **$12{,}72~\mathrm{dB}$**.
  - Zasięg graniczny $R_{\max}$ (przecięcie średniej krzywej $\mathrm{PNFR}(R)$ z progiem $12{,}72~\mathrm{dB}$):
    - Samochód – szybki ($\sigma = 10~\mathrm{m}^2$, $15~\mathrm{m/s}$): **$37{,}3~\mathrm{m}$**,
    - Rowerzysta ($\sigma = 1~\mathrm{m}^2$, $5{,}5~\mathrm{m/s}$): **$25{,}3~\mathrm{m}$**,
    - Samochód – wolny ($\sigma = 10~\mathrm{m}^2$, $2~\mathrm{m/s}$): **$24{,}5~\mathrm{m}$**,
    - Zwierzę – bieg ($\sigma = 0{,}1~\mathrm{m}^2$, $6~\mathrm{m/s}$): **$18{,}7~\mathrm{m}$**,
    - Pieszy ($\sigma = 1~\mathrm{m}^2$, $1{,}4~\mathrm{m/s}$): **$15{,}4~\mathrm{m}$**,
    - Zwierzę – chód ($\sigma = 0{,}1~\mathrm{m}^2$, $1{,}5~\mathrm{m/s}$): **$11{,}4~\mathrm{m}$**.
- **Plan interpretacji (z uwzględnieniem wniosków przeniesionych z Rozdziału 2, punkt B.2):**
  - **Rola zysku koherentnego przy ujemnym SNR próbki:** Wskutek tłumienia $1/R^4$–$1/R^7$ w pojedynczej próbce czasowej echo celu na dystansie kilkunastu lub kilkudziesięciu metrów znajduje się poniżej podłogi szumu termicznego ($\mathrm{SNR} < 0~\mathrm{dB}$); detekcję powyżej progu $12{,}72~\mathrm{dB}$ umożliwia dopiero zysk koherentnego całkowania z $K_{\mathrm{act}} = 484$ podnośnych aktywnych i $M = 280$ symboli (`CBW40`), przekraczający $51~\mathrm{dB}$.
  - **Załamanie na granicy LOS/NLOS ($d_{\mathrm{BP}} = 5~\mathrm{m}$):** Wyraźny wzrost nachylenia spadku $\mathrm{PNFR}(R)$ powyżej $5~\mathrm{m}$, gdzie do straty swobodnej przestrzeni $1/R^4$ dochodzi dwudrożne tłumienie przesłonięcia $1/R^3$ (łącznie $1/R^7$).
  - **Dominacja prędkości radialnej nad RCS w strefie wycięcia przy $v = 0~\mathrm{m/s}$:** Najistotniejszy wniosek fizyczny z wykresu `rys_4_6` — wolny samochód o $\sigma = 10~\mathrm{m}^2$ ($2~\mathrm{m/s}$) osiąga krótszy zasięg ($24{,}5~\mathrm{m}$) niż $10$-krotnie mniejszy rowerzysta ($1~\mathrm{m}^2$, $5{,}5~\mathrm{m/s}$, $25{,}3~\mathrm{m}$), a pieszy ($1~\mathrm{m}^2$, $1{,}4~\mathrm{m/s}$, $15{,}4~\mathrm{m}$) ustępuje biegnącemu zwierzęciu o $10$-krotnie mniejszym przekroju skutecznym ($0{,}1~\mathrm{m}^2$, $6~\mathrm{m/s}$, $18{,}7~\mathrm{m}$). Dzieje się tak, ponieważ filtr odjęcia średniej czasowej silnie tłumi składowe bliskie $v = 0~\mathrm{m/s}$ wewnątrz szerokiego listka głównego ($\Delta v \approx 7{,}16~\mathrm{m/s}$).

#### 4.3.3. Skuteczność detekcji (Monte Carlo) (`\label{subsec:sim_monte_carlo_results}`)
- **Docelowa objętość:** 1,8–2,2 strony.
- **Obiekty:** **Rys.** ([`rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png)), **Tabela `tab:sim_mc_summary`** ([`thesis/tables/tab_sim_mc_summary.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_mc_summary.tex)).
- **Zweryfikowane wyniki z [`results/exp7_mc_environment_equal_max_range.mat`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/results/exp7_mc_environment_equal_max_range.mat) ($N = 240$ prób, 0 nieudanych, $P_{\mathrm{FA}}(K=0) = 0{,}0\%$ dla obu metod):**

| Klasa celu | Teor. $R_{\max}$ (SIM-6) | *Binary STC*: $P_D$ [95% CI] | *Binary STC*: $R_{50}$ / $R_{80}$ | *Binary STC*: $\mathrm{RMSE}_R$ / $\mathrm{RMSE}_v$ | *Coherent STC*: $P_D$ [95% CI] | *Coherent STC*: $R_{50}$ / $R_{80}$ | *Coherent STC*: $\mathrm{RMSE}_R$ / $\mathrm{RMSE}_v$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Samochód – szybki** ($N=235$) | $37{,}3~\mathrm{m}$ | $57{,}0\%$ $[50{,}6;\ 63{,}2]$ | $38{,}1$ / $11{,}0~\mathrm{m}$ | $1{,}12~\mathrm{m}$ / $1{,}91~\mathrm{m/s}$ | $66{,}8\%$ $[60{,}6;\ 72{,}5]$ | $38{,}9$ / $32{,}1~\mathrm{m}$ | $1{,}09~\mathrm{m}$ / $1{,}37~\mathrm{m/s}$ |
| **Samochód – wolny** ($N=244$) | $24{,}5~\mathrm{m}$ | $20{,}9\%$ $[16{,}3;\ 26{,}4]$ | $12{,}5$ / $<1~\mathrm{m}$ | $0{,}62~\mathrm{m}$ / $5{,}39~\mathrm{m/s}$ | $31{,}1\%$ $[25{,}7;\ 37{,}2]$ | $24{,}6$ / $<1~\mathrm{m}$ | $1{,}43~\mathrm{m}$ / $5{,}23~\mathrm{m/s}$ |
| **Rowerzysta** ($N=346$) | $25{,}3~\mathrm{m}$ | $33{,}2\%$ $[28{,}5;\ 38{,}4]$ | $21{,}5$ / $<1~\mathrm{m}$ | $1{,}10~\mathrm{m}$ / $2{,}03~\mathrm{m/s}$ | $41{,}9\%$ $[36{,}8;\ 47{,}2]$ | $24{,}9$ / $17{,}9~\mathrm{m}$ | $1{,}14~\mathrm{m}$ / $1{,}57~\mathrm{m/s}$ |
| **Pieszy** ($N=583$) | $15{,}4~\mathrm{m}$ | $12{,}0\%$ $[9{,}6;\ 14{,}9]$ | $4{,}8$ / $<1~\mathrm{m}$ | $0{,}50~\mathrm{m}$ / $6{,}18~\mathrm{m/s}$ | $19{,}6\%$ $[16{,}5;\ 23{,}0]$ | $13{,}6$ / $<1~\mathrm{m}$ | $1{,}34~\mathrm{m}$ / $6{,}00~\mathrm{m/s}$ |
| **Zwierzę** ($N=346$) | $11{,}4\text{--}18{,}7~\mathrm{m}$ | $12{,}4\%$ $[9{,}4;\ 16{,}3]$ | $5{,}8$ / $<1~\mathrm{m}$ | $0{,}54~\mathrm{m}$ / $3{,}74~\mathrm{m/s}$ | $22{,}5\%$ $[18{,}5;\ 27{,}2]$ | $13{,}3$ / $3{,}0~\mathrm{m}$ | $1{,}43~\mathrm{m}$ / $3{,}72~\mathrm{m/s}$ |

Metryki ramkowe (średnio na klatkę):
- **Wariant z maskowaniem binarnym (*Binary STC*):** `2,41` detekcji/ramkę, **`0,69` FA/ramkę**, `2,4` iteracji, `0,0` rezyduów.
- **Wariant z odejmowaniem koherentnym (*Coherent STC*):** `5,01` detekcji/ramkę, **`2,64` FA/ramkę**, `32,6` iteracji (`27,6` odrzuconych rezyduów w Kroku 4).

- **Plan interpretacji (zestawienie `rys_4_7` i Tab. `tab:sim_mc_summary` z `rys_4_6`):**
  1. **Osiąganie teoretycznej granicy zasięgu dzięki *Coherent STC*:** W wariancie z odejmowaniem koherentnym (panel b) praktyczny zasięg połowicznej detekcji $R_{50}$ niemal dokładnie pokrywa się z teoretycznym zasięgiem pojedynczego celu $R_{\max}$ z wykresu `rys_4_6` dla wszystkich klas obiektów: samochód szybki $38{,}9$ wobec $37{,}3~\mathrm{m}$ (a w strefie $1\text{--}25~\mathrm{m}$ utrzymuje $P_D = 81\text{--}100\%$, osiągając $R_{80} = 32{,}1~\mathrm{m}$), rowerzysta $24{,}9$ wobec $25{,}3~\mathrm{m}$, samochód wolny $24{,}6$ wobec $24{,}5~\mathrm{m}$, a pieszy $13{,}6$ wobec $15{,}4~\mathrm{m}$.
  2. **Straty maskowania w *Binary STC*:** W wariancie z maskowaniem binarnym (panel a) silne cele i bliskie obiekty zasłaniają słabsze lub wolniejsze echa w kolejnych iteracjach — zasięg $R_{50}$ spada ponaddwukrotnie dla pieszego ($4{,}8$ wobec $13{,}6~\mathrm{m}$), zwierzęcia ($5{,}8$ wobec $13{,}3~\mathrm{m}$) oraz wolnego samochodu ($12{,}5$ wobec $24{,}6~\mathrm{m}$), a w przedziale $1\text{--}25~\mathrm{m}$ nawet szybki samochód traci stabilność niezawodnej detekcji ($R_{80} = 11{,}0$ wobec $32{,}1~\mathrm{m}$).
  3. **Kompromis fałszywych alarmów i kosztu obliczeniowego:** Wyższa czułość *Coherent STC* ma wyraźną cenę w gęstym otoczeniu wielocelowym — średnia liczba fałszywych alarmów rośnie blisko czterokrotnie (`2,64` wobec `0,69` FA/ramkę) wskutek niedokładnego dopasowania replik przy interferencji wielu bliskich obiektów oraz listków bocznych zniekształconych przez wycięcie w $v = 0$, a liczba iteracji rośnie ponad $13$-krotnie (`32,6` wobec `2,4`).
  4. **Potwierdzenie błędu estymacji prędkości wolnych obiektów:** Dokładność odległości dla obu metod pozostaje na poziomie ok. $0{,}5\text{--}1{,}4~\mathrm{m}$ ($\mathrm{RMSE}_R$), natomiast błąd prędkości $\mathrm{RMSE}_v$ dla wolnego samochodu ($5{,}23\text{--}5{,}39~\mathrm{m/s}$) i pieszego ($6{,}00\text{--}6{,}18~\mathrm{m/s}$) jest około trzykrotnie wyższy niż dla szybkiego samochodu ($1{,}37\text{--}1{,}91~\mathrm{m/s}$) i rowerzysty ($1{,}57\text{--}2{,}03~\mathrm{m/s}$) — co potwierdza efekt wypychania szczytu przez filtrację ech stałych przy rozdzielczości $\Delta v \approx 7{,}16~\mathrm{m/s}$.

---

## 4. Proponowany Szkielet LaTeX i Odwołania Skrośne

### 4.1. Szkielet [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex) (do wdrożenia po akceptacji planu)

```latex
% !TeX root = ../main.tex
\section{Badania symulacyjne}
\label{sec:simulation_results}

\subsection{Założenia badań}
\label{subsec:sim_scenarios}

\subsection{Ograniczenia technologii}
\label{subsec:tech_limitations}

\subsubsection{Rozdzielczość odległościowa}
\label{subsec:sim_bandwidth_resolution}

\subsubsection{Rozdzielczość prędkościowa i~aliasing}
\label{subsec:sim_doppler_aliasing}

\subsubsection{Wzmocnienie szumu (MCS)}
\label{subsec:sim_mcs_noise_enhancement}

\subsection{Wyniki detekcji}
\label{subsec:sim_results}

\subsubsection{Scenariusz badawczy}
\label{subsec:sim_results_scenario}

\subsubsection{Zasięg graniczny}
\label{subsec:sim_range_limits}

\subsubsection{Skuteczność detekcji (Monte Carlo)}
\label{subsec:sim_monte_carlo_results}
```

### 4.2. Mapa odwołań skrośnych oraz źródeł z `bibliography.bib`

| Kierunek odwołania | Etykiety (`\label` / `\ref` / `\eqref`) | Zastosowanie |
| :--- | :--- | :--- |
| Rozdz. 1 $\to$ Rozdz. 4 *(już w `10_wifi_signal.tex`)* | `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_doppler_aliasing}`, `\ref{subsec:sim_mcs_noise_enhancement}` | Odesłania z `1.1` i `1.2` do ograniczeń pasma, symbolu 802.11ax i wpływu MCS |
| Rozdz. 2 (`2.1`) $\to$ Rozdz. 4 *(już w `20_passive_radar.tex`)* | `\ref{sec:simulation_results}`, `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_doppler_aliasing}` | Odesłania z `2.1` do rozdzielczości i aliasingu Dopplera |
| Rozdz. 2 (`2.2`–`2.5`, planowane) $\to$ Rozdz. 4 | `\ref{subsec:sim_mcs_noise_enhancement}`, `\ref{subsec:sim_range_limits}`, `\ref{subsec:sim_monte_carlo_results}` | Planowane odesłania z `2.2` (MCS), `2.3` (tłumienie wolnych celów przy $v=0$) oraz `2.5` (zasięg graniczny i porównanie metod STC) |
| Rozdz. 3 $\to$ Rozdz. 4 *(już w `30_radar_implementation.tex`)* | `\ref{sec:simulation_results}`, `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_mcs_noise_enhancement}` | Odesłania z `3.1`, `3.3`, `3.4`, `3.5.2`, `3.6` do badań symulacyjnych |
| Rozdz. 4 $\to$ Rozdz. 1–3 | `\ref{tab:wifi_params}`, `\ref{subsec:ofdm_modulation}`, `\ref{subsec:pbr_fundamentals}`, `\eqref{eq:radar_equation_los}`, `\eqref{eq:thermal_noise_power}`, `\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}`, `\ref{subsec:target_detection_extraction}`, `\ref{tab:channel_tgax_rcs}`, `\ref{subsec:detection_implementation}` | Zwięzłe odwołania do definicji sygnału, równań bilansu mocy, parametrów TGax/RCS oraz estymatora PNFR |
| Rozdz. 4 $\to$ Rozdz. 5 | `\ref{sec:conclusion}` | Przekazanie syntezy ograniczeń i rekomendacji kierunków rozwoju |

> [!NOTE]
> **Weryfikacja spójności po usunięciu `4.2.4` i `4.2.5`:** W napisanych już plikach [`10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex), [`20_passive_radar.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/20_passive_radar.tex) oraz [`30_radar_implementation.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/30_radar_implementation.tex) nie występuje żadne odwołanie do usuniętych etykiet `subsec:sim_clutter_suppression` ani `subsec:sim_clean_performance`. Wszystkie istniejące odwołania skrośne pozostają w 100% poprawne. Przy późniejszej redakcji podrozdziałów `2.3` i `2.5` według [`docs/plan_chapter_2.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_2.md) odesłania do skutków tłumienia wolnych celów oraz porównania *Binary STC* vs. *Coherent STC* kierujemy bezpośrednio do `\ref{subsec:sim_range_limits}` i `\ref{subsec:sim_monte_carlo_results}`.

**Źródła z [`thesis/bibliography.bib`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/bibliography.bib) przywoływane w Rozdziale 4:** `1999`, `2021`, `braun2014`, `sturm2011a`, `zielinski2007`, `erceg2004tgn`, `wypich2026`, `zhuCommodityWiFiBasedWireless2024`, `skolnik2008`.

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
1. **Krok W1 — Zatwierdzenie struktury i aktualizacja szkieletu:** Potwierdzenie układu `4.1`–`4.3` (lub ewentualnego rozbicia na dwa rozdziały), wyboru wariantu `rys_4_7_statystyka_otoczenie_wlan_rowny_zasieg.png` oraz tytułu rozdziału; aktualizacja nagłówków w [`thesis/tex/40_simulation_results.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/40_simulation_results.tex) i synchronizacja [`scripts/figures/run_all_figures.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/run_all_figures.m).
2. **Krok W2 — Audyt liczbowy E1–E3 w MATLAB:** Uruchomienie `gen_fig_4_1`–`gen_fig_4_3` (`show_figure = false, save_png = false`) w celu zebrania aktualnych wyników konsolowych dla $P_{\mathrm{rx}} = -50~\mathrm{dBm}$ (dokładne piki i wcięcia w E1, $v_{\mathrm{det}}$ w E2, dokładne `zeta_dB` i `PNFR` w E3).
3. **Krok W3 — Utworzenie tabel Rozdziału 4 w `thesis/tables/`:** Utworzenie [`thesis/tables/tab_sim_results_scenario.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_results_scenario.tex) (`\label{tab:sim_results_scenario}`) oraz [`thesis/tables/tab_sim_mc_summary.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_sim_mc_summary.tex) (`\label{tab:sim_mc_summary}`).
4. **Krok W4 — Redakcja podrozdziału `4.1`** (`Założenia badań`).
5. **Krok W5 — Redakcja podrozdziału `4.2` (`4.2.1`–`4.2.3`)** (ograniczenia rozdzielczości odległościowej, prędkościowej i wzmocnienia szumu MCS, 6 równań przeniesionych z Rozdziału 2, `rys_4_1`–`4_3`).
6. **Krok W6 — Redakcja podrozdziału `4.3` (`4.3.1`–`4.3.3`)** (scenariusz, `rys_4_6`, `rys_4_7` i obie tabele z porównaniem teorii i statystyki Monte Carlo).
7. **Krok W7 — Pełna kompilacja i kontrola międzyrozdziałowa:** Kompilacja `pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2`, weryfikacja objętości (cel: **8,8–10,7 stron**), brak `??` / `[?]`, brak przepełnień marginesów oraz audyt kompletności cytowań wszystkich 14 pozycji w `bibliography.bib`.

### 6.2. Checklista kontrolna Rozdziału 4
- [ ] **Spójność struktury i etykiet:** Wszystkie etykiety przywoływane z Rozdziałów 1–3 (`sec:simulation_results`, `subsec:sim_scenarios`, `subsec:sim_bandwidth_resolution`, `subsec:sim_doppler_aliasing`, `subsec:sim_mcs_noise_enhancement`) obecne i poprawne.
- [ ] **Weryfikacja 100% liczb:** Wszystkie wartości liczbowe w tekście i tabelach pochodzą z aktualnych logów `gen_fig_4_1`–`gen_fig_4_3` oraz plików `.mat` (`exp6_range_limits.mat`, `exp7_mc_environment_equal_max_range.mat`) dla $P_{\mathrm{rx}} = -50~\mathrm{dBm}$.
- [ ] **Rysunki i tabele:** Wszystkie 5 rysunków (`rys_4_1`–`4_3`, `rys_4_6`–`4_7`), obie tabele i 6 równań jawnie przywołane (`\ref`, `\eqref`) i zinterpretowane zgodnie z szablonem 4-krokowym.
- [ ] **Stylistyka i terminologia:** Krótkie zdania, pełna wynikowość, forma bezosobowa czasu przeszłego, brak zakazanych zwrotów i pierwszej osoby, konsekwentna terminologia monostatyczna, brak nadużywania skrótów `MTI`/`ZF` w prozie, brak nazw plików `.m` w treści rozdziału.
- [ ] **Typografia, cytowania i PDF:** Polska typografia LaTeX (`~`, `{,}`, `--`), czyste `\cite{klucz}`, kompilacja `pdflatex -shell-escape` $\to$ `bibtex build/main` $\to$ `pdflatex × 2` bez błędów i z zachowanym spisem treści.
