# Com al jugador de l'onada, a la posicio candidata (centre del bloc). Terra amb prou lloc per a la muntura i el genet
# (predicate roomy) o tres blocs d'aigua (predicate deep). El primer que es troba baixant es el bo; si no, un mes avall
execute if predicate daisukes:zombie_tsunami/roomy run return run function daisukes:modifiers/zombie_tsunami/crest/land
execute if predicate daisukes:zombie_tsunami/deep run return run function daisukes:modifiers/zombie_tsunami/crest/sea
scoreboard players remove #s daisukes.zt 1
execute if score #s daisukes.zt matches 1.. positioned ~ ~-1 ~ run function daisukes:modifiers/zombie_tsunami/crest/scan
