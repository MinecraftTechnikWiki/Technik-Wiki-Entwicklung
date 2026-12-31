# Punkte-Ziel für den Zahlenrechner erstellen
scoreboard objectives add zahlenrechner dummy

# die weichtigsten Variablen in das Punkte-Ziel einfügen
scoreboard players set .zahl1 zahlenrechner 0
scoreboard players set .zahl2 zahlenrechner 0
scoreboard players set .operator zahlenrechner 0

# Konstanten erstellen
scoreboard players set #2 zahlenrechner 2
scoreboard players set #100 zahlenrechner 100
scoreboard players set #10000 zahlenrechner 10000

# Datenspeicher für die Unterstützung von rationalen Zahlen initialisieren
data merge storage zahlenrechner:daten {zahl1: 0, zahl2: 0, operator: "", ergebnis: 0}

# Gegenstand zum Öffnen des Rechners verteilen
give @a[distance=..10] minecraft:stick[minecraft:lore=["Wähle den Stock aus","und führe einen Rechtsklick aus","um mit dem Zahlenrechner","verschiedene Rechenoperation","zu berechnen."],minecraft:custom_name={text:"Zahlenrechner",color:"dark_purple",bold:true},minecraft:custom_data={id:"zahlenrechner:v2starten"},minecraft:consumable={consume_seconds:0.05},minecraft:use_cooldown={seconds:0.5},minecraft:enchantment_glint_override=true]
