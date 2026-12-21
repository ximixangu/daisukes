# World Edit: pairs of boxes (one blue, one red) appear in the cells next to each player's and, after a few seconds,
# all the blocks inside them swap (like WorldEdit's //swap)
data modify storage daisukes:registry modifiers append value "world_edit"
data modify storage daisukes:texts map.world_edit set value {text: "World Edit", color: "#B48CFF", bold: true}
data modify storage daisukes:texts desc.world_edit set value "Pairs of boxes appear next to you and swap the blocks inside them. Don't be in one."
# Ctrl+Z puts blocks back in specific places seconds later: if they swapped meanwhile, it would overwrite or gift blocks
data modify storage daisukes:registry incompatible.world_edit set value ["ctrl_z"]
