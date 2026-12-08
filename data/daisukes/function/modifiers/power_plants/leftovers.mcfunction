# Cada segon (core/leftovers), si Power Plants no es actiu: creepers del jardi i grans de polvora que eren en chunks sense
# carregar quan es va acabar
execute if data storage daisukes:state {active: ["power_plants"]} run return 0
function daisukes:modifiers/power_plants/clear
