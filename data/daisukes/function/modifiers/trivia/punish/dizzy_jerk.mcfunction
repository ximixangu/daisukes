# Up to 45 degrees to either side and 30 up or down, from where they look
execute store result storage daisukes:trivia h.yaw int 1 run random value -45..45
execute store result storage daisukes:trivia h.pitch int 1 run random value -30..30
function daisukes:modifiers/trivia/punish/dizzy_turn with storage daisukes:trivia h
