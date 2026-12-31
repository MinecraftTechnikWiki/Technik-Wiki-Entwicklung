# Zeichen für Operator festlegen
data modify storage zahlenrechner:daten operator set value "/"

# Ausrechnen
scoreboard players operation .ergebnis zahlenrechner = .zahl1 zahlenrechner
scoreboard players operation .ergebnis zahlenrechner /= .zahl2 zahlenrechner

# Ergebnis zurückgeben
execute store result storage zahlenrechner:daten ergebnis float 1 run scoreboard players get .ergebnis zahlenrechner

# Fehlermeldungen einbauen
execute if score .zahl2 zahlenrechner matches 0 run data modify storage zahlenrechner:daten ergebnis set value 0
