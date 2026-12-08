data modify storage daisukes:registry modifiers append value "overheat"
data modify storage daisukes:texts map.overheat set value {text: "Overheat", color: "#FF6A3D", bold: true}
data modify storage daisukes:texts desc.overheat set value "You keep heating up, and only water cools you down. If your heat bar fills up (16 s) you burn, 1 heart per second, until you get into water. In the Nether, bring a cauldron and a water bucket."

# Alyra's Curse makes water hurt, and water is the only thing that cools you
data modify storage daisukes:registry incompatible.overheat set value ["alyra"]
