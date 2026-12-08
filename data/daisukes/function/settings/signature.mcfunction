# All saved settings packed into one number (#signature), to tell whether something really changed.
# "One more every" only counts in the over time mode, where it's used
scoreboard players operation #signature daisukes.math = #mode daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
execute if score #mode daisukes.config matches 2 run scoreboard players operation #signature daisukes.math += #every_choice daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
scoreboard players operation #signature daisukes.math += #start_count daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
scoreboard players operation #signature daisukes.math += #max_count daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
scoreboard players operation #signature daisukes.math += #change_choice daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
scoreboard players operation #signature daisukes.math += #end_fast daisukes.config
scoreboard players operation #signature daisukes.math *= #10 daisukes.math
scoreboard players operation #signature daisukes.math += #death_ends daisukes.config
