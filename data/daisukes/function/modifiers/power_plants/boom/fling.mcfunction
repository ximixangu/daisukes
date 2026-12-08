# Com a gra de polvora nou: surt disparat cap amunt i cap a un costat a l'atzar (cau a 1-4 blocs de l'esclat)
tag @s remove daisukes.plant_new
execute store result storage daisukes:power_plants fling[0] double 0.01 run random value -20..20
execute store result storage daisukes:power_plants fling[1] double 0.01 run random value 25..40
execute store result storage daisukes:power_plants fling[2] double 0.01 run random value -20..20
data modify entity @s Motion set from storage daisukes:power_plants fling
