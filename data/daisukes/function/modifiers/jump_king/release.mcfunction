# As a player releasing the jump (or reaching full charge): jumps
function daisukes:modifiers/jump_king/frac
function daisukes:modifiers/jump_king/cancel
# If jump is still held (full charge), no new charge until it's released
execute if predicate daisukes:jump_king/jump run tag @s add daisukes.jk_lock
# If something else took their jump away meanwhile (roots, clock...), no jump
function daisukes:modifiers/jump_king/jump_ok
execute if score #j daisukes.jk matches ..0 run return 0

# #v up and #h sideways (ten-thousandths), from less to more by charge
scoreboard players operation #v daisukes.jk = #v_max daisukes.jk
scoreboard players operation #v daisukes.jk -= #v_min daisukes.jk
scoreboard players operation #v daisukes.jk *= #c daisukes.jk
scoreboard players operation #v daisukes.jk /= #10 daisukes.jk
scoreboard players operation #n daisukes.jk = #v_min daisukes.jk
scoreboard players operation #n daisukes.jk *= #100 daisukes.jk
scoreboard players operation #v daisukes.jk += #n daisukes.jk
scoreboard players operation #h daisukes.jk = #h_max daisukes.jk
scoreboard players operation #h daisukes.jk -= #h_min daisukes.jk
scoreboard players operation #h daisukes.jk *= #c daisukes.jk
scoreboard players operation #h daisukes.jk /= #10 daisukes.jk
scoreboard players operation #n daisukes.jk = #h_min daisukes.jk
scoreboard players operation #n daisukes.jk *= #100 daisukes.jk
scoreboard players operation #h daisukes.jk += #n daisukes.jk
# Up, like the usual jump: by jump strength (Clockwork, Katamari...; up to 3 times the normal one) and half on honey
execute if score #j daisukes.jk matches 12598.. run scoreboard players set #j daisukes.jk 12597
scoreboard players operation #v daisukes.jk *= #j daisukes.jk
scoreboard players operation #v daisukes.jk /= #4199 daisukes.jk
execute if block ~ ~ ~ minecraft:honey_block run scoreboard players operation #v daisukes.jk /= #2 daisukes.jk
execute unless block ~ ~ ~ minecraft:honey_block if block ~ ~-0.5 ~ minecraft:honey_block run scoreboard players operation #v daisukes.jk /= #2 daisukes.jk
# WASD direction relative to the look: #a forward (-1 back) and #b left (-1 right). With none, straight up
scoreboard players set #a daisukes.jk 0
scoreboard players set #b daisukes.jk 0
execute if predicate daisukes:jump_king/forward run scoreboard players add #a daisukes.jk 1
execute if predicate daisukes:jump_king/backward run scoreboard players remove #a daisukes.jk 1
execute if predicate daisukes:jump_king/left run scoreboard players add #b daisukes.jk 1
execute if predicate daisukes:jump_king/right run scoreboard players remove #b daisukes.jk 1
execute unless score #a daisukes.jk matches 0 unless score #b daisukes.jk matches 0 run function daisukes:modifiers/jump_king/math/diagonal
scoreboard players operation #hf daisukes.jk = #h daisukes.jk
scoreboard players operation #hf daisukes.jk *= #a daisukes.jk
scoreboard players operation #hl daisukes.jk = #h daisukes.jk
scoreboard players operation #hl daisukes.jk *= #b daisukes.jk
function daisukes:modifiers/jump_king/launch
function daisukes:modifiers/jump_king/fx/launch
