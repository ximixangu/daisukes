data modify storage daisukes:registry modifiers append value "lava_roulette"
data modify storage daisukes:texts map.lava_roulette set value {text: "Lava Roulette", color: "#FF7A1A", bold: true}
data modify storage daisukes:texts desc.lava_roulette set value "A roulette keeps picking a block next to one of you. 3 s later every block of that type turns to lava for 12 s: stand on anything else."

# Hush (you can't move), Gorgun's Gaze (petrified) and Heisenberg (won't let you stand still) would leave you on the lava
# helpless, and Ice Run turns everything you step on into ice
data modify storage daisukes:registry incompatible.lava_roulette set value ["hush", "gorguns_gaze", "heisenberg", "ice_run"]
