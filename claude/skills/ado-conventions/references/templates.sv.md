# Mallar (svenska)

Instructions for Claude: replace every `{placeholder}`, and delete optional
sections that stay empty. Send Description and Acceptance Criteria as
Markdown. Don't use raw `<` or `>` in the text (see `ado-mcp.md`). Keep ADO
and SAFe terms in English (Epic, Feature, User Story, Acceptance Criteria).

## Epic

**Titel:** kort substantivfras som beskriver utfallet.

**Description:**

```markdown
## Hypotes

För {kunder} som {behov} är {lösningen} en {vad den är} som {värdet den ger}.
Till skillnad från {hur det görs i dag} {den viktigaste skillnaden}.

## Affärsutfall

- {mätbart utfall som investeringen ska ge}

## Ledande indikatorer

- {tidig signal på att vi är på rätt väg}

## Omfattning

**Ingår:** {vad som ingår}

**Ingår inte:** {vad som uttryckligen inte ingår}

## Icke-funktionella krav (valfritt)

- {prestanda, säkerhet, tillgänglighet, regelefterlevnad}
```

### Exempel

**Titel:** Självbetjäning för fakturatvister

```markdown
## Hypotes

För företagskunder som vill bestrida en faktura är självbetjäning för tvister
en funktion i kundportalen som ger dem svar snabbare. Till skillnad från i dag,
när tvister går via telefon och e-post till kundtjänst, kan kunden själv
registrera och följa sin tvist.

## Affärsutfall

- 40 % färre samtal till kundtjänst om fakturor inom ett år
- Tvister avgörs i genomsnitt inom 5 arbetsdagar

## Ledande indikatorer

- Andel tvister som registreras i portalen i stället för per telefon
- Antal tvister som krävde en följdfråga

## Omfattning

**Ingår:** registrering, bilagor, statusuppföljning, kundtjänstens vy.

**Ingår inte:** automatiska kreditfakturor, privatkunder.
```

## Feature

**Titel:** kort substantivfras som beskriver utfallet.

**Description:**

```markdown
## Nyttohypotes

Vi tror att {utfall} uppnås om {användare} når {resultat} med {denna
feature}.

## Beskrivning

{vad featuren gör, i några meningar}

## Ingår inte (valfritt)

- {vad som uttryckligen inte ingår}

## Acceptanskriterier

- [ ] {testbart påstående}
- [ ] {testbart påstående}
```

### Exempel

**Titel:** Bestrid faktura i kundportalen

```markdown
## Nyttohypotes

Vi tror att kortare ledtid för tvister uppnås om företagskunder själva kan
registrera en tvist i portalen.

## Beskrivning

En inloggad företagskund väljer en faktura, anger en orsak och kan bifoga
filer. Kundtjänst ser tvisten i sin kö och svarar i portalen.

## Acceptanskriterier

- [ ] Kunden kan välja en faktura och ange en orsak
- [ ] Tvisten syns i kundtjänstens kö inom en minut
- [ ] Kunden kan följa tvistens status i portalen
```

### Exempel: enabler (Value Area = Architectural)

**Titel:** Flytta fakturauppslag till betalleverantörens v3-API

```markdown
## Nyttohypotes

Vi tror att portalen kan visa fakturastatus tillförlitligt om fakturauppslagen
använder betalleverantörens v3-API innan v2 stängs i höst.

## Beskrivning

Ersätt alla v2-anrop i faktureringsintegrationen med v3 och ta bort
v2-klienten.

## Acceptanskriterier

- [ ] Inga anrop till v2-API:t finns kvar i produktionsloggarna under en vecka
- [ ] Fakturauppslag tar under 1 sekund vid 95:e percentilen
```

## User Story

**Titel:** kort fras som säger vad användaren kan göra.

**Description:**

```markdown
Som {roll} vill jag {förmåga} så att {nytta}.

## Ingår inte (valfritt)

- {vad som uttryckligen inte ingår}

## Anteckningar (valfritt)

{bakgrund, länkar}
```

**Acceptance Criteria** (eget fält):

```markdown
- [ ] {testbart påstående}
- [ ] {testbart påstående}
```

### Exempel

**Titel:** Kund kan bifoga kvitto till en tvist

**Description:**

```markdown
Som **företagskund** vill jag bifoga ett kvitto till min tvist så att
kundtjänst kan avgöra den utan att fråga mig om mer underlag.
```

**Acceptance Criteria:**

```markdown
- [ ] PDF- och JPG-filer kan bifogas
- [ ] Varje fil får vara högst 10 MB, och en större fil ger ett tydligt meddelande
- [ ] Kundtjänst kan öppna bilagan från tvisten
```
