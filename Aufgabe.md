# Aufgabe 2: AdminService anlegen

Den CustomerService haben wir gemeinsam gebaut ([srv/CustomerService.cds](srv/CustomerService.cds)).

Legen Sie jetzt einen zweiten Service an: `srv/AdminService.cds`

- Pfad: `service/AdminService`
- Der Admin darf alles sehen: Books, Authors, Customers und Loans
- Bei Loans sollen zusätzlich direkt angezeigt werden:
  - `bookTitle`: der Titel (`name`) des ausgeliehenen Buchs
  - `customerName`: der volle Name (`fullName`) des Kunden

## Prüfen

- `cds watch` → <http://localhost:4004>
- `cds compile srv --to sql`: Welches SQL entsteht für Loans?
