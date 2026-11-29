# hva er dette

Websider for godlia og trasop skolers musikkorps.

nettsiden genereres statisk med hugo basert på markdown-filer og et eget malsett.

struktur:

- @content/ all tekst som vises på nettsidene, normalt er dette eneste sted man trenger endre
- @static/ andre filer som trengs for nettsidene, for det meste bilder, noen pdf-filer av historisk interesse, trenger normalt ikke gjøre noe her
- @themes/ mal-filer for hugo. Viktig: Ikke rør dette!
- @public/ genererte filer ved lokal testing, se bort fra denne
- @README.md dokumentasjon av struktur i kataloger, samt struktur i markdown-filene som ligger i content
- @schema.sql SQL-skjema for registrering av nye medlemmer, er ikke i bruk, se bort fra denne
- @config.ymal hugo-konfigurasjon

