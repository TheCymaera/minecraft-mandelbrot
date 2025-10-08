# Debug shaders
Add after the `minecraft:entity_outline` render-pass in `assets/minecraft/post_effect/entity_outline.json`.

## Debug input
```json
{
	"vertex_shader": "minecraft:post/screenquad",
	"fragment_shader": "mandelbrot:post/debug/debug_input",
	"inputs": [
		{
			"sampler_name": "In",
			"target": "final"
		},
		{
			"sampler_name": "InputControl",
			"target": "minecraft:main"
		}
	],
	"output": "final"
},
```

## Debug State
```json
{
	"vertex_shader": "minecraft:post/screenquad",
	"fragment_shader": "mandelbrot:post/debug/debug_state",
	"inputs": [
		{
			"sampler_name": "In",
			"target": "final"
		},
		{
			"sampler_name": "State",
			"target": "state"
		}
	],
	"output": "final"
},
```