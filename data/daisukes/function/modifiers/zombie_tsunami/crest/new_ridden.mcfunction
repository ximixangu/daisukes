# Does the mount that just came out (zt_new) already carry a rider? 1 if so, fails if not
execute as @n[tag=daisukes.zt_new] on passengers run return 1
return fail
