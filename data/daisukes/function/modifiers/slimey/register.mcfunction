# Slimey: every block acts like a slime block. Whoever falls 2 blocks or more bounces back up, even sneaking or jumping,
# and no fall hurts. And every mob except slimes has Oozing: it releases two slimes when it dies
data modify storage daisukes:registry modifiers append value "slimey"
data modify storage daisukes:texts map.slimey set value {text: "Slimey", color: "#7FCC5C", bold: true}
data modify storage daisukes:texts desc.slimey set value "Every block acts like a slime block: fall 2 blocks or more and you bounce right back up, and neither sneaking nor jumping stops it. Falls never hurt. Every mob except slimes has Oozing: it releases two slimes when it dies."
# Jump King also pushes with the saddle slot and splats you on landing. Balloon Boy and Vertigo live off fall damage,
# which doesn't exist here. With Heavy Weight every bounce would sink the hole a bit more, endlessly. In Zombie Tsunami
# and Power Plants you kill whole waves and pull up dozens of sprouts, and each one would release two slimes
data modify storage daisukes:registry incompatible.slimey set value ["jump_king", "balloon", "vertigo", "heavy", "zombie_tsunami", "power_plants"]
