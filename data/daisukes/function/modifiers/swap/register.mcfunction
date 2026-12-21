# Swap: every 20 s the players trade places in random pairs, and whoever is left over (alone, or the odd one out)
# trades places with a mob nearby
data modify storage daisukes:registry modifiers append value "swap"
data modify storage daisukes:texts map.swap set value {text: "Swap", color: "#3DDC97", bold: true}
data modify storage daisukes:texts desc.swap set value "You keep swapping places with another player, or a nearby mob if nobody's free."
# Anchored: the chain yanks you straight back, and whoever took your place drops from the air. Katamari: a giant
# swapped into a cave or a tunnel would suffocate. jeb_: a swap takes you away from every jeb_ and TNT drops
data modify storage daisukes:registry incompatible.swap set value ["anchor", "katamari", "jeb"]
