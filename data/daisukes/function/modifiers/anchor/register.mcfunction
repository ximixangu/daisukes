data modify storage daisukes:registry modifiers append value "anchor"
data modify storage daisukes:texts map.anchor set value {text: "Anchored", color: "#6FA8DC", bold: true}
data modify storage daisukes:texts desc.anchor set value "Every so often an anchor slams down next to a player and chains them in the air: they can't break, build or hit, but they can still get hurt. Drop the item that glows in your hotbar (or inventory) to break a link; a friend's glowing item breaks two. More links as time goes on."

# Outer Space gravity and the jumps and flights of Balloon Boy and Icarus clash with being chained in the air. Hot Potato 2
# is passed by hitting and Orbital's orbs must be hit (the purple one kills): the chained player can't hit
data modify storage daisukes:registry incompatible.anchor set value ["moon", "balloon", "icarus", "hot_potato", "orbital"]
