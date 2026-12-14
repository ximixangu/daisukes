# As a player who doesn't have a wave yet (on activation, or if they join later): the first one reaches them #first
# ticks from now, up to half a second later, so it doesn't hit everyone at once. They haven't had any yet, and where
# it will come from isn't known
execute store result score @s daisukes.zt run random value 0..10
scoreboard players operation @s daisukes.zt += #first daisukes.zt
scoreboard players set @s daisukes.zt_n 0
scoreboard players set @s daisukes.zt_dir -1
scoreboard players set @s daisukes.zt_v 1
