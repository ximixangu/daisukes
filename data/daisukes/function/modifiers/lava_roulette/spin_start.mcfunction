# The roulette starts: 10 pointer steps, slower each time (1 tick from the 1st to the 2nd, 2 from the 2nd to the 3rd...)
scoreboard players set #phase daisukes.lava 1
scoreboard players set #gap daisukes.lava 0
scoreboard players set #wait daisukes.lava 0

# One note per step: a rising G pentatonic scale (G A B D E, G A B D E)
data modify storage daisukes:lava notes set value [{p: 0.529732}, {p: 0.594604}, {p: 0.667420}, {p: 0.793701}, {p: 0.890899}, {p: 1.059463}, {p: 1.189207}, {p: 1.334840}, {p: 1.587401}, {p: 1.781797}]

bossbar set daisukes:lava name {text: "Floor is Lava", color: "#FFB347", bold: true}
bossbar set daisukes:lava color yellow
bossbar set daisukes:lava style notched_10
bossbar set daisukes:lava max 10
bossbar set daisukes:lava value 0
bossbar set daisukes:lava players @a
bossbar set daisukes:lava visible true
