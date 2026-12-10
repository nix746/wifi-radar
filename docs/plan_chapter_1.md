# Plan Redakcji Rozdziału 1: Sygnał 802.11

Dokument stanowi uporządkowaną dokumentację redakcyjną **Rozdziału 1** pracy dyplomowej (plik źródłowy: [`thesis/tex/10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex), tytuł rozdziału: **`1. Sygnał 802.11`**, etykieta: `\label{sec:wifi_signal}`). Treść rozdziału została wydzielona z pierwotnego Rozdziału 2 (dawne podrozdziały `2.1`–`2.2`) zgodnie z [`docs/plan_structure_migration.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_structure_migration.md), jest w pełni napisana i zweryfikowana, a kolejne rozdziały opisano w [`docs/plan_chapter_2.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_2.md) oraz [`docs/plan_chapter_3.md`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/docs/plan_chapter_3.md).

> [!NOTE]
> **Kontekst struktury pracy:** Rozdział 1 wprowadza parametry warstwy fizycznej IEEE 802.11a/ax oraz model matematyczny sygnału OFDM w czasie ciągłym i dyskretnym, stanowiące punkt wyjścia dla teorii radaru pasywnego w **Rozdziale 2 (`2. Radar pasywny`)** oraz implementacji nadajnika i demodulatora w **Rozdziale 3 (`3. Opis oprogramowania`)**.

---

## 1. Tablica Śledzenia Postępów Redakcji

| Podrozdział | Tytuł docelowy | Etykieta `\label` | Limit stron | Rysunki / Tabele | Równania | Status redakcji | Status weryfikacji |
| :---: | :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| **1.1** | Warstwa fizyczna IEEE 802.11 | `subsec:wifi_signal` | ~1,5 str. | 1 rys. (`fig:subcarrier_allocation`),<br>1 tab. ([`tab_wifi_params.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_wifi_params.tex)) | 0 | [x] **Zrealizowany** | [x] Zweryfikowany (tabela 20/40/80/160 MHz, czyste `\cite`, bez odwołań do kodu) |
| **1.2** | Model sygnału OFDM | `subsec:ofdm_modulation` | 1,2–1,5 str. | 0 rys., 0 tab. | 3 | [x] **Zrealizowany** | [x] Zweryfikowany (3 równania, zwięzły opis splotu kołowego, czyste `\cite`, bez odwołań do kodu) |
| **SUMA** | **Rozdział 1 (całość)** | `sec:wifi_signal` | **2,5–3,0 str.** | **1 rys., 1 tab.** | **3** | **Postęp: 2/2 (100%)** | **1.1–1.2 zredagowane i zweryfikowane** |

---

## 2. Zrealizowana Zawartość i Korekty Podrozdziałów

### Podrozdział 1.1: Warstwa fizyczna IEEE 802.11
- [x] **Status tekstu bazowego:** Zredagowany w pliku [`thesis/tex/10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex#L11-L42).
- **Docelowa objętość:** ~1,5 strony.
- **Obiekty:**
  - **Tabela `tab:wifi_params`** ([`thesis/tables/tab_wifi_params.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_wifi_params.tex)): Zestawienie **802.11a (Non-HT)** vs. **802.11ax (HE-SU)** dla wszystkich szerokości kanału **20 / 40 / 80 / 160 MHz** (rozmiar FFT `64` vs. `256/512/1024/2048`, $\Delta f = 312{,}5\ \text{kHz}$ vs. $78{,}125\ \text{kHz}$, aktywne `52` vs. `242/484/996/1992`, piloty `4` vs. `8/16/16/32`, centralne DC `1` vs. `3/5/5/23`, pasma ochronne `6/5` dla 20~MHz i `12/11` dla pozostałych).
  - **Rysunek 1.1 (`fig:subcarrier_allocation`):** [`thesis/img/ch2_theory/rys_2_1_alokacja_podnosnych.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch2_theory/rys_2_1_alokacja_podnosnych.png) — widmo podnośnych (dane, piloty, pasma ochronne, luka DC) dla 802.11a i 802.11ax na przykładzie kanału 20~MHz oraz powiększenie okolic podnośnej DC w 802.11ax.
- **Zrealizowana zawartość:**
  - Charakterystyka sieci WLAN jako szerokopasmowego iluminatora okazjonalnego małej mocy w scenariuszach krótkozasięgowych (`colone2014`, `sorbianWykorzystanieSieciWifi2025`); uzasadnienie pominięcia warstwy MAC, kodowania kanałowego i przeplotu.
  - Opis podziału ramki PPDU (preambuła treningowa L-STF/L-LTF oraz RL-SIG/HE-SIG-A/HE-STF/HE-LTF vs. pole danych MCS od BPSK do 64-QAM w 802.11a oraz do 1024-QAM w 802.11ax, `\cite{1999}`, `\cite{2021}`).
  - Porównanie podejścia opartego wyłącznie na preambule (`zhuCommodityWiFiBasedWireless2024`) i wykorzystania pola danych (`sturm2011a`, `braun2014`, `wypich2026`), uzasadniające wybór pola danych.
  - Wykaz bezpośrednich konsekwencji alokacji podnośnych dla parametrów radaru: pasma ochronne a efektywna szerokość pasma, luka DC (w tym dwie dodatkowe 5-podnośne luki podkanałów 80~MHz w trybie 160~MHz) i jej kompensacja przez wielopunktową interpolację liniową, zmienna amplituda QAM a wzmocnienie szumu przy dzieleniu podnośnych oraz czterokrotne wydłużenie czasu trwania symbolu w 802.11ax.
- **Zrealizowane korekty (z dawnych prac nad 2.1):**
  - [x] Wyeliminowano martwe klucze `storrer2021` i `zotero-item-46`, zamieniając wszystkie `\cite[...]` na czyste `\cite{klucz}` przy pojedynczym źródle podstawowym.
  - [x] Przeniesiono pełne parametry 20/40/80/160 MHz do `tab:wifi_params` i usunięto powtórzenia z tekstu.
  - [x] Rozbito długie zdanie o polu danych na dwa krótsze oraz usunięto wszystkie nazwy plików `.m` i odwołanie do `\ref{sec:radar_implementation}`.

---

### Podrozdział 1.2: Model sygnału OFDM
- [x] **Status tekstu bazowego:** Zredagowany w pliku [`thesis/tex/10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex#L44-L82).
- **Docelowa objętość:** 1,2–1,5 strony (~450 słów).
- **Budżet:** **3 równania** (`eq:ofdm_continuous`, `eq:ofdm_discrete_ifft`, `eq:ofdm_symbol_duration`), 0 rysunków, 0 tabel.
- **Zrealizowana zawartość:**
  - Akapit 1: Definicja warunku ortogonalności $\Delta f = 1/T_u$ i widma $\mathrm{sinc}((f - k\Delta f)T_u)$ podnośnych (`\cite{zielinski2007}`).
  - Akapit 2: Model ciągły zespolonej obwiedni $s_l(t)$ pasma podstawowego (`eq:ofdm_continuous`, `\cite{braun2014}`) wraz z objaśnieniem każdego symbolu oraz przesunięcia o $T_{\mathrm{CP}}$.
  - Akapity 3–4: Dyskretna synteza części użytecznej symbolu za pomocą $N_{\mathrm{FFT}}$-punktowej transformaty IFFT $s[n,l]$ (`eq:ofdm_discrete_ifft`, `\cite{zielinski2007}`), całkowity czas trwania symbolu $T_{\mathrm{sym}} = T_u + T_{\mathrm{CP}}$ (`eq:ofdm_symbol_duration`), ochrona przed interferencją międzysymbolową ISI ($\Delta R_{\mathrm{CP}} \in \{120, 240, 480\}\ \text{m}$ dla $T_{\mathrm{CP}} \in \{0{,}8;\ 1{,}6;\ 3{,}2\}~\mu\text{s}$, `\cite{braun2014}`) oraz zwięzły, 4-zdaniowy opis przekształcenia splotu liniowego w kołowy i mnożenia na podnośnych (`\cite{zielinski2007}`, `\cite{braun2014}`).
  - Akapit 5: Właściwości symboli $X[k,l]$ — stała amplituda w preambule/pilotach oraz dla BPSK/QPSK vs. zmienna energia w konstelacjach 16-QAM do 1024-QAM pola danych prowadząca do wzmocnienia szumu przy dzieleniu podnośnych (`\cite{1999,2021}`, `\cite{braun2014,wypich2026}`).
- **Zrealizowane korekty (z dawnych prac nad 2.2):**
  - [x] Usunięto martwy klucz `storrer2021` i ujednolicono czyste cytowania `\cite{klucz}`.
  - [x] Uproszczono opis splotu kołowego (usunięto nadmiarowe czwarte równanie, rozbito długie zdania na cztery zwięzłe zdania przyczynowo-skutkowe).
  - [x] Usunięto wzmianki o kodzie symulatora, plikach `.m` oraz `\ref{sec:radar_implementation}`.

---

## 3. Uzasadnienie Bibliograficzne (Źródła Użyte w Rozdziale 1)

| Klucz BibTeX | Autorzy / Dokument (Rok) | Zweryfikowany zakres użyty w Rozdz. 1 | Podrozdział |
| :--- | :--- | :--- | :---: |
| `1999` | IEEE Std 802.11a (1999) | Rozdz. 17.3: tab. 78–79 (parametry OFDM i MCS), rys. 107 (PPDU), rys. 109 (52 podnośne), równ. (3), (22) | 1.1, 1.2 |
| `2021` | IEEE Std 802.11ax (2021) | Rozdz. 27.3.2.3–27.3.2.4 (tab. 27-10 podnośne zerowe), rozdz. 27.3.4 (HE-SU PPDU), rozdz. 27.3.9 (tab. 27-12–27-13), rozdz. 27.3.10, 27.5 (MCS 0..11 do 1024-QAM) | 1.1, 1.2 |
| `braun2014` | Braun (2014) | Rozdz. 3.1 (str. 11–18), rozdz. 3.3.8 (luka DC), rozdz. 3.6.2 (tab. 3.7), Dodatek A (wzmocnienie szumu dla QAM) | 1.1, 1.2 |
| `colone2014` | Colone et al. (2014) | Rozdz. I–II (Wi-Fi jako szerokopasmowy iluminator krótkiego zasięgu) | 1.1 |
| `sorbianWykorzystanieSieciWifi2025` | Sorbian (2025) | Rozdz. 1 (charakterystyka sieci Wi-Fi jako iluminatora pasywnego) | 1.1 |
| `sturm2011a` | Sturm & Wiesbeck (2011) | Rozdz. IV-A/B (przetwarzanie bezpośrednio w dziedzinie symboli modulacji) | 1.1 |
| `wypich2026` | Wypich & Zieliński (2026) | Rozdz. 1, 4.4 (zysk z wykorzystania danych użytkownika), rozdz. 5 (spadek PNFR przy 256-QAM) | 1.1, 1.2 |
| `zhuCommodityWiFiBasedWireless2024` | Zhu et al. (2024) | Rozdz. 5 (ograniczenia estymacji opartej wyłącznie na preambule przy nieregularnych odstępach pakietów) | 1.1 |
| `zielinski2007` | Zieliński (2007) | Rozdz. 4.3, 8.1.4 (IDFT/IFFT), 13.4 (splot liniowy a kołowy), 23.2 i 23.4 rys. 23.8 (ortogonalność OFDM i rola CP) | 1.2 |

---

## 4. Tabela Etykiet i Odwołań Skrośnych Rozdziału 1

| Rodzaj odwołania | Etykieta (`\label` / `\ref` / `\eqref`) | Kierunek | Zastosowanie |
| :--- | :--- | :---: | :--- |
| Definicje Rozdz. 1 | `\label{sec:wifi_signal}`, `\label{subsec:wifi_signal}`, `\label{subsec:ofdm_modulation}` | — | Etykiety głównych sekcji pliku `10_wifi_signal.tex` |
| Obiekty Rozdz. 1 | `\label{tab:wifi_params}`, `\label{fig:subcarrier_allocation}` | — | Parametry 802.11a/ax (`1.1`) i wykres alokacji podnośnych (`1.1`) |
| Równania Rozdz. 1 | `\label{eq:ofdm_continuous}`, `\label{eq:ofdm_discrete_ifft}`, `\label{eq:ofdm_symbol_duration}` | — | Sygnał ciągły, synteza IFFT i czas symbolu $T_{\mathrm{sym}}$ (`1.2`) |
| Odwołania do Rozdz. 2 | `\ref{subsec:pbr_fundamentals}`, `\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}` | `10_wifi_signal` $\to$ `20_passive_radar` | Odesłania z `1.1` i `1.2` do analizy parametrów radaru, wzmocnienia szumu i interpolacji luki DC |
| Odwołania do Rozdz. 4 | `\ref{subsec:sim_mcs_noise_enhancement}` | `10_wifi_signal` $\to$ `40_simulation_results` | Odesłania z `1.1` i `1.2` do eksperymentu E3 |
| Odwołania z Rozdz. 3 | `\ref{subsec:wifi_signal}`, `\ref{tab:wifi_params}`, `\ref{subsec:ofdm_modulation}`, `\eqref{eq:ofdm_discrete_ifft}`, `\eqref{eq:ofdm_symbol_duration}` | `30_radar_implementation` $\to$ `10_wifi_signal` | Odesłania z `3.3`, `3.5.1`, `3.5.2` do definicji sygnału Wi-Fi i modelu OFDM |

---

## 5. Checklista Kontrolna Rozdziału 1 (Po Migracji Struktury)

- [x] **Treść i format:** Podrozdziały `1.1` i `1.2` przeniesione do [`thesis/tex/10_wifi_signal.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/10_wifi_signal.tex) z zachowaniem wszystkich etykiet `\label{...}`.
- [x] **Cytowania i separacja kodu:** Wyłącznie czyste `\cite{klucz}`, brak nazw plików `.m` oraz odwołań do Rozdziału 3.
- [ ] **Sprawdzenie po domknięciu Rozdziałów 2 i 4:** Zweryfikować brzmienie odsyłaczy w `10_wifi_signal.tex` (np. czy przy odwołaniach z `1.1` i `1.2` do `\ref{subsec:pbr_fundamentals}`, `\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}`, `\ref{subsec:sim_mcs_noise_enhancement}` słowo `podrozdział` nie wymaga doprecyzowania na `podrozdział~2.x w~rozdziale~2` lub czy obecna forma `podrozdział~\ref{...}` jest spójna z konwencją całej pracy).
