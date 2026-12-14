data modify storage daisukes:registry modifiers append value "sleight"
data modify storage daisukes:texts map.sleight set value {text: "Sleight of Hand", color: "light_purple", bold: true}
data modify storage daisukes:texts desc.sleight set value "Your hotbar is shifted: the item you select is only for show, and what you really hold and use is the one a few slots to the side. The number and the direction come up at the top when it starts."

# Can't come up with the other modifiers that move the hotbar or the hand
data modify storage daisukes:registry incompatible.sleight set value ["hotkey", "slippery"]
