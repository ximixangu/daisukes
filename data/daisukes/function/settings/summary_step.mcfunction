# Text of one phase (settings/summary_pair). The first alternating phase also explains what "3-2" means
$execute if score #split daisukes.math matches 1 run data modify storage daisukes:menu steps.s$(n) set value "$(t)-$(l)"
$execute if score #split daisukes.math matches 0 run data modify storage daisukes:menu steps.s$(n) set value "$(t)"
$execute if score #split daisukes.math matches 1 unless data storage daisukes:menu steps.example run data modify storage daisukes:menu steps.example set value "$(t)-$(l): $(t) and $(l) take turns"
