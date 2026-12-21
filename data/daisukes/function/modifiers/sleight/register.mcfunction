data modify storage daisukes:registry modifiers append value "sleight"
data modify storage daisukes:texts map.sleight set value {text: "Sleight of Hand", color: "light_purple", bold: true}
data modify storage daisukes:texts desc.sleight set value "The item you select is only for show: you really use the one a few slots away."

# Can't come up with the other modifiers that move the hotbar or the hand
data modify storage daisukes:registry incompatible.sleight set value ["hotkey", "slippery"]
