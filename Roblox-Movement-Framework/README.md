
# Roblox Movement Framework

A modular movement framework for Roblox games, built with Luau.

The project currently provides a configurable dash controller with optional visual effects. It is designed to be reusable, easy to configure, and beginner-friendly.

## Features

- Configurable directional dashing
- Q-key dash input by default
- R6 and R15 character support
- Adjustable dash power, duration, and cooldown
- Optional trail and burst effects
- Dash cooldown attributes for HUD integration
- Modular and reusable code structure

## Project Structure

```text
Roblox-Movement-Framework/
├── src/
│   ├── Client/
│   │   └── DashController.lua
│   ├── Effects/
│   │   └── DashEffects.lua
│   └── Shared/
│       └── MovementConfig.lua
├── examples/
│   └── MovementExample.client.lua
├── docs/
│   ├── CHANGELOG.md
│   └── SECURITY.md
├── CONTRIBUTING.md
├── LICENSE
├── VERSION
└── README.md
```

## Installation

### 1. Create the framework folders

In Roblox Studio, create this structure:

```text
ReplicatedStorage
└── MovementFramework
    ├── Client
    ├── Effects
    └── Shared
```

### 2. Add the ModuleScripts

Create these ModuleScripts and paste in their matching source files:

- `Client/DashController.lua`
- `Effects/DashEffects.lua`
- `Shared/MovementConfig.lua`

### 3. Add the example

Create a LocalScript named `MovementExample` inside:

`StarterPlayer > StarterPlayerScripts`

Copy the contents of `examples/MovementExample.client.lua` into it.

### 4. Test

Run the game and press Q to dash.

## Configuration

Open `src/Shared/MovementConfig.lua`.

| Setting | Default | Description |
|---|---:|---|
| DASH_POWER | 85 | Horizontal dash speed |
| DASH_DURATION | 0.22 | Dash duration in seconds |
| DASH_COOLDOWN | 3 | Cooldown in seconds |
| DASH_KEY | Q | Dash keyboard key |
| ENABLE_EFFECTS | true | Enable visual effects |
| ENABLE_INPUT | true | Enable keyboard input |

You can adjust these settings to suit your game.

## API

```lua
local controller = DashController.new(player)

controller:Start()

controller:Dash()

controller:IsReady()

controller:GetCooldownRemaining()

controller:Destroy()
```

Optional configuration and effects can be passed to the constructor.

## Cooldown Attributes

The controller updates two Player attributes:

- `DashCooldownRemaining`
- `DashReady`

These can be used to connect the framework to a custom HUD.

## Security Notice

This initial version uses client-side movement.

It is intended for prototyping and learning. Client-side movement alone is not secure against exploiters.

For competitive games, implement server-side validation, cooldown enforcement, and request rate limiting.

See `docs/SECURITY.md`.

## Roadmap

Planned improvements:

- Sprinting system
- Advanced directional movement
- Improved dash physics
- More visual effects
- Mobile input support
- Server-side movement validation
- Expanded documentation and examples

## Contributing

Contributions, suggestions, and bug reports are welcome.

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes.

## License

This project is licensed under the MIT License.

See [LICENSE](LICENSE) for details.
