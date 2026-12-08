# As a crown on the King's head, every tick
scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id

# No longer on a monster: the King exploded, hid in stone, vanished... or was cured
execute unless predicate daisukes:king/on_monster run return run function daisukes:modifiers/king/crown/vanished

# The King is dying (health 0): regicide!
execute if predicate daisukes:king/king_dying run return run function daisukes:modifiers/king/crown/regicide

# The King converted (drowned, zombified piglin...): the new monster kept the crown, and the court
execute on vehicle unless score @s daisukes.king_id = #cid daisukes.king_id run function daisukes:modifiers/king/ruler/adopt
