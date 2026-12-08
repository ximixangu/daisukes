# Body of the modifiers list (menu/modifiers/show), kept apart from the buttons: page links (only with more than one
# page; they wrap around), then how many are enabled with Enable all / Disable all (only when they would change something)
scoreboard players operation #prev daisukes.math = #page daisukes.math
scoreboard players remove #prev daisukes.math 1
execute if score #prev daisukes.math matches ..0 run scoreboard players operation #prev daisukes.math = #pages daisukes.math
scoreboard players operation #next daisukes.math = #page daisukes.math
scoreboard players add #next daisukes.math 1
execute if score #next daisukes.math > #pages daisukes.math run scoreboard players set #next daisukes.math 1

data remove storage daisukes:menu args
execute store result storage daisukes:menu args.page int 1 run scoreboard players get #page daisukes.math
execute store result storage daisukes:menu args.pages int 1 run scoreboard players get #pages daisukes.math
execute store result storage daisukes:menu args.prev int 1 run scoreboard players get #prev daisukes.math
execute store result storage daisukes:menu args.next int 1 run scoreboard players get #next daisukes.math
execute store result storage daisukes:menu args.enabled int 1 run scoreboard players get #enabled daisukes.math
execute store result storage daisukes:menu args.total int 1 run scoreboard players get #total daisukes.math
# Codes: 100 + page, 200 + page (enable all), 300 + page (disable all)
scoreboard players add #prev daisukes.math 100
scoreboard players add #next daisukes.math 100
execute store result storage daisukes:menu args.prev_code int 1 run scoreboard players get #prev daisukes.math
execute store result storage daisukes:menu args.next_code int 1 run scoreboard players get #next daisukes.math
scoreboard players operation #c daisukes.math = #page daisukes.math
scoreboard players add #c daisukes.math 200
execute store result storage daisukes:menu args.all_code int 1 run scoreboard players get #c daisukes.math
scoreboard players add #c daisukes.math 100
execute store result storage daisukes:menu args.none_code int 1 run scoreboard players get #c daisukes.math
function daisukes:menu/modifiers/header_text with storage daisukes:menu args
