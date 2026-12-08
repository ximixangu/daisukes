# Power Plants: els creepers son plantes. Al voltant de cada jugador surten brots de creeper, arrelats i inofensius, que
# creixen i, quan arriben a la mida d'un creeper (14 s), s'arrenquen de terra i van a per ell. No paren mai de creixer:
# com mes grans, mes lents i mes gran l'esclat. Cada esclat escampa polvora, i els grans que queden a terra arrelen
data modify storage daisukes:registry modifiers append value "power_plants"
data modify storage daisukes:texts map.power_plants set value {"text": "Power Plants", "color": "#6CC04A", "bold": true}
data modify storage daisukes:texts desc.power_plants set value "Creepers keep sprouting from the ground around you. Sprouts are rooted and harmless, and one hit pulls them up, but after 14 s they uproot themselves and come for you. And they never stop growing: the bigger they get, the slower they walk and the bigger they blow. Every explosion scatters gunpowder, and any grain left lying on the ground takes root."
# Soul Escape: cada brot que arrenques solta animes que esclaten, i aqui se n'arrenquen desenes. Covid-26: per arrencar
# els brots t'hi has d'acostar, i estar a menys de 10 blocs d'un mob t'encomana
data modify storage daisukes:registry incompatible.power_plants set value ["soul_escape", "covid"]
