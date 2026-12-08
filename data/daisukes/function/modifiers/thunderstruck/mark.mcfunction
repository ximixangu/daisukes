# As the player and at their position: the bolt will strike here if they don't move
scoreboard players set @s daisukes.thunder 0

summon marker ~ ~ ~ {Tags:["daisukes.thunder_target"]}
playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 1.5 1.3
