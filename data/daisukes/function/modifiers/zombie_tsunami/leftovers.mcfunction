# Cada segon mentre Zombie Tsunami no esta actiu: l'horda que era en chunks sense carregar quan es va acabar (clear)
execute if data storage daisukes:state {active: ["zombie_tsunami"]} run return 0
function daisukes:modifiers/zombie_tsunami/clear
