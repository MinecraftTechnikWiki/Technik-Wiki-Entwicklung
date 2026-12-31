
# Die aktuelle Zahl im vorläufigen Ergebnis wird mit der ersten Zahl multipliziert
scoreboard players operation .ergebnis zahlenrechner *= .zahl1 zahlenrechner

# Danach wird der Rundenzähler um eins gesenkt und gegebenenfalls dieser Schritt erneut ausgeführt.
scoreboard players remove .schritte zahlenrechner 1
execute if score .schritte zahlenrechner matches 1.. run function zahlenrechner:ausrechnen/v1_pot_schritt
