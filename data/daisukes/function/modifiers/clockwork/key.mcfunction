# As the player, at their feet: their key (if they have none, or more than one, a new one; in the intro, when the
# clocks arrive)
scoreboard players operation #tg daisukes.cw = @s daisukes.cw
execute as @e[type=minecraft:item_display,tag=daisukes.cw_key] if score @s daisukes.cw = #tg daisukes.cw run tag @s add daisukes.cw_mine
execute store result score #n daisukes.cw if entity @e[type=minecraft:item_display,tag=daisukes.cw_mine]
execute unless score #n daisukes.cw matches 1 if score #intro daisukes.cw matches ..8 run function daisukes:modifiers/clockwork/new_key
# Unwinding: one step back every few ticks (slower the less winding is left), with a tick
scoreboard players set #idur daisukes.cw 2
execute if score @s daisukes.cw_h matches ..0 if score @s daisukes.cw_t matches ..3 unless entity @s[tag=daisukes.cw_wound] run function daisukes:modifiers/clockwork/unwind
tag @s remove daisukes.cw_wound
# It follows: standing, on the back (a bit behind: it can't be seen looking down); swimming, crawling or gliding,
# above the back and pointing down
execute positioned ~ ~1.1 ~ unless entity @s[dx=0,dy=0,dz=0] positioned as @s run function daisukes:modifiers/clockwork/follow_low
execute positioned ~ ~1.1 ~ if entity @s[dx=0,dy=0,dz=0] positioned as @s anchored eyes positioned ^ ^ ^ rotated ~ 0 positioned ^ ^-0.35 ^-0.38 as @e[type=minecraft:item_display,tag=daisukes.cw_mine] run tp @s ~ ~ ~ ~ 0
# If it turned, the key shows the new step
scoreboard players operation #pk daisukes.cw = @s daisukes.cw_k
execute as @e[type=minecraft:item_display,tag=daisukes.cw_mine] unless score @s daisukes.cw_k = #pk daisukes.cw run function daisukes:modifiers/clockwork/step
# Free: sparks; little winding: smoke
scoreboard players operation #q daisukes.cw = #now daisukes.cw
scoreboard players operation #q daisukes.cw += @s daisukes.cw
scoreboard players operation #q daisukes.cw %= #10 daisukes.cw
execute if score #q daisukes.cw matches 0 if score @s daisukes.cw_h matches 1.. as @e[type=minecraft:item_display,tag=daisukes.cw_mine] at @s run particle minecraft:wax_on ~ ~ ~ 0.15 0.15 0.15 0 1 normal @a
tag @e[type=minecraft:item_display,tag=daisukes.cw_mine] remove daisukes.cw_mine
