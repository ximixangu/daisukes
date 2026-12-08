scoreboard players add #t daisukes.anchor 1
# The chain comes apart link by link (from the feet to the anchor), the anchor sinks into the ground and disappears
execute if score #t daisukes.anchor matches 1..15 run function daisukes:modifiers/anchor/retract
execute if score #t daisukes.anchor matches 6..25 run function daisukes:modifiers/anchor/sink
execute if score #t daisukes.anchor matches 30.. run function daisukes:modifiers/anchor/done
