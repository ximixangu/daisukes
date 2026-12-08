# All tails go at once, and the players' tags. What isn't loaded (a tail in a far chunk, an offline player) is removed
# by leftovers when it loads again
kill @e[type=minecraft:block_display,tag=daisukes.sn]
tag @a remove daisukes.sn_on
tag @a remove daisukes.sn_me
