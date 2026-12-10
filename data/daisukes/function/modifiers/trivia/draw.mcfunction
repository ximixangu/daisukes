# Macro {i}: as a player, the question at position i of the deck becomes theirs and leaves the deck
$execute store result score @s daisukes.trivia_q run data get storage daisukes:trivia deck[$(i)]
$data remove storage daisukes:trivia deck[$(i)]
