# Slimey: tots els blocs fan com un bloc de slime. Qui cau de 2 blocs o mes rebota cap amunt, encara que s'ajupi o
# salti, i cap caiguda no fa mal
data modify storage daisukes:registry modifiers append value "slimey"
data modify storage daisukes:texts map.slimey set value {"text": "Slimey", "color": "#7FCC5C", "bold": true}
data modify storage daisukes:texts desc.slimey set value "Every block acts like a slime block: fall 2 blocks or more and you bounce right back up, and neither sneaking nor jumping stops it. Falls never hurt."
# Jump King tambe empeny amb la ranura de la cadira i t'estampa en caure. Balloon Boy i Vertigo viuen del mal de
# caiguda, que aqui no n'hi ha. Amb Chocoflaked cada rebot enfonsaria el forat una mica mes, sense fi
data modify storage daisukes:registry incompatible.slimey set value ["jump_king", "balloon", "vertigo", "heavy"]
