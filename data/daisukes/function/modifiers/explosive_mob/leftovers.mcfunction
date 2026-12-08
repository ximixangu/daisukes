# Every second while Kamikasheep is not active: animals that stayed marked (next time they can light again)
execute if data storage daisukes:state {active: ["explosive_mob"]} run return 0
tag @e[tag=daisukes.kamikaze] remove daisukes.kamikaze
