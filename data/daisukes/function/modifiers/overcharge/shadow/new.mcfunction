# As a rideable network mob: a shadow (marker with its id) that follows it every tick. Born at the mob (from track the
# position is the player's: born there, it stayed alone and made a pulse at their feet)
scoreboard players operation #t daisukes.oc = @s daisukes.oc_id
execute at @s summon minecraft:marker run function daisukes:modifiers/overcharge/shadow/setup
