# Roblox Movement Framework

A configurable client-side dash prototype for Roblox Luau.

## Features
- Q-key dash by default.
- Uses movement direction, or character facing when stationary.
- Horizontal velocity burst while preserving vertical velocity.
- Configurable power, duration, cooldown, and key.
- Optional local trail and burst effects.
- `DashCooldownRemaining` and `DashReady` Player attributes.
- Supports standard R6 and R15 characters.

## Install
Create this structure in Roblox Studio:

```text
ReplicatedStorage
└── MovementFramework
    ├── Client
    │   └── DashController (ModuleScript)
    ├── Shared
    │   └── MovementConfig (ModuleScript)
    └── Effects
        └── DashEffects (ModuleScript)

StarterPlayer
└── StarterPlayerScripts
    └── MovementExample (LocalScript)
```

Paste each matching source file from this repository into its ModuleScript/LocalScript.

## Settings
Edit `src/Shared/MovementConfig.lua`:
- `DASH_POWER`: horizontal speed in studs/second.
- `DASH_DURATION`: dash duration in seconds.
- `DASH_COOLDOWN`: cooldown in seconds.
- `DASH_KEY`: keyboard key.
- `ENABLE_EFFECTS`: enable/disable local visuals.
- `ENABLE_INPUT`: enable/disable keyboard input.

## API
```lua
local controller = DashController.new(player)
controller:Start()
controller:Dash()
controller:IsReady()
controller:GetCooldownRemaining()
controller:Destroy()
```

You can pass optional overrides: `DashController.new(player, config, effects)`.

## Security
This first release is a client-side prototype, not an anti-cheat solution. For competitive gameplay, implement server-side request validation, cooldown enforcement, and rate limiting. Never trust client attributes as authoritative.

## License
MIT. See `LICENSE`.
