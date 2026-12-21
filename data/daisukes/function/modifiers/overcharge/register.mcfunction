# Overcharge: mobs are overcharged. Nearby ones connect with electric beams that can't be crossed, and every mob that
# dies discharges the current into the ground around it: you need to be in the air
data modify storage daisukes:registry modifiers append value "overcharge"
data modify storage daisukes:texts map.overcharge set value {text: "Overcharge", color: "#6AB8FF", bold: true}
data modify storage daisukes:texts desc.overcharge set value "Electric beams link nearby mobs. When a mob dies, its charge hits the ground: jump!"
