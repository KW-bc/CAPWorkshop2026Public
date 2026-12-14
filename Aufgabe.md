# Aufgabe 3: AdminService absichern

Den CustomerService haben wir gemeinsam abgesichert: Nur angemeldete Benutzer dürfen zugreifen.

Sichern Sie jetzt den AdminService ab: Nur Benutzer mit der Rolle `admin` dürfen zugreifen.

- Halten Sie sich an unsere Ordnerstruktur: `srv/annotations/<Service>/auth.cds`

## Testen

```sh
cds watch --profile hybrid
```

| User  | Passwort | Rolle   |
| ----- | -------- | ------- |
| alice | admin    | admin   |
| bob   | user     | (keine) |

Testen Sie über [test/http/AdminService.http](test/http/AdminService.http) oder im Browser.
