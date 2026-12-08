# The bottom of a column: on the last hit of the chain, the surroundings open there (a marker)
execute if score #hits daisukes.weight = #chain daisukes.weight run summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.weight", "daisukes.weight_bot"]}
