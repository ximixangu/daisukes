# Macro {x, y, z, x2, y2, z2}. At the cell origin: if nothing that mustn't move is there (bedrock, portals and End
# frames: a filtered clone to the vault counts them), a candidate marker stays that already knows where it is
$execute store result score #n daisukes.we run clone $(x) $(y) $(z) $(x2) $(y2) $(z2) to minecraft:overworld 29998976 200 29998976 strict filtered #daisukes:world_edit/fixed
$execute if score #n daisukes.we matches 0 run summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.we", "daisukes.we_cand"], data: {x: $(x), y: $(y), z: $(z), x2: $(x2), y2: $(y2), z2: $(z2)}}
