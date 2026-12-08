# As a big player in the air when it ends: safe fall distance of their size, with a separate modifier
# (daisukes:katamari_land), until they land
scoreboard players operation #g daisukes.km = @s daisukes.km_s
scoreboard players remove #g daisukes.km 100
execute store result storage daisukes:katamari fx.v double 0.01 run scoreboard players get #g daisukes.km
function daisukes:modifiers/katamari/grace_add with storage daisukes:katamari fx
tag @s add daisukes.km_land
