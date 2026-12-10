# Their armor stops working for 60 s (brittle_off): no armor or toughness points at all. Again while it lasts: 60 s
# more. Without any armor on: frail instead
execute store result score #a daisukes.trivia run attribute @s minecraft:armor get
execute unless score @s daisukes.trivia_brittle matches 1.. if score #a daisukes.trivia matches ..0 run return run function daisukes:modifiers/trivia/punish/frail
attribute @s minecraft:armor modifier remove daisukes:trivia_brittle
attribute @s minecraft:armor modifier add daisukes:trivia_brittle -1 add_multiplied_total
attribute @s minecraft:armor_toughness modifier remove daisukes:trivia_brittle
attribute @s minecraft:armor_toughness modifier add daisukes:trivia_brittle -1 add_multiplied_total
scoreboard players set @s daisukes.trivia_brittle 1200
tag @s add daisukes.trivia_linger
playsound minecraft:item.shield.break player @a ~ ~ ~ 1 0.8
