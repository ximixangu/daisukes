# Com al jugador de l'onada: un zombi (member) i el seguent, fins a #count
function daisukes:modifiers/zombie_tsunami/wave/member
scoreboard players remove #count daisukes.zt 1
execute if score #count daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/members
