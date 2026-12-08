# Com a jugador que encara no te onada (en activar-se, o si entra mes tard): la primera li arriba d'aqui a #first
# ticks, fins a mig segon mes tard, perque no arribin alhora a tothom. Encara no n'ha rebut cap ni se sap d'on vindra
execute store result score @s daisukes.zt run random value 0..10
scoreboard players operation @s daisukes.zt += #first daisukes.zt
scoreboard players set @s daisukes.zt_n 0
scoreboard players set @s daisukes.zt_dir -1
scoreboard players set @s daisukes.zt_v 1
