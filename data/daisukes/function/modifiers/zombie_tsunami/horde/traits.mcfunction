# Macro: la configuracio (activate: follow, speed). Com a zombi de l'horda: tomba portes de fusta (com qualsevol zombi
# que en sap, nomes en dificil), et veu de mes lluny i corre mes (els petits, que ja corren prou, no)
data merge entity @s {CanBreakDoors: 1b}
$attribute @s minecraft:follow_range modifier add daisukes:tsunami $(follow) add_value
$execute unless predicate daisukes:zombie_tsunami/baby run attribute @s minecraft:movement_speed modifier add daisukes:tsunami $(speed) add_multiplied_total
