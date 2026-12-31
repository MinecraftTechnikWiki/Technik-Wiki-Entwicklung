
# Ergebnis durch 100 teilen, um das Komma wieder an die richtige Stelle zu rücken
execute store result storage zahlenrechner:daten ergebnis double 0.01 run data get storage zahlenrechner:daten ergebnis
execute if score .operator zahlenrechner matches 3 store result storage zahlenrechner:daten ergebnis double 0.01 run data get storage zahlenrechner:daten ergebnis
