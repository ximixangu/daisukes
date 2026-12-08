# Curse of the Blind (like the curse in The Binding of Isaac): every item you carry (and those on the ground nearby)
# looks like a structure void. They work the same; hover over them to know what they are
data modify storage daisukes:registry modifiers append value "curse_blind"
data modify storage daisukes:texts map.curse_blind set value {text: "Curse of the Blind", color: "dark_purple", bold: true}
data modify storage daisukes:texts desc.curse_blind set value "Every item you carry (and every item lying near you) looks like a Structure Void. They still work as usual: hover over one to see what it really is."
# Sleight of Hand also changes how items look (item_model) and undoes it later: they would clash
data modify storage daisukes:registry incompatible.curse_blind set value ["hotbar_shift"]
