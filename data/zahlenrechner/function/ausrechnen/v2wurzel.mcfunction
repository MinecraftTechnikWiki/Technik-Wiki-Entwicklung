# Zeichen für Operator festlegen
data modify storage zahlenrechner:daten operator set value "√"

# Fehlermeldungen einbauen
execute if score .zahl1 zahlenrechner matches ..-0 run data modify storage zahlenrechner:daten ergebnis set value 0
return fail

# Berechnung vorbereiten
scoreboard players operation .wurzel_x zahlenrechner = .zahl1 zahlenrechner
scoreboard players operation .wurzel_a zahlenrechner = .zahl1 zahlenrechner

# Ausrechnen
function zahlenrechner:ausrechnen/v2wurzel_schritt

# Ergebnis zurückgeben
scoreboard players operation .ergebnis zahlenrechner = .wurzel_x zahlenrechner
execute store result storage zahlenrechner:daten ergebnis float 10 run scoreboard players get .ergebnis zahlenrechner