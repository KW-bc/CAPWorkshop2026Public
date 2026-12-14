# Bonus: Externe API einbinden

Kunden könnten aus einem SAP-System kommen. Dafür binden wir die Struktur der API **API_BUSINESS_PARTNER** (SAP S/4HANA Cloud) in unser Projekt ein.

Ziel ist nur, die Struktur der API ins Projekt zu holen. Ein echter Aufruf ist nicht nötig.

## Schritte

1. Im SAP Business Accelerator Hub (https://api.sap.com) nach „Business Partner (A2X)“ suchen
2. Unter „API Specification“ die **EDMX**-Datei herunterladen und in den Projekt-Root legen
3. Importieren: `cds import API_BUSINESS_PARTNER.edmx --as cds`

## Prüfen

- In `srv/external/` liegen `API_BUSINESS_PARTNER.cds` und `.edmx`
- In der `package.json` steht unter `cds.requires` ein neuer Eintrag `API_BUSINESS_PARTNER`
- `cds watch` startet weiterhin ohne Fehler

## Hinweis

Für echte Aufrufe bräuchte man einen API Key aus dem Business Accelerator Hub (Login nötig). API Keys gehören nie ins Repo, also nicht in die `package.json` schreiben.
