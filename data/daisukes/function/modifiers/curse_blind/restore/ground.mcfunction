# As a ground item that looks like a structure void without being one: back to normal (and its contents if it's a bundle)
data remove entity @s Item.components."minecraft:item_model"
data remove entity @s Item.components."minecraft:bundle_contents"[{components: {"minecraft:item_model": "minecraft:structure_void"}}].components."minecraft:item_model"
