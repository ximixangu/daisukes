# The modifier's own clock (only advances while it's active)
scoreboard players add #now daisukes.ice_run 1
scoreboard players operation #break_at daisukes.ice_run = #now daisukes.ice_run
scoreboard players operation #break_at daisukes.ice_run += #delay daisukes.ice_run
scoreboard players operation #retry_at daisukes.ice_run = #now daisukes.ice_run
scoreboard players add #retry_at daisukes.ice_run 20

# Ice under every living player touching the ground (not the dead: their items drop there)
execute as @e[type=minecraft:player,gamemode=!spectator] at @s if predicate daisukes:on_ground run function daisukes:modifiers/ice_run/check_floor

# Break the trail blocks that are due
execute if data storage daisukes:ice_run trail[0] run function daisukes:modifiers/ice_run/break_due
