# Anchored: now and then an anchor falls next to a player and chains them in the air (they can't mine, build or hit,
# but they do take damage). To break the chain, everyone drops the item that glows for them, from the hotbar if
# possible (Q): the chained player's breaks 1 link and a teammate's, 2. More links and more frequent anchors over time.
#  daisukes.anchor: global values (#...) and anchoring number on each entity and on the chained player
#  daisukes.anchor_i: number of each ring and each chain link
#  daisukes.anchor_t: time left for a bursting ring
scoreboard objectives add daisukes.anchor dummy
scoreboard objectives add daisukes.anchor_i dummy
scoreboard objectives add daisukes.anchor_t dummy
scoreboard players set #2 daisukes.anchor 2
scoreboard players set #3 daisukes.anchor 3
scoreboard players set #5 daisukes.anchor 5
scoreboard players set #10 daisukes.anchor 10
scoreboard players set #50 daisukes.anchor 50
scoreboard players set #52 daisukes.anchor 52
scoreboard players set #1000 daisukes.anchor 1000

# Values: first anchor at 5 s; then, 20 s of pause and 5 links (stage raises them)
scoreboard players set #time daisukes.anchor 0
scoreboard players set #phase daisukes.anchor 0
scoreboard players set #event daisukes.anchor 0
scoreboard players set #wait daisukes.anchor 100
scoreboard players set #every daisukes.anchor 400
scoreboard players set #total daisukes.anchor 10
scoreboard players set #sweep daisukes.anchor 0
scoreboard players set #pulse daisukes.anchor -1
scoreboard players set #burst daisukes.anchor 0
data modify storage daisukes:anchor m set value {n: 0, i: 0, last: "minecraft:air"}

# Discreet top bar: only shown while someone is chained
bossbar add daisukes:anchor {text: "⚓"}
bossbar set daisukes:anchor color blue
bossbar set daisukes:anchor style progress
bossbar set daisukes:anchor visible false

# Intro: a ship's bell and, around each player, six chains rising from the ground one after another and sinking back
# (intro_step)
execute as @a at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.8 0.7
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/anchor/intro
scoreboard players operation @e[type=minecraft:block_display,tag=daisukes.anchor_intro] daisukes.anchor = #event daisukes.anchor
