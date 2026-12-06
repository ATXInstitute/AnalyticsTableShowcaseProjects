# Customer-Demo — the presentation project

A working AnalyticsTable project built to be shown to a customer. **Fourteen
sheets tell one story** — a supplier's messy spreadsheet, with the customer
contacts still on it, becoming a masked extract and a board-ready PDF and then
carrying on by itself — and **four more answer an objection each**, to be opened
only when somebody raises it. The Welcome sheet's tour says which is which, and
an eighteen-sheet demo walked front to back is a demo that runs long.

It **opens on live data**, not on a cover slide. The first sheet is a pinned
query straight out of the project's DuckDB, with a recipe that sorts and paints
it; the second is the same table as a pivot and a chart. Both grow while the
customer is watching, because a growth script adds a day every time it runs.

It also **admits that things go wrong**. The Scheduler panel opens with a real
history in it — yesterday's runs, and Sunday's backup showing *interrupted*
rather than failed — and the import log carries a real failure with the app's own
sentence naming the file that had not arrived. Everything else in the project
works, which is the one thing no buyer believes.

Nothing here is a mock-up. Every number is computed by the product while the
audience watches, from 108 rows of deterministic sample data and
18 customer accounts — €2,640,400 revenue,
6,158 units, 33.8% weighted margin. **Northwind Retail Group is
fictional**, and so is every person, address, e-mail and account number in it,
so the file is safe to show to anyone. The data looks identical every time it
opens, so the demo can be rehearsed against exactly what the customer will see.

---

## Setup — ninety seconds, once, before you present

1. **File → Open Project** → this folder.
2. **Functions → Calculate all.** Formulas are stored without results and
   nothing recalculates on open, so the totals read blank until you do this.
3. **Settings → Parameters** — check the four values point at this folder:

   | parameter | should read |
   | --- | --- |
   | `sampleDir` | `${projectDir}\SAMPLES` |
   | `outDir` | `${projectDir}\REPORTS_OUT` |
   | `backupDir` | `${projectDir}\BACKUPS` |
   | `asOf` | `2026-06-30` |

4. Rehearse once. The fourteen-sheet walkthrough is about sixteen minutes end to
   end; the four reserve sheets add three or four more each, and only if asked.

> **The database already has the data in it.** Unlike the test projects in this
> family, this project ships a seeded `project.duckdb`: `sales` (108 rows),
> `customers` (18 rows), `sales_daily` (540 rows
> over 60 days), `order_lines` (5,000,000 rows, for the
> Scale sheet), an empty `daily_import` landing table and the `sales_by_month`
> view. That is why the first two sheets, the Executive dashboard, the six pinned
> queries and the ten `*_SQL` answers on **Analysis** all work the moment the
> project opens.

> **The growth script moves the data, so put it back between rehearsals.** Every
> run of "Live grow" adds a day to `sales_daily` for good. **Transform →
> Pipelines → "Reset the demo" → Run** puts all four small tables back to what
> shipped, with the project still open, and finishes by reporting the row counts
> it restored — 108 / 18 / 540 / 2026-06-30.
> Do that before a second demo, or the figures on the first two sheets creep away
> from the ones in this file. (`queries/setup/` holds the same statements as
> individual files, if you would rather run them one at a time.)

> The **Executive** dashboard is not in the sheet strip — dashboards never are.
> Reach it with **Dashboard → Switch**. This catches everybody once.

---

## The walkthrough (English)

**1. Live** — where the project opens, and the first thirty seconds are the
whole product. Note the top row and the first date. Then:
**Transform → Pipelines → "Live grow" → Run** (one statement finds the newest
date in the table and inserts the day after it) → **Refresh Data** (the pinned
block re-reads DuckDB; new date, new rows, the three-day window has moved) →
**Transform → Pipelines → "Live tidy" → Run** (sorted biggest-first, header
painted, big numbers green, small ones amber).
Do it twice, then say the line: *nobody touched a cell, and nobody will have to
— those steps are schedules 1 to 3, and they run at six in the morning.*
Click a funnel on the header while you are there: the filter is saved with the
project and survives the refresh that replaces every row under it.
*Worth separating out loud:* the header is painted **directly**, because a header
is a header whatever the numbers do; the data is painted **by rule**, so it
re-decides itself every time the figures change. Grow the table again and the
green moves on its own.

**2. Daily** — the same table, grouped. A pivot (region and product down,
channel across, revenue summed, subtotals on) and a bar chart beside it. Neither
reads a sheet; both read the TABLE — so run "Live grow" on the previous sheet,
come back, press Refresh, and the grand total is bigger with nobody having
edited anything. Right-click the pivot → Properties and drag a field out: it
re-queries the database each time, and there is no cube to rebuild overnight.

**3. Welcome** — the problem, in four lines: two days a month spent cleaning a
spreadsheet, it all happens again when one figure changes, and the file still
has every customer's name and bank details on it when it goes out.

**4. Timeline** — kick-off to live in under six months, self-service from month
three. A live object, not a picture: drag it, edit a phase.

**5. Import** — click `C2R32`, **Get Data → Excel**, point at
`SAMPLES\northwind-june.xlsx`, sheet `June 2026`. Twenty rows and nine
columns land in about fifteen seconds.
*The line that lands the point:* the block is live, not a paste — next month is
a Refresh, and everything downstream follows.

**6. RawImport** — ask the room to spot the seven bad rows. Give them ten
seconds. Then select the text columns → **Transform → Anomalies**: it finds the
padding, the HTML entity, the non-breaking space inside a name and the
zero-width character on the end of an e-mail — three of which nobody could see.
Then the revenue column → **Transform → Outliers**: 384,000 (an extra zero),
−12,600 (a credit note booked as a sale) and 0 (an incomplete row).

**7. Privacy** — the sheet the legal team cares about. Select the customer
block **including its header row**, **Transform → Privacy → Mask PII**, press
**Scan**, and then stop talking for three seconds while it ticks five columns on
its own. It knew the e-mail column from the VALUES and the name column from the
HEADING. Change one method, press Mask, and say the sentence: *the row count did
not change, the revenue total did not change, and the customer numbers still
join.* Then the honest limit: the masking key travels in the project file, so it
is a secret from someone holding the extract and not from someone holding the
project. **Send the extract, not the project.**

**8. Pipeline** — two recipes, and the slide that sells.
*Recipe 1, Monthly clean:* **Transform → Pipelines → "Monthly clean" → Walk
through.** Nine steps: strip the invisible characters, clean the region, map the
spellings, dedupe on the order reference, **mask the contacts**, style the
header, rule the table, colour the outliers, and write the masked .xlsx.
Step it one instruction at a time and let them watch the table change. Do not
rush it. Then **Run**.
*Recipe 2, Publish:* five steps that start with SQL against the project
database — `SELECT region, product, SUM(revenue) … GROUP BY region, product` —
format what comes back, and print the whole board pack to PDF. One recipe, from
a SQL statement to a document on somebody's desk.

**9. Sales** — one model, 108 rows, and every chart, report and KPI in
the project reads it. *Two teams cannot quote different numbers at each other if
there is only one table.*

**10. Pinned** — four saved questions whose ANSWERS are kept in the project:
top products, revenue by month (reading a database **view**), the channel mix
(a window function), and the top accounts — with no contact columns in it,
which is the cheapest privacy control in the building. Press **Refresh Data**
and all four re-run.

**11. Report** — the pinned figures, **three charts**, the pivot, and the
commentary box floating beside it. The charts are worth a sentence each: the
line answers "are we growing", the left bars "which product is biggest", the
right bars "which one earns least for the work" — and revenue and margin are two
charts rather than one chart with two vertical axes, because a two-axis chart
lets whoever drew it decide where the lines cross. Then **Export → PDF report →
Quarterly business review → Export now**, and open the PDF: every table is
followed by its own picture. Point at the appendix: every block's source and row
count, which is what an auditor asks for first.
Now print the OTHER one: **Export → PDF report → Dashboard summary → Export
now**. One landscape page — the headline figures, the whole dashboard as a
picture, the month and channel tables, a four-line note. *The sentence:* a
report is a DEFINITION, not a document. Two reports over one project, one
printed by a pipeline and one by a schedule, both naming sources rather than
carrying data — and tomorrow both print tomorrow's numbers with nobody touching
either of them.

**12. Analysis** — the black answers are spreadsheet formulas; the blue ones ran
inside the database and never loaded a row. The last line wraps a database call
inside `ROUND()`, because to the grid there is no difference.

**13. Design** — the dropdown in the PRODUCT column is
`SELECT DISTINCT product FROM sales`. **Transform → Lists → Refresh**: add a
product to the database and it is in every dropdown in the project. Nobody
maintains a list of valid values, because the database already is one.

---

### The four sheets that answer a question

Sheets 14 to 17 are not part of the walkthrough. Each one answers ONE objection,
and the right time to open it is when somebody asks — which is also why they sit
after Design in the strip rather than in the middle of the story.

**14. Ask Greg** — the only sheet that needs something you configure, because the
model endpoint is yours. Three questions, the tool each one exercises, and the
number the answer must contain, so you can check it live. The demo here is not
the answer; it is **What was sent** — the exact payload after masking, with the
effective egress level beside it. There is no transcript printed on the sheet on
purpose: rehearse once against your own endpoint and paste your real answers into
the three marked cells.

**15. Value** — four yellow cells: people, hours each per month, loaded cost per
hour, share automated. Ask for their figures, type them in, and the annual saving
recomputes as you type with every step of the arithmetic visible. Hand over the
keyboard for this one. The right-hand column answers the five objections a
finance reviewer actually makes, including "nobody gets made redundant, so
nothing is saved" — which is conceded rather than argued with.

**16. Scale** — for "that is a nice spreadsheet, but we have millions of rows."
Five million order lines over three years in the same project file, grouped by
region with a **distinct count and a 95th percentile** — the two aggregates
people abandon in a spreadsheet — and the measured time on the sheet before
anybody clicks anything. Then press **Refresh Data** and let the room watch it
run again. The claims column states what is and is not being claimed, including
the honest limit: one machine's memory and one disk, and past a few hundred
million rows the answer is a real warehouse this app reads over a connection.

**17. Governance** — the sheet a security reviewer photographs. Ten schedules
with their times, and nine questions with their answers — two of which are
limits rather than strengths, on purpose.

---

**18. Executive** (**Dashboard → Switch**) — five KPIs, four filters, five
charts and a pivot, all reading the `sales` TABLE in the project's own
database rather than a range on a sheet. Pick a channel and watch everything
move together. The "Customer accounts" tile does not move, because it reads a
different table — which is the honest behaviour and a good thing to point at.
Filters start cleared, and selections are session state; they are not saved.

**19. Scheduler** — ten schedules in one ordered sequence. The first three are
the loop from sheet one: collect today's orders file 06:05, merge and grow the
live table 06:10, re-read and tidy the live block 06:15. Then the original
seven: import 06:30, refresh the pins 06:35, clean and mask 06:40, publish the
masked extract 06:45, print the board pack 07:00 on Mondays, print the dashboard
summary 07:15 every weekday, back the project up 23:00 on Sundays.

**Open it before you say any of that**, because the panel already has a history
in it: yesterday's runs with their durations, and Sunday's backup showing
**interrupted** in purple rather than failed. That distinction is worth the
thirty seconds — the zip may well have finished, nobody observed it finish, and
the app says exactly that instead of guessing. *Then* say: and nothing here has
ever been turned on.

Pair it with the **import history**, which answers a different question: not "did
the schedule fire" but "where did these rows come from, when, how many, and did
anybody have to step in". There is a real failure in it — a supplier file that
had not arrived at 06:30, three retries, and the error naming the full path,
because the path IS the diagnosis. The line above it is the same import run by
hand at 09:12 once the file turned up, marked `manual` rather than
`schedule`. **There is no Clear button**, deliberately: a log you can empty is
not an audit trail.

**They ship disabled.** Turn one on as the closing line: *and then nobody does
any of this again.* If you only turn on one, make it number 9 — a PDF landing in
REPORTS_OUT while the room watches is worth more than a description of one.


---

## Scenariusz prezentacji (polski)

**Przygotowanie:** otwórz projekt, **Functions → Calculate all**, sprawdź
cztery parametry w **Settings → Parameters**. Baza projektu jest już wypełniona
danymi, więc pulpit, zapytania przypięte i funkcje `*_SQL` działają od razu —
zapytania w `queries/setup/` służą do PRZYWRÓCENIA danych po demonstracji, w
której coś zmieniłeś. Pulpit **Executive** nie jest widoczny na pasku arkuszy —
otwiera się przez **Dashboard → Switch**.

**1. Live** — tu projekt się otwiera i tu mieszczą się pierwsze trzydzieści
sekund, które są całym produktem. Zapamiętaj pierwszy wiersz i pierwszą datę.
Potem: **Transform → Pipelines → "Live grow" → Run** (jedna instrukcja znajduje
najnowszą datę w tabeli i wstawia dzień następny) → **Refresh Data** (przypięty
blok czyta bazę ponownie: nowa data, nowe wiersze, okno trzech dni przesunięte)
→ **Transform → Pipelines → "Live tidy" → Run** (posortowane malejąco, nagłówek
pomalowany, duże liczby zielone, małe pomarańczowe).
Zrób to dwa razy i powiedz zdanie: *nikt nie dotknął komórki i nikt nie będzie
musiał — to zadania 1–3, uruchamiane o szóstej rano.*
Kliknij lejek na nagłówku: filtr jest zapisany w projekcie i przeżywa odświeżenie,
które podmienia wszystkie wiersze pod nim.
*Warto rozdzielić na głos:* nagłówek jest malowany **bezpośrednio**, bo nagłówek
jest nagłówkiem niezależnie od liczb; dane są malowane **regułą**, więc kolor
przelicza się sam za każdym razem, gdy liczby się zmienią.

**2. Daily** — ta sama tabela, pogrupowana. Tabela przestawna (region i produkt
w wierszach, kanał w kolumnach, suma przychodu, sumy częściowe) oraz wykres
słupkowy obok. Żadne z nich nie czyta arkusza — oba czytają TABELĘ. Uruchom
"Live grow" na poprzednim arkuszu, wróć tutaj, naciśnij Odśwież: suma całkowita
jest większa, a nikt nic nie edytował.

**3. Welcome** — problem w czterech zdaniach: dwa dni miesięcznie na czyszczenie
pliku, po zmianie jednej liczby wszystko od nowa, a w pliku, który wychodzi na
zewnątrz, wciąż są nazwiska i numery kont klientów.

**4. Timeline** — od startu do wdrożenia w niecałe pół roku, samoobsługa od
trzeciego miesiąca. To żywy obiekt, nie obrazek.

**5. Import** — kliknij `C2R32`, **Get Data → Excel**, wskaż
`SAMPLES\northwind-june.xlsx`, arkusz `June 2026`. Dwadzieścia wierszy w
piętnaście sekund. *Zdanie, które sprzedaje:* to nie jest wklejenie — w
przyszłym miesiącu wystarczy Odśwież, a wszystko dalej policzy się samo.

**6. RawImport** — poproś salę o wskazanie siedmiu błędnych wierszy. Daj
dziesięć sekund. Potem zaznacz kolumny tekstowe → **Transform → Anomalies**:
spacje, encja HTML, spacja nierozdzielająca w nazwisku i znak zerowej szerokości
na końcu adresu e-mail — w tym trzy, których nikt nie mógł zobaczyć. Następnie
kolumna revenue → **Transform → Outliers**: 384 000 (zero za dużo), −12 600
(korekta zaksięgowana jako sprzedaż) i 0 (wiersz niekompletny).

**7. Privacy** — arkusz, o który pyta dział prawny. Zaznacz blok klientów
**razem z wierszem nagłówka**, **Transform → Privacy → Mask PII**, naciśnij
**Scan** i zamilknij na trzy sekundy, gdy sam zaznaczy pięć kolumn. Kolumnę
e-mail rozpoznał po WARTOŚCIACH, kolumnę nazwisk po NAGŁÓWKU. Zmień jedną
metodę, naciśnij Mask i powiedz zdanie: *liczba wierszy się nie zmieniła, suma
przychodu się nie zmieniła, a numery klientów nadal się łączą.* Potem uczciwe
ograniczenie: klucz maskowania podróżuje w pliku projektu, więc jest tajemnicą
wobec kogoś, kto ma wyciąg, a nie wobec kogoś, kto ma projekt.
**Wysyłaj wyciąg, nie projekt.**

**8. Pipeline** — dwa przepisy i najmocniejszy moment prezentacji.
*Przepis 1, Monthly clean:* **Transform → Pipelines → "Monthly clean" → Walk
through**. Dziewięć kroków: usuń znaki niewidoczne, wyczyść region, zmapuj
pisownię, usuń duplikaty po numerze zamówienia, **zamaskuj dane kontaktowe**,
sformatuj nagłówek, obramuj tabelę, pokoloruj odchylenia i zapisz zamaskowany
plik .xlsx. Przechodź krok po kroku; tabela zmienia się na oczach klienta. Nie
spiesz się. Potem **Run**.
*Przepis 2, Publish:* pięć kroków zaczynających się od zapytania SQL do bazy
projektu, formatowania wyniku i wydruku całego pakietu do PDF.

**9. Sales** — jeden model, 108 wierszy, wszystko inne go czyta.
*Dwa zespoły nie podadzą sprzecznych liczb, jeśli tabela jest jedna.*

**10. Pinned** — cztery zapisane pytania, których ODPOWIEDZI są przechowywane w
projekcie: najlepsze produkty, przychód miesięcznie (czyta **widok** w bazie),
udział kanałów (funkcja okna) i najwięksi klienci — bez kolumn kontaktowych.
Naciśnij **Refresh Data**, a wszystkie cztery wykonają się ponownie.

**11. Report** — dane przypięte, **trzy wykresy**, tabela przestawna i komentarz
obok niej. Wykres liniowy odpowiada na pytanie „czy rośniemy", lewe słupki
„który produkt jest największy", prawe „który zarabia najmniej na wiersz".
Przychód i marża to dwa osobne wykresy, a nie jeden z dwiema osiami pionowymi —
wykres o dwóch osiach pozwala autorowi zdecydować, gdzie linie się przecinają.
**Export → PDF report → Quarterly business review → Export now**. Po każdej
tabeli idzie jej obrazek. Pokaż aneks: źródło i liczbę wierszy każdego bloku —
o to audytor pyta najpierw.
Potem wydrukuj DRUGI raport: **Export → PDF report → Dashboard summary →
Export now**. Jedna strona pozioma — kluczowe liczby, cały pulpit jako obraz,
tabele miesięcy i kanałów oraz czterowierszowy komentarz. *Zdanie:* raport to
DEFINICJA, a nie dokument. Dwa raporty na jednym projekcie, jeden drukowany
przez potok, drugi przez harmonogram, oba wskazujące ŹRÓDŁA zamiast nieść dane
— i jutro oba wydrukują jutrzejsze liczby, a nikt ich nie dotknie.

**12. Analysis** — czarne wyniki to formuły arkusza, niebieskie policzyła baza i
nie wczytała ani jednego wiersza. Ostatni wiersz opakowuje zapytanie w
`ROUND()`, bo dla arkusza to nie robi różnicy.

**13. Design** — lista rozwijana w kolumnie PRODUCT to
`SELECT DISTINCT product FROM sales`. **Transform → Lists → Refresh**: dodaj
produkt w bazie i pojawia się w całym projekcie.

---

### Cztery arkusze, które odpowiadają na pytanie

Arkusze 14–17 nie są częścią scenariusza. Każdy odpowiada na JEDNO zastrzeżenie i
warto go otworzyć wtedy, kiedy ktoś je zgłosi — dlatego stoją po arkuszu Design, a
nie w środku opowieści.

**14. Ask Greg** — jedyny arkusz, który wymaga twojej konfiguracji, bo punkt
końcowy modelu jest twój. Trzy pytania, narzędzie, które każde z nich uruchamia, i
liczba, którą odpowiedź musi zawierać — żebyś mógł ją sprawdzić na żywo. Demo to
nie odpowiedź, a **What was sent**: dokładny ładunek po maskowaniu i obowiązujący
poziom egresu obok niego. Na arkuszu celowo nie ma zapisu rozmowy: przećwicz raz
na własnym punkcie końcowym i wklej prawdziwe odpowiedzi w trzy oznaczone komórki.

**15. Value** — cztery żółte komórki: liczba osób, godziny miesięcznie na osobę,
pełny koszt godziny, udział pracy do zautomatyzowania. Poproś o ich liczby, wpisz
je i roczna oszczędność przelicza się w trakcie pisania, z widocznym każdym
krokiem arytmetyki. Oddaj klawiaturę. Prawa kolumna odpowiada na pięć zastrzeżeń,
które naprawdę zgłasza dział finansowy — w tym „nikt nie zostanie zwolniony, więc
nic nie oszczędzamy", które jest przyznane, a nie zbywane.

**16. Scale** — na „ładny arkusz, ale my mamy miliony wierszy". Pięć milionów
pozycji zamówień z trzech lat w tym samym pliku projektu, pogrupowane po regionie,
z **licznikiem unikalnych wartości i 95. percentylem** — dwie agregacje, z których
w arkuszu kalkulacyjnym się rezygnuje — oraz zmierzonym czasem na arkuszu, jeszcze
przed jakimkolwiek kliknięciem. Potem naciśnij **Refresh Data** i pozwól sali
patrzeć. Kolumna deklaracji mówi też, czego się NIE twierdzi: to pamięć i dysk
jednej maszyny, a powyżej kilkuset milionów wierszy odpowiedzią jest prawdziwa
hurtownia, którą ta aplikacja czyta przez połączenie.

**17. Governance** — arkusz, który fotografuje audytor bezpieczeństwa. Dziesięć
harmonogramów z godzinami i dziewięć pytań z odpowiedziami — w tym dwa
ograniczenia, celowo.

---

**18. Executive** (**Dashboard → Switch**) — pięć KPI, cztery filtry, pięć
wykresów i tabela przestawna, wszystkie czytają TABELĘ `sales` w bazie
projektu, a nie zakres na arkuszu. Wybierz kanał i pokaż, jak wszystko przelicza
się razem. Kafelek "Customer accounts" się nie zmienia, bo czyta inną tabelę —
i to jest zachowanie uczciwe, warte pokazania. Filtry startują puste, a wybór
nie jest zapisywany.

**19. Scheduler** — dziesięć zadań w jednej sekwencji. Pierwsze trzy to pętla
z arkusza pierwszego: pobranie pliku zamówień 06:05, scalenie i dorost tabeli
06:10, ponowne odczytanie i uporządkowanie bloku 06:15. Dalej siedem
pierwotnych: import 06:30, odświeżenie przypiętych zapytań 06:35, czyszczenie
i maskowanie 06:40, zamaskowany wyciąg 06:45, wydruk pakietu 07:00
w poniedziałki, wydruk podsumowania pulpitu 07:15 w dni robocze, kopia
zapasowa 23:00 w niedziele.

**Otwórz panel, zanim to powiesz**, bo historia już w nim jest: wczorajsze
uruchomienia z czasami trwania, a niedzielna kopia zapasowa ze stanem
**interrupted** na fioletowo, a nie „błąd". Ta różnica warta jest trzydziestu
sekund — archiwum mogło się spokojnie dokończyć, nikt tego nie zobaczył, a
aplikacja mówi dokładnie to, zamiast zgadywać. *Dopiero potem* powiedz: i nic z
tego nigdy nie zostało włączone.

Pokaż przy tym **historię importów**, która odpowiada na inne pytanie: nie „czy
zadanie się uruchomiło", ale „skąd te wiersze, kiedy, ile ich było i czy ktoś
musiał interweniować". Jest w niej prawdziwa awaria — plik od dostawcy, którego o
06:30 jeszcze nie było, trzy próby i komunikat z pełną ścieżką, bo ścieżka JEST
diagnozą. Wiersz wyżej to ten sam import uruchomiony ręcznie o 09:12, gdy plik
dotarł, oznaczony jako `manual`, nie `schedule`. **Nie ma przycisku
czyszczenia** — i to celowo: log, który można wyczyścić, nie jest śladem audytu.

**Są wyłączone.** Włącz jedno na koniec: *i od tej pory nikt już tego nie robi
ręcznie.* Jeśli masz włączyć tylko jedno, wybierz dziewiąte — PDF pojawiający
się w REPORTS_OUT na oczach sali działa lepiej niż jego opis.


---

## What is in the file

| Sheet | Feature it shows |
| --- | --- |
| Live | A pinned DuckDB query, funnel filters on its header, a pipeline bound to the PIN that sorts and paints it, and the growth script |
| Daily | A pivot over the live table (2 row dims x 1 column dim, summed, subtotals) and a bar chart of the same numbers |
| Welcome | The story, the agenda, the setup steps |
| Timeline | Timeline report object, fixed 2026 dates |
| Import | Excel import, saved connection, `${sampleDir}`, the audit trail |
| RawImport | Anomaly detection, outlier detection, conditional formatting |
| Privacy | PII scan and the five masking rules, and the honest limit |
| Pipeline | Three more pipelines — clean (9 steps), publish (6, the last a DISABLED mail step), reset (1) — incl. maskPii, DuckDB SQL, formatting, xlsx and PDF |
| Sales | The 108-row model, number formats, margin rules, live totals |
| Pinned | Four static pins over the database, one of them reading a view |
| Report | Static pin, 3 charts, pivot object, commentary shape, and BOTH saved PDF reports |
| Analysis | 6 grid formulas + 10 `*_SQL` functions over the project database |
| Design | Styled block, 2 conditional rules, a DuckDB-backed value list |
| Ask Greg | The agent script: 3 questions, the tool each exercises, the expected number, and the egress controls |
| Value | Four input cells and 5 live formulas — a business case built in the product |
| Scale | 5,000,000 generated order lines, a pinned distinct-count-and-percentile query, and its measured time |
| Governance | The ten schedules, and nine security questions with answers |
| Executive | Dashboard: 5 KPIs, 4 filters, 5 charts, 1 pivot — all on the `sales` table |

Plus: **2 saved PDF reports**, **10 ordered schedules**, **5 pipelines**,
4 parameters, 1 connection, 2 value lists, 17 saved queries, two sample
workbooks, a seeded `project.duckdb` carrying `sales`, `customers`,
`sales_daily`, `daily_import`, `order_lines` and the `sales_by_month`
view — and a seeded RUN HISTORY.

### The half that admits things go wrong

The part a sceptic looks for, and the reason it is here: everything else in this
project works, which is the one thing no buyer believes.

| what ships | why |
| --- | --- |
| A run log with yesterday's runs in it | A Scheduler panel where nothing has ever fired answers "what happens at 3am" with a claim rather than a screen |
| The Sunday backup showing **interrupted** | It is seeded `running`, and the app's own `reconcileLoadedRuns` converts it on load — so the purple badge is the real mechanism, not a painted status. The distinction matters: the zip may have finished, nobody saw it finish, and claiming failure would send somebody after a problem they may not have |
| One real failure in the import log | A supplier file that had not arrived at 06:30, three retries, and the error naming the full path — because the path IS the diagnosis. The line above is the same import run by hand at 09:12, marked `manual` |
| No Clear button on that log | Deliberate. A log you can empty is not an audit trail |
| `Reset the demo` as a pipeline | The growth script moves the data on purpose. Putting it back used to mean closing the project and finding a terminal; now it is one click with the project open, and it ends on a receipt reporting the row counts it restored |

Run-history dates are computed at BUILD time, unlike everything else here, which
is fixed in 2026. The reason is the reverse of the usual one: a stale timeline
reads as a demo nobody maintains, while a stale run log reads as automation that
stopped working. Regenerating before a demo — which you are already doing, to
re-seed the database — is what keeps it honest.

### The live loop, which is the part that is new

| piece | what it is |
| --- | --- |
| `sales_daily` | 540 order lines over 60 days, with a real DATE column — the reason it is a separate table from `sales`, whose month is text |
| `SAMPLES\northwind-daily-orders.xlsx` | one day of clean orders, for the day after the seed ends; schedule 1 imports it into `daily_import` |
| `live/02_append_next_day.sql` | the growth script: merge what the file brought, then add one more day from whatever the latest date now is. The SAME STRING the pipeline step runs |
| `live-grow` | that script as a pipeline, writing what it produced onto the sheet |
| `live-tidy` | bound to the PIN: sort by revenue, paint the header directly, colour the data BY RULE, rule the table |

The growth script is idempotent, and the verifier proves it rather than
claiming it: on a scratch database rebuilt from the project's own reset
queries, it runs twice and each run adds exactly one day and zero duplicate
(date, region, product) rows. The reset pipeline is proved the same way — the
scratch database is dragged forward a day first, and then the reset has to
bring the row count and the last date back to what shipped.

### The scale table

| piece | what it is |
| --- | --- |
| `order_lines` | 5,000,000 rows over three years. GENERATED by one `CREATE TABLE` over `range()` with prime arithmetic, so it is identical on every machine and every DuckDB version — `hash()` would be shorter and would move when a dependency was bumped |
| the shape | Three lines to an order, so `COUNT(DISTINCT order_id)` is not just `COUNT(*)`. One date, region, country and channel per ORDER; price set by the product, adjusted by a regional index and a per-line discount; `revenue` exactly `units x unit_price`. An audience checks the obvious things |
| the query | A distinct count and a 95th percentile, not a SUM. Everybody believes a computer can add — those two are the aggregates people abandon in a spreadsheet |
| the timing | Measured while this project was built, median of three, and printed on the sheet. So the number is on screen before anybody clicks, and **Refresh Data** then reproduces it in front of the room |

It adds about 45 MB to `project.duckdb` and about ten seconds to a rebuild. The
reset pipeline deliberately leaves it alone: nothing in the demo writes to it, so
it never needs putting back, and waiting ten seconds is how a presenter learns to
avoid the reset.

### The two reports

| report | shape | printed by |
| --- | --- | --- |
| Quarterly business review | A4 portrait, 13 blocks: cover, contents, the pinned figures, **each table followed by its own chart**, the pivot, the dashboard, commentary, audit appendix | schedule 8, **through the Publish pipeline** (which aggregates and formats first) |
| Dashboard summary | A4 **landscape**, 5 blocks, one page: headline figures, the dashboard as a picture, revenue by month, channel mix, a short note. No cover, no contents | schedule 9, **straight from the report definition** — no pipeline, no steps, just a report id |

Two reports over one project is the cleanest way to show what a saved report
IS. Both name SOURCES rather than carrying data, so tomorrow both print
tomorrow's numbers with nobody touching either of them — and they get printed
by two different mechanisms, which is the point of having both.

### The schedules

| # | what it does | at | days |
| --- | --- | --- | --- |
| 1 | Collect today's orders file | 06:05 | Mon–Fri |
| 2 | Merge and grow the live table | 06:10 | Mon–Fri |
| 3 | Re-read and tidy the live block | 06:15 | Mon–Fri |
| 4 | Import the supplier file | 06:30 | Mon–Fri |
| 5 | Refresh every pinned query | 06:35 | Mon–Fri |
| 6 | Clean and mask | 06:40 | Mon–Fri |
| 7 | Publish the masked extract | 06:45 | Mon–Fri |
| 8 | Print the board pack | 07:00 | Mondays |
| 9 | Mail-round the dashboard summary | 07:15 | Mon–Fri |
| 10 | Back the project up | 23:00 | Sundays |

All ten ship **disabled**, and they run one after another rather than at once —
today's orders file has to land before the growth pipeline merges it, the merge
has to finish before the live pin is re-read and tidied, the supplier import has
to finish before the pipeline cleans what it brought, and the pins have to be
refreshed before either PDF quotes them.

---

## Rebuilding it

    cd generator
    node generate.mjs demo

The database is seeded and TIMED first, then the sheets are built, then the
workbooks. That order matters and is the one non-obvious thing about the build:
the Scale sheet quotes how long the five-million-row query took on this machine,
and a sheet cannot print a measurement taken after it is written. The measured
figure lands in `demo-scale.json`, which `demo.mjs` reads while building — and
which is committed, so a fresh clone builds a sheet that says something true
about some machine until the next rebuild replaces it with this one.

So: `generate.mjs` seeds `project.duckdb` with all six database objects and
times the scale query; then the .atx, the grid, the lists, the filters, all five
pipeline files and the query library are written; then `demo-assets.mjs`
rebuilds **both** workbooks in `SAMPLES\` through the app's own workbook writer
and deletes whatever the last rehearsal left in `REPORTS_OUT`.

**Close the project in AnalyticsTable first.** The app holds the database file
open and on Windows that is an exclusive lock, so a rebuild while it is open
stops with a message saying exactly that.

## Notes for whoever edits the generator

`demodata.mjs` is the source of truth. The sales table is COMPUTED — a
deterministic base × product factor × growth × sine wobble, so it is realistic
and identical on every machine — while the twenty messy rows and the eighteen
customer accounts are typed out, because each defect has to be pointed at
during the demo and each contact has to be plausible.

`demo.mjs` derives every range, formula, KPI label, pinned answer, pipeline
binding, schedule time and README figure from it, so adding a month or a
product cannot leave the walkthrough describing a shape the file no longer has.
The masking rules exist once, in `PII_RULES`: the Privacy sheet prints them,
the pipeline step runs them, and the pipeline's subset is FILTERED from that
list rather than copied, so a column that leaves the supplier file takes its
rule with it.

Rules that bite:

* **The reset queries must each be ONE statement.** The SQL editor sends the
  whole box as a single query; it does not split on semicolons. That is why
  they are `CREATE OR REPLACE TABLE … AS SELECT … FROM (VALUES …)`. A pipeline
  `runSql` step is the exception — the BFF splits that one, which is how the
  reset pipeline runs five statements and a receipt in a single step.
* **`maskPii` fails a run when a rule names a column that is not there.**
  Deliberately — the alternative is a renamed source column turning into a
  scheduled export that quietly stopped masking it.
* **Two blocks must never write to the same column on the same rows.** The
  Welcome sheet's tour descriptions were silently overwritten by the paragraph
  beside them for weeks: both blocks did exactly what their own code said, and
  every structural check passed while the useful half never reached the screen.
  There is now a check asserting the description beside "1.  Live" is a
  description.
* **In `(i * k) % 3`, the answer depends only on `i % 3`.** Two columns
  derived that way from the same row number are perfectly correlated, which is
  how the scale table first shipped with exactly one country per region. Use
  integer division (`i // 5`) to break the correlation.
* **DuckDB returns `COUNT(*)` as a BigInt and a rounded aggregate as a
  `DuckDBDecimalValue`.** `JSON.stringify` refuses the first outright and
  quietly writes an object for the second. Narrow every value at the one place
  it passes through, or find out later as a cell reading `[object Object]`.
* **A list literal needs SINGLE quotes.** `JSON.stringify` emits double ones,
  which DuckDB reads as identifiers — `Referenced column "EMEA" not found`.

Unlike the other projects in this generator there is **no COMP_FMT verdict
column anywhere**. That is deliberate: a column of pass/fail numbers tells a
customer they are looking at somebody's QA harness. Correctness is proved by
the test projects; this one's job is to be persuasive, and to survive being
clicked on while it does.
