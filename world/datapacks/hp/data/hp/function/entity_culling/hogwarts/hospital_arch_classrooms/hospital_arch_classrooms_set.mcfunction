summon area_effect_cloud ~ ~ ~ {Radius:0.0f,Duration:1000,Particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}},Tags:[chunkLoader]}

execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 696 232 1 1 false @s
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 696 248 1 1 false @s
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 712 280 1 1 false @s


summon minecraft:armor_stand 711.77 65.00 282.74 {HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["hospitalArchClassroomEntity"],Motion:[0.0d,-0.0784000015258789d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Rotation:[162.09654f,78.523705f],HandItems:[{},{}],Fire:-1s,ArmorItems:[{},{},{},{id:"minecraft:diamond_sword",count:1,components:{"minecraft:damage":1510,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}

summon minecraft:armor_stand 703.60 59.00 241.14 {HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["hospitalArchClassroomEntity"],Motion:[0.0d,-0.0784000015258789d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Rotation:[-133.83174f,78.78461f],HandItems:[{},{}],Fire:-1s,ArmorItems:[{},{},{},{id:"minecraft:diamond_sword",count:1,components:{"minecraft:damage":1510,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}

summon minecraft:item_frame 698.97 60.50 235.50 {Motion:[0.0d,0.0d,0.0d],Facing:4b,ItemRotation:0b,Invulnerable:0b,Air:300s,OnGround:0b,PortalCooldown:0,Rotation:[90.0f,0.0f],FallDistance:0.0f,Item:{id:"minecraft:prismarine_shard",count:1},ItemDropChance:0.0f,Fire:-1s,TileY:60,TileX:698,TileZ:235,Tags:["hospitalArchClassroomEntity"]}
summon minecraft:item_frame 696.50 60.50 236.97 {Motion:[0.0d,0.0d,0.0d],Facing:2b,ItemRotation:0b,Invulnerable:0b,Air:300s,OnGround:0b,PortalCooldown:0,Rotation:[180.0f,0.0f],FallDistance:0.0f,Item:{id:"minecraft:prismarine_shard",count:1},ItemDropChance:0.0f,Fire:-1s,TileY:60,TileX:696,TileZ:236,Tags:["hospitalArchClassroomEntity"]}
summon minecraft:item_frame 695.03 59.50 233.50 {Motion:[0.0d,0.0d,0.0d],Facing:5b,ItemRotation:0b,Invulnerable:0b,Air:300s,OnGround:0b,PortalCooldown:0,Rotation:[270.0f,0.0f],FallDistance:0.0f,Item:{id:"minecraft:prismarine_crystals",count:1},ItemDropChance:0.0f,Fire:-1s,TileY:59,TileX:695,TileZ:233,Tags:["hospitalArchClassroomEntity"]}
summon minecraft:item_frame 698.50 60.50 230.03 {Motion:[0.0d,0.0d,0.0d],Facing:3b,ItemRotation:0b,Invulnerable:0b,Air:300s,OnGround:0b,PortalCooldown:0,Rotation:[0.0f,0.0f],FallDistance:0.0f,Item:{id:"minecraft:prismarine_shard",count:1},ItemDropChance:0.0f,Fire:-1s,TileY:60,TileX:698,TileZ:230,Tags:["hospitalArchClassroomEntity"]}
summon minecraft:item_frame 696.03 60.50 238.50 {Motion:[0.0d,0.0d,0.0d],Facing:5b,ItemRotation:0b,Invulnerable:0b,Air:300s,OnGround:0b,PortalCooldown:0,Rotation:[270.0f,0.0f],FallDistance:0.0f,Item:{id:"minecraft:prismarine_shard",count:1},ItemDropChance:0.0f,Fire:-1s,TileY:60,TileX:696,TileZ:238,Tags:["hospitalArchClassroomEntity"]}


kill @e[tag=chunkLoader]

scoreboard players set hospitalArchClassroomsIsCulled global 0
