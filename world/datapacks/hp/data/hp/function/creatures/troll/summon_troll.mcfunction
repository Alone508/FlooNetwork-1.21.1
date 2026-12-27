summon iron_golem ~ ~ ~ {Silent:0b,ArmorItems:[{},{},{},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],Team:"Creature",Tags:["creature","trollCreature","trollCreatureIsBeingSummoned","keep"],UUID:[I;0,0,0,10],Health:200f,attributes:[{id:"minecraft:generic.max_health",base:200},{id:"minecraft:generic.follow_range",base:100}]}
execute as @e[tag=trollCreatureIsBeingSummoned,limit=1,sort=nearest] store result entity @s ArmorItems[3].components."minecraft:custom_data".trollID int 1 run scoreboard players set @s trollID 1
execute as @e[tag=trollCreatureIsBeingSummoned,limit=1,sort=nearest] at @s run summon minecraft:snowball ~ ~4 ~ {Motion:[0.0,-5.0,0.0],Owner:[I;0,0,0,5],Tags:["trollAggro"]}
execute at @s as @e[tag=trollAggro,limit=1,sort=nearest] store result entity @s Owner[0] int 1 run data get entity @p UUID[0]
execute at @s as @e[tag=trollAggro,limit=1,sort=nearest] store result entity @s Owner[1] int 1 run data get entity @p UUID[1]
execute at @s as @e[tag=trollAggro,limit=1,sort=nearest] store result entity @s Owner[2] int 1 run data get entity @p UUID[2]
execute at @s as @e[tag=trollAggro,limit=1,sort=nearest] store result entity @s Owner[3] int 1 run data get entity @p UUID[3]
execute at @s as @e[tag=trollAggro,limit=1,sort=nearest] run tag @s remove trollAggro

execute as @e[tag=trollCreatureIsBeingSummoned,limit=1,sort=nearest] run function hp:creatures/setup_health
execute as @e[tag=trollCreatureIsBeingSummoned,limit=1,sort=nearest] run scoreboard players set @s tmp 4
