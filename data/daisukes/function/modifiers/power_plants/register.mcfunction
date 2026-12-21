# Power Plants: creepers are plants. Creeper sprouts come up around each player, rooted and harmless, which grow
# and, when they reach a creeper's size (14 s), uproot themselves and come for them. They never stop growing: the
# bigger, the slower and the bigger the blast. Each blast scatters gunpowder, and grains left on the ground take root
data modify storage daisukes:registry modifiers append value "power_plants"
data modify storage daisukes:texts map.power_plants set value {text: "Power Plants", color: "#6CC04A", bold: true}
data modify storage daisukes:texts desc.power_plants set value "Creepers sprout from the ground. Hit them early: the more they grow, the bigger they blow."
# Soul Escape: every sprout you pull up releases souls that explode, and here you pull up dozens. Contagion: to pull
# up sprouts you have to get close, and being within 10 blocks of a mob infects you
data modify storage daisukes:registry incompatible.power_plants set value ["soul_escape", "contagion"]
