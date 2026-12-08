# Macro {slot: 0..35}. As a player: if the slot is empty, puts junk there (loot_table/junk/items) and returns 1; else 0
$execute if items entity @s container.$(slot) * run return 0
$loot replace entity @s container.$(slot) loot daisukes:junk/items
return 1
