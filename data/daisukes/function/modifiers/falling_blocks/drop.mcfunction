# If this block is of the held item's type (if the item isn't a block, the macro fails), it becomes a falling block,
# like sand: same type, same orientation and whatever it holds
$execute unless block ~ ~ ~ $(block) run return fail
# The whole state (type and orientation) goes in the summon: the client only gets the state it spawns with
data remove storage daisukes:falling state
$data modify storage daisukes:falling state.Name set value "$(block)"
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "north"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "south"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "east"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "west"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "up"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "facing", v: "down"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "axis", v: "x"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "axis", v: "z"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "half", v: "top"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "type", v: "top"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "type", v: "double"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "persistent", v: "true"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "open", v: "true"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "1"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "2"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "3"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "4"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "5"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "6"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "7"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "8"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "9"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "10"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "11"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "12"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "13"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "14"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "rotation", v: "15"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "down_east"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "down_north"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "down_south"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "down_west"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "up_east"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "up_north"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "up_south"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "up_west"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "west_up"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "east_up"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "orientation", v: "south_up"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "charges", v: "1"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "charges", v: "2"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "charges", v: "3"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "charges", v: "4"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "honey_level", v: "1"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "honey_level", v: "2"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "honey_level", v: "3"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "honey_level", v: "4"}
$function daisukes:modifiers/falling_blocks/prop {block: "$(block)", p: "honey_level", v: "5"}
function daisukes:modifiers/falling_blocks/summon with storage daisukes:falling
data remove storage daisukes:falling state
# Only remove the block if the falling block really exists (otherwise the player would lose it)
execute unless entity @e[type=minecraft:falling_block,tag=daisukes.falling_new] run return fail
# Its contents (a beehive with bees, player heads...): only used by the server when it lands
data modify entity @e[type=minecraft:falling_block,tag=daisukes.falling_new,limit=1] TileEntityData set from block ~ ~ ~
tag @e[type=minecraft:falling_block,tag=daisukes.falling_new] remove daisukes.falling_new
# Like sand: if the block had water inside the water stays; otherwise air
execute if predicate {condition: "minecraft:location_check", predicate: {block: {state: {waterlogged: "true"}}}} run return run setblock ~ ~ ~ minecraft:water
setblock ~ ~ ~ minecraft:air
return 1
