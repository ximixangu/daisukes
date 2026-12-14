data modify storage daisukes:registry modifiers append value "broken_legs"
data modify storage daisukes:texts map.broken_legs set value {text: "Broken Legs", color: "gray", bold: true}
data modify storage daisukes:texts desc.broken_legs set value "You can't jump at all. Stairs, slabs, ladders and water are your friends."
# Laser Limbo's low lasers must be jumped
data modify storage daisukes:registry incompatible.broken_legs set value ["laser_limbo"]
