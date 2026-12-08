# As the cursor, at the center of the block looked at now. If it's the same as before (and already saved), nothing
execute if entity @s[distance=..0.01] if score @s daisukes.earth_k matches 1.. run return 0
tp @s ~ ~ ~
scoreboard players set @s daisukes.earth_k 0
execute if block ~ ~ ~ #daisukes:living_earth/usable run return 0
scoreboard players set @s daisukes.earth_k 1
# Saved in the vault (as it is), in case they break it
scoreboard players operation #v daisukes.earth = #slot daisukes.earth
function daisukes:modifiers/living_earth/vault_xyz
function daisukes:modifiers/living_earth/snap with storage daisukes:earth v
