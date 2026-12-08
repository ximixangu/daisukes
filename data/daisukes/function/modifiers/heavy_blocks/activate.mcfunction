# Falling Blocks: blocks a player places fall like sand if there's nothing below
#  daisukes.heavy: each player's number while active (without it the place, where and used advancements don't fire)
#  and temporary values
scoreboard objectives add daisukes.heavy dummy
advancement revoke @a only daisukes:modifiers/heavy_blocks/place
advancement revoke @a only daisukes:modifiers/heavy_blocks/where
advancement revoke @a only daisukes:modifiers/heavy_blocks/used
