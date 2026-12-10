# Everything they carry that wears out loses a quarter of its durability (down to 0 at most: then it breaks the next
# time it's used). An elytra is spared (they might be flying), and so are another modifier's items. Nothing to wear
# out: weakness instead
scoreboard players set #worn daisukes.trivia 0
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.0"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.1"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.2"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.3"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.4"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.5"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.6"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.7"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.8"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.9"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.10"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.11"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.12"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.13"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.14"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.15"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.16"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.17"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.18"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.19"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.20"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.21"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.22"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.23"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.24"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.25"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.26"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.27"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.28"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.29"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.30"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.31"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.32"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.33"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.34"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "container.35"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "weapon.offhand"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "armor.head"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "armor.chest"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "armor.legs"}
function daisukes:modifiers/trivia/punish/wear_slot {s: "armor.feet"}
execute if score #worn daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/weakness
playsound minecraft:entity.item.break player @a ~ ~ ~ 0.8 1
