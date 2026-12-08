# As a player, every second. Each block they mined (mined/count) gives #mine mass
scoreboard players set #mn daisukes.km 0
function daisukes:modifiers/katamari/mined/count
scoreboard players operation #mn daisukes.km *= #mine daisukes.km
scoreboard players operation @s daisukes.km_mass += #mn daisukes.km

# Is their size the right one? It can be lost on respawn, leaving the End or if something touches their attributes
execute store result score #a daisukes.km run attribute @s minecraft:scale modifier value get daisukes:katamari 100
scoreboard players operation #a daisukes.km -= @s daisukes.km_s
scoreboard players add #a daisukes.km 100
execute unless score #a daisukes.km matches -1..1 run function daisukes:modifiers/katamari/size
