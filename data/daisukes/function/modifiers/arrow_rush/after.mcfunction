# After the miss (1.2 s) the top bar hides
scoreboard players add @s daisukes.rush 1
$execute if score @s daisukes.rush matches 0 run bossbar set daisukes:rush_$(id) visible false
