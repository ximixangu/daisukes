# As a player who just returned: health goes back to T, what they had when leaving the echo. Players' health can't be
# set directly: to go up they heal fully and max health cut to T for a moment stops it there (or, to go down, makes
# it drop). All x10000: T, H (now) and M (max now)
execute store result score #t daisukes.ek run data get storage daisukes:ekko cur.hp 10000
execute store result score #h daisukes.ek run data get entity @s Health 10000
execute store result score #m daisukes.ek run attribute @s minecraft:max_health get 10000
scoreboard players operation #d daisukes.ek = #t daisukes.ek
scoreboard players operation #d daisukes.ek -= #h daisukes.ek
# Almost the same (less than a hundredth): nothing
execute if score #d daisukes.ek matches -100..100 run return 0
execute if score #d daisukes.ek matches 1.. run function daisukes:modifiers/ekko/health/up
execute if score #d daisukes.ek matches ..-1 run playsound minecraft:block.respawn_anchor.deplete player @s ~ ~ ~ 0.4 1.5
# If T reaches the current max, healing fully already gets there
execute if score #t daisukes.ek < #m daisukes.ek run function daisukes:modifiers/ekko/health/cap
