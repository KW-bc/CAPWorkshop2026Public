# Bonus: Change Tracking

Änderungen an einer Ausleihe sollen protokolliert werden: Wer hat wann welches Feld von welchem auf welchen Wert geändert?
Protokolliert werden sollen `loanDate`, `expectedReturn` und `returnDate`.

## Tipps

- Dafür gibt es ein fertiges CAP-Plugin: `npm add @cap-js/change-tracking`
- Felder, die protokolliert werden sollen, bekommen die Annotation `@changelog`
- Eigene Datei `srv/annotations/AdminService/changes.cds` anlegen und in `srv/annotations.cds` eintragen

## Testen

- `cds watch` neu starten (neues Plugin)
- In der Admin App eine Ausleihe bearbeiten, z. B. `returnDate` setzen, und speichern
- Auf der Object Page erscheint ein neuer Abschnitt mit dem Änderungsverlauf
