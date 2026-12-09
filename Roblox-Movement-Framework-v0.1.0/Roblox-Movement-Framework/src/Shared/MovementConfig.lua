-- Default settings for Roblox Movement Framework.
local MovementConfig = {
    DASH_POWER = 85,              -- Horizontal speed in studs/second.
    DASH_DURATION = 0.22,         -- Dash duration in seconds.
    DASH_COOLDOWN = 3,            -- Seconds between dashes.
    DASH_KEY = Enum.KeyCode.Q,     -- Keyboard dash key.
    ENABLE_EFFECTS = true,
    ENABLE_INPUT = true,
}
return table.freeze(MovementConfig)
