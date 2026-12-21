data modify storage daisukes:registry modifiers append value "arrow_rush"
data modify storage daisukes:texts map.arrow_rush set value {text: "Arrow Rush", color: "#FFC53D", bold: true}
data modify storage daisukes:texts desc.arrow_rush set value "Key sequences pop up on screen. Press them in time or get shot."

# Backwards hurts when you press forward, and Arrow Rush keeps asking for ↑
data modify storage daisukes:registry incompatible.arrow_rush set value ["backwards"]
