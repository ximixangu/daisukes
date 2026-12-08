# Zombie Tsunami: tempesta sense fi i l'horda que arriba per onades, cada una mes gran que l'anterior. Abans de cada
# onada se senten els gemecs d'on vindra. Corren mes que tu caminant i et troben a tot arreu, tambe al Nether
# (porquins zombificats enfadats) i a l'End. Quan s'acaba, es marceixen
data modify storage daisukes:registry modifiers append value "zombie_tsunami"
data modify storage daisukes:texts map.zombie_tsunami set value {"text": "Zombie Tsunami", "color": "green", "bold": true}
data modify storage daisukes:texts desc.zombie_tsunami set value "Endless thunderstorm. The horde comes in waves, each one bigger than the last: the groaning tells you where the next one will hit. They're faster than you walk and they always find you, in the Nether and the End too. When it ends, they wither away."
# Covid-26: amb l'horda a sobre mai estas a mes de 10 blocs d'un mob, i el wither no para de pujar. Soul Escape: cada
# zombi que mates allibera animes que esclaten, i aqui n'has de matar onades senceres
data modify storage daisukes:registry incompatible.zombie_tsunami set value ["covid", "soul_escape"]
