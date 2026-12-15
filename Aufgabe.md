# Aufgabe 6: Virtuelles Feld im Custom Handler befüllen

Im AdminService gibt es bei Loans das virtuelle Feld `daysUntilDue`.
Es wird nicht auf der Datenbank gespeichert. In der App ist die Spalte deshalb noch leer.

Befüllen Sie `daysUntilDue` im After-READ-Handler für Loans:

- Anzahl Tage von heute bis `expectedReturn` (negativ = überfällig)
- `null`, wenn das Buch schon zurückgegeben wurde (`status` ist `'RETURNED'`)

Halten Sie sich an unsere Konvention: Die Logik kommt in eine eigene Datei `srv/code/AdminService/Loans-read-after-logic.js`. Im Handler [srv/AdminService.js](srv/AdminService.js) wird sie nur importiert und im schon generierten `this.after('READ', [Loans, Loans.drafts], ...)` aufgerufen.

## Tipps

- Als Vorlage dient der Before-CREATE-Handler für `Loans.drafts`, den wir gemeinsam gebaut haben: [srv/code/AdminService/Loans-draft-create-before-logic.js](srv/code/AdminService/Loans-draft-create-before-logic.js)
- Ein After-Handler bekommt das Ergebnis als ersten Parameter: `export default async function (loans, req)`
- `loans` ist ein Array, bei einem einzelnen Datensatz (Object Page) ein Objekt:
  `const list = Array.isArray(loans) ? loans : [loans]`
- Einfach jedem Loan die Property setzen: `loan.daysUntilDue = ...`
- Ein Tag in Millisekunden: `1000 * 60 * 60 * 24`
- Debuggen: Breakpoint setzen, im JavaScript Debug Terminal `cds watch` starten
