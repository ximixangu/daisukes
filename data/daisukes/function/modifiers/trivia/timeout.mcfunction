# Com al jugador que no ha contestat a temps: el dialeg es tanca i compta com si hagues fallat
dialog clear @s
playsound minecraft:entity.villager.no master @s ~ ~ ~ 0.8 1
data modify storage daisukes:trivia m.head set value "⌛ Time's up!"
execute store result storage daisukes:trivia m.q int 1 run scoreboard players get @s daisukes.trivia_q
function daisukes:modifiers/trivia/load with storage daisukes:trivia m
function daisukes:modifiers/trivia/fail
