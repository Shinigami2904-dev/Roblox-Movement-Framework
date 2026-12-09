-- Lightweight local-only trail and burst effects.
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")

local DashEffects = {}

local function getTrail(root)
    local trail = root:FindFirstChild("FrameworkDashTrail")
    if trail and trail:IsA("Trail") then
        return trail
    end

    local a0 = Instance.new("Attachment")
    a0.Name = "FrameworkDashTrail0"
    a0.Position = Vector3.new(0, 0.8, 0.35)
    a0.Parent = root

    local a1 = Instance.new("Attachment")
    a1.Name = "FrameworkDashTrail1"
    a1.Position = Vector3.new(0, -0.8, 0.35)
    a1.Parent = root

    trail = Instance.new("Trail")
    trail.Name = "FrameworkDashTrail"
    trail.Attachment0 = a0
    trail.Attachment1 = a1
    trail.Lifetime = 0.22
    trail.MinLength = 0.05
    trail.FaceCamera = true
    trail.LightEmission = 0.7
    trail.LightInfluence = 0
    trail.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 248, 224)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 210, 120)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 40)),
    })
    trail.Transparency = NumberSequence.new(0.15, 1)
    trail.WidthScale = NumberSequence.new(1, 0)
    trail.Enabled = false
    trail.Parent = root
    return trail
end

function DashEffects.Play(character, humanoid, root, direction)
    if not character or not humanoid or not root then return end

    local trail = getTrail(root)
    trail:Clear()
    trail.Enabled = true
    task.delay(0.28, function()
        if trail.Parent then trail.Enabled = false end
    end)

    local burst = Instance.new("Part")
    burst.Name = "FrameworkDashBurst"
    burst.Shape = Enum.PartType.Ball
    burst.Size = Vector3.new(1, 1, 1)
    burst.Material = Enum.Material.Neon
    burst.Color = Color3.fromRGB(255, 215, 135)
    burst.Transparency = 0.35
    burst.Anchored = true
    burst.CanCollide = false
    burst.CanTouch = false
    burst.CanQuery = false
    burst.CastShadow = false
    burst.CFrame = CFrame.new(root.Position)
    burst.Parent = workspace

    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Sphere
    mesh.Scale = Vector3.new(1.5, 1.5, 1.5)
    mesh.Parent = burst

    TweenService:Create(mesh, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Scale = Vector3.new(5, 2.5, 5)}):Play()
    TweenService:Create(burst, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Transparency = 1}):Play()
    Debris:AddItem(burst, 0.35)
end

function DashEffects.Cleanup(character)
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local trail = root:FindFirstChild("FrameworkDashTrail")
    if trail then trail.Enabled = false end
end

return DashEffects
