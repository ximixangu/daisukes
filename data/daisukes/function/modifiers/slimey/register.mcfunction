# Slimey: every block acts like a slime block. Whoever falls 2 blocks or more bounces back up, even sneaking or jumping,
# and no fall hurts
data modify storage daisukes:registry modifiers append value "slimey"
data modify storage daisukes:texts map.slimey set value {text: "Slimey", color: "#7FCC5C", bold: true}
data modify storage daisukes:texts desc.slimey set value "Every block acts like a slime block: fall 2 blocks or more and you bounce right back up, and neither sneaking nor jumping stops it. Falls never hurt."
# Jump King also pushes with the saddle slot and splats you on landing. Balloon Boy and Vertigo live off fall damage,
# which doesn't exist here. With Chocoflaked every bounce would sink the hole a bit more, endlessly
data modify storage daisukes:registry incompatible.slimey set value ["jump_king", "balloon", "vertigo", "heavy"]
