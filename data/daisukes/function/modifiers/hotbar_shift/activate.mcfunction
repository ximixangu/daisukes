scoreboard objectives add daisukes.shift dummy
scoreboard objectives add daisukes.shift_uid dummy
scoreboard objectives add daisukes.shift_rot dummy
scoreboard objectives add daisukes.shift_dirty dummy
scoreboard objectives add daisukes.shift_dead deathCount

# ====================== SETTINGS ======================
# Min and max number that can come up (1 to 8: the hotbar has 9 slots)
scoreboard players set #min daisukes.shift 1
scoreboard players set #max daisukes.shift 8
# Where the hand goes (where the real one is): 1 = right (← shows on top), 2 = left (→), 0 = random
scoreboard players set #dir daisukes.shift 1
# Length of the intro roulette, in ticks (20 = 1 second)
scoreboard players set #roll daisukes.shift 50
# Floating hotbar in the intro: 1 = yes, 0 = no
scoreboard players set #fx daisukes.shift 1
# ======================================================

# Out-of-range values are corrected
execute unless score #min daisukes.shift matches 1..8 run scoreboard players set #min daisukes.shift 1
execute unless score #max daisukes.shift matches 1..8 run scoreboard players set #max daisukes.shift 8
execute if score #max daisukes.shift < #min daisukes.shift run scoreboard players operation #max daisukes.shift = #min daisukes.shift
execute unless score #roll daisukes.shift matches 10..600 run scoreboard players set #roll daisukes.shift 50

# Constants
scoreboard players set #-1 daisukes.shift -1
scoreboard players set #4 daisukes.shift 4
scoreboard players set #9 daisukes.shift 9
scoreboard players set #10 daisukes.shift 10
scoreboard players set #100 daisukes.shift 100
scoreboard players set #900 daisukes.shift 900
scoreboard players set #1000 daisukes.shift 1000
scoreboard players set #1801 daisukes.shift 1801

# Roll: #num is the number shown (between #min and #max) and #d the direction (1 right, 2 left)
execute store result score #num daisukes.shift run random value 0..999
scoreboard players operation #span daisukes.shift = #max daisukes.shift
scoreboard players operation #span daisukes.shift -= #min daisukes.shift
scoreboard players add #span daisukes.shift 1
scoreboard players operation #num daisukes.shift %= #span daisukes.shift
scoreboard players operation #num daisukes.shift += #min daisukes.shift
scoreboard players operation #d daisukes.shift = #dir daisukes.shift
execute unless score #d daisukes.shift matches 1..2 store result score #d daisukes.shift run random value 1..2
# #n: how many slots to the right the really used one is (N to the left = 9-N to the right)
scoreboard players operation #n daisukes.shift = #num daisukes.shift
execute if score #d daisukes.shift matches 2 run scoreboard players set #n daisukes.shift 9
execute if score #d daisukes.shift matches 2 run scoreboard players operation #n daisukes.shift -= #num daisukes.shift

# Top boss bar (the number shows in the roulette)
bossbar remove daisukes:shift
bossbar add daisukes:shift ""
bossbar set daisukes:shift color purple
bossbar set daisukes:shift max 1000
bossbar set daisukes:shift players @a
execute if score #d daisukes.shift matches 1 run bossbar set daisukes:shift name ["",{"text":"⇄ Sleight of Hand ⇄","color":"light_purple","bold":true},{"text":"   Select ","color":"gray"},{"text":"? ←","color":"white","bold":true},{"text":"","color":"gray"}]
execute if score #d daisukes.shift matches 2 run bossbar set daisukes:shift name ["",{"text":"⇄ Sleight of Hand ⇄","color":"light_purple","bold":true},{"text":"   Select ","color":"gray"},{"text":"? →","color":"white","bold":true},{"text":"","color":"gray"}]

# Intro: roulette and floating hotbar in front of each player
kill @e[type=item_display,tag=daisukes.shift_fx]
scoreboard players set #on daisukes.shift 1
scoreboard players set #intro daisukes.shift 1
scoreboard players set #time daisukes.shift 0
scoreboard players set #step daisukes.shift 0
execute as @e[type=player,gamemode=!spectator] at @s run function daisukes:modifiers/hotbar_shift/intro/start
