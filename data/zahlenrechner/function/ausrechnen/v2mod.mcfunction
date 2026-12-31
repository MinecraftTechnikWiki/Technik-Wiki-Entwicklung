# Zeichen für Operator festlegen
data modify storage zahlenrechner:daten operator set value "%"

# Ausrechnen
scoreboard players operation .ergebnis zahlenrechner = .zahl1 zahlenrechner
scoreboard players operation .ergebnis zahlenrechner %= .zahl2 zahlenrechner

# Ergebnis zurückgeben
execute store result storage zahlenrechner:daten ergebnis int 1 run scoreboard players get .ergebnis zahlenrechner