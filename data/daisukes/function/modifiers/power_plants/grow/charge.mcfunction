# Com a creeper del jardi que s'acaba de carregar (llamp, Overcharge) o de descarregar: la fase li torna a posar el radi
# (carregat, rc)
execute if data entity @s {powered: true} run tag @s add daisukes.plant_charged
execute unless data entity @s {powered: true} run tag @s remove daisukes.plant_charged
function daisukes:modifiers/power_plants/grow/stage
