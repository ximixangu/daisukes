# Falling Blocks: blocks a player places fall like sand if there's nothing below
#  daisukes.falling: each player's number while active (without it the place, where and used advancements don't fire)
#  and temporary values
scoreboard objectives add daisukes.falling dummy
advancement revoke @a only daisukes:falling_blocks/place
advancement revoke @a only daisukes:falling_blocks/where
advancement revoke @a only daisukes:falling_blocks/used
