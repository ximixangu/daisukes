# Trivia: every so often, a Minecraft question in a dialog that can't be closed. Get it wrong (or don't answer in time)
# and you get the punishment that goes with the question
data modify storage daisukes:registry modifiers append value "trivia"
data modify storage daisukes:texts map.trivia set value {text: "Trivia", color: "#6EC6FF", bold: true}
data modify storage daisukes:texts desc.trivia set value "Minecraft questions pop up against the clock. Get one wrong and you're punished."
# Arrow Rush: with the dialog open, its keys can't be pressed
data modify storage daisukes:registry incompatible.trivia set value ["arrow_rush"]
