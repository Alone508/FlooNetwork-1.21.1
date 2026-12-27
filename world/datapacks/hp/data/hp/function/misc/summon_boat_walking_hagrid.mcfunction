execute positioned 826 49 -1717 run summon wither_skeleton ~ ~ ~ {PersistenceRequired:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,Team:"NPC",NoAI:1b,Tags:["restorable","fpActor","npc","convNPC","interactable","glowable","restorable","hagrid","hagridLayer1","boatWalkingHagridLayer1"],HandItems:[{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],ArmorItems:[{},{},{},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}]}
execute positioned 826 49 -1717 run summon armor_stand ~ ~1.8 ~ {Invulnerable:1b,Team:"NPC",NoGravity:1b,Marker:1b,Invisible:1b,Tags:["restorable","glowable","npc","convNPC","hagrid","hagridLayer2","ignorePlayers"],Pose:{LeftArm:[0.0001f,0.0001f,0.0001f],RightArm:[0.0001f,0.0001f,0.0001f]},DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":81,"minecraft:unbreakable":{}}}]}
execute positioned 826 49 -1717 run summon wither_skeleton ~ ~0.75 ~ {PersistenceRequired:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,Team:"NPC",NoAI:1b,Tags:["restorable","npc","convNPC","hagrid","hagridLayer3","glowable","ignorePlayers","boatWalkingHagridLayer3"],HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":83,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":82,"minecraft:unbreakable":{}}}],ArmorItems:[{},{},{},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":79,"minecraft:unbreakable":{}}}],active_effects:[{id:"minecraft:invisibility",amplifier:1b,duration:10000000,show_particles:0b}]}
execute positioned 826 49 -1717 run item replace entity @e[tag=hagrid,tag=hagridLayer2,limit=1,sort=nearest,distance=..30] weapon.mainhand with minecraft:stone_shovel[minecraft:damage=74,minecraft:unbreakable={}]
execute positioned 826 49 -1717 run item replace entity @e[tag=hagrid,tag=hagridLayer2,limit=1,sort=nearest,distance=..30] weapon.offhand with minecraft:stone_shovel[minecraft:damage=76,minecraft:unbreakable={}]
execute positioned 826 49 -1717 run item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.mainhand with minecraft:golden_hoe[minecraft:damage=32,minecraft:unbreakable={}]
execute positioned 826 49 -1717 run item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.offhand with minecraft:golden_hoe[minecraft:damage=32,minecraft:unbreakable={}]
execute positioned 826 49 -1717 run summon villager ~ ~ ~ {Silent:1b,Invulnerable:1b,CustomNameVisible:0b,Team:"NPC",CareerLevel:1,Tags:["restorable","fpEngine","invisible","fpEngineIsBeingInitialized","boatWalkingHagridFpEngine"],CustomName:"{\"text\":\"fpEngine\"}",attributes:[{id:"minecraft:generic.knockback_resistance",base:1},{id:"minecraft:generic.movement_speed",base:0}],Offers:{},ArmorItems:[{},{},{},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{},"minecraft:custom_data":{npcRotY:90,npcPhase:2}}}]}
execute as @e[tag=boatWalkingHagridLayer1] run scoreboard players set @s fpNPCID -10
execute as @e[tag=boatWalkingHagridLayer1] store result entity @s ArmorItems[3].components."minecraft:custom_data".fpNPCID int 1 run scoreboard players get @s fpNPCID
execute as @e[tag=boatWalkingHagridLayer1] run scoreboard players operation @e[tag=fpEngineIsBeingInitialized,limit=1] fpNPCID = @s fpNPCID
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] store result entity @s ArmorItems[3].components."minecraft:custom_data".fpNPCID int 1 run scoreboard players get @s fpNPCID
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] store result entity @s ArmorItems[3].components."minecraft:custom_data".npcPhase int 1 run scoreboard players set @s npcPhase 2
tag @e[tag=fpEngineIsBeingInitialized,limit=1] add stop
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] store result entity @s ArmorItems[3].components."minecraft:custom_data".PathID int 1 run scoreboard players set @s PathID 8
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] at @s run function hp:npc/read_path_point
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] at @s run tag @s remove stop
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] at @s run tag @s remove idle
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] at @s run function hp:npc/update_path


execute as @e[tag=fpEngineIsBeingInitialized,limit=1] store result score @s lerp3End run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcRotY
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] store result score @s lerp3Current run data get entity @s Rotation[0]
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] run scoreboard players operation @s lerp3Start = @s lerp3Current
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] run scoreboard players set @s lerp3Time 5
execute as @e[tag=fpEngineIsBeingInitialized,limit=1] run tag @s add lerp3

tag @e[tag=fpEngineIsBeingInitialized] remove fpEngineIsBeingInitialized

scoreboard players set boatWalkingHagridExists global 1
