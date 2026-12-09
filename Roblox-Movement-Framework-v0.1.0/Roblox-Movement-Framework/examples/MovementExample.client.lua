-- LocalScript in StarterPlayer > StarterPlayerScripts.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local package = ReplicatedStorage:WaitForChild("MovementFramework")
local DashController = require(package:WaitForChild("Client"):WaitForChild("DashController"))

local controller = DashController.new(player)
controller:Start()

-- Call controller:Dash() from another LocalScript for a mobile button.
-- Listen to controller.CooldownChanged.Event to update a custom HUD.
