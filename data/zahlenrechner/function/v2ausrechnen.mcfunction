# Daten aus dem Dialog auslesen und in Datenspeicher und Punkte-Ziel eintragen
$data modify storage zahlenrechner:daten zahl1 set value $(zahl1)
$data modify storage zahlenrechner:daten zahl2 set value $(zahl2)

$scoreboard players set .operator zahlenrechner $(operator)

# Standardmäßig die Zahlen mit 100 multiplizieren, damit auch die Nachkommastellen berechnet werden.
# Bei der Potenz (6) führt dies zu unerwünschtem Verhalten, deshalb ohne Multiplikation in das Punkte-Ziel übertragen.
# Bei der Division (4) darf die Multiplikation nur bei der ersten Zahl geschehen.
execute unless score .operator zahlenrechner matches 6 store result score .zahl1 zahlenrechner run data get storage zahlenrechner:daten zahl1 100
execute unless score .operator zahlenrechner matches 6 unless score .operator zahlenrechner matches 4 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 100
execute if score .operator zahlenrechner matches 6 store result score .zahl1 zahlenrechner run data get storage zahlenrechner:daten zahl1 1
execute if score .operator zahlenrechner matches 6 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 1
execute if score .operator zahlenrechner matches 4 store result score .zahl2 zahlenrechner run data get storage zahlenrechner:daten zahl2 1
scoreboard players set .ergebnis zahlenrechner 0

# == Operatoren ==
# 1: + Plus"
# 2: - Minus
# 3: * Mal
# 4: / Geteil
# 5: % Modulo
# 6: ^ Potenz
# 7: √ Wurzel ziehen

# Zahlen basierend auf dem Operator ausrechnen
execute if score .operator zahlenrechner matches 1 run function zahlenrechner:ausrechnen/v2add
execute if score .operator zahlenrechner matches 2 run function zahlenrechner:ausrechnen/v2sub
execute if score .operator zahlenrechner matches 3 run function zahlenrechner:ausrechnen/v2mul
execute if score .operator zahlenrechner matches 4 run function zahlenrechner:ausrechnen/v2div
execute if score .operator zahlenrechner matches 5 run function zahlenrechner:ausrechnen/v2mod
execute if score .operator zahlenrechner matches 6 run function zahlenrechner:ausrechnen/v2pot
execute if score .operator zahlenrechner matches 7 run function zahlenrechner:ausrechnen/v2wurzel

# Falls nötig, dass ergebnis wieder durch 100 teilen und mit 2 Kommastellen anzeigen
function zahlenrechner:v2ergebnis_finalisieren

# Ergebnis ausgeben
function zahlenrechner:v2ausgabe with storage zahlenrechner:daten
