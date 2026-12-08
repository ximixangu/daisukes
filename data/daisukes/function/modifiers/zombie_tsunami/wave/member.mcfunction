# Com al jugador de l'onada, on es: on surt un zombi. Si se sap d'on ve l'onada, al front: a 17-23 blocs en aquella
# direccio i fins a 12 a banda i banda, 3 intents (front); si no hi ha lloc (una galeria), pel passadis d'aquella
# direccio (wave/ray_at). Si no, a qualsevol banda a 10-18 blocs, 3 intents (around), i si tampoc, pel primer dels 8
# passadissos que tingui lloc (rays). Si enlloc, aquest no surt
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 3
execute if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/front
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. store result storage daisukes:zombie_tsunami arg.ray int 1 run scoreboard players get @s daisukes.zt_dir
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. store result storage daisukes:zombie_tsunami arg.rd int 1 run random value 12..18
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/ray_at with storage daisukes:zombie_tsunami arg
scoreboard players set #tries daisukes.zt 3
execute if score #ok daisukes.zt matches 0 run function daisukes:modifiers/zombie_tsunami/wave/around
execute if score #ok daisukes.zt matches 0 run function daisukes:modifiers/zombie_tsunami/wave/rays
