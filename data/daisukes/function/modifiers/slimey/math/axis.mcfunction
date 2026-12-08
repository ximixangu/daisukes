# As the player: their velocity on axis t.a. The movement predicate (blocks/s) only compares, so it's a binary search:
# #lo, between -300 and 300, the largest with velocity >= #lo x 0.2 blocks/s. At the end, in ten-thousandths of a
# block/tick and mid-step: (#lo + 0.5) x 0.2 / 20 x 10000 = #lo x 100 + 50 (up to 3 blocks/tick)
scoreboard players set #lo daisukes.slimey -300
scoreboard players set #hi daisukes.slimey 300
function daisukes:modifiers/slimey/math/axis_step
scoreboard players operation #lo daisukes.slimey *= #100 daisukes.slimey
scoreboard players add #lo daisukes.slimey 50
