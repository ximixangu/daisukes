# Intro: roulette and floating hotbar
execute if score #intro daisukes.shift matches 1 run return run function daisukes:modifiers/hotbar_shift/intro/tick

# Deaths: what was kept aside drops where they died
execute as @a[scores={daisukes.shift_dead=1..}] run function daisukes:modifiers/hotbar_shift/died
# Illusion of each living player (not in creative or spectator)
execute as @e[type=player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/hotbar_shift/player
execute as @e[type=player,gamemode=!survival,gamemode=!adventure] if predicate daisukes:hotbar_shift/marked run function daisukes:modifiers/hotbar_shift/recover

# Thrown or dropped disguised items, and the mount's inventory (donkey, chest boat...)
execute at @a as @e[type=item,distance=..8] if items entity @s contents *[custom_data~{daisukes_shift:{}}] run function daisukes:modifiers/hotbar_shift/drop
execute at @a as @e[type=item,distance=..8] if items entity @s contents *[bundle_contents] run function daisukes:modifiers/hotbar_shift/drop_bag
execute as @e[type=player] on vehicle if items entity @s container.* *[custom_data~{daisukes_shift:{}}] run function daisukes:modifiers/hotbar_shift/fix_items {src:"entity @s"}
execute as @e[type=player] on vehicle if items entity @s horse.* *[custom_data~{daisukes_shift:{}}] run function daisukes:modifiers/hotbar_shift/fix_items {src:"entity @s"}

bossbar set daisukes:shift players @a
