data modify storage daisukes:registry modifiers append value "anchor"
data modify storage daisukes:texts map.anchor set value {text: "Anchored", color: "#6FA8DC", bold: true}
data modify storage daisukes:texts desc.anchor set value "Anchors chain players in mid-air. Drop the item that glows in your inventory to break the chain."

# Outer Space gravity and the jumps and flights of Balloon Boy and Icarus clash with being chained in the air. Hot
# Potato is passed by hitting and Orbital's orbs must be hit (the purple one kills): the chained player can't hit
data modify storage daisukes:registry incompatible.anchor set value ["space", "balloon", "icarus", "hot_potato", "orbital"]
