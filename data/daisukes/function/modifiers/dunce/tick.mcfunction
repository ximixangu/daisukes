# Every 5 ticks, the elder guardian's face on every player's screen
scoreboard players add #timer daisukes.dunce 1
execute if score #timer daisukes.dunce matches 5.. run function daisukes:modifiers/dunce/stare
