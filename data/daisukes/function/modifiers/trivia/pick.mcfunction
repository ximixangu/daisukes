# Macro {k, q, r}: la pregunta q a cur, i a #o quina resposta hi havia al boto k (la bona es sempre la 0)
$data modify storage daisukes:trivia cur set from storage daisukes:trivia bank[$(q)]
$execute store result score #o daisukes.trivia run data get storage daisukes:trivia perm[$(r)][$(k)]
