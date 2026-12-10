# Macro {q, r}: question q into cur, and in o0...o3 which answer goes on each button (order r)
$data modify storage daisukes:trivia cur set from storage daisukes:trivia bank[$(q)]
$data modify storage daisukes:trivia m.o0 set from storage daisukes:trivia perm[$(r)][0]
$data modify storage daisukes:trivia m.o1 set from storage daisukes:trivia perm[$(r)][1]
$data modify storage daisukes:trivia m.o2 set from storage daisukes:trivia perm[$(r)][2]
$data modify storage daisukes:trivia m.o3 set from storage daisukes:trivia perm[$(r)][3]
