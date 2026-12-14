# Zombie Tsunami: an endless storm and the horde arriving in waves, each one bigger than the last. Before each wave,
# groans are heard from where it will come. They run faster than you walk and find you anywhere, the Nether too
# (angry zombified piglins) and the End. When it ends, they wither away
data modify storage daisukes:registry modifiers append value "zombie_tsunami"
data modify storage daisukes:texts map.zombie_tsunami set value {text: "Zombie Tsunami", color: "green", bold: true}
data modify storage daisukes:texts desc.zombie_tsunami set value "Endless thunderstorm. The horde comes in waves, each one bigger than the last: the groaning tells you where the next one will hit. They're faster than you walk and they always find you, in the Nether and the End too. When it ends, they wither away."
# Contagion: with the horde on top of you, you're never more than 10 blocks from a mob, and the wither never stops
# rising. Soul Escape: every zombie you kill releases souls that explode, and here you have to kill whole waves
data modify storage daisukes:registry incompatible.zombie_tsunami set value ["contagion", "soul_escape"]
