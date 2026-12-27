# Set score
scoreboard players set resetExpectoPatronumClass global 0
scoreboard players set patronumClassIsSetUp global 0

# Set Lupin in classroom
summon area_effect_cloud ~ ~ ~ {Radius:0.0f,Duration:1000,Particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}},Tags:[chunkLoader]}

execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 648 264 1 1 false @s
execute as @e[tag=officeLupin] at @s run tp @s ~ ~-500 ~
kill @e[tag=officeLupin]

execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 632 248 1 1 false @s
summon minecraft:zombie_villager 639.50 96.00 246.50 {HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:1.0d},{id:"minecraft:generic.movement_speed",base:0.0d},{id:"minecraft:generic.armor",base:2.0d},{id:"minecraft:generic.armor_toughness",base:0.0d},{id:"minecraft:generic.follow_range",base:35.0d},{id:"minecraft:generic.attack_damage",base:3.0d},{id:"minecraft:zombie.spawn_reinforcements",base:0.0999861590071536d}],Invulnerable:1b,FallFlying:0b,PortalCooldown:0,AbsorptionAmount:0.0f,InWaterTime:-1,FallDistance:0.0f,DeathTime:0s,HandDropChances:[0.0f,0.0f],PersistenceRequired:1b,Spigot.ticksLived:125132,Tags:["npc","lupin","useZombieScaleOnHead","uncommonHead","classroomLupin","headLocked","glowable","convNPC","interactable","restorable"],ConversionTime:-1,Motion:[0.0d,0.0d,0.0d],Leashed:0b,Health:20.0f,Bukkit.updateLevel:2,Silent:1b,LeftHanded:0b,Air:300s,OnGround:1b,Glowing:0b,NoAI:1b,Rotation:[207.0f,1.0f],HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":95,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":95,"minecraft:unbreakable":{}}}],ArmorDropChances:[0.085f,0.085f,0.085f,0.085f],CanBreakDoors:0b,Fire:0s,ArmorItems:[{},{},{},{id:"minecraft:stone_hoe",count:1,components:{"minecraft:damage":129,"minecraft:unbreakable":{},"minecraft:custom_data":{npcHead:102,lerp3End:-19,npcRotX:1,npcRotY:207,lerp2Increment:0,lerp2Time:0,lerp3Start:-7,lerp3Current:-19,lerp2Current:-4,lerp2Start:-46,lerp3Increment:0,lerp3Time:0,conv:4,lerp2End:-4}}}],CanPickUpLoot:0b,HurtTime:0s,DrownedConversionTime:-1,VillagerData:{profession:"minecraft:butcher"}}

kill @e[tag=chunkLoader]
