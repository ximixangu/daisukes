data modify storage daisukes:registry modifiers append value "lava_roulette"
data modify storage daisukes:texts map.lava_roulette set value {text: "Lava Roulette", color: "#FF7A1A", bold: true}
data modify storage daisukes:texts desc.lava_roulette set value "A roulette picks a block near you, and all blocks of that type soon burn like lava."

# Hush (you can't move), Gorgun's Gaze (petrified) and Heisenberg (won't let you stand still) would leave you on the lava
# helpless, and Ice Run turns everything you step on into ice
data modify storage daisukes:registry incompatible.lava_roulette set value ["hush", "gorguns_gaze", "heisenberg", "ice_run"]
