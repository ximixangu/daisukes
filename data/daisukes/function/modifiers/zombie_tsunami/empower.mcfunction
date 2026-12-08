# As a zombie: Speed IV, detects players up to 128 blocks and, on hard difficulty, 50 % chance to call reinforcements.
# (It used to be 2000 blocks: every zombie path was computed over a 4000 x 4000 region, lots of lag, and beyond 128
# blocks the server barely simulates anything. Reinforcements: 10 on activation and 0.5 after)
tag @s add daisukes.tsunami
attribute @s minecraft:follow_range modifier add daisukes:tsunami 93 add_value
attribute @s minecraft:spawn_reinforcements modifier add daisukes:tsunami 0.8 add_value
effect give @s minecraft:speed infinite 3 true
