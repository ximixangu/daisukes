# As a stuck player (a tunnel, a portal that left them inside rock, sand falling on them...): one step back. The mass
# stays: when there's room again, it grows again
scoreboard players operation #n daisukes.km = @s daisukes.km_s
scoreboard players operation #n daisukes.km *= #100 daisukes.km
scoreboard players operation #d daisukes.km = #step daisukes.km
scoreboard players add #d daisukes.km 100
scoreboard players operation #n daisukes.km /= #d daisukes.km
scoreboard players operation #m daisukes.km = @s daisukes.km_s
scoreboard players remove #m daisukes.km 1
scoreboard players operation #n daisukes.km < #m daisukes.km
scoreboard players operation #n daisukes.km > #100 daisukes.km
scoreboard players operation @s daisukes.km_s = #n daisukes.km
function daisukes:modifiers/katamari/size
playsound minecraft:entity.puffer_fish.blow_out player @a ~ ~ ~ 0.5 1.2
scoreboard players set @s daisukes.km_cd 10
