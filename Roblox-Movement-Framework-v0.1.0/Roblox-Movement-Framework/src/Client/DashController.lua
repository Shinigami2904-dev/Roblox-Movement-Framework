-- Client-side dash controller. Server validation is required for competitive games.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DashController = {}
DashController.__index = DashController

local function flat(v)
    return Vector3.new(v.X, 0, v.Z)
end

local function defaultConfig()
    local package = ReplicatedStorage:WaitForChild("MovementFramework")
    return require(package:WaitForChild("Shared"):WaitForChild("MovementConfig"))
end

local function defaultEffects()
    local package = ReplicatedStorage:WaitForChild("MovementFramework")
    return require(package:WaitForChild("Effects"):WaitForChild("DashEffects"))
end

function DashController.new(player, config, effects)
    player = player or Players.LocalPlayer
    assert(player, "DashController.new requires a Player")

    local self = setmetatable({}, DashController)
    self.Player = player
    self.Config = config or defaultConfig()
    self.Effects = effects or defaultEffects()
    self._cooldownEndsAt = 0
    self._dashEndsAt = 0
    self._direction = Vector3.zero
    self._connections = {}
    self._started = false
    self._destroyed = false
    self.CooldownChanged = Instance.new("BindableEvent")
    self.DashStateChanged = Instance.new("BindableEvent")

    player:SetAttribute("DashCooldownRemaining", 0)
    player:SetAttribute("DashReady", true)
    return self
end

function DashController:_parts()
    local character = self.Player.Character
    if not character then return nil, nil, nil end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then
        return nil, nil, nil
    end
    return character, humanoid, root
end

function DashController:GetCooldownRemaining()
    return math.max(0, self._cooldownEndsAt - os.clock())
end

function DashController:IsReady()
    return not self._destroyed and os.clock() >= self._cooldownEndsAt
        and self:_parts() ~= nil
end

function DashController:Dash()
    if self._destroyed then return false, "Controller destroyed" end
    local now = os.clock()
    if now < self._cooldownEndsAt then return false, "Dash on cooldown" end

    local character, humanoid, root = self:_parts()
    if not character then return false, "Character not ready" end

    local direction = flat(humanoid.MoveDirection)
    if direction.Magnitude < 0.1 then direction = flat(root.CFrame.LookVector) end
    if direction.Magnitude < 0.1 then return false, "No valid direction" end

    direction = direction.Unit
    self._direction = direction
    self._dashEndsAt = now + self.Config.DASH_DURATION
    self._cooldownEndsAt = now + self.Config.DASH_COOLDOWN

    local velocity = root.AssemblyLinearVelocity
    root.AssemblyLinearVelocity = Vector3.new(
        direction.X * self.Config.DASH_POWER,
        velocity.Y,
        direction.Z * self.Config.DASH_POWER
    )

    if self.Config.ENABLE_EFFECTS and self.Effects and self.Effects.Play then
        self.Effects.Play(character, humanoid, root, direction)
    end
    self.DashStateChanged:Fire(true)
    return true
end

function DashController:_update()
    if self._destroyed then return end
    local now = os.clock()

    if now < self._dashEndsAt then
        local _, _, root = self:_parts()
        if root then
            local velocity = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(
                self._direction.X * self.Config.DASH_POWER,
                velocity.Y,
                self._direction.Z * self.Config.DASH_POWER
            )
        else
            self._dashEndsAt = 0
        end
    elseif self._dashEndsAt ~= 0 then
        self._dashEndsAt = 0
        self.DashStateChanged:Fire(false)
    end

    local remaining = self:GetCooldownRemaining()
    self.Player:SetAttribute("DashCooldownRemaining", math.floor(remaining * 100 + 0.5) / 100)
    self.Player:SetAttribute("DashReady", remaining <= 0)
    self.CooldownChanged:Fire(remaining)
end

function DashController:Start()
    if self._started or self._destroyed then return self end
    self._started = true

    table.insert(self._connections, RunService.Heartbeat:Connect(function()
        self:_update()
    end))

    if self.Config.ENABLE_INPUT then
        table.insert(self._connections, UserInputService.InputBegan:Connect(function(input, processed)
            if not processed and input.KeyCode == self.Config.DASH_KEY then
                self:Dash()
            end
        end))
    end

    table.insert(self._connections, self.Player.CharacterAdded:Connect(function()
        self._dashEndsAt = 0
        self._cooldownEndsAt = 0
        self.Player:SetAttribute("DashCooldownRemaining", 0)
        self.Player:SetAttribute("DashReady", true)
        self.DashStateChanged:Fire(false)
    end))

    table.insert(self._connections, self.Player.CharacterRemoving:Connect(function(character)
        self._dashEndsAt = 0
        if self.Effects and self.Effects.Cleanup then
            self.Effects.Cleanup(character)
        end
    end))
    return self
end

function DashController:Destroy()
    if self._destroyed then return end
    self._destroyed = true
    for _, connection in ipairs(self._connections) do connection:Disconnect() end
    table.clear(self._connections)

    local character = self.Player.Character
    if character and self.Effects and self.Effects.Cleanup then
        self.Effects.Cleanup(character)
    end
    self.CooldownChanged:Destroy()
    self.DashStateChanged:Destroy()
end

return DashController
