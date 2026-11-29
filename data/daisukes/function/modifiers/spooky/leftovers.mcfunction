# Cada segon (core/leftovers), si Spooky no es actiu: les carbasses que tornen (jugadors que estaven desconnectats,
# objectes que eren en chunks sense carregar) i els mobs que eren en chunks sense carregar, que es tornen a veure
execute if data storage daisukes:state {active: ["spooky"]} run return 0
function daisukes:modifiers/spooky/clear
