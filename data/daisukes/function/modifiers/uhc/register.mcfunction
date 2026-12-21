data modify storage daisukes:registry modifiers append value "uhc"
data modify storage daisukes:texts map.uhc set value {text: "UHC", color: "dark_red", bold: true}
data modify storage daisukes:texts desc.uhc set value "No natural regeneration. Golden apples and potions still heal."
# High Stress heals you fully after surviving, which defeats the point of UHC
data modify storage daisukes:registry incompatible.uhc set value ["high_stress"]
