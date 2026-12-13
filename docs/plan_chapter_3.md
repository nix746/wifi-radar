# Plan Redakcji Rozdziału 3: Opis oprogramowania

Dokument stanowi kompletny, śledzony plan pisania **Rozdziału 3** pracy dyplomowej (plik źródłowy: [`thesis/tex/30_radar_implementation.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/30_radar_implementation.tex), tytuł rozdziału: **`3. Opis oprogramowania`**). Plan jest w pełni spójny z aktualnym kodem w [`src/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/) i [`lib/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/), tabelami w [`thesis/tables/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/), wygenerowanymi mikrolistingami w [`thesis/listings/`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/listings/), strukturą pracy ([`docs/plan_structure_migration.md`](plan_structure_migration.md)) oraz teorią z Rozdziałów 1 i 2 ([`docs/plan_chapter_2.md`](plan_chapter_2.md)).

> [!IMPORTANT]
> **Kontekst struktury pracy:** Teoria sygnału Wi-Fi 802.11 / OFDM stanowi **Rozdział 1 (`1. Sygnał 802.11`)**, teoria radaru pasywnego stanowi **Rozdział 2 (`2. Radar pasywny`)**, a niniejszy **Rozdział 3 (`3. Opis oprogramowania`)** dokumentuje środowisko programistyczne, architekturę symulatora, implementację wszystkich bloków (wraz z 12 zwartymi mikrolistingami 1:1 z równaniami) oraz świadome uproszczenia modelowe (w tym brak *ray-tracingu* 3D). Szczegółowe definicje matematyczne pozostają w Rozdziałach 1–2, a Rozdział 3 odwołuje się do nich przez `\ref{...}` i `\eqref{...}`.

---

## 1. Tablica Śledzenia Postępów Redakcji

| Podrozdział | Tytuł docelowy | Limit stron | Rysunki / Tabele / Listingi | Status redakcji | Status weryfikacji |
| :---: | :--- | :---: | :--- | :---: | :---: |
| **3.1** | Środowisko i narzędzia MATLAB | 1,2–1,5 str. | 1 tab. ([`tab_toolboxes_vs_custom.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_toolboxes_vs_custom.tex)), 0 rys., 0 list. | [x] Napisano | [x] Skorygowano (`sync_idx`) |
| **3.2** | Architektura oprogramowania | 1,5 str. | **Rys. 3.1** ([`fig_software_architecture.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/fig_software_architecture.tex)), 1 tab. ([`tab_software_modules.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_software_modules.tex) — zwarty Wariant T1), 0 list. | [x] Napisano | [x] Zweryfikowano |
| **3.3** | Nadajnik sygnału IEEE 802.11 | 0,8–1,0 str. | 0 rys., 0 tab., **0 list.** *(pominięty celowo)* | [x] Napisano | [ ] Do weryfikacji |
| **3.4** | Model kanału i celów ruchomych | 1,8–2,0 str. | 0 rys., 1 tab. ([`tab_channel_tgax_rcs.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_channel_tgax_rcs.tex)), **3 mikrolistingi** (`02_channel/01`–`03`) | [x] Napisano | [ ] Do weryfikacji |
| **3.5** | Przetwarzanie sygnału w odbiorniku *(wprowadzenie + 3.5.1–3.5.5)* | **3,5–4,5 str.** | **4 rys.** (`rys_3_1a`–`rys_3_1c`, `rys_3_2_mapa_range_doppler.png`), 0 tab., **6 mikrolistingów** (`03_receiver/01`–`06`) | [x] Napisano | [x] Zweryfikowano |
| *3.5.1* | *Synchronizacja i demodulacja OFDM* | 0,8–1,0 str. | 0 rys., **1 mikrolisting** (`03_receiver/01`) | [x] Napisano | [x] Zweryfikowano |
| *3.5.2* | *Estymacja odpowiedzi kanału i tłumienie ech stałych* | 1,0–1,2 str. | **Rys. 3.2** (`rys_3_1a_macierz_h_tlumienie_ech.png`), **1 mikrolisting** (`03_receiver/02`) | [x] Napisano | [x] Zweryfikowano |
| *3.5.3* | *Interpolacja luk DC* | 0,8–1,0 str. | **Rys. 3.3** (`rys_3_1b_macierz_h_interpolacja_dc.png`), **1 mikrolisting** (`03_receiver/03`) | [x] Napisano | [x] Zweryfikowano |
| *3.5.4* | *Oknowanie 2D Blackmana–Harrisa* | 0,8–1,0 str. | **Rys. 3.4** (`rys_3_1c_macierz_h_okno_2d.png`), **1 mikrolisting** (`03_receiver/04`) | [x] Napisano | [x] Zweryfikowano |
| *3.5.5* | *Mapa odległość–prędkość i kalibracja osi* | 1,0–1,2 str. | **Rys. 3.5** (`rys_3_2_mapa_range_doppler.png`), **2 mikrolistingi** (`03_receiver/05`–`06`) | [x] Napisano | [x] Zweryfikowano |
| **3.6** | Detekcja i ekstrakcja celów | **1,5–1,8 str.** | **Rys. 3.6** (`rys_3_4_demo_ekstrakcja_celow.png`), 0 tab., **3 mikrolistingi** (`03_receiver/07`–`09`) | [x] Napisano | [x] Zweryfikowano |
| **SUMA** | **Rozdział 3 (całość)** | **10,5–13,0 str.** | **6 rys., 3 tab., 12 mikrolistingów (0 + 3 + 9)** | **Postęp: 6/6** | **Do weryfikacji: 3.3–3.4** |

---

## 2. Kluczowe Zasady Redakcji Rozdziału 3

1. **Forma gramatyczna i styl inżynierski:**
   - Stosujemy wyłącznie **formę bezosobową czasu przeszłego** (*„zaimplementowano”*, *„zastosowano”*, *„wyznaczono”*, *„zweryfikowano”*), bez pierwszej osoby liczby pojedynczej (*„zrobiłem”*, *„napisałem”*).
   - Zwięzłe, przyczynowo-skutkowe zdania wyjaśniające *dlaczego* przyjęto dane rozwiązanie programistyczne (np. dlaczego w `step2_channel.m` szum `awgn` jest kotwiczony do nominalnej mocy `waveform`, dlaczego `calculate_physical_axes.m` używa `m_idx` zamiast `linspace`, dlaczego w `coherent_successive_target_cancellation.m` zastosowano `log1p`/`expm1` oraz ograniczenie `max_iter = 200`).
2. **Rozdział teorii od implementacji (brak dublowania wzorów z Rozdz. 1–2):**
   - Pełne wyprowadzenia matematyczne znajdują się w Rozdziałach 1 i 2. W Rozdziale 3 konsekwentnie odsyłamy do właściwych podrozdziałów i równań (`\ref{subsec:...}`, `\eqref{...}`), a opisujemy **architekturę kodu, struktury danych, wymiary macierzy, obsługę przypadków brzegowych, stabilność numeryczną oraz mapowanie zmiennych matematycznych na implementację MATLAB**.
3. **Zasada zwartych mikrolistingów 1:1 z równaniami (bezpośrednio w 3.4–3.6):**
   - W tekście Rozdziału 3 nie wklejamy pełnych plików z kontrolą `nargin`, logami `fprintf` i obsługą diagnostyki. Zamiast tego w podrozdziałach **3.4–3.6** osadzamy przez `\inputminted{matlab}{...}` **12 oczyszczonych mikrolistingów (5–12 linii każdy)** z katalogu `thesis/listings/`, pogrupowanych w osobne foldery etapowe (`02_channel/` — 3 listingi, `03_receiver/` — 9 listingów; etap nadajnika `01_transmitter` pominięty celowo).
   - Każdy mikrolisting znajduje się tuż przy opisie odpowiadającego mu przekształcenia matematycznego i posiada własny podpis `\caption` oraz etykietę `\label{lst:...}` (z polską nazwą `Listing` skonfigurowaną w [`00_preambule.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/00_preambule.tex)).
   - **Styl opisu mikrolistingów („co i dlaczego”, bez opowiadania składni):**
     - Nie opisujemy oczywistych konstrukcji MATLAB-a widocznych wprost w kodzie (pętli `for`, `floor`, `zeros`, przelicznika `1e3`, zabezpieczenia `eps` ani dopisków o tym, jak dany fragment wygląda „w pełnym kodzie”).
     - Wyjaśniamy **sens matematyczny i fizyczny każdej kluczowej operacji** w ciągu przyczynowo-skutkowym: *co zastosowano → dlaczego wybrano takie rozwiązanie → przed jakim błędem lub artefaktem ono chroni* (np. podział na `d_int` i `d_frac`, aby jednocześnie uniknąć kwantyzacji odległości i zawinięcia cyklicznego w FFT).
     - Używamy krótkich, prostych zdań w formie bezosobowej czasu przeszłego; numery linii podajemy pomocniczo w nawiasach `(linie 3--4)` zamiast sztywnej wyliczanki *„W linii 1..., W linii 2...”*.
     - **Spójne położenie listingów i styl opisu:** każdy listing w podrozdziałach 3.5 i 3.6 umieszczamy bezpośrednio **nad jego pełnym opisem** (po krótkim, 1-zdaniowym wprowadzeniu odsyłającym do listingu) — nigdy w środku wyjaśnienia. Piszemy krótkimi, czytelnymi zdaniami. W tytułach podrozdziałów i w prozie Rozdziału 3 nie używamy skrótów `MTI` ani `ZF` (zastępujemy je opisem słownym), a angielskie nazwy z wykresów (`Binary STC`, `Coherent STC`) wprowadzamy w nawiasach przy opisie wariantów polskich. Nie wyliczamy też list argumentów wejściowych ani pól struktur przekazywanych do funkcji, a nazwy plików w prozie zapisujemy bez przedrostków katalogów.
4. **Wszystkie obiekty jawnie przywołane i zinterpretowane:**
   - Każdy z **6 rysunków** (`Rys. 3.1` schemat TikZ oraz `Rys. 3.2–3.6`), każda z **3 tabel** i każdy z **12 listingów** musi mieć jawne odwołanie `\ref{...}` oraz komentarz inżynierski w tekście.
5. **Status pakietów narzędziowych MATLAB-a:**
   - Zgodnie z [`docs/plan_deliverables.md`](plan_deliverables.md) pakiety MathWorks (**WLAN Toolbox**, **Communications Toolbox**, **Signal Processing Toolbox**) oraz przykłady MathWorks **nie wchodzą do bibliografii jako artykuły naukowe** — ich rolę i zakres użytych funkcji dokumentuje się jawnie w podrozdziale **3.1** oraz na schemacie blokowym w **3.2**.

---

## 3. Schemat Blokowy Zależności (Rys. 3.1) i Wykresy Rozdziału 3 (Rys. 3.2–3.6)

### 3.1. Forma graficzna schematu Rys. 3.1
- Wektorowy diagram **TikZ** wyodrębniony do pliku [`thesis/tex/fig_software_architecture.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/fig_software_architecture.tex) i włączany w podrozdziale 3.2.
- **Warstwy wizualne na schemacie:**
  1. **Warstwa sterująca i testowa:** `init_paths.m`, `scripts/run_random_demo.m`, `scripts/figures/*`, `scripts/experiments/*`, `tests/verify_regression.m`.
  2. **Fasady potoku głównego (`src/`):** 4 główne etapy (`step1_transmitter`, `step2_channel`, `step3_receiver`, `step4_interpreter`).
  3. **Kod autorski DSP (`lib/`):** ramki ciągłe niebieskie (w tym wyzwalacz sprzętowy `sync_idx` w `step3_receiver.m`).
  4. **Pakiety narzędziowe MATLAB (Toolboxes):** ramki pomarańczowe przerywane (*WLAN Toolbox* wyłącznie w `step1` i `step2`, *Communications Toolbox* `awgn()` w `step2`, *Signal Processing Toolbox* `blackmanharris` w `step3`).

### 3.2. Diagram roboczy zależności i przepływu danych

```mermaid
flowchart TB
    subgraph CTRL["Warstwa inicjalizacji, eksperymentów i testów (DRY — bez duplikacji DSP)"]
        direction LR
        INIT["init_paths.m"]
        SCRIPTS["scripts/run_random_demo.m<br/>scripts/figures/*"]
        MC["scripts/experiments/*<br/>run_detection_monte_carlo.m<br/>run_range_limit_sweep.m"]
        TESTS["tests/verify_regression.m<br/>(Golden Master &amp; unit/E2E)"]
    end

    subgraph S1["1. Nadajnik: src/step1_transmitter.m"]
        direction TB
        GWP["lib/get_wifi_params.m"]
        WTX["[WLAN Toolbox]<br/>wlanNonHTConfig / wlanHESUConfig<br/>wlanHEOFDMInfo, wlanFieldIndices<br/>wlanSampleRate, transmitTime<br/>wlanWaveformGenerator"]
        GWP --> WTX
    end

    subgraph S2["2. Kanał: src/step2_channel.m"]
        direction TB
        GCF["lib/get_carrier_frequency.m"]
        CT["lib/configure_targets.m<br/>(+ get_tgax_propagation_params.m)"]
        WCH["[WLAN Toolbox] wlanTGaxChannel (Model-A/B/C/E: DPI + clutter)<br/>+ autorska synteza celów (opóźnienie ułamkowe FFT + Doppler)"]
        CTB["[Communications Toolbox] awgn()<br/>(budżet szumu P_N = k_B T_0 B F, kotwiczenie do waveform)"]
        GCF --> WCH
        CT --> WCH --> CTB
    end

    subgraph S3["3. Odbiornik — przetwarzanie sygnału: src/step3_receiver.m"]
        direction TB
        WSYNC["step3_receiver.m (wyzwalacz sprzętowy)<br/>wspólny zegar Tx-Rx (sync_idx) + odcięcie preambuły"]
        DEMOD["lib/demodulate.m<br/>(usunięcie CP + FFT)"]
        EST["lib/estimate_channel.m<br/>(dzielenie podnośnych, odjęcie średniej, zeta_dB)<br/>wywołuje: lib/interpolate_dc_nulls.m"]
        RDM["lib/compute_range_doppler_map.m<br/>([Signal Processing Toolbox]: blackmanharris<br/>+ 2D IFFT/FFT + zero-padding 4x)"]
        AX["lib/calculate_physical_axes.m"]
        WSYNC --> DEMOD --> EST --> RDM --> AX
    end

    subgraph S4["4. Odbiornik — detekcja i ekstrakcja: src/step4_interpreter.m"]
        direction TB
        REG["lib/get_detection_algorithm.m"]
        BSTC["lib/binary_successive_target_cancellation.m<br/>(CFAR + maskowanie elipsą null-to-null)"]
        CSTC["lib/coherent_successive_target_cancellation.m<br/>(CFAR + Krok 4 rezydua + replika rank-1 / 2D-FFT)"]
        PNFR["lib/compute_pnfr.m"]
        REG -->|"'binary'"| BSTC
        REG -->|"'coherent'"| CSTC
        BSTC --> PNFR
        CSTC --> PNFR
    end

    INIT -.-> SCRIPTS
    SCRIPTS --> S1
    MC --> S1
    TESTS --> S1

    S1 -->|"waveform, fs, params, cfg"| S2
    S1 -->|"waveform, fs, params"| S3
    S2 -->|"signal, fc, (intrinsic_delay)"| S3
    S3 -->|"radar_data (CPer_F, Per_F, W, H_*, osie)"| S4
    S4 -->|"targets, CPer_F, Per_F, eta, pnfr, diag_info"| SCRIPTS
```

### 3.3. Przypisanie i numeracja wszystkich rysunków w Rozdziale 3
Rysunki **3.2–3.6** dotyczą jednolitego scenariusza referencyjnego (**802.11ax, `CBW40`, `MCS 5`, `Model-C`**, domyślne $P_{\mathrm{rx}} = -50\ \text{dBm}$, $F = 7\ \text{dB}$): w podrozdziałach **3.5.2–3.5.5** dla pary celów (**samochód $12{,}0\ \text{m}, +14{,}0\ \text{m/s}$** oraz **pieszy $16{,}0\ \text{m}, -4{,}0\ \text{m/s}$**), a w podrozdziale **3.6** dla losowej sceny wielocelowej z programu demonstracyjnego:

- **Rys. 3.1** *(podrozdział **3.2**, TikZ: [`fig_software_architecture.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tex/fig_software_architecture.tex))*: Schemat blokowy architektury oprogramowania i zależności między funkcjami (`\label{fig:software_architecture}`).
- **Rys. 3.2** *(podrozdział **3.5.2**, plik [`rys_3_1a_macierz_h_tlumienie_ech.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1a_macierz_h_tlumienie_ech.png), skrypt [`gen_fig_3_1_channel_matrix_h.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch3_impl/gen_fig_3_1_channel_matrix_h.m))*: Macierz transmitancji $|H(k,l)|$ przed (`H_raw`) i po odjęciu średniej czasowej (`H_no_static`, wyraźna 5-podnośna luka DC przy $k = 0$, wspólna oś $k \in [-256,+255]$ i skala $[-42, 10]\ \mathrm{dB}$) (`\label{fig:impl_channel_matrix}`).
- **Rys. 3.3** *(podrozdział **3.5.3**, plik [`rys_3_1b_macierz_h_interpolacja_dc.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1b_macierz_h_interpolacja_dc.png), skrypt [`gen_fig_3_1_channel_matrix_h.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch3_impl/gen_fig_3_1_channel_matrix_h.m))*: Macierz transmitancji $|H(k,l)|$ przed (`H_no_static`) i po interpolacji liniowej luk DC (`H_shifted`, zanik ciemnej linii przy $k = 0$, skala $[-42, 10]\ \mathrm{dB}$) (`\label{fig:impl_h_dc_interp}`).
- **Rys. 3.4** *(podrozdział **3.5.4**, plik [`rys_3_1c_macierz_h_okno_2d.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1c_macierz_h_okno_2d.png), skrypt [`gen_fig_3_1_channel_matrix_h.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch3_impl/gen_fig_3_1_channel_matrix_h.m))*: Macierz transmitancji $|H(k,l)|$ przed (`H_shifted`) i po nałożeniu okna 2D Blackmana–Harrisa (`H_win`, skala $[-42, 10]\ \mathrm{dB}$) (`\label{fig:impl_h_window}`).
- **Rys. 3.5** *(podrozdział **3.5.5**, plik [`rys_3_2_mapa_range_doppler.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_2_mapa_range_doppler.png), skrypt [`gen_fig_3_2_range_doppler.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch3_impl/gen_fig_3_2_range_doppler.m))*: Zestawienie $2 \times 2$ (widok 3D całej mapy jednoznacznej oraz zbliżenie 2D $R \in [0, 30]\ \text{m}, v \in [-25, +25]\ \text{m/s}$, oś Y `Odległość [m]`) porównujące periodogram bazowy z mapą po tłumieniu ech stałych, interpolacji DC i oknie 2D Blackmana–Harrisa z wykryciami detektora z koherentnym odejmowaniem ech (`\label{fig:impl_range_doppler}`).
- **Rys. 3.6** *(podrozdział **3.6**, plik [`rys_3_4_demo_ekstrakcja_celow.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_4_demo_ekstrakcja_celow.png), skrypt [`gen_fig_3_4_demo_extraction.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/scripts/figures/ch3_impl/gen_fig_3_4_demo_extraction.m), `\label{fig:impl_demo_result}`)*: Wynikowa mapa odległość–prędkość z programu demonstracyjnego (`run_random_demo(3, 7)`), pokazująca mapę przed i po iteracyjnej ekstrakcji celów (maskowanie binarne vs odejmowanie koherentne) dla scenariusza wielocelowego.

> [!NOTE]
> Plik [`rys_3_3_etapy_przetwarzania.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_3_etapy_przetwarzania.png) zostaje na dysku jako nieużyty w Rozdziale 3, a [`rys_4_5_porownanie_stc.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch4_sim/rys_4_5_porownanie_stc.png) pozostaje wyłącznie w Rozdziale 4 (Eksperyment E5). Nazwy istniejących plików PNG w `thesis/img/ch3_impl/` i skryptów w `scripts/figures/ch3_impl/` pozostają bez zmian, aby nie naruszać działania `scripts/figures/run_all_figures.m`; LaTeX automatycznie nadaje numery 3.1–3.4 w kolejności pojawienia się w tekście.

---

## 4. Szczegółowy Plan Redakcji Podrozdziałów (Krok po Kroku)

### Podrozdział 3.1: Środowisko i narzędzia MATLAB *(napisano, zweryfikowano)*
- **Docelowa objętość:** 1,2–1,5 strony.
- **Obiekty:** 1 tabela (`tab:toolboxes_vs_custom` w [`thesis/tables/tab_toolboxes_vs_custom.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_toolboxes_vs_custom.tex)), 0 listingów.
- **Zakres:** MATLAB R2024b, `init_paths.m`, `rng(seed, 'twister')`, podział na **WLAN Toolbox** (synteza ramek + `wlanTGaxChannel`), **Communications Toolbox** (`awgn`), **Signal Processing Toolbox** (`blackmanharris`) oraz własną implementację całego toru radarowego w `src/` i `lib/` (z wyzwalaczem sprzętowym `sync_idx`).

---

### Podrozdział 3.2: Architektura oprogramowania *(napisano, zweryfikowano)*
- **Docelowa objętość:** 1,5 strony.
- **Obiekty:** **Rys. 3.1** (`\ref{fig:software_architecture}`), 1 tabela (`tab:software_modules` w [`thesis/tables/tab_software_modules.tex`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/tables/tab_software_modules.tex) — zwarty Wariant T1 w 5 wierszach bez kolumn interfejsu i teorii), 0 listingów.
- **Zakres:** dwupoziomowy podział `src/` + `lib/`, zasada DRY, udostępnianie macierzy pośrednich w `radar_data`, odzwierciedlenie geometrii współlokowanej (tor odniesienia `waveform` + wspólny zegar `sync_idx`).

---

### Podrozdział 3.3: Nadajnik sygnału IEEE 802.11 *(napisano)*
- **Docelowa objętość:** 0,8–1,0 strony.
- **Obiekty:** 0 rysunków, 0 tabel, **0 listingów** *(celowo pominięte — nadajnik korzysta z gotowego `wlanWaveformGenerator`, a autorska parametryzacja `get_wifi_params.m` opisana jest słownie)*.
- **Zakres:** `step1_transmitter.m` + `get_wifi_params.m` (ujednolicenie 802.11a/ax, automatyczne skalowanie ładunku dla stałego czasu ramki $\approx 3{,}87\ \text{ms}$, maska `active_mask`, indeksy luk DC przez `setdiff` z obsługą podwójnej luki `CBW160`).

---

### Podrozdział 3.4: Model kanału i celów ruchomych *(do napisania)*
- **Docelowa objętość:** 1,8–2,0 strony.
- **Obiekty:** 0 rysunków, **1 krótka tabela** (parametry modelu TGn/TGax z `get_tgax_propagation_params.m` + predefiniowane przekroje RCS), **3 mikrolistingi**:
  - `thesis/listings/02_channel/01_target_radar_equation.m` (`\label{lst:ch_target_radar_eq}`),
  - `thesis/listings/02_channel/02_target_fractional_delay.m` (`\label{lst:ch_fractional_delay}`),
  - `thesis/listings/02_channel/03_thermal_noise_awgn.m` (`\label{lst:ch_thermal_noise}`).
- **Plan akapitów:**
  1. **Akapit 1 — Kluczowe założenie modelowe (hybrydowy model propagacyjny zamiast *ray-tracingu* 3D):**
     - Jednoznaczne zastrzeżenie metodologiczne: w pracy **nie zaimplementowano geometrycznego symulatora śledzenia promieni (*ray-tracingu* 3D)** ani elektromagnetycznego modelu sprzężenia międzyantenowego i analogowego układu SIC.
     - Zastosowano dwugałęziowy model addytywny w [`src/step2_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step2_channel.m): statystyczny kanał wielodrogowy `wlanTGaxChannel` (resztkowy przesłuch DPI + statyczny clutter) oraz deterministyczną ścieżkę ech celów ruchomych. Świadome ograniczenia: brak zależności od kątów AoA/AoD, wielokrotnych odbić między celami oraz przyjęcie deterministycznego dwunachyleniowego modelu tłumienia ścieżki TGax (średnie tłumienie środowiska), pomijając losową składową przesłaniania (*shadow fading*), która w warunkach rzeczywistych wprowadzałaby dodatkowy rozrzut zasięgu detekcji w strefie NLOS (rozwinięte we Wnioskach końcowych, `\ref{sec:conclusion}`).
  2. **Akapit 2 — Tło wielodrogowe i resztkowy przesłuch DPI (`wlanTGaxChannel`):**
     - Konfiguracja `wlanTGaxChannel`: profile `Model-A`, `Model-B`, `Model-C`, `Model-E` (normalizacja skrótów `'A'`–`'E'`), `LargeScaleFadingEffect = 'None'`, `NormalizeChannelOutputs = false`, `EnvironmentalSpeed = 0.001`, `FluorescentEffect = false`.
     - Rola ustawień: brak wielkoskalowego tłumienia ścieżki w `wlanTGaxChannel` (bo poziom przesłuchu resztkowego zadawany jest jawnie przez budżet mocy $P_{\mathrm{rx}}$, domyślnie $-50\ \text{dBm}$ przy $P_{\mathrm{Tx}} = 20\ \text{dBm}$ i ok. $70\ \text{dB}$ izolacji Tx–Rx + SIC), zachowanie pierwszego klastra LOS jako resztkowego DPI oraz kolejnych klastrów jako statycznego clutteru otoczenia.
     - Odczyt `intrinsic_delay = info(tgax).ChannelFilterDelay`, służącego do wyrównania opóźnień celów w kanale oraz wyzwalania ramki w odbiorniku (`sync_idx`).
  3. **Akapit 3 — Fizyczna parametryzacja celów (`configure_targets.m`, `get_carrier_frequency.m`, `get_tgax_propagation_params.m`) + Tabela + Listing `\ref{lst:ch_target_radar_eq}`:**
     - Opis `get_carrier_frequency.m` (`2.4GHz` = $2{,}437\ \text{GHz}$, `5GHz` = $5{,}500\ \text{GHz}$, `6GHz` = $6{,}200\ \text{GHz}$).
     - Opis `configure_targets.m` z osadzeniem **Listingu `01_target_radar_equation.m`**: przeliczenie `(range_m, velocity_mps, type/rcs)` na opóźnienie w próbkach `del_spl`, przesunięcie Dopplera `dop_hz`, moc echa $P_{\mathrm{target,LOS}}$ z monostatycznego równania radiolokacji Brauna (odniesioną do $P_{\mathrm{rx}}$, przy $P_{\mathrm{Tx}} = 0{,}1\ \text{W}$ i $G = 1$), **dwuodcinkowe tłumienie NLOS** dla $R > d_{\mathrm{bp}}$ według modelu TGn/TGax ($n_{\mathrm{LOS}} = 2{,}0$, $n_{\mathrm{NLOS}} = 3{,}5$) oraz nadanie zespolonej fazy nośnej $\exp(-j 2\pi f_c \tau_s)$.
     - Krótka tabela zestawiająca odległości przełamania $d_{\mathrm{bp}}$ dla modeli `A`–`F` oraz domyślne przekroje RCS (`car` $10{,}0\ \text{m}^2$, `human` $1{,}0\ \text{m}^2$, `pet` $0{,}1\ \text{m}^2$, `drone` $0{,}05\ \text{m}^2$).
  4. **Akapit 4 — Synteza opóźnień ułamkowych, modulacja Dopplera i budżet szumu AWGN (`step2_channel.m`) + Listingi `\ref{lst:ch_fractional_delay}` i `\ref{lst:ch_thermal_noise}`:**
     - Osadzenie **Listingu `02_target_fractional_delay.m`**: podział opóźnienia na część całkowitą `d_int` i ułamkową `d_frac` realizowaną liniową rampą fazową w dziedzinie FFT (eliminacja kwantyzacji położenia celów do siatki próbkowania $c_0/(2f_s)$), modulacja dopplerowska na osi `t_eff` (ze wzmianką o wsparciu dla podpróbkowania w czasie wolnym `k_pri > 1`, modyfikującego odstęp między symbolami danych).
     - Osadzenie **Listingu `03_thermal_noise_awgn.m`**: fizyczny budżet szumu termicznego $P_N = k_B T_0 B F$ ($T_0 = 290\ \text{K}$, domyślny współczynnik szumów $F = 7\ \text{dB}$), z którego wprost wynika degradacja $\mathrm{SNR}_{\mathrm{eff}}$ o $9\ \text{dB}$ przy poszerzeniu pasma z $20\ \text{MHz}$ do $160\ \text{MHz}$, oraz zakotwiczenie funkcji `awgn` do nominalnej mocy `waveform` (niezależnie od zaników TGax i obecności celów).

---

### Podrozdział 3.5: Przetwarzanie sygnału w odbiorniku *(napisano, zweryfikowano)*
- **Docelowa objętość:** 3,5–4,5 strony.
- **Akapit wprowadzający:** moduł przetwarzania sygnałowego [`src/step3_receiver.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step3_receiver.m) w podrozdziałach `3.5.1`–`3.5.5` oraz odesłanie dla detekcji do podrozdziału `3.6`; jednolity scenariusz referencyjny (`802.11ax`, `CBW40`, `MCS 5`, `Model-C`, samochód $12{,}0\ \text{m}, +14{,}0\ \text{m/s}$ i pieszy $16{,}0\ \text{m}, -4{,}0\ \text{m/s}$).

#### 3.5.1. Synchronizacja i demodulacja OFDM
- **Docelowa objętość:** 0,8–1,0 strony.
- **Obiekty:** 0 rysunków, **1 mikrolisting**: `thesis/listings/03_receiver/01_ofdm_demodulation.m` (`\label{lst:rx_demodulation}`).
- **Odwołania do teorii:** Rozdział 1 (`\ref{subsec:wifi_signal}`, `\ref{subsec:ofdm_modulation}`, `\eqref{eq:ofdm_discrete_ifft}`, `\eqref{eq:ofdm_symbol_duration}`).
- **Treść:**
  - Współlokowane wyzwalanie sprzętowe (`sync_idx` kompensujące opóźnienie filtru `wlanTGaxChannel`, `payload_start_rx = sync_idx + params.payload_start`) i odcięcie preambuły w obu torach (`y_cut`, `x_cut`).
  - Ręczna demodulacja w [`lib/demodulate.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/demodulate.m) + **Listing `01_ofdm_demodulation.m`**: wyznaczenie liczby pełnych symboli, przekształcenie do macierzy `(n_fft + n_cp) x n_syms`, odrzucenie prefiksu cyklicznego CP, kolumnowe `fft` i wyrównanie liczby kolumn `n_symbols = min(n_symbols_rx, n_symbols_tx)`.

#### 3.5.2. Estymacja odpowiedzi kanału i tłumienie ech stałych
- **Docelowa objętość:** 1,0–1,2 strony.
- **Obiekty:** **Rys. 3.2** ([`rys_3_1a_macierz_h_tlumienie_ech.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1a_macierz_h_tlumienie_ech.png), `\label{fig:impl_channel_matrix}`), **1 mikrolisting**: `thesis/listings/03_receiver/02_cfr_zf_and_mti.m` (`\label{lst:rx_cfr_mti}`).
- **Odwołania do teorii:** Rozdział 1 (`\ref{subsec:wifi_signal}`), Rozdział 2 (`\ref{subsec:channel_estimation}`, `\ref{subsec:clutter_filtering}`).
- **Treść:**
  - Omówienie [`lib/estimate_channel.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/estimate_channel.m) z **Listingiem `02_cfr_zf_and_mti.m`**: estymacja odpowiedzi kanału przez dzielenie podnośnych z regularyzacją $\varepsilon = 10^{-9}$, maska `ifftshift(params.active_mask)`, współczynnik wzmocnienia szumu `zeta_dB`, centrowanie `fftshift` oraz tłumienie ech stałych przez odjęcie średniej czasowej każdego wiersza.
  - **Prezentacja i interpretacja Rys. 3.2 (`rys_3_1a_macierz_h_tlumienie_ech.png`):** wspólna wycentrowana oś $k \in [-256, +255]$ i skala $[-42, +10]\ \mathrm{dB}$ dla całej sekwencji trzech rysunków; panel (a) `H_raw` (zdominowany przez DPI i kanał wielodrogowy do $+8{,}6\ \text{dB}$, mediana $+3{,}6\ \text{dB}$); panel (b) `H_no_static` po odjęciu średniej czasowej (spadek mocy o ponad $35\ \text{dB}$ do mediany $-32{,}2\ \text{dB}$, ziarnistość szumu od 64-QAM i wyraźna ciemna 5-podnośna luka DC przy $k = 0$).

#### 3.5.3. Interpolacja luk DC
- **Docelowa objętość:** 0,8–1,0 strony.
- **Obiekty:** **Rys. 3.3** ([`rys_3_1b_macierz_h_interpolacja_dc.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1b_macierz_h_interpolacja_dc.png), `\label{fig:impl_h_dc_interp}`), **1 mikrolisting**: `thesis/listings/03_receiver/03_dc_null_interpolation.m` (`\label{lst:rx_dc_interp}`).
- **Odwołania do teorii:** Rozdział 2 (`\ref{subsec:clutter_filtering}`).
- **Treść:**
  - Omówienie [`lib/interpolate_dc_nulls.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/interpolate_dc_nulls.m) z **Listingiem `03_dc_null_interpolation.m`**: wykrywanie spójnych luk wewnętrznych przez `diff(dc) > 1` i wektorowa interpolacja liniowa między skrajnymi aktywnymi podnośnymi (jednolita obsługa 802.11a oraz 802.11ax `CBW20`–`CBW160`, w tym podwójnych luk podkanałów).
  - **Prezentacja i interpretacja Rys. 3.3 (`rys_3_1b_macierz_h_interpolacja_dc.png`):** panel (a) `H_no_static` z wyraźną ciemną linią pięciu zerowych podnośnych przy $k = 0$ ($-180\ \mathrm{dB}$); panel (b) `H_shifted` po interpolacji DC (zanik ciemnej linii, wypełnienie do mediany $-32{,}2\ \mathrm{dB}$ zgodnej z otoczeniem).

#### 3.5.4. Oknowanie 2D Blackmana–Harrisa
- **Docelowa objętość:** 0,8–1,0 strony.
- **Obiekty:** **Rys. 3.4** ([`rys_3_1c_macierz_h_okno_2d.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_1c_macierz_h_okno_2d.png), `\label{fig:impl_h_window}`), **1 mikrolisting**: `thesis/listings/03_receiver/04_window_2d_blackman_harris.m` (`\label{lst:rx_window_2d}`).
- **Odwołania do teorii:** Rozdział 2 (`\ref{subsec:range_doppler_map}`).
- **Treść:**
  - Okno 2D w [`lib/compute_range_doppler_map.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_range_doppler_map.m) z **Listingiem `04_window_2d_blackman_harris.m`** i **Rys. 3.4 (`rys_3_1c_macierz_h_okno_2d.png`)**: dopasowanie okna `blackmanharris` wyłącznie do pasma aktywnego `L_active` (`idx(1):idx(end)`), normalizacja obu wektorów 1D do jednostkowej średniej energii (`w * sqrt(L) / norm(w)`) oraz bezpośrednie porównanie `H_shifted` $\to$ `H_win` (wygaszenie brzegów poniżej $-42\ \mathrm{dB}$ i podbicie centrum do $-7{,}3\ \mathrm{dB}$).

#### 3.5.5. Mapa odległość–prędkość i kalibracja osi
- **Docelowa objętość:** 1,0–1,2 strony.
- **Obiekty:** **Rys. 3.5** ([`rys_3_2_mapa_range_doppler.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_2_mapa_range_doppler.png), `\label{fig:impl_range_doppler}`), **2 mikrolistingi**:
  - `thesis/listings/03_receiver/05_range_doppler_periodogram.m` (`\label{lst:rx_periodogram}`),
  - `thesis/listings/03_receiver/06_physical_axes.m` (`\label{lst:rx_axes}`).
- **Odwołania do teorii:** Rozdział 2 (`\ref{subsec:pbr_fundamentals}`, `\ref{subsec:range_doppler_map}`).
- **Treść:**
  - Periodogram 2D z **Listingiem `05_range_doppler_periodogram.m`**: 4-krotne dopełnianie zerami do potęg dwójki (`N_per = 2048`, `M_per = 2048` dla `CBW40`), mnożenie przez `N_per`, wycentrowanie `fftshift(..., 2)` wyłącznie osi Dopplera oraz normalizacja mocy `Per_F` przez `N_act * n_symbols`.
  - Kalibracja osi w [`lib/calculate_physical_axes.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/calculate_physical_axes.m) z **Listingiem `06_physical_axes.m`**: uwzględnienie `k_pri` w okresie symbolu $T_O$ oraz symetryczne indeksowanie `m_idx = floor(-M_per/2) : (ceil(M_per/2)-1)` (dlaczego `linspace` wprowadzałoby przesunięcie o pół binu wobec `fftshift`).
  - **Prezentacja i interpretacja Rys. 3.5 (`rys_3_2_mapa_range_doppler.png`):** zestawienie $2 \times 2$ (widok 3D całej mapy oraz zbliżenie 2D $R \in [0, 30]\ \text{m}, v \in [-25, +25]\ \text{m/s}$, oś Y `Odległość [m]`) dla tego samego scenariusza co Rys. 3.2–3.4 — kontrast między surowym periodogramem bazowym (pik $+55{,}7\ \text{dB}$ w $(0,0)$, przeciek widmowy) a mapą po kondycjonowaniu (mediana tła $-37{,}4\ \text{dB}$, pik $+12{,}6\ \text{dB}$) z dwiema czystymi detekcjami (samochód dokładnie w $12{,}0\ \text{m}, +13{,}9\ \text{m/s}$, pieszy przesunięty do $-7{,}1\ \text{m/s}$ przez wycięcie w $v=0$ przy $\Delta v \approx 7{,}2\ \text{m/s}$).

---

### Podrozdział 3.6: Detekcja i ekstrakcja celów *(napisano, zweryfikowano)*
- **Docelowa objętość:** 1,5–1,8 strony.
- **Obiekty:** **Rys. 3.6** ([`rys_3_4_demo_ekstrakcja_celow.png`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/thesis/img/ch3_impl/rys_3_4_demo_ekstrakcja_celow.png), `\label{fig:impl_demo_result}`), **0 tabel**, **3 mikrolistingi**:
  - `thesis/listings/03_receiver/07_cfar_threshold.m` (`\label{lst:rx_cfar}`),
  - `thesis/listings/03_receiver/08_binary_stc_masking.m` (`\label{lst:rx_binary_stc}`),
  - `thesis/listings/03_receiver/09_coherent_stc_subtraction.m` (`\label{lst:rx_coherent_stc}`).
- **Odwołania do teorii:** Rozdział 2 (`\ref{subsec:target_detection_extraction}`), Rozdział 4 (`\ref{sec:simulation_results}`).
- **Treść (krótkie, czytelne zdania, bez opisywania wejść do funkcji i bez nadużywania skrótów):**
  - **Wprowadzenie etapu detekcji:** Moduł [`src/step4_interpreter.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/src/step4_interpreter.m) oraz centralny rejestr [`lib/get_detection_algorithm.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/get_detection_algorithm.m) (wariant domyślny z maskowaniem binarnym — *Binary STC*, oraz z odejmowaniem koherentnym — *Coherent STC*).
  - **Wyznaczanie poziomu szumu i progu detekcji (Listing `07_cfar_threshold.m`):** Próg o stałym prawdopodobieństwie fałszywego alarmu (CFAR). Poziom szumu szacuje się poza zakresem prefiksu cyklicznego `N_max` z pasmem ochronnym `n_guard`. Przeliczenie `p_FA` na komórkę przez `expm1`/`log1p` wykorzystuje niezależne stopnie swobody `N * M` (bez dopełnienia zerami).
  - **Wspólny schemat iteracyjny detektorów:** Pętla STC poszukująca maksimów powyżej progu $\eta$, 2D interpolacja paraboliczna oraz przeliczenie na odległość, prędkość i przekrój skuteczny RCS celu (limit `max_iter = 200`).
  - **Porównanie wariantów ekstrakcji celów (Listingi `08_binary_stc_masking.m` i `09_coherent_stc_subtraction.m`):**
    - *Maskowanie binarne (`Binary STC`):* wygasza elipsę dopasowaną do szerokości listka głównego między pierwszymi zerami; proste i szybkie, ale nie usuwa listków bocznych i może przesłaniać słabsze obiekty.
    - *Odejmowanie koherentne (`Coherent STC`):* odrzuca pozostałości wewnątrz węższej elipsy na poziomie $-3\ \text{dB}$, buduje jednowymiarowe profile z wektorów w dziedzinie podnośnych i czasu wolnego (z uwzględnieniem `mti_applied`), składa macierz repliki i odejmuje ją od `CPer_F`, usuwając szczyt wraz z listkami bocznymi.
  - **Prezentacja i interpretacja Rys. 3.4 (`rys_3_4_demo_ekstrakcja_celow.png`):** Scenariusz wielocelowy z `run_random_demo(3, 7)` dla tych samych parametrów (`802.11ax`, `CBW40`, `MCS 5`, `Model-C`): maskowanie binarne wykrywa tylko samochód ($27{,}0\ \text{m}$) i zasłania pieszego ($20{,}2\ \text{m}$), natomiast odejmowanie koherentne odsłania pieszego (z przesunięciem do ok. $-6{,}8\ \text{m/s}$ przez wycięcie w $v=0$) i redukuje oba wykryte cele do tła (pozostała plama przy $38{,}8\ \text{m}$ należy do 3. celu poniżej progu).
  - **Ocena kontrastu wykrycia ([`lib/compute_pnfr.m`](file:///c:/Users/tymwo/Projects/MATLAB/WiFi%20Radar/lib/compute_pnfr.m)):** Stosunek mocy szczytu (z sąsiedztwa $\pm 1$ komórki periodogramu wejściowego przed ekstrakcją) do średniej mocy tła z wyłączeniem stref ochronnych wokół wykrytych celów (w dB).

---

## 5. Tabela Etykiet i Odwołań Skrośnych Rozdziału 3

| Rodzaj odwołania | Etykieta docelowa (`\ref` / `\eqref`) | Miejsce definicji | Zastosowanie w Rozdziale 3 |
| :--- | :--- | :--- | :--- |
| Rozdział 1 | `\ref{sec:wifi_signal}`, `\ref{subsec:wifi_signal}`, `\ref{tab:wifi_params}` | `10_wifi_signal.tex`, `tab_wifi_params.tex` | Parametry PHY 802.11a/ax, ramki PPDU, luka DC (3.3, 3.5.1, 3.5.2) |
| Rozdział 1 (wzory) | `\ref{subsec:ofdm_modulation}`, `\eqref{eq:ofdm_discrete_ifft}`, `\eqref{eq:ofdm_symbol_duration}` | `10_wifi_signal.tex` | Synteza IFFT/FFT i usuwanie prefiksu cyklicznego CP (3.3, 3.5.1) |
| Rozdział 2 | `\ref{subsec:pbr_fundamentals}` | `20_passive_radar.tex` | Układ współlokowany z dwiema antenami, $\tau = 2R/c$, $f_D = 2vf_c/c$ (3.2, 3.4, 3.5.3) |
| Rozdział 2 | `\ref{subsec:channel_estimation}` | `20_passive_radar.tex` | Estymacja odpowiedzi kanału przez dzielenie podnośnych i wzmocnienie szumu $\zeta_{\mathrm{ZF}}$ (3.5.2) |
| Rozdział 2 | `\ref{subsec:clutter_filtering}` | `20_passive_radar.tex` | Tłumienie ech stałych przez odjęcie średniej czasowej i interpolacja luki DC (3.5.2) |
| Rozdział 2 | `\ref{subsec:range_doppler_map}` | `20_passive_radar.tex` | Periodogram 2D, okno Blackmana–Harrisa, zero-padding (3.5.3) |
| Rozdział 2 | `\ref{subsec:target_detection_extraction}` | `20_passive_radar.tex` | Próg CFAR $\eta$, estymacja ML $\hat{\sigma}^2$, 2D interp., Binary/Coherent STC, PNFR (3.6) |
| Rozdział 4 | `\ref{subsec:sim_bandwidth_resolution}`, `\ref{subsec:sim_mcs_noise_enhancement}`, `\ref{subsec:sim_clutter_suppression}`, `\ref{subsec:sim_clean_performance}` | `40_simulation_results.tex` | Eksperymenty pasma, MCS, tłumienia clutteru oraz porównania wariantów ekstrakcji (3.3, 3.4, 3.5.2, 3.6) |
| Wnioski | `\ref{sec:conclusion}` | `50_conclusion.tex` | Rozwinięcie ograniczeń braku ray-tracingu 3D i modelu SIC (3.4) |

---

## 6. Rejestr Mikrolistingów i Checklista Przed Zamknięciem Rozdziału 3

### 6.1. Wygenerowane mikrolistingi w `thesis/listings/` (0 + 3 + 9 = 12 plików)

| Etap / Katalog | Plik listingu | Linie | Etykieta LaTeX | Podrozdział | Status |
| :--- | :--- | :---: | :--- | :---: | :---: |
| **1. Nadajnik** | *(pominięty celowo)* | — | — | 3.3 | [x] Zatwierdzono |
| **2. Kanał** (`02_channel/`) | `01_target_radar_equation.m` | 11 | `\label{lst:ch_target_radar_eq}` | 3.4 | [x] Wygenerowano |
| | `02_target_fractional_delay.m` | 9 | `\label{lst:ch_fractional_delay}` | 3.4 | [x] Wygenerowano |
| | `03_thermal_noise_awgn.m` | 6 | `\label{lst:ch_thermal_noise}` | 3.4 | [x] Wygenerowano |
| **3. Odbiornik** (`03_receiver/`) | `01_ofdm_demodulation.m` | 7 | `\label{lst:rx_demodulation}` | 3.5.1 | [x] Wygenerowano |
| | `02_cfr_zf_and_mti.m` | 11 | `\label{lst:rx_cfr_mti}` | 3.5.2 | [x] Wygenerowano |
| | `03_dc_null_interpolation.m` | 12 | `\label{lst:rx_dc_interp}` | 3.5.3 | [x] Wygenerowano |
| | `04_window_2d_blackman_harris.m` | 9 | `\label{lst:rx_window_2d}` | 3.5.4 | [x] Wygenerowano |
| | `05_range_doppler_periodogram.m` | 5 | `\label{lst:rx_periodogram}` | 3.5.5 | [x] Wygenerowano |
| | `06_physical_axes.m` | 8 | `\label{lst:rx_axes}` | 3.5.5 | [x] Wygenerowano |
| | `07_cfar_threshold.m` | 8 | `\label{lst:rx_cfar}` | 3.6 | [x] Wygenerowano |
| | `08_binary_stc_masking.m` | 10 | `\label{lst:rx_binary_stc}` | 3.6 | [x] Wygenerowano |
| | `09_coherent_stc_subtraction.m` | 10 | `\label{lst:rx_coherent_stc}` | 3.6 | [x] Wygenerowano |

### 6.2. Checklista weryfikacyjna Rozdziału 3
- [x] **Spójność ze strukturą pracy:** Numeracja podrozdziałów `3.1`–`3.6` (`3.5` z `3.5.1`–`3.5.5` + osobne `3.6`), tytuł rozdziału `Opis oprogramowania`, poprawne odwołania do Rozdziału 1 (`1. Sygnał 802.11`) i Rozdziału 2 (`2. Radar pasywny`).
- [ ] **Zgodność 1:1 z kodem:** Każda wymieniona w tekście nazwa pliku, funkcji i parametru (`sync_idx`, `p_rx_dBm = -50.0`, `nf_dB = 7.0`, `epsilon = 1e-9`, `pad_factor = 4`, `max_iter = 200`, `mti_applied = true`, `LargeScaleFadingEffect = 'None'`) odpowiada aktualnej zawartości `src/` i `lib/`.
- [x] **Toolboxy:** Jawnie i poprawnie wymienione wszystkie 3 użyte toolboxy (*WLAN Toolbox*, *Communications Toolbox*, *Signal Processing Toolbox* dla `blackmanharris`), bez umieszczania ich jako artykuły w bibliografii i bez nieaktualnego `wlanPacketDetect` / *leading-edge*.
- [ ] **Uproszczenia modelowe:** Brak *ray-tracingu* 3D i modelu SIC jawnie opisany i uzasadniony w podrozdziale 3.4.
- [x] **Rysunki, tabele i listingi:** Schemat blokowy (Rys. 3.1), 4 wykresy w jednolitym scenariuszu `CBW40, MCS 5, Model-C` (`rys_3_1a_macierz_h_tlumienie_ech.png` jako Rys. 3.2, `rys_3_1b_macierz_h_interpolacja_dc.png` jako Rys. 3.3, `rys_3_1c_macierz_h_okno_2d.png` jako Rys. 3.4, `rys_3_2_mapa_range_doppler.png` jako Rys. 3.5), wynikowy wykres z `run_random_demo.m` (`rys_3_4_demo_ekstrakcja_celow.png` jako Rys. 3.6), 3 tabele (w tym zwarta `tab_software_modules.tex` Wariant T1) i wszystkie 12 mikrolistingów z `thesis/listings/` przywołane i zinterpretowane w tekście (`rys_3_3_etapy_przetwarzania.png` pozostaje nieużyty, a `rys_4_5_porownanie_stc.png` należy wyłącznie do Rozdziału 4).
- [ ] **Kompilacja PDF:** `pdflatex -shell-escape` + `bibtex` przechodzą bez błędów, brakujących odwołań `??` i przepełnień marginesów.

### 6.3. Zasady kompilacji PDF i ochrony spisu treści
> [!CAUTION]
> **Zapobieganie znikaniu spisu treści (`.toc` / `.lof` / `.lot`):**
> - W konfiguracji VS Code ([`thesis/master_thesis_vscode_workspace.code-workspace`](../thesis/master_thesis_vscode_workspace.code-workspace)) ustawiono `"latex-workshop.latex.autoClean.run": "onFailed"`. Każde niepowodzenie kompilacji (np. błąd `bibtex` w `latexmk` z `-outdir=build`, który nie znajduje `bibliography.bib` w katalogu nadrzędnym) powoduje automatyczne usunięcie plików pomocniczych `.aux`, `.toc`, `.lof`, `.lot` z `thesis/build/`.
> - **Wymagany sposób kompilacji:** zawsze stosować przepis **`pdflatex ➞ bibtex ➞ pdflatex × 2`** (domyślny w workspace) zamiast `latexmk`, lub z terminala w katalogu `thesis/` uruchamiać pełną sekwencję:
>   `pdflatex -shell-escape -synctex=1 -interaction=nonstopmode -output-directory=build main.tex` → `bibtex build/main` → dwa kolejne przebiegi `pdflatex`.
> - Pojedynczy przebieg `pdflatex` po czyszczeniu katalogu `thesis/build/` wygeneruje PDF **bez spisu treści** — drugi przebieg jest obowiązkowy.
