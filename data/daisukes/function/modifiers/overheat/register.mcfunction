data modify storage daisukes:registry modifiers append value "overheat"
data modify storage daisukes:texts map.overheat set value {text: "Overheat", color: "#FF6A3D", bold: true}
data modify storage daisukes:texts desc.overheat set value "You heat up until you burn. Only water cools you down (use a cauldron in the Nether)."

# Alyra's Curse makes water hurt, and water is the only thing that cools you
data modify storage daisukes:registry incompatible.overheat set value ["alyra"]
