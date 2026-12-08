# As the player: their creaking comes out 7-10 blocks away, behind them (up to 30 tries). None in peaceful.
# A creaking "wakes up" when someone sees it within 12 blocks: turn around and see it, and from then on it chases you
execute store result score #d daisukes.heart run difficulty
execute if score #d daisukes.heart matches 0 run return run scoreboard players set #ok daisukes.heart 0
scoreboard players set #ok daisukes.heart 0
scoreboard players set #try daisukes.heart 0
function daisukes:modifiers/heartbound/haunt_try
