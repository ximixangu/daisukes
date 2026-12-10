# Macro {k, q, r}: question q into cur, and in #o which answer was on button k (the right one is always 0)
$data modify storage daisukes:trivia cur set from storage daisukes:trivia bank[$(q)]
$execute store result score #o daisukes.trivia run data get storage daisukes:trivia perm[$(r)][$(k)]
