# Trivia: cada estona, una pregunta sobre Minecraft en un dialeg que no es pot tancar. Si falla (o no contesta a temps),
# un castig que va amb la pregunta. Incompatible amb Arrow Rush: amb el dialeg obert no es poden premer les tecles
data modify storage daisukes:registry modifiers append value "trivia"
data modify storage daisukes:texts map.trivia set value {"text": "Trivia", "color": "#6EC6FF", "bold": true}
data modify storage daisukes:texts desc.trivia set value "Every so often a Minecraft question pops up and won't go away until you pick one of four answers. Get it wrong or run out of time and something bad happens, depending on the question."

data modify storage daisukes:registry incompatible.trivia set value ["arrow_rush"]
