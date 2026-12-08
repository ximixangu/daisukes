# Arrow Rush: sequences (arrows, jump, sneak and click) to type before the bar runs out
#  rush: ticks left of the sequence (>0 playing, <0 showing the miss) and global values (#..., #lv is the level)
#  rush_tm: total time | rush_a: expected input (1 up, 2 left, 3 down, 4 right, 5 jump, 6 sneak, 7 click)
#  rush_k: step kind (0 normal, 1 fat, 2 split, 3 double, 4 hold) | rush_n: step progress
#  rush_id: bar and data of each player (and their click box) | rush_d, rush_l: deaths and leaves (drop the sequence, no damage)
scoreboard objectives add daisukes.rush dummy
scoreboard objectives add daisukes.rush_tm dummy
scoreboard objectives add daisukes.rush_a dummy
scoreboard objectives add daisukes.rush_k dummy
scoreboard objectives add daisukes.rush_n dummy
scoreboard objectives add daisukes.rush_id dummy
scoreboard objectives add daisukes.rush_d deathCount
scoreboard objectives add daisukes.rush_l minecraft.custom:minecraft.leave_game
scoreboard players set #2 daisukes.rush 2
scoreboard players set #4 daisukes.rush 4
scoreboard players set #12 daisukes.rush 12
scoreboard players set #600 daisukes.rush 600

# Input clock, round countdown (doesn't count until the warm-up), rest (ticks) and bars created
scoreboard players set #clock daisukes.rush 0
scoreboard players set #next daisukes.rush 1000000
scoreboard players set #rest daisukes.rush 220
scoreboard players set #ids daisukes.rush 0
