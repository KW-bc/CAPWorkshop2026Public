# Aufgabe 1: Domain Model erweitern

Books und Authors sind schon in [db/schema.cds](db/schema.cds) angelegt.

Erweitern Sie das Datenmodell um zwei Entitäten:

**Customers**

- `ID`, `firstName`, `lastName`, `email`, `phone`, `address`
- Verbindung zu den Ausleihen (Loans) des Kunden

**Loans**

- `ID`, `loanDate`, `expectedReturn`, `returnDate`
- Verbindung zu genau einem Buch (Books)
- Verbindung zu genau einem Kunden (Customers)

## Tipps

- Schauen Sie sich an, wie Books und Authors miteinander verbunden sind.

## Prüfen

```sh
cds compile db --to sql
```
