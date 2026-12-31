# Dialog für die Ausgabe. Die Variablen werden von Makros gesetzt.
$dialog show @s { \
  "type": "minecraft:multi_action", \
  "title": "Rechner", \
  "external_title": "Zahlenrechner öffnen", \
  "can_close_with_escape": true, \
  "body": [ \
    { \
      "type": "minecraft:plain_message", \
      "contents": [ \
        "Rechnung: $(zahl1) $(operator) $(zahl2) = $(ergebnis)" \
      ] \
    } \
  ], \
  "actions": [ \
    { \
      "label": { \
        "text": "Schließen" \
      } \
    } \
  ] \
}