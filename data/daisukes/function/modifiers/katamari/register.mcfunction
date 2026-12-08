# Katamari: each player slowly grows with what they mine, kill and crush walking. The bigger, the more they crush
# (plants, then treetops and weak enough mobs), the further they reach and the faster they go, but the less they fit
data modify storage daisukes:registry modifiers append value "katamari"
data modify storage daisukes:texts map.katamari set value {text: "Katamari", color: "#FF4FA3", bold: true}
data modify storage daisukes:texts desc.katamari set value "Everything you mine, kill or roll over makes you bigger. Once you're big enough, you flatten what you walk through: plants, then treetops, then any mob weak enough. Sneak to tiptoe."
# Snake: the tail goes square by square, and a big player covers several squares at once (they'd step on it by
# themselves)
data modify storage daisukes:registry incompatible.katamari set value ["snake"]
