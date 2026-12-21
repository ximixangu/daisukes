data modify storage daisukes:registry modifiers append value "ender_step"
data modify storage daisukes:texts map.ender_step set value {text: "Ender Step", color: "#C77DFF", bold: true}
data modify storage daisukes:texts desc.ender_step set value "Each step teleports you past the next block, and jumping teleports you up."

# Broken Legs depends on jumping (here jumping is a TP), Supersonic would be too fast and Hush wouldn't hear the
# skipped blocks or the jumps
data modify storage daisukes:registry incompatible.ender_step set value ["broken_legs", "sonic", "hush"]
