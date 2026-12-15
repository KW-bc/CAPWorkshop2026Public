# Aufgabe 7: Bound Action „Ausleihe verlängern“

Gemeinsam haben wir die Bound Action `returnBook` gebaut: Sie setzt bei einer Ausleihe das Rückgabedatum auf heute und meldet den Erfolg mit `req.info`.

Bauen Sie jetzt eine zweite Bound Action `extendLoan` für Loans im AdminService:

- Parameter `days` (Integer): um wie viele Tage verlängert wird
- `expectedReturn` wird um `days` Tage nach hinten geschoben
- Fehler, wenn das Buch schon zurückgegeben wurde
- Fehler, wenn `days` nicht größer als 0 ist
- Erfolgsmeldung mit dem neuen Rückgabedatum, z. B. „Die Ausleihe wurde um 7 Tage bis 2027-07-07 verlängert.“
- Button „Verlängern“ in der Admin App (Tabelle und Object Page)

## Tipps

- Vorlage ist `returnBook`: Definition in [srv/AdminService.cds](srv/AdminService.cds), Logik in [srv/code/AdminService/Loans-returnBook-on-logic.js](srv/code/AdminService/Loans-returnBook-on-logic.js), Registrierung in [srv/AdminService.js](srv/AdminService.js), Button in [app/admin_app/annotations.cds](app/admin_app/annotations.cds)
- Unsere Konvention: Jede Action bekommt wie jeder Handler eine eigene Datei `srv/code/AdminService/<Entity>-<action>-on-logic.js`. Der Handler importiert sie nur und registriert sie.
- Parameter werden wie bei einer Funktion definiert: `action extendLoan(days : Integer);`
- Im Handler stehen die Parameter in `req.data`
- Fehler mit `req.error(...)`, Erfolgsmeldung mit `req.info(...)`: Fiori zeigt beides als Meldung an
- Datum verschieben: `const due = new Date(loan.expectedReturn); due.setDate(due.getDate() + days)`
- Für einen Parameter öffnet Fiori automatisch einen Dialog. Ein Label bekommt der Parameter mit `@title`.

## Testen

- In der App eine aktive Ausleihe öffnen und auf „Verlängern“ klicken. Die Erfolgsmeldung erscheint; das neue Datum sehen Sie nach dem Neuladen der Seite.
- Oder per HTTP, analog zu `Loans_returnBook` in [test/http/AdminService.http](test/http/AdminService.http), mit Body `{ "days": 7 }`
