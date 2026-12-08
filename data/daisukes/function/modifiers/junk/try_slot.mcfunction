# As a player. Tries slot junk.slot and returns 1 if junk was put there. If full, tries another: random the first 6 times,
# then the next one (wrapping around) until all were checked (42 tries at most)
execute store result score #junk_ok daisukes.math run function daisukes:modifiers/junk/fill with storage daisukes:temp junk
execute if score #junk_ok daisukes.math matches 1 run return 1

scoreboard players add #junk_try daisukes.math 1
execute if score #junk_try daisukes.math matches 42.. run return 0
execute if score #junk_try daisukes.math matches ..5 store result storage daisukes:temp junk.slot int 1 run random value 0..35
execute if score #junk_try daisukes.math matches 6.. run function daisukes:modifiers/junk/next_slot
return run function daisukes:modifiers/junk/try_slot
