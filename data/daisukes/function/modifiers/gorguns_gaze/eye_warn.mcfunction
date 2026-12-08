# Warning: 1 s before the blast. The eyes glow, grow a little and the guardian's beam charge plays
data merge entity @s {start_interpolation:0,interpolation_duration:20,text:[{text:"◉",color:"#3CFF7A",bold:true},"   ",{text:"◉",color:"#3CFF7A",bold:true}],transformation:{translation:[0f,-0.36f,0f],scale:[2.9f,2.9f,2.9f]}}
playsound minecraft:entity.guardian.attack hostile @a[distance=..48] ~ ~ ~ 2 1.3
