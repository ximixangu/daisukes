# As a player who died, rejoined or is a spectator: their echo fades (no return) and anything pending is undone (the
# cut max health and the fall protection)
scoreboard players set @s daisukes.ek_dead 0
scoreboard players set @s daisukes.ek_left 0
execute if score @s daisukes.ek_t matches 1.. run function daisukes:modifiers/ekko/cancel
scoreboard players set @s[scores={daisukes.ek_hp=1..}] daisukes.ek_hp 0
execute if entity @s[tag=daisukes.ek_cap] run function daisukes:modifiers/ekko/health/release
execute if entity @s[tag=daisukes.ek_fall] run function daisukes:modifiers/ekko/grace/end
# If Shift is held, it doesn't count until pressed again
execute if predicate daisukes:ekko/sneak run tag @s add daisukes.ek_held
