# Their whole hotbar and their off hand go flying around them, and nobody can pick any of it up for 3 s. With nothing
# to throw: weakness instead
scoreboard players set #thrown daisukes.trivia 0
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.0", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.1", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.2", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.3", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.4", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.5", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.6", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.7", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "hotbar.8", v: 300}
function daisukes:modifiers/trivia/punish/throw {s: "weapon.offhand", v: 300}
execute if score #thrown daisukes.trivia matches 0 run function daisukes:modifiers/trivia/punish/weakness
