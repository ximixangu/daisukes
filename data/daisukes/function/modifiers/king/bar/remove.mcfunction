# Macro {id}. The bar goes, and leaves the list of live bars
$bossbar remove daisukes:king_$(id)
$data remove storage daisukes:king bars[{id: $(id)}]
