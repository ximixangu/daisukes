# Revealed: marked for 10 s. If it was hidden, a burst of light rising from the ground and a "ding"
execute unless score @s daisukes.bspot_fx matches 1.. run function daisukes:modifiers/blind_spot/reveal
scoreboard players set @s daisukes.bspot_fx 200
