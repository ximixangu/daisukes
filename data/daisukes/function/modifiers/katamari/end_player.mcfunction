# As each online player when it ends, where they are: back to normal size, deflating. If they're in the air at that
# moment, they keep their size's safe fall distance until they land (landed), so the drop doesn't hurt
execute unless score @s daisukes.km_s matches 101.. run return run function daisukes:modifiers/katamari/attr/clear
playsound minecraft:entity.puffer_fish.blow_out player @a ~ ~ ~ 0.8 0.8
execute unless predicate daisukes:katamari/on_ground run function daisukes:modifiers/katamari/grace
function daisukes:modifiers/katamari/attr/clear
