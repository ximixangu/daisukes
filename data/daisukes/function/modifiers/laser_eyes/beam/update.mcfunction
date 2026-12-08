# As a player: their two lasers (block_display) in place, rotated like them and stretched to where the beam hits.
# So they don't see them: the entity is 4.5 blocks BEHIND the eyes and its culling box (width/height) is small. The game
# only draws an entity if that box is in the field of view, and in first person it's always behind them, even when the
# client lags turning fast (up to FOV 90). Others, and themselves in F5 (front view), do have it in front
scoreboard players set #found daisukes.le 0
execute anchored eyes positioned ^ ^ ^-4.5 as @e[type=minecraft:block_display,tag=daisukes.le_beam,distance=..30] if score @s daisukes.le_id = #me daisukes.le run function daisukes:modifiers/laser_eyes/beam/aim
execute unless score #found daisukes.le matches 2 run function daisukes:modifiers/laser_eyes/beam/new

# Length: from the face (0.25 in front of the eyes) to the hit point, in eighths. Only stretched if it changed
scoreboard players operation #blen daisukes.le = #dist daisukes.le
scoreboard players remove #blen daisukes.le 2
execute if score #blen daisukes.le matches ..0 run scoreboard players set #blen daisukes.le 1
execute unless score @s daisukes.le_len = #blen daisukes.le run function daisukes:modifiers/laser_eyes/beam/stretch
