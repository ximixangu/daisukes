# As an exploding mine, where it is: an invisible TNT with fuse 0 (explodes this very tick), with power #power and in
# the name of the player who planted it, if online (kills count as theirs)
scoreboard players operation #me daisukes.tk = @s daisukes.tk_id
execute summon minecraft:tnt run function daisukes:modifiers/tank/mine/tnt
kill @s
