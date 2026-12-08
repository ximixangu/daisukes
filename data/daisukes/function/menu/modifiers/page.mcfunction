# Modifiers list from a button or link: 3 (main menu) shows page 1, 101-199 that page
scoreboard players set #page daisukes.math 1
execute if score #menu daisukes.math matches 101..199 run scoreboard players operation #page daisukes.math = #menu daisukes.math
execute if score #menu daisukes.math matches 101..199 run scoreboard players remove #page daisukes.math 100
function daisukes:menu/modifiers/show
