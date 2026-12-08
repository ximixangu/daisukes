# Beyond 12 blocks (or in another dimension: pearl, portal, explosion...) they snap back onto the anchor
execute unless entity @e[type=minecraft:marker,tag=daisukes.anchor_root,distance=..12] run return run function daisukes:modifiers/anchor/snap_back
# Otherwise 0.35 blocks per tick toward the anchor, horizontally (float handles the height). Since the chained player
# can take damage, it never pushes them into a wall: if the next step doesn't fit (space), the rope holds them there
execute facing entity @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.35 if function daisukes:modifiers/anchor/space run tp @s ~ ~ ~
