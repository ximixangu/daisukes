# Default settings (Daisuke's original challenge). Set by core/load the first time and by the Default preset.
# These are the menu options; settings/apply turns them into the values the engine uses.
# Which modifiers are enabled is not touched
scoreboard players set #configured daisukes.config 1

# How the number of modifiers grows: 1 milestones, 2 over time, 3 fixed
scoreboard players set #mode daisukes.config 1

# Modifiers at the start (1-5). With milestones, every phase gets the same extra ones
scoreboard players set #start_count daisukes.config 1

# Over time, one more every: 1 = 10 min, 2 = 15, 3 = 20, 4 = 30, 5 = 45, 6 = 60 min
scoreboard players set #every_choice daisukes.config 4

# Max modifiers at once: 0 = no limit, or 2-6
scoreboard players set #max_count daisukes.config 0

# Change every: 1 = 30 s, 2 = 45 s, 3 = 1 min, 4 = 1 min 30 s, 5 = 2 min, 6 = 3 min, 7 = 4 min, 8 = 5 min
scoreboard players set #change_choice daisukes.config 5

# Twice as fast in the End (1 yes, 0 no)
scoreboard players set #end_fast daisukes.config 1

# A death ends the challenge (1 yes, 0 no)
scoreboard players set #death_ends daisukes.config 1
