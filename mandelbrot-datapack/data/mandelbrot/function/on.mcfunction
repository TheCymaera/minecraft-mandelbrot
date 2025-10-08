function mandelbrot:off

tp @p 8 -60 28.5 0 0

execute at @p run summon minecraft:text_display ~ ~1 ~3 {text:" ",Tags:["mandelbrot"],transformation:{translation:[-.1f,0f,0f],scale:[8.0f,4.0f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},Rotation:[180f,0f],brightness:{sky:15,block:15}}

execute at @p run summon minecraft:text_display ~ ~1 ~.5 {text:" ",Tags:["mandelbrot"],transformation:{translation:[-.1f,0f,0f],scale:[8.0f,4.0f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},Rotation:[0f,0f],brightness:{sky:15,block:15}}
execute at @p run summon minecraft:text_display ~ ~1 ~-.5 {text:" ",Tags:["mandelbrot"],transformation:{translation:[-.1f,0f,0f],scale:[8.0f,4.0f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},Rotation:[180f,0f],brightness:{sky:15,block:15}}

execute at @p run summon minecraft:armor_stand ~ ~ ~4 {Silent:1b,Invulnerable:1b,Invisible:false,NoGravity:true,Tags:["mandelbrot","mandelbrot.glow"]}
effect give @e[tag=mandelbrot.glow] minecraft:glowing infinite 0 true

execute at @p run summon minecraft:interaction ~ ~ ~ {Tags:["mandelbrot"],width:1f,height:2f,response:true}