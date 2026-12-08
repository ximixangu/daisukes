# L'horda que estigui carregada es marceix (horde/recede): els zombis i les muntures que encara porten el genet de
# l'horda. Les que ja no el porten queden lliures abans (crest/free). Tambe els zombis reforcats de la versio
# anterior del modificador (daisukes.tsunami). Ho fan servir activate, deactivate i leftovers
execute as @e[tag=daisukes.zt_mount] unless function daisukes:modifiers/zombie_tsunami/crest/has_rider run function daisukes:modifiers/zombie_tsunami/crest/free
execute as @e[tag=daisukes.zt_mount] at @s run function daisukes:modifiers/zombie_tsunami/horde/recede
execute as @e[tag=daisukes.zt] at @s run function daisukes:modifiers/zombie_tsunami/horde/recede
execute as @e[tag=daisukes.tsunami] at @s run function daisukes:modifiers/zombie_tsunami/horde/recede
