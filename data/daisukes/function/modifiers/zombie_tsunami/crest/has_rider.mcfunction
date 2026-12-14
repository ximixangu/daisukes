# As a horde mount: 1 if it still carries a horde rider, fails if not
execute on passengers if entity @s[tag=daisukes.zt] run return 1
return fail
