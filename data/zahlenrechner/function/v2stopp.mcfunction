# Punkte-Ziel löschen
scoreboard objectives remove zahlenrechner

# Inhalt des Datenspeichers löschen
data remove storage zahlenrechner:daten zahl1
data remove storage zahlenrechner:daten zahl2
data remove storage zahlenrechner:daten operator
data remove storage zahlenrechner:daten ergebnis

# Gegenstand zum Öffnen des Rechners zurücknehmen
clear @a minecraft:stick[minecraft:custom_data={id:"zahlenrechner:v2starten"}]


# Falls der Stock auf den Boden geworfen wurde, wird ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{id:"zahlenrechner:v2starten"}] run kill @s
