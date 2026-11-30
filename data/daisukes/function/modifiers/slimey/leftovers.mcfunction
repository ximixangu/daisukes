# Cada segon mentre Slimey no esta actiu: qui encara en te restes (no hi era en desactivar-lo, o era enlaire) les perd
execute if data storage daisukes:state {active: ["slimey"]} run return 0
execute as @a[tag=daisukes.slimey] run function daisukes:modifiers/slimey/clean
