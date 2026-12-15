# Aufgabe 5: Annotations für den AdminService

Gemeinsam haben wir für die **Books im CustomerService** Labels, Validierungen und eine farbige Spalte (Criticality) in der Customer App gebaut.
Machen Sie jetzt das Gleiche für die **Loans im AdminService**.

## Labels (`@title`)

| Feld             | Label            |
| ---------------- | ---------------- |
| `book`           | Buch             |
| `bookTitle`      | Buchtitel        |
| `customer`       | Kunde            |
| `customerName`   | Kunde            |
| `loanDate`       | Ausgeliehen am   |
| `expectedReturn` | Rückgabe bis     |
| `returnDate`     | Zurückgegeben am |
| `status`         | Status           |

## Validierungen

- `book`, `customer`, `loanDate` und `expectedReturn` sind Pflichtfelder
- `expectedReturn` darf nicht vor `loanDate` liegen. Meldung: „Die Rückgabe muss nach dem Ausleihdatum liegen.“

## Criticality in der Admin App

Die Spalte `status` in der Tabelle wird farbig:

- `RETURNED` grün
- `OVERDUE` rot
- sonst neutral

## Tipps

- Vorlage: [srv/annotations/CustomerService/labels.cds](srv/annotations/CustomerService/labels.cds), [srv/annotations/CustomerService/validation.cds](srv/annotations/CustomerService/validation.cds) und die Spalte `stock` in [app/customer_app/annotations.cds](app/customer_app/annotations.cds)
- Ordnerstruktur beachten: `srv/annotations/AdminService/...`
- Zwei Felder vergleichen: `@assert` mit `case when expectedReturn < loanDate then '...' end`
- Criticality-Werte: 0 = neutral, 1 = rot, 2 = gelb, 3 = grün

## Testen

- Admin App: Labels in Tabelle und Object Page, farbiger Status
- Neue Ausleihe mit Rückgabe vor dem Ausleihdatum anlegen → Fehlermeldung beim Speichern
