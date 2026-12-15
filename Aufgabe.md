# Aufgabe 4: Admin App erzeugen

Gemeinsam haben wir die **Customer App** erzeugt (Bücher im CustomerService) und danach angepasst.

Erzeugen Sie jetzt selbst die **Admin App** für die Ausleihen im AdminService:

1. Im AdminService für `Loans` Draft aktivieren (`@odata.draft.enabled`), damit Ausleihen in der App angelegt und bearbeitet werden können
2. App mit dem SAP Fiori Application Generator erzeugen:
   - Template: List Report Page (V4)
   - Data Source: Local CAP Project, Service `AdminService`
   - Main Entity: `Loans`
   - Modulname: `admin_app`, Titel: `Admin App`
3. App so anpassen wie die Customer App in [app/customer_app/annotations.cds](app/customer_app/annotations.cds):
   - Die festen `Label`-Einträge entfernen (Labels setzen wir später per `@title`)
   - Tabelle: `bookTitle`, `customerName`, `loanDate`, `expectedReturn`, `status`
   - Buch und Kunde mit Namen statt UUID anzeigen (`@Common.Text` mit `@Common.TextArrangement: #TextOnly`)
   - Kopfzeile der Object Page: Buchtitel als Titel, Kundenname als Beschreibung (`UI.HeaderInfo`)
4. In der `package.json` die vom Generator ergänzten Einträge `cds-plugin-ui5` und `workspaces` wieder entfernen (wie bei der Customer App)

## Testen

- `cds watch` → <http://localhost:4004>, dort unter „Web Apps“ die Admin App öffnen
- In der Tabelle und in der Kopfzeile stehen Namen statt UUIDs
- „Erstellen“ legt eine neue Ausleihe an
