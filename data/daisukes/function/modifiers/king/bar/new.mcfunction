# Macro {id}. New court bar, seen by nobody until there's a King (bar/update). Added to the list of live bars (bar/sweep)
$bossbar add daisukes:king_$(id) ""
$bossbar set daisukes:king_$(id) style progress
$bossbar set daisukes:king_$(id) color yellow
$data modify storage daisukes:king bars append value {id: $(id)}
