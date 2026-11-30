# Com al jugador: la seva velocitat passa a ser #vx, #vy, #vz (deumilesimes de bloc/tick), ara mateix. L'empenta
# se suma a la velocitat que el servidor creu que porta (Motion) i el client rep la suma: per aixo es resta
execute store result score #X daisukes.slimey run data get entity @s Motion[0] 10000
execute store result score #Y daisukes.slimey run data get entity @s Motion[1] 10000
execute store result score #Z daisukes.slimey run data get entity @s Motion[2] 10000
scoreboard players operation #X daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #X daisukes.slimey += #vx daisukes.slimey
scoreboard players operation #Y daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #Y daisukes.slimey += #vy daisukes.slimey
scoreboard players operation #Z daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #Z daisukes.slimey += #vz daisukes.slimey
# Topalls: 10 blocs/tick de costat i 12,8 amunt o avall (el que poden els encanteris), i aixi els productes de sota no
# passen de l'enter. Amunt cal mes marge: en tocar a terra el servidor encara el creu caient
execute if score #X daisukes.slimey matches 100001.. run scoreboard players set #X daisukes.slimey 100000
execute if score #X daisukes.slimey matches ..-100001 run scoreboard players set #X daisukes.slimey -100000
execute if score #Y daisukes.slimey matches 128001.. run scoreboard players set #Y daisukes.slimey 128000
execute if score #Y daisukes.slimey matches ..-128001 run scoreboard players set #Y daisukes.slimey -128000
execute if score #Z daisukes.slimey matches 100001.. run scoreboard players set #Z daisukes.slimey 100000
execute if score #Z daisukes.slimey matches ..-100001 run scoreboard players set #Z daisukes.slimey -100000
# Els encanteris empenyen en eixos locals (els de ^ ^ ^), que s'inclinen amb el cap. Mirant just amunt o avall el joc
# els confon (MC-303789): s'aixeca o s'abaixa el cap un grau
execute store result score #ang daisukes.slimey run data get entity @s Rotation[1] 10
execute if score #ang daisukes.slimey matches 899.. run rotate @s ~ 89
execute if score #ang daisukes.slimey matches ..-899 run rotate @s ~ -89
execute if score #ang daisukes.slimey matches 899.. run scoreboard players set #ang daisukes.slimey 890
execute if score #ang daisukes.slimey matches ..-899 run scoreboard players set #ang daisukes.slimey -890
function daisukes:modifiers/slimey/math/trig
scoreboard players operation #sp daisukes.slimey = #sin daisukes.slimey
scoreboard players operation #cp daisukes.slimey = #cos daisukes.slimey
execute store result score #ang daisukes.slimey run data get entity @s Rotation[0] 10
function daisukes:modifiers/slimey/math/trig
# Cap on mira, en horitzontal: H = -X sin + Z cos. Esquerra L = X cos + Z sin; endavant F = H cp - Y sp; amunt
# U = H sp + Y cp (sin i cos de l'angle horitzontal; sp i cp, del de cap)
scoreboard players operation #H daisukes.slimey = #Z daisukes.slimey
scoreboard players operation #H daisukes.slimey *= #cos daisukes.slimey
scoreboard players operation #n daisukes.slimey = #X daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sin daisukes.slimey
scoreboard players operation #H daisukes.slimey -= #n daisukes.slimey
scoreboard players operation #H daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #L daisukes.slimey = #X daisukes.slimey
scoreboard players operation #L daisukes.slimey *= #cos daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Z daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sin daisukes.slimey
scoreboard players operation #L daisukes.slimey += #n daisukes.slimey
scoreboard players operation #L daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #F daisukes.slimey = #H daisukes.slimey
scoreboard players operation #F daisukes.slimey *= #cp daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Y daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sp daisukes.slimey
scoreboard players operation #F daisukes.slimey -= #n daisukes.slimey
scoreboard players operation #F daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #U daisukes.slimey = #H daisukes.slimey
scoreboard players operation #U daisukes.slimey *= #sp daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Y daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #cp daisukes.slimey
scoreboard players operation #U daisukes.slimey += #n daisukes.slimey
scoreboard players operation #U daisukes.slimey /= #10000 daisukes.slimey
function daisukes:modifiers/slimey/math/push
