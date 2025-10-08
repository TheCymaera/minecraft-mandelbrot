scoreboard objectives add mandelbrot dummy

# Setup constants
scoreboard players set BIT_FLAG_LEFT mandelbrot 8
scoreboard players set BIT_FLAG_RIGHT mandelbrot 16
scoreboard players set BIT_FLAG_BACKWARD mandelbrot 32
scoreboard players set BIT_FLAG_FORWARD mandelbrot 64
scoreboard players set BIT_FLAG_SNEAK mandelbrot 128
scoreboard players set BIT_FLAG_JUMP mandelbrot 2048

scoreboard players set BIT_FLAG_ENABLED mandelbrot 8388608

scoreboard players set BITSHIFT_ITEM_ID mandelbrot 4096

scoreboard players set SPEED_ID_MAX mandelbrot 4

scoreboard players set ITEM_JULIA mandelbrot 1
scoreboard players set ITEM_EXPONENT mandelbrot 2
scoreboard players set ITEM_JULIA_TO_EXPONENT mandelbrot 3
scoreboard players set ITEM_SPEED_1.00 mandelbrot 4
scoreboard players set ITEM_SPEED_0.50 mandelbrot 5
scoreboard players set ITEM_SPEED_0.25 mandelbrot 6
scoreboard players set ITEM_SPEED_0.10 mandelbrot 7
scoreboard players set ITEM_LOAD_MANDELBROT mandelbrot 8
scoreboard players set ITEM_LOAD_JULIA mandelbrot 9
scoreboard players set ITEM_LOAD_EXPONENTIAL mandelbrot 10

function mandelbrot:on