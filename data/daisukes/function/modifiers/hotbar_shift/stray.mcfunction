# Sleight of Hand is no longer active and something marked reaches their inventory (a trident stuck far away, a bundle
# in an unloaded chunk...): it goes back to how it was. The advancement listens again
advancement revoke @s only daisukes:hotbar_shift/stray
function daisukes:modifiers/hotbar_shift/recover
