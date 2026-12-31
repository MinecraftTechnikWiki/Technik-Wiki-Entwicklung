# Zeichen für Operator festlegen
data modify storage zahlenrechner:daten operator set value "^"

# Berechnung vorbereiten
scoreboard players operation .ergebnis zahlenrechner = .zahl1 zahlenrechner
scoreboard players operation .schritte zahlenrechner = .zahl2 zahlenrechner
scoreboard players remove .schritte zahlenrechner 1

# Ausrechnen
function zahlenrechner:ausrechnen/v1_pot_schritt

# Ergebnis zurückgeben
execute store result storage zahlenrechner:daten ergebnis int 100 run scoreboard players get .ergebnis zahlenrechner