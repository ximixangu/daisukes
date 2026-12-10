# All the food they carry rots: it turns into as much rotten flesh. Golden apples (and another modifier's items) are
# spared. Nothing to rot: hunger instead
scoreboard players set #rotten daisukes.trivia 0
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.0"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.1"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.2"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.3"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.4"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.5"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.6"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.7"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.8"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.9"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.10"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.11"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.12"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.13"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.14"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.15"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.16"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.17"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.18"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.19"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.20"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.21"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.22"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.23"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.24"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.25"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.26"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.27"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.28"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.29"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.30"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.31"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.32"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.33"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.34"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "container.35"}
function daisukes:modifiers/trivia/punish/rot_slot {s: "weapon.offhand"}
execute if score #rotten daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/hunger
playsound minecraft:entity.zombie.infect player @a ~ ~ ~ 1 0.8
