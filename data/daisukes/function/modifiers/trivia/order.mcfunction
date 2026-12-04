# Macro {q, r}: la pregunta q a cur, i a o0...o3 quina resposta va a cada boto (l'ordre r)
$data modify storage daisukes:trivia cur set from storage daisukes:trivia bank[$(q)]
$data modify storage daisukes:trivia m.o0 set from storage daisukes:trivia perm[$(r)][0]
$data modify storage daisukes:trivia m.o1 set from storage daisukes:trivia perm[$(r)][1]
$data modify storage daisukes:trivia m.o2 set from storage daisukes:trivia perm[$(r)][2]
$data modify storage daisukes:trivia m.o3 set from storage daisukes:trivia perm[$(r)][3]
