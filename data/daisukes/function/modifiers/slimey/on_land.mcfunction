# Recompensa de l'avancament slimey/land: com al jugador que acaba de tocar a terra d'una caiguda, en aquell mateix
# moment, abans que el joc el mogui mes (l'estadistica ja s'hi ha sumat): aqui encara se sap sobre que ha caigut i si
# premia la tecla d'ajupir-se. Es revoca sol; si Slimey no es actiu, no fa res mes
advancement revoke @s only daisukes:slimey/land
execute unless data storage daisukes:state {active: ["slimey"]} run return 0
# En creatiu no rebota (el joc no li compta la caiguda)
execute if entity @s[gamemode=creative] run return 0
# Sobre un bloc de slime de debo el joc ja l'ha fet rebotar, i sobre un llit tambe (una mica menys), si no premia la
# tecla d'ajupir-se: aquesta caiguda no es de Slimey
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {type_specific: {type: "minecraft:player", input: {sneak: true}}}} if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:slime_block"}}}} run return run function daisukes:modifiers/slimey/vanilla
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {type_specific: {type: "minecraft:player", input: {sneak: true}}}} if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} run return run function daisukes:modifiers/slimey/vanilla
# L'estadistica sobre un llit compta mitja caiguda (i res si no arriba a 2 blocs), i sobre la punta d'una estalagmita
# 2 blocs de mes: val la caiguda del joc (math/fall), que encara no s'ha esborrat. Si ja no hi fos (#lo 0),
# l'estadistica corregida
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} run function daisukes:modifiers/slimey/math/fall
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} if score #lo daisukes.slimey matches 0 run scoreboard players operation @s daisukes.slimey_cm *= #2 daisukes.slimey
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:pointed_dripstone", state: {vertical_direction: "up", thickness: "tip"}}}}} run function daisukes:modifiers/slimey/math/fall
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:pointed_dripstone", state: {vertical_direction: "up", thickness: "tip"}}}}} if score #lo daisukes.slimey matches 0 run scoreboard players remove @s daisukes.slimey_cm 200
