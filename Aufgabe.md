# Bonus: Side Effects

Nach „Zurückgeben“ oder „Verlängern“ zeigt die Admin App die neuen Werte erst nach einem Neuladen der Seite.
Fiori weiß nicht, welche Felder sich durch die Action geändert haben.

Sagen Sie es Fiori mit `@Common.SideEffects` an den Actions:

- `returnBook` ändert `returnDate`, `status` und `daysUntilDue`
- `extendLoan` ändert `expectedReturn`, `status` und `daysUntilDue`

## Tipps

- In [app/admin_app/annotations.cds](app/admin_app/annotations.cds):

  ```cds
  annotate service.Loans with actions {
      returnBook @Common.SideEffects: {TargetProperties: ['in/returnDate', ...]};
  };
  ```

- `in` steht für die Ausleihe, auf der die Action aufgerufen wurde

## Testen

- In der App eine aktive Ausleihe öffnen, „Verlängern“ klicken: Das neue Datum erscheint sofort, ohne Neuladen
