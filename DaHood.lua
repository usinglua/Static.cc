


local function cooked(Sex3)

if Sex3 then  
   
 
if getgenv().executed then
        return  
    end
   getgenv().executed = true
print("hi")

local startTime = os.clock()


repeat wait() until game:IsLoaded()


-- Fetch independent dependencies together; cache only executable UI dependencies.
local StaticBoot = {jobs = {}, cache = "Static/Cache"}
function StaticBoot.fetch(url)
    if StaticBoot.jobs[url] then return end
    local job = {done = false}
    StaticBoot.jobs[url] = job
    task.spawn(function()
        job.ok, job.source = pcall(game.HttpGet, game, url)
        job.done = true
    end)
end
function StaticBoot.load(url, name)
    local path = StaticBoot.cache .. "/" .. name .. "-v2.lua"
    if type(isfile) == "function" and type(readfile) == "function" then
        local ok, cached = pcall(function() return isfile(path) and readfile(path) end)
        if ok and type(cached) == "string" then
            local compiled = loadstring(cached)
            if compiled then return compiled() end
        end
    end
    StaticBoot.fetch(url)
    local job = StaticBoot.jobs[url]
    while not job.done do task.wait() end
    assert(job.ok, "Static.cc dependency download failed: " .. name)
    local compiled, err = loadstring(job.source)
    assert(compiled, err)
    if type(writefile) == "function" and type(makefolder) == "function" then
        pcall(function()
            if not isfolder("Static") then makefolder("Static") end
            if not isfolder(StaticBoot.cache) then makefolder(StaticBoot.cache) end
            writefile(path, job.source)
        end)
    end
    return compiled()
end
StaticBoot.cursorURL = "https://gist.githubusercontent.com/CongoOhioDog/53ec2f8bdde91bda1d9a17fe5d11e23f/raw/1e5dde366ce1f20ea6621ed230837eb69f441dbc/gistfile1.txt"
StaticBoot.fetch(StaticBoot.cursorURL)
StaticBoot.bootstrapURL = "https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua"
StaticBoot.fetch(StaticBoot.bootstrapURL)


if not LPH_OBFUSCATED then
    LPH_JIT = function(...) return ... end
LPH_NO_VIRTUALIZE  = function(...) return ... end
end


local getcustom = type(getcustomasset) == "function" or type(getsynasset) == "function"

local  Library

local executorName = type(identifyexecutor) == "function" and identifyexecutor() or "Unknown"
local assetsupport = executorName:find("Wave") or executorName:find("Seliware") or executorName:find("AWP") or executorName:find("Argon") or executorName:find("Swift")



if assetsupport then
    Library = StaticBoot.load("https://pastebin.com/raw/LixdnWjB", "desktop-ui")
else
    Library = StaticBoot.load("https://gist.githubusercontent.com/CongoOhioDog/35476decfcca390e13120470a8907d26/raw/ec47708b7c28850ea497567972fee63c91f5a893/lol", "mobile-ui")
end




-- Complete bootstrap before installing hooks so a late dependency cannot replace them.
pcall(StaticBoot.load, StaticBoot.bootstrapURL, "bootstrap")
local Flags = Library.Flags

local function getAsset(path)
    local resolver = getcustomasset or getsynasset
    local fullPath = "images_stuff/" .. path
    if resolver and type(isfile) == "function" and isfile(fullPath) then
        local ok, asset = pcall(resolver, fullPath)
        if ok then return asset end
    end
    return nil
end

local Static = {
    Tech = {
        Enabled = false,
        AutoPrediction = false,
        AutoPredMode = "PingBased",
        APMODE = "Calculate",
        
        RealPart = "HumanoidRootPart",
        SelectedPart = "HumanoidRootPart",
        AirPart = "RightFoot",
        
        HorizontalPrediction = 0.1,
        VerticalPrediction = 0.1,
        HorizontalPrediction2 = 0.1,
        VerticalPrediction2 = 0.1,
        
        jumpoffset = 0,
        jumpoffset2 = -0.3,
        jumpoffset3 = 0.270,
        
        ShootDelay = 0.22,
        NoGroundShot = false,
        AutoAir = false,
        
        TracerEnabled = true,
        LookAt = false,
        
        Camera = false,
        CamPrediction1 = 0.1,
        CamPrediction2 = 0.1,
        SilentMode = false, 
        smoothness = 0.9,
        speedvalue = 1,
        WalkSpeed = 32,
        MacroSpeed = 0.2,
        AntiCurve = false,
        ResolverEnabled = false,
        
        easingStyle = "Sine",
        easingDirection = "Out",
isTargetPlrMode = true,
        shootDelay = 0.114,
        lastShootTime = 0,
TriggerPot = true, 
        
        JumpBreak = false,
        network = false,
        UseVertical = false,
        DotC = Color3.fromRGB(0, 0, 0),
WallCheck = false,
FriendCheck = false, 
 KOCheck = false, 
SeatedCheck = false, 
TeamCheck = false,
UnlockOnKO = false,
CamWallCheck = false, 
CAMKo = false,
bool_at_tp = false, 
MacroDance = "YungBlud",
MacroDanceDelay = 0.300,
    }
}

Static.Tech.SelectedPart = Static.Tech.RealPart




local Sleeping = false

local TargetAimbot = {
    Enabled = true,
    Keybind = Enum.KeyCode.Q,
    Autoselect = false,
    Prediction = 0.145, 
    RealPrediction = 0.145, 
    Resolver = false, 
    ResolverType = "Recalculate", 
    JumpOffset = 0.06, 
    RealJumpOffset = 0.09, 
    HitParts = {"HumanoidRootPart"}, 
    RealHitPart = "HumanoidRootPart", 
    KoCheck = false, 
    LookAt = false,
    CSync = {
        Enabled = false,
        Type = "Orbit",
        Distance = 10,
        Height = 2,
        Speed = 10,
        RandomAmount = 10,
        Color = Color3.fromRGB(255, 255, 255),
        Saved = nil,
        Visualize = false,
    },
    ViewAt = false,
    Tracer = false,
    Highlight = true,
    HighlightColor1 =Color3.fromRGB(255, 255, 255),
    HighlightColor2 =Color3.fromRGB(255, 255, 255),
    Stats = false, 
    UseFov = false,
    HitEffect = false,
    HitEffectType = "Coom", --  {{ Nova, Crescent Slash, Coom, Cosmic Explosion, Slash, Atomic Slash, Aura Burst }}
    HitEffectColor = Color3.fromRGB(255, 255, 255),
    HitSounds = false,
    HitSound = "Bameware",
    HitChams = false,
    HitChamsMaterial = Enum.Material.Neon,
    HitChamsDuration = 2,
    HitChamsColor = Color3.fromRGB(255, 0, 0),
    HitChamColorEnabled = false,
    HitChamsTransparency = 0,
    HitChamsAcc = false, 
   SkeleColor = Color3.fromRGB(155, 0, 155)

}

local  Highlight = false





local function toggleAimViewer()
    local player = game:GetService("Players").LocalPlayer
    local function reveal()
        local gui = player.PlayerGui:FindFirstChild("gui")
        local settings = gui and gui:FindFirstChild("Settings")
        local scrolling = settings and settings:FindFirstChild("ScrollingFrame")
        local viewer = scrolling and scrolling:FindFirstChild("aimviewer")
        if viewer then viewer.Visible = true end
    end
    player.CharacterAdded:Connect(function() task.defer(reveal) end)
    task.defer(reveal)
end

local UserInputService, Players, ReplicatedStorage, RunService, Workspace, Stats = 
    cloneref(game:GetService("UserInputService")), cloneref(game:GetService("Players")), cloneref(game:GetService("ReplicatedStorage")), 
    cloneref(game:GetService("RunService")), cloneref(game:GetService("Workspace")), cloneref(game:GetService("Stats"))

local CoreGui, StarterGui, SoundService, HttpService = 
    cloneref(game:GetService("CoreGui")), cloneref(game:GetService("StarterGui")), cloneref(game:GetService("SoundService")), cloneref(game:GetService("HttpService"))

local LocalPlayer = cloneref(Players.LocalPlayer)
local Camera = cloneref(Workspace.CurrentCamera)

local TargBindEnabled, TargetPlr, TargResolvePos = true, nil, nil

local StaticRuntime = {
    players = Players:GetPlayers(), friends = {},
    resolverPart = nil, resolverPosition = nil, resolverTime = 0,
    resolverVelocity = Vector3.zero, frame = 0, predictedFrame = -1,
    predictionElapsed = 0, healthElapsed = 0, selectionElapsed = 0,
    raycast = RaycastParams.new(),
}
Players.PlayerAdded:Connect(function(player)
    table.insert(StaticRuntime.players, player)
end)
Players.PlayerRemoving:Connect(function(player)
    local index = table.find(StaticRuntime.players, player)
    if index then table.remove(StaticRuntime.players, index) end
    StaticRuntime.friends[player.UserId] = nil
    if TargetPlr == player then TargetPlr = nil end
end)
function StaticRuntime.isFriend(player)
    local cached = StaticRuntime.friends[player.UserId]
    if not cached then
        cached = {value = false, time = -math.huge}
        StaticRuntime.friends[player.UserId] = cached
    end
    if not cached.pending and os.clock() - cached.time >= 30 then
        cached.pending = true
        task.spawn(function()
            local ok, value = pcall(LocalPlayer.IsFriendsWith, LocalPlayer, player.UserId)
            if ok then cached.value = value end
            cached.time, cached.pending = os.clock(), false
        end)
    end
    -- Until the first response arrives, skip unknown players when Friend Check is on.
    return cached.time == -math.huge or cached.value
end

RunService.PreSimulation:Connect(function()
    StaticRuntime.frame += 1
end)
local TargHighlight = Instance.new("Highlight")


local AvatarEditorService = game:GetService("AvatarEditorService")
TargHighlight.Parent = CoreGui
TargHighlight.FillColor = TargetAimbot.HighlightColor1
TargHighlight.OutlineColor = TargetAimbot.HighlightColor2
TargHighlight.FillTransparency = 0.5
TargHighlight.OutlineTransparency = 0
TargHighlight.Enabled = false

local AChams = false
local  updateBreatheEffect = LPH_NO_VIRTUALIZE(function() 
    if AChams then
        local breathe_effect = math.atan(math.sin(tick() * 2)) * 2 / math.pi
        TargHighlight.FillTransparency = 100 * breathe_effect * 0.01
        TargHighlight.OutlineTransparency = 100 * breathe_effect * 0.01
    end
end) 




local HitEffectModule = {
    Locals = {
        Type = {
            ["Nova"] = nil,
            ["Crescent Slash"] = nil,
            ["Coom"] = nil,
            ["Cosmic Explosion"] = nil,
            ["Slash"] = nil,
            ["Atomic Slash"] = nil,
            ["AuraBurst"] = nil,
            ["Thunder"] = nil, 
        },
    },
    Functions = {},
    Settings = {HitEffect = {Color = TargetAimbot.HitEffectColor}}
}

-- Custom hit sounds use existing local files; no audio downloads block startup.

local hitsounds = {
    ["RIFK7"]          = "rbxassetid://9102080552",
    ["Bubble"]         = "rbxassetid://9102092728",
    ["Minecraft"]      = "rbxassetid://5869422451",
    ["Cod"]            = "rbxassetid://160432334",
    ["Bameware"]       = "rbxassetid://6565367558",
    ["Neverlose"]      = "rbxassetid://6565370984",
    ["Gamesense"]      = "rbxassetid://4817809188",
    ["Rust"]           = "rbxassetid://6565371338",
    ["BlackPencil"]    = getAsset("BlackPencil.mp3"),
    ["UWU"]            = getAsset("Uwu.mp3"),
    ["Plooh"]          = getAsset("plooh.mp3"),
    ["Moan"]           = getAsset("Hrntai.mp3"),
    ["Hentai"]         = getAsset("Henta01.mp3"),
    ["Bruh"]           = getAsset("Bruh.mp3"),
    ["BoneBreakage"]   = getAsset("BoneBreakage.mp3"),
    ["Fein"]           = getAsset("Fein.mp3"),
    ["Unicorn"]        = getAsset("Unicorn.mp3"),
    ["Kitty"]          = getAsset("Kitty.mp3"),
    ["Bird"]           = getAsset("Bird.mp3"),
    ["BirthdayCake"]   = getAsset("BirthdayCake.mp3"),
    ["KenCarson"]      = getAsset("KenCarson.mp3")
}


local HitChamsFolder = Instance.new("Folder")
HitChamsFolder.Name = "HitChamsFolder"
HitChamsFolder.Parent = Workspace

--// Crescent Slash

do
local Attachment = Instance.new("Attachment")
Attachment.Name = "Attachment"

HitEffectModule.Locals.Type["Crescent Slash"] = Attachment

local Glow = Instance.new("ParticleEmitter")
Glow.Name = "Glow"
Glow.Lifetime = NumberRange.new(0.16, 0.16)
Glow.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1421725, 0.6182796), NumberSequenceKeypoint.new(1, 1)})
Glow.Color = ColorSequence.new(Color3.fromRGB(91, 177, 252))
Glow.Speed = NumberRange.new(0, 0)
Glow.Brightness = 5
Glow.Size = NumberSequence.new(9.1873131, 16.5032349)
Glow.Enabled = false
Glow.ZOffset = -0.0565939
Glow.Rate = 50
Glow.Texture = "rbxassetid://8708637750"

local Gradient1 = Instance.new("ParticleEmitter")
Gradient1.Name = "Gradient1"
Gradient1.Lifetime = NumberRange.new(0.3, 0.3)
Gradient1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.3), NumberSequenceKeypoint.new(1, 1)})
Gradient1.Color = ColorSequence.new(Color3.fromRGB(115, 201, 255))
Gradient1.Speed = NumberRange.new(0, 0)
Gradient1.Brightness = 6
Gradient1.Size = NumberSequence.new(0, 11.6261358)
Gradient1.Enabled = false
Gradient1.ZOffset = 0.9187313
Gradient1.Rate = 50
Gradient1.Texture = "rbxassetid://8196169974"
Gradient1.Parent = Attachment

local Shards = Instance.new("ParticleEmitter")
Shards.Name = "Shards"
Shards.Lifetime = NumberRange.new(0.19, 0.7)
Shards.SpreadAngle = Vector2.new(-90, 90)
Shards.Color = ColorSequence.new(Color3.fromRGB(108, 184, 255))
Shards.Drag = 10
Shards.VelocitySpread = -90
Shards.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5705521, 0.4125001), NumberSequenceKeypoint.new(1, -0.9375)})
Shards.Speed = NumberRange.new(97.7530136, 146.9970093)
Shards.Brightness = 4
Shards.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.284774, 1.2389833, 0.1534118), NumberSequenceKeypoint.new(1, 0)})
Shards.Enabled = false
Shards.Acceleration = Vector3.new(0, -56.961341857910156, 0)
Shards.ZOffset = 0.5705321
Shards.Rate = 50
Shards.Texture = "rbxassetid://8030734851"
Shards.Rotation = NumberRange.new(90, 90)
Shards.Orientation = Enum.ParticleOrientation.VelocityParallel
Shards.Parent = Attachment

local ShardsDark = Instance.new("ParticleEmitter")
ShardsDark.Name = "ShardsDark"
ShardsDark.Lifetime = NumberRange.new(0.19, 0.35)
ShardsDark.SpreadAngle = Vector2.new(-90, 90)
ShardsDark.Color = ColorSequence.new(Color3.fromRGB(108, 184, 255))
ShardsDark.Drag = 10
ShardsDark.VelocitySpread = -90
ShardsDark.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5705521, 0.4125001), NumberSequenceKeypoint.new(1, -0.9375)})
ShardsDark.Speed = NumberRange.new(97.7530136, 146.9970093)
ShardsDark.Brightness = 4
ShardsDark.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.290774, 0.6734411, 0.1534118), NumberSequenceKeypoint.new(1, 0)})
ShardsDark.Enabled = false
ShardsDark.ZOffset = 0.5705321
ShardsDark.Rate = 50
ShardsDark.Texture = "rbxassetid://8030734851"
ShardsDark.Rotation = NumberRange.new(90, 90)
ShardsDark.Orientation = Enum.ParticleOrientation.VelocityParallel
ShardsDark.Parent = Attachment

local Specs = Instance.new("ParticleEmitter")
Specs.Name = "Specs"
Specs.Lifetime = NumberRange.new(0.33, 1.4)
Specs.SpreadAngle = Vector2.new(360, -1000)
Specs.Color = ColorSequence.new(Color3.fromRGB(98, 174, 255))
Specs.Drag = 10
Specs.VelocitySpread = 360
Specs.Speed = NumberRange.new(36.7492523, 146.9970093)
Specs.Brightness = 7
Specs.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.200774, 2.0311937, 0.4363973), NumberSequenceKeypoint.new(1, 0)})
Specs.Enabled = false
Specs.Acceleration = Vector3.new(0, 36.74925231933594, 0)
Specs.Rate = 50
Specs.Texture = "rbxassetid://8030760338"
Specs.EmissionDirection = Enum.NormalId.Right
Specs.Parent = Attachment

local Specs1 = Instance.new("ParticleEmitter")
Specs1.Name = "Specs"
Specs1.Lifetime = NumberRange.new(0.33, 1.75)
Specs1.SpreadAngle = Vector2.new(90, -90)
Specs1.Color = ColorSequence.new(Color3.fromRGB(106, 171, 255))
Specs1.Drag = 9
Specs1.VelocitySpread = 90
Specs1.Speed = NumberRange.new(42.2616425, 73.4985046)
Specs1.Brightness = 6
Specs1.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.210774, 0.3978962, 0.1855686), NumberSequenceKeypoint.new(1, 0)})
Specs1.Enabled = false
Specs1.Acceleration = Vector3.new(0, -20.21208953857422, 0)
Specs1.ZOffset = 0.5144895
Specs1.Rate = 50
Specs1.Texture = "rbxassetid://8030760338"
Specs1.Parent = Attachment

local Specs2 = Instance.new("ParticleEmitter")
Specs2.Name = "Specs"
Specs2.Lifetime = NumberRange.new(0.19, 1.2)
Specs2.SpreadAngle = Vector2.new(360, -1000)
Specs2.Color = ColorSequence.new(Color3.fromRGB(98, 174, 255))
Specs2.Drag = 10
Specs2.VelocitySpread = 360
Specs2.Speed = NumberRange.new(36.7492523, 146.9970093)
Specs2.Brightness = 7
Specs2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.200774, 2.0311937, 0.4363973), NumberSequenceKeypoint.new(1, 0)})
Specs2.Enabled = false
Specs2.Acceleration = Vector3.new(0, 36.74925231933594, 0)
Specs2.Rate = 50
Specs2.Texture = "rbxassetid://8030760338"
Specs2.EmissionDirection = Enum.NormalId.Right
Specs2.Parent = Attachment

local Specs21 = Instance.new("ParticleEmitter")
Specs21.Name = "Specs2"
Specs21.Lifetime = NumberRange.new(0.19, 1.35)
Specs21.SpreadAngle = Vector2.new(90, -90)
Specs21.Color = ColorSequence.new(Color3.fromRGB(106, 171, 255))
Specs21.Drag = 12
Specs21.VelocitySpread = 90
Specs21.Speed = NumberRange.new(42.2616425, 73.4985046)
Specs21.Brightness = 6
Specs21.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.216774, 0.5721694, 0.1855686), NumberSequenceKeypoint.new(1, 0)})
Specs21.Enabled = false
Specs21.Acceleration = Vector3.new(0, -20.21208953857422, 0)
Specs21.ZOffset = 0.5144895
Specs21.Rate = 50
Specs21.Texture = "rbxassetid://8030760338"
Specs21.Parent = Attachment

local ddddddddddddddddddd = Instance.new("ParticleEmitter")
ddddddddddddddddddd.Name = "ddddddddddddddddddd"
ddddddddddddddddddd.Lifetime = NumberRange.new(0.19, 0.37)
ddddddddddddddddddd.SpreadAngle = Vector2.new(90, -90)
ddddddddddddddddddd.LockedToPart = true
ddddddddddddddddddd.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6429392, 0), NumberSequenceKeypoint.new(1, 0)})
ddddddddddddddddddd.LightEmission = 1
ddddddddddddddddddd.Color = ColorSequence.new(Color3.fromRGB(90, 184, 255), Color3.fromRGB(165, 251, 255))
ddddddddddddddddddd.Drag = 6
ddddddddddddddddddd.TimeScale = 0.7
ddddddddddddddddddd.VelocitySpread = 90
ddddddddddddddddddd.Speed = NumberRange.new(81.5833435, 110.2477646)
ddddddddddddddddddd.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.410774, 0.6711507, 0.3356177), NumberSequenceKeypoint.new(1, 0)})
ddddddddddddddddddd.Enabled = false
ddddddddddddddddddd.Acceleration = Vector3.new(0, -81.58334350585938, 0)
ddddddddddddddddddd.ZOffset = 0.8345273
ddddddddddddddddddd.Rate = 50
ddddddddddddddddddd.Texture = "rbxassetid://1053546634"
ddddddddddddddddddd.RotSpeed = NumberRange.new(-444, 166)
ddddddddddddddddddd.Rotation = NumberRange.new(-360, 360)
ddddddddddddddddddd.Parent = Attachment

local large_shard = Instance.new("ParticleEmitter")
large_shard.Name = "large_shard"
large_shard.Lifetime = NumberRange.new(0.19, 0.28)
large_shard.SpreadAngle = Vector2.new(-90, 90)
large_shard.Color = ColorSequence.new(Color3.fromRGB(108, 184, 255))
large_shard.Drag = 10
large_shard.VelocitySpread = -90
large_shard.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5705521, 0.4125001), NumberSequenceKeypoint.new(1, -0.9375)})
large_shard.Speed = NumberRange.new(97.7530136, 146.9970093)
large_shard.Brightness = 4
large_shard.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.260774, 3.515605, 0.1534118), NumberSequenceKeypoint.new(1, 0)})
large_shard.Enabled = false
large_shard.ZOffset = 0.5705321
large_shard.Rate = 50
large_shard.Texture = "rbxassetid://8030734851"
large_shard.Rotation = NumberRange.new(90, 90)
large_shard.Orientation = Enum.ParticleOrientation.VelocityParallel
large_shard.Parent = Attachment

local out_Specs = Instance.new("ParticleEmitter")
out_Specs.Name = "out_Specs"
out_Specs.Lifetime = NumberRange.new(0.19, 1)
out_Specs.SpreadAngle = Vector2.new(44, -1000)
out_Specs.Color = ColorSequence.new(Color3.fromRGB(98, 174, 255))
out_Specs.Drag = 10
out_Specs.VelocitySpread = 44
out_Specs.Speed = NumberRange.new(36.7492523, 146.9970093)
out_Specs.Brightness = 7
out_Specs.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.244774, 0.5469525, 0.1433053), NumberSequenceKeypoint.new(1, 0)})
out_Specs.Enabled = false
out_Specs.Acceleration = Vector3.new(0, -3.215559720993042, 0)
out_Specs.Rate = 50
out_Specs.Texture = "rbxassetid://8030760338"
out_Specs.EmissionDirection = Enum.NormalId.Right
out_Specs.Parent = Attachment

local Effect = Instance.new("ParticleEmitter")
Effect.Name = "Effect"
Effect.Lifetime = NumberRange.new(0.4, 0.7)
Effect.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
Effect.SpreadAngle = Vector2.new(360, -360)
Effect.LockedToPart = true
Effect.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1070999, 0.19375), NumberSequenceKeypoint.new(0.7761194, 0.88125), NumberSequenceKeypoint.new(1, 1)})
Effect.LightEmission = 1
Effect.Color = ColorSequence.new(Color3.fromRGB(92, 161, 252))
Effect.Drag = 1
Effect.VelocitySpread = 360
Effect.Speed = NumberRange.new(0.0036749, 0.0036749)
Effect.Brightness = 2.0999999
Effect.Size = NumberSequence.new(6.9680691, 9.9213123)
Effect.Enabled = false
Effect.ZOffset = 0.4777403
Effect.Rate = 50
Effect.Texture = "rbxassetid://9484012464"
Effect.RotSpeed = NumberRange.new(-150, -150)
Effect.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
Effect.Rotation = NumberRange.new(50, 50)
Effect.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Effect.Parent = Attachment

local Crescents = Instance.new("ParticleEmitter")
Crescents.Name = "Crescents"
Crescents.Lifetime = NumberRange.new(0.19, 0.38)
Crescents.SpreadAngle = Vector2.new(-360, 360)
Crescents.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1932907, 0), NumberSequenceKeypoint.new(0.778754, 0), NumberSequenceKeypoint.new(1, 1)})
Crescents.LightEmission = 1
Crescents.Color = ColorSequence.new(Color3.fromRGB(92, 161, 252))
Crescents.VelocitySpread = -360
Crescents.Speed = NumberRange.new(0.0826858, 0.0826858)
Crescents.Brightness = 20
Crescents.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.398774, 8.8026266, 2.2834616), NumberSequenceKeypoint.new(1, 11.477972, 1.860431)})
Crescents.Enabled = false
Crescents.ZOffset = 0.4542207
Crescents.Rate = 50
Crescents.Texture = "rbxassetid://12509373457"
Crescents.RotSpeed = NumberRange.new(800, 1000)
Crescents.Rotation = NumberRange.new(-360, 360)
Crescents.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Crescents.Parent = Attachment
end

do --// Cosmic Explosion


local Attachment = Instance.new("Attachment")
Attachment.Name = "Attachment"

HitEffectModule.Locals.Type["Cosmic Explosion"] = Attachment

local Glow = Instance.new("ParticleEmitter")
Glow.Name = "Glow"
Glow.Lifetime = NumberRange.new(0.16, 0.16)
Glow.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1421725, 0.6182796), NumberSequenceKeypoint.new(1, 1)})
Glow.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Glow.Speed = NumberRange.new(0, 0)
Glow.Brightness = 5
Glow.Size = NumberSequence.new(9.1873131, 16.5032349)
Glow.Enabled = false
Glow.ZOffset = -0.0565939
Glow.Rate = 50
Glow.Texture = "rbxassetid://8708637750"
Glow.Parent = Attachment

local Effect = Instance.new("ParticleEmitter")
Effect.Name = "Effect"
Effect.Lifetime = NumberRange.new(0.4, 0.7)
Effect.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
Effect.SpreadAngle = Vector2.new(360, -360)
Effect.LockedToPart = true
Effect.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1070999, 0.19375), NumberSequenceKeypoint.new(0.7761194, 0.88125), NumberSequenceKeypoint.new(1, 1)})
Effect.LightEmission = 1
Effect.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Effect.Drag = 1
Effect.VelocitySpread = 360
Effect.Speed = NumberRange.new(0.0036749, 0.0036749)
Effect.Brightness = 2.0999999
Effect.Size = NumberSequence.new(6.9680691, 9.9213123)
Effect.Enabled = false
Effect.ZOffset = 0.4777403
Effect.Rate = 50
Effect.Texture = "rbxassetid://9484012464"
Effect.RotSpeed = NumberRange.new(-150, -150)
Effect.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
Effect.Rotation = NumberRange.new(50, 50)
Effect.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Effect.Parent = Attachment

local Gradient1 = Instance.new("ParticleEmitter")
Gradient1.Name = "Gradient1"
Gradient1.Lifetime = NumberRange.new(0.3, 0.3)
Gradient1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.3), NumberSequenceKeypoint.new(1, 1)})
Gradient1.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Gradient1.Speed = NumberRange.new(0, 0)
Gradient1.Brightness = 6
Gradient1.Size = NumberSequence.new(0, 11.6261358)
Gradient1.Enabled = false
Gradient1.ZOffset = 0.9187313
Gradient1.Rate = 50
Gradient1.Texture = "rbxassetid://8196169974"
Gradient1.Parent = Attachment

local Shards = Instance.new("ParticleEmitter")
Shards.Name = "Shards"
Shards.Lifetime = NumberRange.new(0.19, 0.7)
Shards.SpreadAngle = Vector2.new(-90, 90)
Shards.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Shards.Drag = 10
Shards.VelocitySpread = -90
Shards.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5705521, 0.4125001), NumberSequenceKeypoint.new(1, -0.9375)})
Shards.Speed = NumberRange.new(97.7530136, 146.9970093)
Shards.Brightness = 4
Shards.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.284774, 1.2389833, 0.1534118), NumberSequenceKeypoint.new(1, 0)})
Shards.Enabled = false
Shards.Acceleration = Vector3.new(0, -56.961341857910156, 0)
Shards.ZOffset = 0.5705321
Shards.Rate = 50
Shards.Texture = "rbxassetid://8030734851"
Shards.Rotation = NumberRange.new(90, 90)
Shards.Orientation = Enum.ParticleOrientation.VelocityParallel
Shards.Parent = Attachment

local Crescents = Instance.new("ParticleEmitter")
Crescents.Name = "Crescents"
Crescents.Lifetime = NumberRange.new(0.19, 0.38)
Crescents.SpreadAngle = Vector2.new(-360, 360)
Crescents.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1932907, 0), NumberSequenceKeypoint.new(0.778754, 0), NumberSequenceKeypoint.new(1, 1)})
Crescents.LightEmission = 10
Crescents.Color = ColorSequence.new(Color3.fromRGB(160, 96, 255))
Crescents.VelocitySpread = -360
Crescents.Speed = NumberRange.new(0.0826858, 0.0826858)
Crescents.Brightness = 4
Crescents.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.398774, 8.8026266, 2.2834616), NumberSequenceKeypoint.new(1, 11.477972, 1.860431)})
Crescents.Enabled = false
Crescents.ZOffset = 0.4542207
Crescents.Rate = 50
Crescents.Texture = "rbxassetid://12509373457"
Crescents.RotSpeed = NumberRange.new(800, 1000)
Crescents.Rotation = NumberRange.new(-360, 360)
Crescents.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Crescents.Parent = Attachment

local ParticleEmitter2 = Instance.new("ParticleEmitter")
ParticleEmitter2.Name = "ParticleEmitter2"
ParticleEmitter2.FlipbookFramerate = NumberRange.new(20, 20)
ParticleEmitter2.Lifetime = NumberRange.new(0.19, 0.38)
ParticleEmitter2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
ParticleEmitter2.SpreadAngle = Vector2.new(360, 360)
ParticleEmitter2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.209842, 0.5), NumberSequenceKeypoint.new(0.503842, 0.263333), NumberSequenceKeypoint.new(0.799842, 0.5), NumberSequenceKeypoint.new(1, 1)})
ParticleEmitter2.LightEmission = 1
ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
ParticleEmitter2.VelocitySpread = 360
ParticleEmitter2.Speed = NumberRange.new(0.0161231, 0.0161231)
ParticleEmitter2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 4.3125), NumberSequenceKeypoint.new(0.3985056, 7.9375), NumberSequenceKeypoint.new(1, 10)})
ParticleEmitter2.Enabled = false
ParticleEmitter2.ZOffset = 0.15
ParticleEmitter2.Rate = 100
ParticleEmitter2.Texture = "http://www.roblox.com/asset/?id=12394566430"
ParticleEmitter2.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
ParticleEmitter2.Rotation = NumberRange.new(39, 999)
ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel
ParticleEmitter2.Parent = Attachment
end

do --// Coom

local Attachment = Instance.new("Attachment")

HitEffectModule.Locals.Type["Coom"] = Attachment

local Foam = Instance.new("ParticleEmitter")
Foam.Name = "Foam"
Foam.LightInfluence = 0.5
Foam.Lifetime = NumberRange.new(1, 1)
Foam.SpreadAngle = Vector2.new(360, -360)
Foam.VelocitySpread = 360
Foam.Squash = NumberSequence.new(1)
Foam.Speed = NumberRange.new(20, 20)
Foam.Brightness = 2.5
Foam.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.1016692, 0.6508875, 0.6508875), NumberSequenceKeypoint.new(0.6494689, 1.4201183, 0.4127519), NumberSequenceKeypoint.new(1, 0)})
Foam.Enabled = false
Foam.Acceleration = Vector3.new(0, -66.04029846191406, 0)
Foam.Rate = 100
Foam.Texture = "rbxassetid://8297030850"
Foam.Rotation = NumberRange.new(-90, -90)
Foam.Orientation = Enum.ParticleOrientation.VelocityParallel
Foam.Parent = Attachment
end

do --// Slash
local Attachment = Instance.new("Attachment")
HitEffectModule.Locals.Type["Slash"] = Attachment

local Crescents = Instance.new("ParticleEmitter")
Crescents.Name = "Crescents"
Crescents.Lifetime = NumberRange.new(0.19, 0.38)
Crescents.SpreadAngle = Vector2.new(-360, 360)
Crescents.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1932907, 0), NumberSequenceKeypoint.new(0.778754, 0), NumberSequenceKeypoint.new(1, 1)})
Crescents.LightEmission = 10
Crescents.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 96, 255)), ColorSequenceKeypoint.new(0.3160622, Color3.fromRGB(160, 96, 255)), ColorSequenceKeypoint.new(0.5146805, Color3.fromRGB(154, 82, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 96, 255))})
Crescents.VelocitySpread = -360
Crescents.Speed = NumberRange.new(0.0826858, 0.0826858)
Crescents.Brightness = 4
Crescents.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.398774, 8.8026266, 2.2834616), NumberSequenceKeypoint.new(1, 11.477972, 1.860431)})
Crescents.Enabled = false
Crescents.ZOffset = 0.4542207
Crescents.Rate = 50
Crescents.Texture = "rbxassetid://12509373457"
Crescents.RotSpeed = NumberRange.new(800, 1000)
Crescents.Rotation = NumberRange.new(-360, 360)
Crescents.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Crescents.Parent = Attachment
end

do --// Atomic Slash


local Attachment = Instance.new("Attachment")

HitEffectModule.Locals.Type["Atomic Slash"] = Attachment

local Crescents = Instance.new("ParticleEmitter")
Crescents.Name = "Crescents"
Crescents.Lifetime = NumberRange.new(0.19, 0.38)
Crescents.SpreadAngle = Vector2.new(-360, 360)
Crescents.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1932907, 0), NumberSequenceKeypoint.new(0.778754, 0), NumberSequenceKeypoint.new(1, 1)})
Crescents.LightEmission = 10
Crescents.Color = ColorSequence.new(Color3.fromRGB(160, 96, 255))
Crescents.VelocitySpread = -360
Crescents.Speed = NumberRange.new(0.0826858, 0.0826858)
Crescents.Brightness = 4
Crescents.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.398774, 8.8026266, 2.2834616), NumberSequenceKeypoint.new(1, 11.477972, 1.860431)})
Crescents.Enabled = false
Crescents.ZOffset = 0.4542207
Crescents.Rate = 50
Crescents.Texture = "rbxassetid://12509373457"
Crescents.RotSpeed = NumberRange.new(800, 1000)
Crescents.Rotation = NumberRange.new(-360, 360)
Crescents.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Crescents.Parent = Attachment

local Glow = Instance.new("ParticleEmitter")
Glow.Name = "Glow"
Glow.Lifetime = NumberRange.new(0.16, 0.16)
Glow.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1421725, 0.6182796), NumberSequenceKeypoint.new(1, 1)})
Glow.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Glow.Speed = NumberRange.new(0, 0)
Glow.Brightness = 5
Glow.Size = NumberSequence.new(9.1873131, 16.5032349)
Glow.Enabled = false
Glow.ZOffset = -0.0565939
Glow.Rate = 50
Glow.Texture = "rbxassetid://8708637750"
Glow.Parent = Attachment

local Effect = Instance.new("ParticleEmitter")
Effect.Name = "Effect"
Effect.Lifetime = NumberRange.new(0.4, 0.7)
Effect.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
Effect.SpreadAngle = Vector2.new(360, -360)
Effect.LockedToPart = true
Effect.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1070999, 0.19375), NumberSequenceKeypoint.new(0.7761194, 0.88125), NumberSequenceKeypoint.new(1, 1)})
Effect.LightEmission = 1
Effect.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Effect.Drag = 1
Effect.VelocitySpread = 360
Effect.Speed = NumberRange.new(0.0036749, 0.0036749)
Effect.Brightness = 2.0999999
Effect.Size = NumberSequence.new(6.9680691, 9.9213123)
Effect.Enabled = false
Effect.ZOffset = 0.4777403
Effect.Rate = 50
Effect.Texture = "rbxassetid://9484012464"
Effect.RotSpeed = NumberRange.new(-150, -150)
Effect.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
Effect.Rotation = NumberRange.new(50, 50)
Effect.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
Effect.Parent = Attachment

local Gradient1 = Instance.new("ParticleEmitter")
Gradient1.Name = "Gradient1"
Gradient1.Lifetime = NumberRange.new(0.3, 0.3)
Gradient1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.3), NumberSequenceKeypoint.new(1, 1)})
Gradient1.Color = ColorSequence.new(Color3.fromRGB(173, 82, 252))
Gradient1.Speed = NumberRange.new(0, 0)
Gradient1.Brightness = 6
Gradient1.Size = NumberSequence.new(0, 11.6261358)
Gradient1.Enabled = false
Gradient1.ZOffset = 0.9187313
Gradient1.Rate = 50
Gradient1.Texture = "rbxassetid://8196169974"
Gradient1.Parent = Attachment

local Shards = Instance.new("ParticleEmitter")
Shards.Name = "Shards"
Shards.Lifetime = NumberRange.new(0.19, 0.7)
Shards.SpreadAngle = Vector2.new(-90, 90)
Shards.Color = ColorSequence.new(Color3.fromRGB(179, 145, 253))
Shards.Drag = 10
Shards.VelocitySpread = -90
Shards.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5705521, 0.4125001), NumberSequenceKeypoint.new(1, -0.9375)})
Shards.Speed = NumberRange.new(97.7530136, 146.9970093)
Shards.Brightness = 4
Shards.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.284774, 1.2389833, 0.1534118), NumberSequenceKeypoint.new(1, 0)})
Shards.Enabled = false
Shards.Acceleration = Vector3.new(0, -56.961341857910156, 0)
Shards.ZOffset = 0.5705321
Shards.Rate = 50
Shards.Texture = "rbxassetid://8030734851"
Shards.Rotation = NumberRange.new(90, 90)
Shards.Orientation = Enum.ParticleOrientation.VelocityParallel
Shards.Parent = Attachment
end




do --// Aura Burst
    local attachment = Instance.new("Attachment")
    attachment.Name = "Attachment"
    HitEffectModule.Locals.Type["AuraBurst"] = attachment
    

local useparticle2 = Instance.new('ParticleEmitter')
useparticle2.Name = "useparticle2"
useparticle2.Acceleration = Vector3.new(0, 10, 0)
useparticle2.Brightness = 10
useparticle2.Color = ColorSequence.new(Color3.new(0, 1, 0.333333), Color3.new(0, 0, 1))
useparticle2.Drag = 3
useparticle2.Enabled = false
useparticle2.Lifetime = NumberRange.new(0.3, 10)
useparticle2.LightEmission = 1
useparticle2.Rate = 50
useparticle2.RotSpeed = NumberRange.new(-150, 150)
useparticle2.Rotation = NumberRange.new(-360, 360)
useparticle2.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.19467, 0.819203),
    NumberSequenceKeypoint.new(1, 0)
})
useparticle2.Speed = NumberRange.new(4.49742, 34.4802)
useparticle2.SpreadAngle = Vector2.new(360, 360)
useparticle2.Texture = "rbxassetid://16171528032"
useparticle2.Parent = attachment

local useparticle = Instance.new('ParticleEmitter')
useparticle.Name = "useparticle"
useparticle.Acceleration = Vector3.new(0, 10, 0)
useparticle.Brightness = 10
useparticle.Color = ColorSequence.new(Color3.new(0, 1, 0.403922), Color3.new(0.12549, 0, 1))
useparticle.Drag = 3
useparticle.Enabled = false
useparticle.Lifetime = NumberRange.new(0.3, 10)
useparticle.LightEmission = 1
useparticle.Rate = 50
useparticle.RotSpeed = NumberRange.new(-150, 150)
useparticle.Rotation = NumberRange.new(-360, 360)
useparticle.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.19467, 0.819203),
    NumberSequenceKeypoint.new(1, 0)
})
useparticle.Speed = NumberRange.new(4.49742, 34.4802)
useparticle.SpreadAngle = Vector2.new(360, 360)
useparticle.Texture = "rbxassetid://16171528032"
useparticle.Parent = attachment

local circles2 = Instance.new('ParticleEmitter')
circles2.Name = "circles2"
circles2.Acceleration = Vector3.new(0, 0, 0.001)
circles2.Brightness = 10
circles2.Color = ColorSequence.new(Color3.new(0, 1, 0.541176), Color3.new(0.0784314, 0, 1))
circles2.Enabled = false
circles2.Lifetime = NumberRange.new(0.9, 0.9)
circles2.LightInfluence = 0.35
circles2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
circles2.Rate = 4
circles2.RotSpeed = NumberRange.new(150, 150)
circles2.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.20394, 8.79781),
    NumberSequenceKeypoint.new(1, 10)
})
circles2.Speed = NumberRange.new(0.01, 0.01)
circles2.SpreadAngle = Vector2.new(360, 360)
circles2.Texture = "http://www.roblox.com/asset/?id=6835970470"
circles2.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.840125, 0.83125),
    NumberSequenceKeypoint.new(1, 1)
})
circles2.Parent = attachment

local circles = Instance.new('ParticleEmitter')
circles.Name = "circles"
circles.Acceleration = Vector3.new(0, 0, 0.001)
circles.Brightness = 10
circles.Color = ColorSequence.new(Color3.new(0, 1, 0.45098), Color3.new(0.133333, 0, 1))
circles.Enabled = false
circles.Lifetime = NumberRange.new(0.9, 0.9)
circles.LightInfluence = 0.35
circles.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
circles.Rate = 4
circles.RotSpeed = NumberRange.new(150, 150)
circles.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.20394, 8.79781),
    NumberSequenceKeypoint.new(1, 10)
})
circles.Speed = NumberRange.new(0.01, 0.01)
circles.SpreadAngle = Vector2.new(360, 360)
circles.Texture = "http://www.roblox.com/asset/?id=6835970470"
circles.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.840125, 0.83125),
    NumberSequenceKeypoint.new(1, 1)
})
circles.Parent = attachment
end

do --// Thunder
    local attachment = Instance.new("Attachment")
    attachment.Name = "Attachment"
HitEffectModule.Locals.Type["Thunder"] = attachment

local ELECTRIC2 = Instance.new('ParticleEmitter')
ELECTRIC2.Parent = attachment
ELECTRIC2.Name = "ELECTRIC"
ELECTRIC2.Brightness = 3
ELECTRIC2.Color = ColorSequence.new(Color3.new(0, 0.52549, 0.780392), Color3.new(1, 0, 1))
ELECTRIC2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
ELECTRIC2.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
ELECTRIC2.Lifetime = NumberRange.new(1, 3)
ELECTRIC2.LightEmission = 1
ELECTRIC2.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
ELECTRIC2.Rate = 5
ELECTRIC2.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 19),
    NumberSequenceKeypoint.new(1, 0)
})
ELECTRIC2.Speed = NumberRange.new(0, 0)
ELECTRIC2.SpreadAngle = Vector2.new(-360, 360)
ELECTRIC2.Texture = "rbxassetid://10547286472"
ELECTRIC2.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.25, 1),
    NumberSequenceKeypoint.new(1, 1)
})

local ParticleEmitter = Instance.new('ParticleEmitter') 
ParticleEmitter.Color = ColorSequence.new(
    Color3.fromRGB(0, 0, 255),
    Color3.fromRGB(0, 0, 255),
    Color3.fromRGB(0, 0, 255),
    Color3.fromRGB(0, 0, 139)
)
ParticleEmitter.Drag = 5
ParticleEmitter.Lifetime = NumberRange.new(0.4, 0.4)
ParticleEmitter.LightEmission = 0.5
ParticleEmitter.Rate = 5
ParticleEmitter.Parent = attachment
ParticleEmitter.RotSpeed = NumberRange.new(200, 250)
ParticleEmitter.Rotation = NumberRange.new(-360, 360)
ParticleEmitter.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 7),
    NumberSequenceKeypoint.new(1, 0)
})
ParticleEmitter.Speed = NumberRange.new(0, 0)
ParticleEmitter.Texture = "http://www.roblox.com/asset/?id=467188845"
ParticleEmitter.Transparency = NumberSequence.new(0, 0.43125, 0, 0.299656, 0.04375, 0, 0.874618, 0, 0, 1, 0, 0)
ParticleEmitter.ZOffset = 1
end


do
    local part = Instance.new("Part")
    part.Parent = ReplicatedStorage
    local attachment = Instance.new("Attachment")
    attachment.Name = "Attachment"
    attachment.Parent = part
    HitEffectModule.Locals.Type["Nova"] = attachment

    local function createParticleEmitter(acceleration)
        local emitter = Instance.new("ParticleEmitter")
        emitter.Name = "ParticleEmitter"
        emitter.Acceleration = acceleration
        emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(0.495, HitEffectModule.Settings.HitEffect.Color),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
        })
        emitter.Lifetime = NumberRange.new(0.5, 0.5)
        emitter.LightEmission = 1
        emitter.LockedToPart = true
        emitter.Rate = 1
        emitter.Rotation = NumberRange.new(0, 360)
        emitter.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(1, 10),
            NumberSequenceKeypoint.new(1, 1)
        })
        emitter.Speed = NumberRange.new(0, 0)
        emitter.Texture = "rbxassetid://1084991215"
        emitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0, 0.1),
            NumberSequenceKeypoint.new(0.534, 0.25),
            NumberSequenceKeypoint.new(1, 0.5),
            NumberSequenceKeypoint.new(1, 0)
        })
        emitter.ZOffset = 1
        emitter.Parent = attachment
        return emitter
    end

    createParticleEmitter(Vector3.new(0, 0, 1))
    local perpendicularEmitter = createParticleEmitter(Vector3.new(0, 1, -0.001))
    perpendicularEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
end

HitEffectModule.Functions.Effect = function(character, color)
    if not TargetAimbot.HitEffect and character then return end
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end

    local effectAttachment = HitEffectModule.Locals.Type[TargetAimbot.HitEffectType]:Clone()
    effectAttachment.Parent = humanoidRootPart

    for _, emitter in pairs(effectAttachment:GetChildren()) do
        if emitter:IsA("ParticleEmitter") then
            emitter.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.495, color),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
            })
            emitter:Emit()
        end
    end

    task.delay(2, function()
        effectAttachment:Destroy()
    end)
end

local PlayHitSound = LPH_NO_VIRTUALIZE(function() 
    if TargetAimbot.HitSounds and hitsounds[TargetAimbot.HitSound] then
        local sound = Instance.new("Sound")
        sound.SoundId = hitsounds[TargetAimbot.HitSound]
        sound.Parent = SoundService
        sound:Play()
        sound.Ended:Connect(function()
            sound:Destroy()
        end)
    end
end) 



local TweenService = game:GetService("TweenService")

local  HitChams = LPH_NO_VIRTUALIZE(function(Player)
    if not TargetAimbot.HitChams then return end

    if Player and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        Player.Character.Archivable = true
        local Cloned = Player.Character:Clone()
        Cloned.Name = "Player Clone"

        local BodyParts = {
            "Head", "UpperTorso", "LowerTorso",
            "LeftUpperArm", "LeftLowerArm", "LeftHand",
            "RightUpperArm", "RightLowerArm", "RightHand",
            "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
            "RightUpperLeg", "RightLowerLeg", "RightFoot"
        }

        for _, Part in ipairs(Cloned:GetChildren()) do
            if Part:IsA("BasePart") then
                local PartValid = false
                for _, validPart in ipairs(BodyParts) do
                    if Part.Name == validPart then
                        PartValid = true
                        break
                    end
                end
                
                if not PartValid then
                    Part:Destroy()
                end
            elseif Part:IsA("Accessory") or Part:IsA("Tool") or Part.Name == "face" or Part:IsA("Shirt") or Part:IsA("Pants") or Part:IsA("Hat") then
                Part:Destroy()
            end
        end

        if Cloned:FindFirstChild("Humanoid") then
            Cloned.Humanoid:Destroy()
        end

        for _, BodyPart in ipairs(Cloned:GetChildren()) do
            if BodyPart:IsA("BasePart") then
                BodyPart.CanCollide = false
                BodyPart.Anchored = true
                BodyPart.Transparency = TargetAimbot.HitChamsTransparency
                BodyPart.Color = TargetAimbot.HitChamsColor
                BodyPart.Material = TargetAimbot.HitChamsMaterial
            end
        end

        if Cloned:FindFirstChild("Head") then
            local Head = Cloned.Head
            Head.Transparency = TargetAimbot.HitChamsTransparency
            Head.Color = TargetAimbot.HitChamsColor
            Head.Material = TargetAimbot.HitChamsMaterial

            if Head:FindFirstChild("face") then
                Head.face:Destroy()
            end
        end

        Cloned.Parent = game.Workspace

        local tweenInfo = TweenInfo.new(
            TargetAimbot.HitChamsDuration,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut,
            0,
            true
        )

        for _, BodyPart in ipairs(Cloned:GetChildren()) do
            if BodyPart:IsA("BasePart") then
                local tween = TweenService:Create(BodyPart, tweenInfo, { Transparency = 1 })
                tween:Play()
            end
        end

        task.delay(TargetAimbot.HitChamsDuration, function()
            if Cloned and Cloned.Parent then
                Cloned:Destroy()
            end
        end)
    end
end) 

local Client = Players.LocalPlayer
        local Mouse = Client:GetMouse()

local HitChamsSkeleton = LPH_NO_VIRTUALIZE(function(Player)
    if not TargetAimbot.HitSkele then return end

    if Player and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        local bones = {
            {"Head", "UpperTorso"},
            {"UpperTorso", "LowerTorso"},
            {"UpperTorso", "RightUpperArm"},
            {"RightUpperArm", "RightLowerArm"},
            {"RightLowerArm", "RightHand"},
            {"UpperTorso", "LeftUpperArm"},
            {"LeftUpperArm", "LeftLowerArm"},
            {"LeftLowerArm", "LeftHand"},
            {"LowerTorso", "RightUpperLeg"},
            {"RightUpperLeg", "RightLowerLeg"},
            {"RightLowerLeg", "RightFoot"},
            {"LowerTorso", "LeftUpperLeg"},
            {"LeftUpperLeg", "LeftLowerLeg"},
            {"LeftLowerLeg", "LeftFoot"}
        }

        local lines = {}

        for _, bonePair in ipairs(bones) do
            local parentBone = Player.Character:FindFirstChild(bonePair[1])
            local childBone = Player.Character:FindFirstChild(bonePair[2])

            if parentBone and childBone then
                local line = Instance.new("Part")
                line.Size = Vector3.new(0.02, 0.02, (parentBone.Position - childBone.Position).Magnitude)
                line.CFrame = CFrame.new(parentBone.Position, childBone.Position) * CFrame.new(0, 0, -line.Size.Z / 2)
                line.Anchored = true
                line.CanCollide = false
                line.Transparency = TargetAimbot.HitChamsTransparency
                line.Color = TargetAimbot.SkeleColor
                line.Material = Enum.Material.Neon
                line.Parent = workspace

                local tweenInfo = TweenInfo.new(TargetAimbot.HitChamsDuration / 0.2,  Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
                local tween = TweenService:Create(line, tweenInfo, {Transparency = 1})
                tween:Play()

                table.insert(lines, line)
            end
        end

        task.delay(TargetAimbot.HitChamsDuration, function()
            for _, line in ipairs(lines) do
                if line and line.Parent then
                    line:Destroy()
                end
            end
        end)
    end
end)

local targetHealth = nil

local updateTargetHealth = LPH_NO_VIRTUALIZE(function()
    if TargBindEnabled and TargetPlr and TargetPlr.Character then
        local humanoid = TargetPlr.Character:FindFirstChild("Humanoid")
        if humanoid then
            local currentHealth = humanoid.Health
            if targetHealth and currentHealth < targetHealth then
                local damageDealt = targetHealth - currentHealth
                local damageText = string.format("%d", math.round(damageDealt))
                local remainingValue = string.format("%d", math.max(currentHealth, 0))
                local selectedPart = tostring(Static.Tech.SelectedPart)

                if Hitnotify then
                    local realColor = "#" .. Library.Accent:ToHex()
                    Library:Notification(
                        '> Hit <font color="'..realColor..'">'..TargetPlr.DisplayName..'</font> on <font color="'..realColor..'">'..selectedPart..'</font> for <font color="'..realColor..'">'..damageText..'</font> ('..remainingValue..' remaining)',
                        1.5
                    )
                end
                HitEffectModule.Functions.Effect(TargetPlr.Character, TargetAimbot.HitEffectColor)
                PlayHitSound()
                HitChams(TargetPlr)
                HitChamsSkeleton(TargetPlr)
            end
            targetHealth = currentHealth
        end
    end
end)



RunService.RenderStepped:Connect(LPH_JIT(function()
    if TargetAimbot.Enabled and TargBindEnabled and TargetAimbot.Highlight and TargetPlr and TargetPlr.Character then
        TargHighlight.FillColor = TargetAimbot.HighlightColor1
TargHighlight.OutlineColor = TargetAimbot.HighlightColor2
TargHighlight.Adornee = TargetPlr.Character
        TargHighlight.Enabled = true
    else
        TargHighlight.Adornee = nil
        TargHighlight.Enabled = false
    end
end)) 


local crosshair_position = "Middle"

local Cursor = StaticBoot.load(StaticBoot.cursorURL, "crosshair")
getgenv().crosshair.color = Library.Accent
    getgenv().crosshair.mode = "Middle"
    getgenv().crosshair.sticky = false
getgenv().crosshair.enabled = false
getgenv().crosshair.spin = false



RunService.PostSimulation:Connect(LPH_JIT(function()
    if getgenv().crosshair.sticky and TargetPlr and TargetPlr.Character then
        local TargetPart = TargetPlr.Character:FindFirstChild(Static.Tech.SelectedPart)
        if TargetPart then
            local Position = Camera:WorldToViewportPoint(TargetPart.Position)
            getgenv().crosshair.mode = 'custom'
            getgenv().crosshair.position = Vector2.new(Position.X, Position.Y)
        end
    else
        getgenv().crosshair.mode = crosshair_position
        Position = nil
        TargetPart = nil
    end
end))

local TargetFuturePosition = LPH_NO_VIRTUALIZE(function()
    local character = TargetPlr and TargetPlr.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local part = character and (character:FindFirstChild(Static.Tech.SelectedPart)
        or character:FindFirstChild(Static.Tech.RealPart))
    if not humanoid or humanoid.Health <= 0 or not part or not part:IsA("BasePart") then
        StaticRuntime.resolverPart = nil
        StaticRuntime.predictedFrame = -1
        return nil
    end
    if StaticRuntime.predictedFrame == StaticRuntime.frame and StaticRuntime.resolverPart == part then
        return StaticRuntime.predictedPosition
    end
    local now, position = os.clock(), part.Position
    local velocity = part.AssemblyLinearVelocity
    if StaticRuntime.resolverPart ~= part then
        StaticRuntime.resolverPosition = nil
        StaticRuntime.resolverVelocity = velocity
    end
    if Static.Tech.ResolverEnabled then
        if Static.Tech.RESOLVER == "Recalculate" then
            local delta = now - StaticRuntime.resolverTime
            if StaticRuntime.resolverPosition and delta >= 1 / 240 then
                StaticRuntime.resolverVelocity = (position - StaticRuntime.resolverPosition) / delta
            end
            velocity = StaticRuntime.resolverVelocity
        elseif Static.Tech.RESOLVER == "MoveDirection" then
            local movement = humanoid.MoveDirection * humanoid.WalkSpeed
            velocity = Vector3.new(movement.X, velocity.Y, movement.Z)
        elseif Static.Tech.RESOLVER == "LookVector" then
            velocity = part.CFrame.LookVector * humanoid.WalkSpeed
        end
    end
    StaticRuntime.resolverPart = part
    if not StaticRuntime.resolverPosition or now - StaticRuntime.resolverTime >= 1 / 240 then
        StaticRuntime.resolverPosition, StaticRuntime.resolverTime = position, now
    end
    local horizontal = tonumber(Static.Tech.HorizontalPrediction) or 0.1
    local vertical = tonumber(Static.Tech.VerticalPrediction) or 0.1
    if Static.Tech.UseVertical then
        horizontal = math.abs(horizontal) > 0.0001 and 1 / horizontal or 0
        vertical = math.abs(vertical) > 0.0001 and 1 / vertical or 0
    end
    local predicted = position + Vector3.new(velocity.X * horizontal,
        velocity.Y * vertical + (tonumber(Static.Tech.jumpoffset) or 0), velocity.Z * horizontal)
    if predicted.X ~= predicted.X or predicted.Y ~= predicted.Y or predicted.Z ~= predicted.Z
        or math.abs(predicted.X) == math.huge or math.abs(predicted.Y) == math.huge
        or math.abs(predicted.Z) == math.huge then return nil end
    StaticRuntime.predictedPosition, StaticRuntime.predictedFrame = predicted, StaticRuntime.frame
    return predicted
end)

local NEWFrame = LPH_NO_VIRTUALIZE(function()
    local targetPosition = TargetPlr.Character.HumanoidRootPart.Position

    if TargetAimbot.CSync.Type == "Random" then
        return CFrame.new(
            targetPosition + Vector3.new(
                math.random(-TargetAimbot.CSync.RandomAmount, TargetAimbot.CSync.RandomAmount),
                math.random(0, TargetAimbot.CSync.RandomAmount),
                math.random(-TargetAimbot.CSync.RandomAmount, TargetAimbot.CSync.RandomAmount)
            )
        ) * CFrame.Angles(
            math.rad(math.random(0, 360)),
            math.rad(math.random(0, 360)),
            math.rad(math.random(0, 360))
        )
    elseif TargetAimbot.CSync.Type == "Orbit" then
        local CurrentTime = tick()
        return CFrame.new(targetPosition) *
            CFrame.Angles(0, 2 * math.pi * CurrentTime * TargetAimbot.CSync.Speed % (2 * math.pi), 0) *
            CFrame.new(0, TargetAimbot.CSync.Height, TargetAimbot.CSync.Distance)
    elseif TargetAimbot.CSync.Type == "Spiral" then
        local CurrentTime = tick()
        local angle = 2 * math.pi * CurrentTime * TargetAimbot.CSync.Speed % (2 * math.pi)
        local spiralRadius = TargetAimbot.CSync.Distance + math.sin(CurrentTime) * TargetAimbot.CSync.RandomAmount
        return CFrame.new(targetPosition) *
            CFrame.Angles(0, angle, 0) *
            CFrame.new(spiralRadius, TargetAimbot.CSync.Height, 0)
    elseif TargetAimbot.CSync.Type == "Spherical" then
        local CurrentTime = tick()
        local radius = TargetAimbot.CSync.Distance
        local sphericalX = radius * math.sin(CurrentTime) * math.cos(CurrentTime * TargetAimbot.CSync.Speed)
        local sphericalY = radius * math.sin(CurrentTime) * math.sin(CurrentTime * TargetAimbot.CSync.Speed)
        local sphericalZ = radius * math.cos(CurrentTime)
        return CFrame.new(targetPosition + Vector3.new(sphericalX, sphericalY, sphericalZ))
    elseif TargetAimbot.CSync.Type == "Attach" then
        local attach = TargetFuturePosition()
        return CFrame.new(attach)
    end
end) 



local utility = {};

local function GetBullet()
    if workspace:FindFirstChild("Ignored") and workspace.Ignored:FindFirstChild("Siren") and workspace.Ignored.Siren:FindFirstChild("Radius") then
        return {
            BulletPath = workspace.Ignored.Siren.Radius,
            BulletName = "BULLET_RAYS",
            BulletBeamName = "GunBeam"
        }
    elseif workspace:FindFirstChild("Ignored")  then
        return {
            BulletPath = workspace.Ignored,
            BulletName = "BULLET_RAYS",
            BulletBeamName = "GunBeam"
        }
    elseif workspace then
        return {
            BulletPath = workspace,
            BulletName = "Part",
            BulletBeamName = "gb"
        }
    end
    return nil
end

local support = GetBullet()
local bullet_beam_name = support.BulletBeamName
local bullet_name = support.BulletName
local bullet_path = support.BulletPath

Configurations = {
    Visuals = {
        Bullet_Trails = {
            Enabled = false,
            Width = 1.0,
            Duration = 3,
            Fade = false,
            FadeDuration = 3,
            Color  = Library.Accent,
            Texture = "Electro" -- 12781803086
        }
    }
}



local BulletTexture = {
    Electro = "rbxassetid://139193109954329",
    Cool = "rbxassetid://116848240236550",
    Cum = "rbxassetid://88263664141635"
}

local utility = {}; do
utility.instance_new = function(type, properties)
        local instance = Instance.new(type);

        for property, value in properties do
            instance[property] = value;
        end;

        return instance;
    end;

    utility.new_connection = function(type, callback) --// by all means do NOT virtualize this
        local connection = type:Connect(callback)
        table.insert(connections, connection)
        return connection
    end

    utility.create_beam = LPH_NO_VIRTUALIZE(function(BulletTex, wid, from, to, color_1, color_2, duration, fade_enabled, fade_duration)
        local tween
        local total_time = 0

        local main_part = utility.instance_new("Part", {
            Parent = workspace,
            Size = Vector3.new(0, 0, 0),
            Massless = true,
            Transparency = 1,
            CanCollide = false,
            Position = from,
            Anchored = true
        })

        local part0 = utility.instance_new("Part", {
            Parent = main_part,
            Size = Vector3.new(0, 0, 0),
            Massless = true,
            Transparency = 1,
            CanCollide = false,
            Position = from,
            Anchored = true
        })

        local part1 = utility.instance_new("Part", {
            Parent = main_part,
            Size = Vector3.new(0, 0, 0),
            Massless = true,
            Transparency = 1,
            CanCollide = false,
            Position = to,
            Anchored = true
        })

        local attachment0 = utility.instance_new("Attachment", {Parent = part0})
        local attachment1 = utility.instance_new("Attachment", {Parent = part1})

        local beam = utility.instance_new("Beam", {
    Texture = BulletTex,
    TextureMode = Enum.TextureMode.Wrap,
    TextureLength = 10,
    LightEmission = 10, 
    LightInfluence = 1,
    FaceCamera = true,
    ZOffset = -1,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color_1),
        ColorSequenceKeypoint.new(1, color_2),
    }),
    Width0 = wid, 
    Width1 = wid, 
    Attachment0 = attachment0,
    Attachment1 = attachment1,
    Enabled = true,
    Parent = main_part
})

        if fade_enabled then
            tween = utility.new_connection(RunService.Heartbeat, function(delta_time) --// credits to Xander
                total_time += delta_time
                beam.Transparency = NumberSequence.new(
                    TweenService:GetValue((total_time / fade_duration), Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                )
            end)
        end

        task.delay(duration, function()
            main_part:Destroy()
            if tween then
                tween:Disconnect()
            end
        end)
    end)
end

local Utility = {}

local function SirenAdded(Obj)
        local Character = LocalPlayer.Character
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        local function VerifyBullet(obj)
            return (obj.Name == bullet_name or obj:FindFirstChild("Attachment") or obj:FindFirstChild(bullet_beam_name)) and obj
        end

        local PlayerChecks = {PlayerGun = false}
        local BulletRay = VerifyBullet(Obj)
    
        if BulletRay and RootPart then
            local Mag = (RootPart.Position - BulletRay.Position).Magnitude
            if Mag <= 13 then PlayerChecks.PlayerGun = true end

            if PlayerChecks.PlayerGun then
                local GunBeam = BulletRay:WaitForChild(bullet_beam_name)
                
                local Attachment0 = GunBeam.Attachment0 -- closest to player
                local Attachment1 = GunBeam.Attachment1 -- mouse position


            if Configurations.Visuals.Bullet_Trails.Enabled then
                GunBeam:Destroy()
                utility.create_beam(
BulletTexture[Configurations.Visuals.Bullet_Trails.Texture],
Configurations.Visuals.Bullet_Trails.Width, 
                    BulletRay.Position,
                    Attachment1.WorldCFrame.Position,
                    Configurations.Visuals.Bullet_Trails.Color,
                    Configurations.Visuals.Bullet_Trails.Color,
                    Configurations.Visuals.Bullet_Trails.Duration,
                    Configurations.Visuals.Bullet_Trails.Fade,
                    Configurations.Visuals.Bullet_Trails.Duration
                )
            end
        end
    end
end

if bullet_path then
    bullet_path.ChildAdded:Connect(SirenAdded)
end

getgenv().esp = {
TargetOnly = false,
    AutoStep = true, -- automatically updates the esp, you can disable this and use Player:Step() if you want to manually update them
    CharacterSize = Vector3.new(4, 5.75, 1.5),
    CharacterOffset = CFrame.new(0, -0.25, 0),
    UseBoundingBox = false, -- will use bounding box instead of size preset for dynamic box

    PriorityColor = Color3.new(1,0.25,0.25),

    BoxEnabled = false,
    BoxCorners = false,
    BoxDynamic = false,
    BoxStaticXFactor = 1.3,
    BoxStaticYFactor = 1.6,
    BoxColor = Color3.fromRGB(255, 255, 255),
    
    SkeletonEnabled = false,
    SkeletonColor = Color3.fromRGB(255, 255, 255),
    SkeletonMaxDistance = 300,

    ChamsEnabled = false,
    ChamsInnerColor = Color3.fromRGB(102, 60, 153),
    ChamsOuterColor = Color3.fromRGB(0, 0, 0),
    ChamsInnerTransparency = 0.5,
    ChamsOuterTransparency = 0.5,


    TextEnabled = false,
    TextColor = Color3.fromRGB(255, 255, 255),
    TextLayout = {
        ['nametag']  = { enabled = true, position = 'top', order = 1 },
        ['name']     = { enabled = true, position = 'top', order = 2 },
        ['health']   = { enabled = true, position = 'left', order = 1, bar = 'health' },
        ['tool']     = { enabled = true, position = 'bottom', suffix = '', prefix = '', order = 1 },
        ['distance'] = { enabled = true, position = 'bottom', suffix = 'm', order = 2 },
    },

    BarLayout = {
        ['health'] = { enabled = false, position = 'left', order = 1, color_empty = Color3.fromRGB(176, 84, 84), color_full = Color3.fromRGB(140, 250, 140) }
    }
    
}







local world_to_viewport = Camera.WorldToViewportPoint
local inf = math.huge

local skeleton_connections = {
    {'UpperTorso', 'Head', Vector3.new(0,0.4,0), Vector3.new(0,-0.2,0)},
    {'UpperTorso', 'LowerTorso', Vector3.new(0,0.4,0)},

    {'UpperTorso', 'RightUpperArm', Vector3.new(0,0.4,0)},
    {'UpperTorso', 'LeftUpperArm', Vector3.new(0,0.4,0)},
    {'RightUpperArm', 'RightHand'},
    {'LeftUpperArm', 'LeftHand'},

    {'LowerTorso', 'LeftUpperLeg'},
    {'LeftUpperLeg', 'LeftFoot'},
    {'LowerTorso', 'RightUpperLeg'},
    {'RightUpperLeg', 'RightFoot'}
}

function vector2_floor(vector2)
    return Vector2.new(math.floor(vector2.X), math.floor(vector2.Y))
end

function cframe_to_viewport(cframe, floor)
    local position, visible = world_to_viewport(Camera, cframe * (cframe - cframe.p):ToObjectSpace(Camera.CFrame - Camera.CFrame.p).p)
    if floor then
        position = vector2_floor(position)
    end
    return position, visible
end

local old; old = hookfunction(Drawing.new, function(class, properties)
    local drawing = old(class)
    for i,v in next, properties or {} do
        drawing[i] = v
    end
    return drawing
end)


getgenv().players = {}
local player = {}
player.__index = player

function player:Check()
    if getgenv().esp.TargetOnly and self.instance ~= TargetPlr then return false end
    local character = self.instance and self.instance.Character
    local rootpart = character and character:FindFirstChild('HumanoidRootPart')
    local torso = character and (character:FindFirstChild('UpperTorso') or character:FindFirstChild('Torso'))
    local humanoid = character and character:FindFirstChildOfClass('Humanoid')
    if not rootpart or not rootpart:IsA('BasePart') or not torso or not torso:IsA('BasePart')
        or not humanoid or humanoid.Health <= 0 or humanoid.MaxHealth <= 0 then
        return false
    end
    local camera = Workspace.CurrentCamera
    if not camera then return false end
    Camera = camera
    local screen_position, screen_visible = cframe_to_viewport(torso.CFrame * esp.CharacterOffset, true)
    if not screen_visible then return false end
    return true, {
        character = character,
        rootpart = rootpart,
        humanoid = humanoid,
        position = screen_position,
        cframe = rootpart.CFrame * esp.CharacterOffset,
        health = humanoid.Health,
        maxhealth = humanoid.MaxHealth,
        healthfactor = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1),
        distance = (rootpart.CFrame.p - camera.CFrame.p).magnitude
    }
end

function player:Step(delta)

    self:SetVisible(false)

    local check_pass, check_data = self:Check()

    if not check_pass then
        return
    else
        self.visible = true
    end
    
    local size = self:GetBoxSize(check_data.position, check_data.cframe)
local position = vector2_floor(check_data.position - size / 2)
local color = self.priority and esp.PriorityColor
local stroke_color = Color3.new(0, 0, 0)
local box_drawings = self.drawings.box

if esp.BoxEnabled and esp.BoxCorners then
    local corner_size = size.X / 3

    box_drawings[9].Position = position
    box_drawings[10].Position = position + Vector2.new(size.X - 1, 0)
    box_drawings[11].Position = position + Vector2.new(0, size.Y - corner_size)
    box_drawings[12].Position = position + Vector2.new(size.X - 1, size.Y - corner_size)

    box_drawings[13].Position = position
    box_drawings[14].Position = position + Vector2.new(size.X - corner_size, 0)
    box_drawings[15].Position = position + Vector2.new(0, size.Y - 1)
    box_drawings[16].Position = position + Vector2.new(size.X - corner_size, size.Y - 1)

    for i = 1, 8 do
        local outline = box_drawings[i]
        local inline = box_drawings[i + 8]

        inline.Visible = true
        outline.Visible = true
        inline.Filled = true
        outline.Filled = false

        inline.Color = color or (self.useboxcolor and self.boxcolor) or esp.BoxColor
        outline.Color = stroke_color

        outline.Position = inline.Position - Vector2.new(2, 2)

        if i > 4 then
            inline.Size = Vector2.new(corner_size, 1)
            outline.Size = Vector2.new(corner_size + 4, 6)
        else
            inline.Size = Vector2.new(1, corner_size)
            outline.Size = Vector2.new(6, corner_size + 4)
        end
    end


    elseif esp.BoxEnabled then
    local outline = box_drawings[1]
    local inline = box_drawings[9]

    outline.Visible = true
    outline.Size = size
    outline.Position = position
    outline.Transparency = 0.7

    inline.Visible = true
    inline.Size = size
    inline.Position = position
    inline.Color = color or (self.useboxcolor and self.boxcolor) or esp.BoxColor
    inline.Transparency = 0.7
end
   



    self.highlight.Enabled = esp.ChamsEnabled
    self.highlight.FillColor = (self.usehighlightcolor and self.highlightcolor) or esp.ChamsInnerColor
    self.highlight.FillTransparency = esp.ChamsInnerTransparency
    self.highlight.OutlineColor = (self.usehighlightcolor and self.outlinehighlightcolor) or esp.ChamsOuterColor
    self.highlight.OutlineTransparency = esp.ChamsOuterTransparency
    self.highlight.Parent = check_data.character
    self.highlight.Adornee = check_data.character

    local bar_data = self:GetBarData(check_data)
    local bar_positions = { top = 0, bottom = 0, left = 0, right = 0 }

    for idx, data in next, self.drawings.bar do
        local flag = data[1]
        local layout = data[2]
        local outline = data[3]
        local inline = data[4]
        local data = bar_data[flag]

        if not layout.enabled or data.enabled == false then
            continue
        end

        local progress = data.progress or 0
        local vertical = layout.position == 'left' or layout.position == 'right'

        outline.Visible = true
        inline.Visible = true

        outline.Size = vertical and Vector2.new(3, size.Y + 2) or Vector2.new(size.X + 2, 3)
        outline.Position = position + (
            layout.position == 'top' and Vector2.new(-1, -(5 + bar_positions.top)) or
            layout.position == 'bottom' and Vector2.new(-1, size.Y + 2 + bar_positions.bottom) or
            layout.position == 'left' and Vector2.new(-5-bar_positions.left, -1) or
            layout.position == 'right' and Vector2.new(size.X + 2 + bar_positions.right, -1)
        )

        inline.Color = layout.color_empty:lerp(layout.color_full, progress)
        inline.Size = vertical and Vector2.new(1, progress * size.Y) or Vector2.new(progress * size.X, 1)

        if vertical then
            inline.Position = outline.Position + Vector2.new(1,1 + size.Y - progress * size.Y)
        else
            inline.Position = outline.Position + Vector2.new(size.X - progress * size.X ,1)
        end

        bar_positions[layout.position] += 4

    end

    if esp.TextEnabled then
        local text_data = self:GetTextData(check_data)
        local text_positions = { top = bar_positions.top, bottom = bar_positions.bottom, left = 0, right = 0 }

        for idx, data in next, self.drawings.text do
            local flag = data[1]
            local layout = data[2]
            local drawing = data[3]
            local data = text_data[flag]

            if not layout.enabled or data.enabled == false then
                continue
            end

            drawing.Visible = true
            drawing.Text = (layout.prefix or '') .. (data.text or '') .. (layout.suffix or '')
            drawing.Color = data.color or color or layout.color or esp.TextColor

            if layout.bar then
                drawing.Position = position + (
                    layout.position == 'left' and Vector2.new(-(bar_positions.left + drawing.TextBounds.X + 2), size.Y - bar_data[layout.bar].progress * size.Y - 3) or
                    layout.position == 'right' and Vector2.new(size.X + bar_positions.right + 2, size.Y - bar_data[layout.bar].progress * size.Y -3)               
                )
            else
                drawing.Position = position + (
                    layout.position == 'top' and Vector2.new(size.X / 2, -3 - (text_positions.top + 14)) or
                    layout.position == 'bottom' and Vector2.new(size.X / 2, size.Y + text_positions.bottom + 2) or
                    layout.position == 'left' and Vector2.new(-(bar_positions.left + drawing.TextBounds.X + 2), text_positions.left - 3) or
                    layout.position == 'right' and Vector2.new(size.X + bar_positions.right + 2, size.Y + text_positions.right - 3)               
                )
    
                text_positions[layout.position] += 14
            end

        end 
    end

    if esp.SkeletonEnabled and esp.SkeletonMaxDistance > check_data.distance then

        local cache = {}

        for idx, connection_data in next, skeleton_connections do
            local drawing = self.drawings.skeleton[idx]
            local part_a = check_data.character:FindFirstChild(connection_data[1])
            local part_b = check_data.character:FindFirstChild(connection_data[2])

            if part_a and part_b then
                local screen_position_a = cache[part_a] or cframe_to_viewport(part_a.CFrame + (connection_data[3] or Vector3.new()), true)
                local screen_position_b = cache[part_b] or cframe_to_viewport(part_b.CFrame + (connection_data[4] or Vector3.new()), true)

                cache[part_a] = screen_position_a
                cache[part_b] = screen_position_b

                drawing.Visible = true
                drawing.Color = color or esp.SkeletonColor
                drawing.From = screen_position_a
                drawing.To = screen_position_b
            end
        end
    end


end

function player:GetTextData(data)
    local tool = data.character:FindFirstChildOfClass('Tool')
    return {
        ['nametag']  = { text = self.nametag_text, enabled = self.nametag_enabled, color = self.nametag_color },
        ['name']     = { text = self.instance.DisplayName },
        ['health']   = { text = tostring(math.floor(data.health)), color = esp.BarLayout.health.color_empty:lerp(esp.BarLayout.health.color_full, data.healthfactor) },
        ['distance'] = { text = tostring(math.floor(data.distance)) },
        ['tool']     = { text = tool and tool.Name, enabled = tool ~= nil }
    }
end

function player:GetBarData(data) -- progress should be a number 0-1, you can get this by doing value /  / maxarmo
    return {
        ['health'] = { progress = data.healthfactor }
    }
end

function player:GetBoxSize(position, cframe)
    if esp.BoxDynamic then
        local size = esp.CharacterSize
        
        if esp.UseBoundingBox then
            _, size = self.instance.Character:GetBoundingBox()
        end

        local x = cframe_to_viewport(cframe * CFrame.new(size.X, 0, 0))
        local y = cframe_to_viewport(cframe * CFrame.new(0, size.Y, 0))
        local z = cframe_to_viewport(cframe * CFrame.new(0, 0, size.Z))

        local SizeX = math.max(math.abs(position.X - x.X), math.abs(position.X - z.X))
        local SizeY = math.max(math.abs(position.Y - y.Y), math.abs(position.Y - x.Y))

        return Vector2.new(math.clamp(math.floor(SizeX), 3, inf), math.clamp(math.floor(SizeY), 6, inf))
    else
        local distance = (Camera.CFrame.p - cframe.p).magnitude
        local factor = 1 / ((distance / 3) * math.tan(math.rad(Camera.FieldOfView / 2)) * 2) * 1000
        return Vector2.new(math.clamp(math.floor(factor * esp.BoxStaticXFactor), 3, inf), math.clamp(math.floor(factor * esp.BoxStaticYFactor), 6, inf))
    end
end

function player:SetPriority(bool)
    self.priority = bool
end

function player:GetPriority()
    return self.priority
end

function player:SetBoxColorEnabled(bool)
    self.useboxcolor = bool
end

function player:SetBoxColor(color)
    self.boxcolor = color
end

function player:SetHighlightColorEnabled(bool)
    self.usehighlightcolor = bool
end

function player:SetHighlightColor(color, color2)
    self.highlightcolor = color
    self.outlinehighlightcolor = color2
end

function player:SetNametagText(str)
    self.nametag_text = str
end

function player:SetNametagEnabled(bool)
    self.nametag_enabled = bool
end

function player:SetNametagColor(color)
    self.nametag_color = color
end

function player:SetNametag(str, bool, color)
    self:SetNametagText(str)
    self:SetNametagEnabled(bool)
    self:SetNametagColor(color)
end

function player:SetVisible(bool)
    if self.visible ~= bool then
        self.visible = bool
        for i,v in next, self.drawings.box do v.Visible = bool end
        for i,v in next, self.drawings.skeleton do v.Visible = bool end
        for i,v in next, self.drawings.text do v[3].Visible = bool end
        for i,v in next, self.drawings.bar do v[3].Visible = bool; v[4].Visible = bool end
    end
end

-- // new player
function esp.NewPlayer(player_instance)
    if TargetModeEnabled and TargetPlr then
        player_instance = TargetPlr
    end

    local player = setmetatable({}, player)

    player.instance = player_instance
    player.priority = false
    player.useboxcolor = false
    player.nametag_enabled = false
    player.nametag_text = 'nametag'
    player.nametag_color = Color3.new(1,1,1)
    player.boxcolor = Color3.new(1,1,1)

    player.highlight = Instance.new('Highlight')
    player.drawings = {
        text = {},
        bar = {},
        skeleton = {},
        box = {}
    }

    player.remove_esp = function() 
        for i,v in next, player.drawings.box do v:Remove() end
        for i,v in next, player.drawings.skeleton do v:Remove() end
        for i,v in next, player.drawings.text do v[3]:Remove() end
        for i,v in next, player.drawings.bar do v[3]:Remove(); v[4]:Remove() end

        player.highlight:Destroy()
    end

    for i = 1, 8 do
        player.drawings.box[i] = Drawing.new('Square')
    end

    for i = 9, 16 do
        player.drawings.box[i] = Drawing.new('Square')
    end

    for i = 1, 10 do
        player.drawings.skeleton[i] = Drawing.new('Line', { Thickness = 1 })
    end

    for flag, layout in next, esp.TextLayout do
        table.insert(player.drawings.text, { 
            flag,
            layout,
            Drawing.new('Text', { Size = 13, Font = 2, Outline = true, Center = layout.position == 'top' or layout.position == 'bottom' }) 
        })
    end

    for flag, layout in next, esp.BarLayout do
        table.insert(player.drawings.bar, { 
            flag,
            layout,
            Drawing.new('Square', { Thickness = 1, Filled = true }),
            Drawing.new('Square', { Thickness = 1, Filled = true }),
        })
    end

    table.sort(player.drawings.text, function(a,b)
        return a[2].order < b[2].order
    end)

    table.sort(player.drawings.bar, function(a,b)
        return a[2].order < b[2].order
    end)

    
    table.insert(players, player)
    return player
end

-- // update
game:GetService('RunService').PreRender:Connect(function(delta)
    if esp.AutoStep then
        for i, player in next, players do
            if player.instance.Parent then player:Step(delta) end
        end
    end
end)

for i, v in next, game.Players:GetPlayers() do
    esp.NewPlayer(v)
end

game.Players.PlayerAdded:Connect(function(new_player)
    esp.NewPlayer(new_player)
end)
Players.PlayerRemoving:Connect(function(leaving)
    for index = #players, 1, -1 do
        if players[index].instance == leaving then
            players[index].remove_esp()
            table.remove(players, index)
        end
    end
end)


local Saved, Client, Camera, nigga = nil, game.Players.LocalPlayer, workspace.CurrentCamera, {}
local IgnoreFolder = Instance.new("Folder", game:GetService("Workspace"))
local desync_setback = Instance.new("Part")
desync_setback.Name = "im a skibidi rizzler"
desync_setback.Parent = workspace
desync_setback.Size = Client.Character:WaitForChild("HumanoidRootPart").Size
desync_setback.CanCollide = false
desync_setback.Anchored = true
desync_setback.Transparency = 1
nigga["CFrameVisualize"] = game:GetObjects("rbxassetid://9474737816")[1]
nigga["CFrameVisualize"].Head.Face:Destroy()

for _, v in pairs(nigga["CFrameVisualize"]:GetChildren()) do
    v.Transparency = v.Name == "HumanoidRootPart" and 1 or 0.70
    v.Material = "ForceField"
    v.Color = Library.Accent
    v.CanCollide = false
    v.Anchored = false
end

game:GetService('RunService').Heartbeat:Connect(LPH_JIT(function()
    if TargetAimbot.CSync.Enabled then
        nigga["CFrameVisualize"].Parent = IgnoreFolder
    else
        nigga["CFrameVisualize"].Parent = nil
    end
    
    if TargetAimbot.CSync.Enabled and TargetPlr and TargetAimbot.CSync.Visualize then
        local humanoidRootPart = Client.Character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            local FakeCFrame = humanoidRootPart.CFrame
            Saved = humanoidRootPart.CFrame
            
            
            FakeCFrame = NEWFrame() 

            nigga["CFrameVisualize"]:SetPrimaryPartCFrame(FakeCFrame)

            for _, Part in pairs(nigga["CFrameVisualize"]:GetChildren()) do
                Part.Color = TargetAimbot.CSync.Color
            end

            humanoidRootPart.CFrame = FakeCFrame

            game:GetService("RunService").RenderStepped:Wait()

            desync_setback.Position = Saved.Position + Vector3.new(0, 1.5, 0)
            
            if TargBindEnabled then
                Camera.CameraSubject = desync_setback
            else
                Camera.CameraSubject = Client.Character:FindFirstChild("Humanoid")
            end
            humanoidRootPart.CFrame = Saved
        end
    end
end)) 



Static.Tech.LockType = "Auto"

local lastPosition = nil

RunService.RenderStepped:Connect(LPH_JIT(function()

   if TargetPlr and TargetPlr.Character and LocalPlayer.Character and
       LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and
       TargetPlr.Character:FindFirstChild("HumanoidRootPart") then

        if TargetAimbot.CSync.Enabled and not TargetAimbot.CSync.Visualize then
            local SigmaCFrame = NEWFrame()

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = SigmaCFrame
            lastPosition = TargetPlr.Character.HumanoidRootPart.Position
        end
    elseif not TargetPlr and lastPosition and LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(lastPosition)
        lastPosition = nil
    end
end)) 
   


Static.Tech.RESOLVER = "MoveDirection"

-- Resolver history is local to StaticRuntime and resets on target changes.

-- Hooks fail independently: an unavailable Index hook must not abort the UI.
StaticRuntime.mouse = LocalPlayer:GetMouse()
-- Never overwrite the game's shared mouse position: shop interaction uses it too.
function StaticRuntime.isWeaponCaller(caller)
    local character = LocalPlayer.Character
    local tool = character and character:FindFirstChildOfClass("Tool")
    if not caller or not tool or not tool:FindFirstChild("Handle") then return false end
    return caller:IsDescendantOf(tool)
end
function StaticRuntime.canRedirectMouse(caller)
    return Static.Tech.Enabled and Static.Tech.LockType == "Index" and StaticRuntime.isWeaponCaller(caller)
end

StaticRuntime.wrap = type(newcclosure) == "function" and newcclosure or function(callback) return callback end
if type(hookmetamethod) == "function" then
    local previousIndex
    local ok, err = pcall(function()
        previousIndex = hookmetamethod(game, "__index", StaticRuntime.wrap(function(self, key)
            if self == StaticRuntime.mouse and (key == "Hit" or key == "Target" or key == "UnitRay")
                and type(getcallingscript) == "function" and StaticRuntime.canRedirectMouse(getcallingscript()) then
                local position = TargetFuturePosition()
                if position then
                    if key == "Hit" then return CFrame.new(position) end
                    if key == "Target" then
                        local character = TargetPlr and TargetPlr.Character
                        return character and (character:FindFirstChild(Static.Tech.SelectedPart)
                            or character:FindFirstChild(Static.Tech.RealPart))
                    end
                    local camera = Workspace.CurrentCamera
                    if camera then
                        local direction = position - camera.CFrame.Position
                        if direction.Magnitude > 0 then return Ray.new(camera.CFrame.Position, direction.Unit) end
                    end
                end
            end
            return previousIndex(self, key)
        end))
    end)
    if not ok then warn("Static.cc: Index hook unavailable: " .. tostring(err)) end
end

local Argument
StaticRuntime.aimCommands = {
    UpdateMousePos = true, GetMousePos = true, MousePos = true, MOUSE = true,
    MousePosUpdate = true, UpdateMousePosI2 = true, UpdateMousePosI = true, UpdateAim = true,
    MouseUpdatedPos = true, MoonUpdateMousePos = true, Mouse = true,
}
StaticRuntime.shotCommands = {Shoot = true, ShootGun = true, FireGun = true}
StaticRuntime.aimStatus = "No confirmed shot"
StaticRuntime.redirectedPackets, StaticRuntime.weaponPackets = 0, 0
StaticRuntime.packetHistory = {}
function StaticRuntime.isAimRemote(remote)
    if remote == MainEvent and MainEvent ~= nil then return true end
    if MainEvent and type(compareinstances) == "function" then
        local ok, equal = pcall(compareinstances, remote, MainEvent)
        return ok and equal
    end
    return false
end
function StaticRuntime.describePacket(...)
    local fields = {}
    for index = 1, math.min(select("#", ...), 8) do
        local value = select(index, ...)
        local kind = typeof(value)
        if index == 1 and type(value) == "string" then kind = value:sub(1, 60) end
        if type(value) == "table" then
            local keys = {}
            for key, entry in pairs(value) do
                if #keys >= 6 then break end
                table.insert(keys, tostring(key):sub(1, 24) .. ":" .. typeof(entry))
            end
            table.sort(keys)
            kind = "table{" .. table.concat(keys, ",") .. "}"
        end
        table.insert(fields, kind)
    end
    return table.concat(fields, " / ")
end
function StaticRuntime.recordPacket(...)
    local signature = StaticRuntime.describePacket(...)
    if StaticRuntime.packetHistory[#StaticRuntime.packetHistory] ~= signature then
        table.insert(StaticRuntime.packetHistory, signature)
        if #StaticRuntime.packetHistory > 4 then table.remove(StaticRuntime.packetHistory, 1) end
    end
    StaticRuntime.lastPacket = signature
end
function StaticRuntime.routeAim(remote, ...)
    if not StaticRuntime.isAimRemote(remote) then return nil end
    StaticRuntime.recordPacket(...)
    local command = select(1, ...)
    if type(command) ~= "string" then return nil end
    local mouseUpdate = StaticRuntime.aimCommands[command]
    local shot = StaticRuntime.shotCommands[command]
    if not mouseUpdate and not shot then return nil end
    -- Shot commands are restricted to the game's known weapon remote.
    if shot and remote ~= MainEvent then return nil end
    Argument = command
    StaticRuntime.lastAimCommand = command
    if not Static.Tech.Enabled or Static.Tech.LockType == "Index" then return nil end
    local position = TargetFuturePosition()
    if not position then StaticRuntime.aimStatus = "Select a living target"; return nil end
    local payload = select(2, ...)
    local kind = typeof(payload)
    -- Current weapon packet: command, handle, origin, hit point, hit instance, normal.
    if shot and kind == "Instance" and payload:IsA("BasePart")
        and typeof(select(3, ...)) == "Vector3" and typeof(select(4, ...)) == "Vector3" then
        local character = TargetPlr and TargetPlr.Character
        local targetPart = character and (character:FindFirstChild(Static.Tech.SelectedPart)
            or character:FindFirstChild(Static.Tech.RealPart))
        if not targetPart or not targetPart:IsA("BasePart") then return nil end
        local arguments = table.pack(...)
        arguments[4], arguments[5] = position, targetPart
        StaticRuntime.aimStatus = "Redirecting weapon hit: " .. command
        StaticRuntime.lastRedirect = os.clock()
        StaticRuntime.redirectedPackets += 1
        StaticRuntime.weaponPackets += 1
        return arguments
    end
    local replacement
    if kind == "Vector3" then replacement = position
    elseif kind == "CFrame" then replacement = CFrame.new(position)
    elseif type(payload) == "table" then
        -- Only named hit coordinates; origins, normals and spread stay untouched.
        for _, key in ipairs({"MousePos", "MousePosition", "HitPosition", "Hit", "Position"}) do
            local valueType = typeof(payload[key])
            if valueType == "Vector3" or valueType == "CFrame" then
                replacement = replacement or table.clone(payload)
                replacement[key] = valueType == "CFrame" and CFrame.new(position) or position
            end
        end
    end
    if replacement == nil then
        StaticRuntime.aimStatus = "Unsupported aim payload: " .. command
        return nil
    end
    StaticRuntime.aimStatus = "Redirecting: " .. command
    StaticRuntime.lastRedirect = os.clock()
    StaticRuntime.redirectedPackets += 1
    if shot then StaticRuntime.weaponPackets += 1 end
    return table.pack(command, replacement, select(3, ...))
end
function StaticRuntime.getAimReport()
    return table.concat({
        "Static.cc aim diagnostics (client routing; no confirmed server hit)",
        "executor=" .. executorName .. " | place=" .. tostring(game.PlaceId),
        "enabled=" .. tostring(Static.Tech.Enabled) .. " | method=" .. tostring(Static.Tech.LockType),
        "target=" .. (TargetPlr and TargetPlr.DisplayName or "none") .. " | remote=" .. tostring(MainEvent),
        "namecall=" .. tostring(StaticRuntime.namecallReady) .. " | direct=" .. tostring(StaticRuntime.directReady),
        "client rewrites=" .. StaticRuntime.redirectedPackets .. " | weapon rewrites=" .. StaticRuntime.weaponPackets,
        "last outgoing=" .. (StaticRuntime.lastPacket or "none observed"),
        "state=" .. StaticRuntime.aimStatus,
        "recent packets=" .. table.concat(StaticRuntime.packetHistory, " ; "),
    }, "\n")
end
function StaticRuntime.installNamecall()
    if type(getnamecallmethod) ~= "function" then return false end
    local previous
    local callback = StaticRuntime.wrap(function(self, ...)
        if getnamecallmethod() == "FireServer" then
            local redirected = StaticRuntime.routeAim(self, ...)
            if redirected then return previous(self, table.unpack(redirected, 1, redirected.n)) end
        end
        return previous(self, ...)
    end)
    if type(hookmetamethod) == "function" then
        previous = hookmetamethod(game, "__namecall", callback)
    elseif type(getrawmetatable) == "function" and type(setreadonly) == "function" then
        local metatable = getrawmetatable(game)
        previous = metatable.__namecall
        setreadonly(metatable, false)
        metatable.__namecall = callback
        setreadonly(metatable, true)
    else return false end
    return true
end
function StaticRuntime.installDirectFire()
    if type(hookfunction) ~= "function" then return false end
    local probe = Instance.new("RemoteEvent")
    local fire = probe.FireServer
    probe:Destroy()
    local previous
    previous = hookfunction(fire, StaticRuntime.wrap(function(self, ...)
        local redirected = StaticRuntime.routeAim(self, ...)
        if redirected then return previous(self, table.unpack(redirected, 1, redirected.n)) end
        return previous(self, ...)
    end))
    return true
end

local hookOK, hookInstalled = pcall(StaticRuntime.installNamecall)
StaticRuntime.namecallReady = hookOK and hookInstalled
local directOK, directInstalled = pcall(StaticRuntime.installDirectFire)
StaticRuntime.directReady = directOK and directInstalled
if not hookOK or not hookInstalled then
    warn("Static.cc: Namecall hook unavailable in this executor")
end

for _, name in ipairs({"MainEvent", "MAINEVENT", "MainRemoteEvent", "Bullets", ".gg/untitledhood", "Remote"}) do
    local remote = ReplicatedStorage:FindFirstChild(name, true)
    if remote and remote:IsA("RemoteEvent") then MainEvent = remote; break end
end
ReplicatedStorage.DescendantAdded:Connect(function(remote)
    if not MainEvent and remote:IsA("RemoteEvent") and (remote.Name == "MainEvent" or remote.Name == "MainRemoteEvent") then
        MainEvent = remote
    end
end)

StaticRuntime.toolConnections = {}
function StaticRuntime.bindCharacter(character)
    if StaticRuntime.childAdded then StaticRuntime.childAdded:Disconnect() end
    if StaticRuntime.childRemoved then StaticRuntime.childRemoved:Disconnect() end
    for tool, connection in pairs(StaticRuntime.toolConnections) do
        connection:Disconnect()
        StaticRuntime.toolConnections[tool] = nil
    end
    local function bind(tool)
        if not tool:IsA("Tool") or StaticRuntime.toolConnections[tool] then return end
        StaticRuntime.toolConnections[tool] = tool.Activated:Connect(function()
            StaticRuntime.lastShot = os.clock()
            if Static.Tech.Enabled then
                StaticRuntime.predictedFrame = -1
                TargetFuturePosition()
            end
        end)
    end
    StaticRuntime.childAdded = character.ChildAdded:Connect(bind)
    StaticRuntime.childRemoved = character.ChildRemoved:Connect(function(tool)
        local connection = StaticRuntime.toolConnections[tool]
        if connection then connection:Disconnect(); StaticRuntime.toolConnections[tool] = nil end
    end)
    for _, tool in ipairs(character:GetChildren()) do bind(tool) end
end
LocalPlayer.CharacterAdded:Connect(StaticRuntime.bindCharacter)
if LocalPlayer.Character then StaticRuntime.bindCharacter(LocalPlayer.Character) end

local players = game:GetService("Players")
local client = players.LocalPlayer

local AutoShoot = LPH_NO_VIRTUALIZE(function()
    if TargetPlr then
        local character = client.Character
        if character then
            if not TargetPlr.Character or TargetPlr.Character:FindFirstChildOfClass("ForceField") then
                return
            end
            
            local tool = character:FindFirstChildOfClass("Tool")
            if tool and tool:IsA("Tool") then
                tool:Activate()
            end
        end
    end
end)

local e = Instance.new("BillboardGui")
e.Name = "PP"
e.Size = UDim2.new(2, 0, 2, 0)
e.AlwaysOnTop = true

local img3 = Instance.new("ImageLabel", e)
img3.Name = "img3"
img3.Size = UDim2.new(0.6, 0, 0.6, 0)
img3.BackgroundTransparency = 1
img3.Image = "rbxassetid://108770683919433"
img3.ImageTransparency = 0

local adorneePart = Instance.new("Part")
adorneePart.Size = Vector3.new(0, 0, 0)
adorneePart.Anchored = true
adorneePart.Parent = workspace

e.Adornee = adorneePart
e.Parent = workspace

RunService.RenderStepped:Connect(LPH_JIT(function()
    if TargetPlr and TargetPlr.Character and Static.Tech.VelocityDot and TargetPlr.Character:FindFirstChild(Static.Tech.SelectedPart) then
        local pos = TargetFuturePosition()
        if pos then
            adorneePart.Transparency = 0
            adorneePart.Position = pos
            e.Enabled = true
        else
            e.Enabled = false
        end
    else
        adorneePart.Position = Vector3.new(0, 0, 0)
        adorneePart.Transparency = 1
        e.Enabled = false
    end
end)) 

local targetSigm99928 = Static.Tech.ShootDelay
local targetSigmaPOBALLs = nil

local checkTarget = LPH_NO_VIRTUALIZE(function()
    local character = TargetPlr and TargetPlr.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not Static.Tech.AutoAir or not humanoid or humanoid.Health <= 0
        or humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
        targetSigmaPOBALLs, StaticRuntime.airTarget = nil, nil
        return
    end
    local now = os.clock()
    if StaticRuntime.airTarget ~= TargetPlr or not targetSigmaPOBALLs then
        targetSigmaPOBALLs, StaticRuntime.airTarget = now, TargetPlr
    end
    if now - targetSigmaPOBALLs >= (tonumber(targetSigm99928) or 0.22) then AutoShoot() end
end)

local function isPlayerOnSameTeam(player)
    if not player.Team or not LocalPlayer.Team then
        return false
    end

    return player.Team == LocalPlayer.Team
end

local function BehindWall(player)
    local character = player and player.Character
    local targetPart = character and character:FindFirstChild("HumanoidRootPart")
    local camera = Workspace.CurrentCamera
    if not targetPart or not camera or player == LocalPlayer then return true end
    StaticRuntime.raycast.FilterDescendantsInstances = {LocalPlayer.Character or camera, character}
    StaticRuntime.raycast.FilterType = Enum.RaycastFilterType.Exclude
    local origin = camera.CFrame.Position
    return Workspace:Raycast(origin, targetPart.Position - origin, StaticRuntime.raycast) ~= nil
end

local function isPlayerKO(player)
    if not player.Character then
        return false
    end

    local bodyEffects = player.Character:FindFirstChild("BodyEffects")
    if bodyEffects then
        local KO = bodyEffects:FindFirstChild("K.O")
        if KO and KO:IsA("BoolValue") and KO.Value then
            return true
        end
    end

    local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart and  humanoidRootPart.Anchored then
        return true
    end

    return false
end

local function isPlayerSeated(player)
    if not player.Character then
        return false
    end

    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.SeatPart then
        return true
    end

    return false
end

local predictionTable =  {
    {20, 0.08960952},
    {30, 0.11252476},
    {50, 0.13544},
    {65, 0.1264236},
    {70, 0.12533},
    {80, 0.139340},
    {100, 0.141987},
    {110, 0.144634},
    {120, 0.147281},
    {130, 0.149928},
    {140, 0.152575},
    {150, 0.155222},
    {160, 0.157869},
    {170, 0.160516},
    {180, 0.163163},
    {190, 0.165810},
    {200, 0.168457},
    {210, 0.171104},
    {220, 0.173751},
    {230, 0.176398},
    {240, 0.179045},
    {250, 0.181692},
    {260, 0.184339},
    {270, 0.186986},
    {280, 0.189633},
    {290, 0.192280},
    {300, 0.194927}
}

local sigma_table = {
    {0, 0.04070},
    {30, 0.05078}
}



local calculate = LPH_NO_VIRTUALIZE(function(Ping)
    return (Ping / 1000) + 0.037
end)

local updatePredictionValue = LPH_NO_VIRTUALIZE(function()
    if not Static.Tech.AutoPrediction and not Static.Tech.CamAutoprediction then return end
    local pingItem = Stats.Network.ServerStatsItem:FindFirstChild("Data Ping")
    local pg = pingItem and tonumber(pingItem:GetValueString():match("[%d%.]+"))
    if not pg then return end
    
    local function fiCl(tb)
        local clVa, clDi = nil, math.huge
        for _, en in ipairs(tb) do
            local di = math.abs(pg - en[1])
            if di < clDi then clDi, clVa = di, en[2] end
        end
        return clVa
    end

    if Static.Tech.CamAutoprediction then
        local clVa = fiCl(sigma_table)
        if clVa then
            Static.Tech.CamPrediction1, Static.Tech.CamPrediction2 = clVa, clVa
        end
    end

    if pg and Static.Tech.AutoPrediction then
        local mo, clVa = Static.Tech.APMODE
        if mo == "Default" or mo == "Sets Based" then
            clVa = fiCl(mo == "Sets Based" and predictionTable or sigma_table)
            if clVa then
                Static.Tech.HorizontalPrediction, Static.Tech.VerticalPrediction = clVa, clVa * (mo == "Sets Based" and 0.910 or 1)
            end
        elseif mo == "Math Based" then
            local function gePr(fa, ad) 
    return fa * math.log(pg + 1) + ad 
end
Static.Tech.HorizontalPrediction = gePr(0.105, -0.342665)
Static.Tech.VerticalPrediction = gePr(0.1, -0.3405)
        elseif mo == "Calculate" then
            local calcValue = calculate(pg)
            Static.Tech.HorizontalPrediction, Static.Tech.VerticalPrediction = calcValue, calcValue
        end
    end
end)

local  LookAtPlayer = LPH_NO_VIRTUALIZE(function(tg)
    local lc = LocalPlayer.Character
    if not lc then return end
    local lrp, lh = lc:FindFirstChild("HumanoidRootPart"), lc:FindFirstChildOfClass("Humanoid")

    if lh and lrp then
        if Static.Tech and Static.Tech.LookAt and not Static.Tech.Macroing then
            if tg and tg.Character then
                local trp, th = tg.Character:FindFirstChild("HumanoidRootPart"), tg.Character:FindFirstChildOfClass("Humanoid")

                if th and trp then
                    local lp, tp = lrp.Position, trp.Position
                    local dir = Vector3.new(tp.X - lp.X, 0, tp.Z - lp.Z).unit

                    lrp.CFrame = CFrame.new(lp, lp + dir)
                    lh.AutoRotate = false
                end
            end
        else
            lh.AutoRotate = true
        end
    elseif lc:FindFirstChild("Humanoid") then
        lc.Humanoid.AutoRotate = true
    end
end) 

local ViewTarget = LPH_NO_VIRTUALIZE(function()
    local character = Static.Tech.ViewAt and TargetPlr and TargetPlr.Character or LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid and (Static.Tech.ViewAt or not TargetAimbot.CSync.Visualize) then
        Camera.CameraSubject = humanoid
    end
end)

local inAir = LPH_NO_VIRTUALIZE(function()
    if TargetPlr and TargetPlr.Character and TargetPlr.Character:FindFirstChild("Humanoid") then
        local state = TargetPlr.Character.Humanoid:GetState()

        if state == Enum.HumanoidStateType.Freefall then
            Static.Tech.jumpoffset = Static.Tech.jumpoffset3
                Static.Tech.SelectedPart = Static.Tech.AirPart
        elseif state == Enum.HumanoidStateType.Jumping then
            Static.Tech.jumpoffset = Static.Tech.jumpoffset2
        else
            Static.Tech.SelectedPart = Static.Tech.RealPart
            Static.Tech.jumpoffset = 0
        end
    end
end)



local function autospam()
    if Static.Tech.AutoShoot then AutoShoot() end
end


function shoott() 
    if LocalPlayer.Character:FindFirstChildWhichIsA("Tool") then
        LocalPlayer.Character:FindFirstChildWhichIsA("Tool"):Activate()
    end
end




RunService.Stepped:Connect(LPH_JIT(function(_, deltaTime)
    StaticRuntime.predictedFrame = -1
    inAir()
    checkTarget()
    autospam()
    StaticRuntime.healthElapsed += deltaTime
    if StaticRuntime.healthElapsed >= 0.05 then
        StaticRuntime.healthElapsed = 0
        updateTargetHealth()
    end
    StaticRuntime.predictionElapsed += deltaTime
    if StaticRuntime.predictionElapsed >= 0.25 then
        StaticRuntime.predictionElapsed = 0
        updatePredictionValue()
    end
    if Static.Tech.LookAt then LookAtPlayer(TargetPlr) end
    if Static.Tech.ViewAt or StaticRuntime.wasViewing then ViewTarget() end
    StaticRuntime.wasViewing = Static.Tech.ViewAt
end))

local Lighting = game:GetService("Lighting")

local originalSettings = {
    FogColor = Lighting.FogColor,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    Ambient = Lighting.Ambient,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    ExposureCompensation = Lighting.ExposureCompensation,
    ColorShift_Bottom = Lighting.ColorShift_Bottom,
    ColorShift_Top = Lighting.ColorShift_Top,
    GlobalShadows = Lighting.GlobalShadows,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    ShadowSoftness = Lighting.ShadowSoftness
}

local Environment = {
    Settings = {
        Exposure = 0,
        ClockTime = 1,
        FogColor = Color3.fromRGB(0, 0, 255),
        FogStart = 0,
        FogEnd = 300,
        Ambient = Color3.fromRGB(0, 0, 255),
        Brightness = 0,
        Enabled = false,
        ColorShift_Bottom = Color3.fromRGB(0, 0, 50),
        ColorShift_Top = Color3.fromRGB(50, 50, 150),
        GlobalShadows = true,
        OutdoorAmbient = Color3.fromRGB(60, 60, 100),
        ShadowSoftness = 0.7, 
FogEnabled = false
    }
}

local function UpdateWorld()
    if Environment.Settings.Enabled then
        Lighting.Ambient = Environment.Settings.Ambient
        Lighting.Brightness = Environment.Settings.Brightness
        Lighting.ClockTime = Environment.Settings.ClockTime
        Lighting.ExposureCompensation = Environment.Settings.Exposure
        Lighting.ColorShift_Bottom = Environment.Settings.ColorShift_Bottom
        Lighting.ColorShift_Top = Environment.Settings.ColorShift_Top
        Lighting.GlobalShadows = Environment.Settings.GlobalShadows
        Lighting.OutdoorAmbient = Environment.Settings.OutdoorAmbient
        Lighting.ShadowSoftness = Environment.Settings.ShadowSoftness
    else
        Lighting.Ambient = originalSettings.Ambient
        Lighting.Brightness = originalSettings.Brightness
        Lighting.ClockTime = originalSettings.ClockTime
        Lighting.ExposureCompensation = originalSettings.ExposureCompensation
        Lighting.ColorShift_Bottom = originalSettings.ColorShift_Bottom
        Lighting.ColorShift_Top = originalSettings.ColorShift_Top
        Lighting.GlobalShadows = originalSettings.GlobalShadows
        Lighting.OutdoorAmbient = originalSettings.OutdoorAmbient
        Lighting.ShadowSoftness = originalSettings.ShadowSoftness
    end
end

local function fogmaker()
    if Environment.Settings.FogEnabled then
        Lighting.FogColor = Environment.Settings.FogColor
        Lighting.FogStart = Environment.Settings.FogStart
        Lighting.FogEnd = Environment.Settings.FogEnd
    else
        Lighting.FogColor = originalSettings.FogColor
        Lighting.FogStart = originalSettings.FogStart
        Lighting.FogEnd = originalSettings.FogEnd
    end
end

 Recalculate = function(Character)
    local Pos = Character.HumanoidRootPart.Position
    local Tick = tick()

    task.wait(0.1)

    local NewPos = Character.HumanoidRootPart.Position
    local NewTick = tick()

    local Delta = (NewTick - Tick)
    local PositionDifference = (NewPos - Pos)
    local Velocity = PositionDifference / Delta

    Pos = NewPos
    Tick = NewTick
    return Velocity
end



RunService.Heartbeat:Connect(LPH_JIT(function()
    if Static.Tech.Camera and TargetPlr and TargetPlr.Character and Static.Tech.SelectedPart then
        if TargetPlr.Character[Static.Tech.SelectedPart] then



            Static.Tech.velocity = Static.Tech.CamResolverEnabled
                and Recalculate(TargetPlr.Character) 
                or TargetPlr.Character[Static.Tech.SelectedPart].AssemblyLinearVelocity

            Static.Tech.targetPosition = Static.Tech.UseExternal
                and Vector3.new(
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.X + (Static.Tech.velocity.X / Static.Tech.CamPrediction1),
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.Y + (Static.Tech.velocity.Y / Static.Tech.CamPrediction2),
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.Z + (Static.Tech.velocity.Z / Static.Tech.CamPrediction1)
                )
                or Vector3.new(
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.X + (Static.Tech.velocity.X * Static.Tech.CamPrediction1),
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.Y + (Static.Tech.velocity.Y * Static.Tech.CamPrediction2),
                    TargetPlr.Character[Static.Tech.SelectedPart].Position.Z + (Static.Tech.velocity.Z * Static.Tech.CamPrediction1)
                )

if Static.Tech.CamWallCheck and BehindWall(TargetPlr) then
                return
            end

            if Static.Tech.CAMKo and isPlayerKO(TargetPlr) then
                return
            end

            Camera.CFrame = Camera.CFrame:Lerp(
                CFrame.new(Camera.CFrame.Position, Static.Tech.targetPosition),
                Static.Tech.smoothness or 0.1,
                Enum.EasingStyle[Static.Tech.easingStyle],
                Enum.EasingDirection[Static.Tech.easingDirection]
            )
        end
    end
end))

LocalPlayer.Character:WaitForChild("Humanoid").StateChanged:Connect(function(old, new)
    if Static.Tech.JumpBreak and new == Enum.HumanoidStateType.Freefall then
        task.wait(0.17)
        LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, -15, 0)
    end
end) 



local Desync = false
local AntiLockType = "Zero"
local Direction = Vector3.new(0, 0, -1)

local Xmin, XMax = -10000, 10000
local Ymin, YMax = -10000, 10000
local Zmin, ZMax = -10000, 10000

game:GetService("RunService").heartbeat:Connect(LPH_JIT(function()
    local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if game.Players.LocalPlayer.Character and Desync then
        local originalVelocity = hrp.Velocity

        if AntiLockType == "Behind" then
            Direction = Vector3.new(0, 0, -1)
        elseif AntiLockType == "Down" then
            Direction = Vector3.new(0, -1, 0)
        elseif AntiLockType == "Forward" then
            Direction = Vector3.new(0, 0, 1)
        elseif AntiLockType == "Left" then
            Direction = Vector3.new(-1, 0, 0)
        elseif AntiLockType == "One" then
            Direction = Vector3.new(1, 1, 1)
        elseif AntiLockType == "Right" then
            Direction = Vector3.new(1, 0, 0)
        elseif AntiLockType == "Up" then
            Direction = Vector3.new(0, 1, 0)
        elseif AntiLockType == "Zero" then
            Direction = Vector3.new(0, 0, 0)
        elseif AntiLockType == "Shake" then
            hrp.Velocity = Vector3.new(math.random(Xmin, XMax), math.random(Ymin, YMax), math.random(Zmin, ZMax))
            game:GetService("RunService").RenderStepped:Wait()
            hrp.Velocity = originalVelocity
            return
        elseif AntiLockType == "Multiply" then
            hrp.Velocity = originalVelocity * 2
            game:GetService("RunService").RenderStepped:Wait()
            hrp.Velocity = originalVelocity
            return
        end

        hrp.Velocity = Direction * (2^16)
        game:GetService("RunService").RenderStepped:Wait()
        hrp.Velocity = originalVelocity
    end
end))

RunService.PostSimulation:Connect(function()

    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        if desyncsleep then
            Sleeping = not Sleeping
            setfflag("S2PhysicsSenderRate", 2)
            sethiddenproperty(LocalPlayer.Character.HumanoidRootPart, "NetworkIsSleeping", Sleeping)
        else
            Sleeping = false
            setfflag("S2PhysicsSenderRate", 13)
            sethiddenproperty(LocalPlayer.Character.HumanoidRootPart, "NetworkIsSleeping", Sleeping)
        end
    end
end)





local cframe_to_offset = function(origin, target)
    local actual_origin = origin * CFrame.new(0, -1, 0, 1, 0, 0, 0, 0, 1, 0, -1, 0)
    return actual_origin:ToObjectSpace(target):inverse()
end

bool_at_tp_tool = function(tool)
    local old_grip = tool.Grip
    if TargetPlr and TargetPlr.Character then
        tool.Parent = LocalPlayer.Backpack
        LocalPlayer.Character.RightHand.Anchored = false
        tool.Grip = cframe_to_offset(LocalPlayer.Character.RightHand.CFrame, TargetPlr.Character.HumanoidRootPart.CFrame)
        LocalPlayer.Character.RightHand.Anchored = true
        tool.Parent = LocalPlayer.Character
        RunService.RenderStepped:Wait()
        tool.Parent = LocalPlayer.Backpack
        LocalPlayer.Character.RightHand.Anchored = false
        tool.Grip = old_grip
        tool.Parent = LocalPlayer.Character
    end
end

local connection

local tool_activated = function(character)
    character.ChildAdded:Connect(function(child)
        if Static.Tech.bool_at_tp then
            if child:IsA("Tool") then
                connection = child.Activated:Connect(function()
                    bool_at_tp_tool(child)
                end)
            end
        end
    end)

    character.ChildRemoved:Connect(function(child)
        if child:IsA("Tool") then
            if connection then
                connection:Disconnect()
            end
        end
    end)
end

LocalPlayer.CharacterAdded:Connect(function(new_character)
    tool_activated(new_character)
end)

tool_activated(LocalPlayer.Character)


function StaticRuntime.speedStep(deltaTime)
    if not Static.Tech.cframespeedtoggle or StaticRuntime.flyEnabled or TargetAimbot.CSync.Enabled then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or humanoid.Health <= 0 or not root or root.Anchored or humanoid.SeatPart then return end
    local direction = humanoid.MoveDirection
    if direction.Magnitude <= 0 then return end
    -- Studs per second, with a bounded step after a stalled frame.
    local speed = math.clamp(tonumber(Static.Tech.speedvalue) or 1, 0, 5) * 30
    root.CFrame += direction * speed * math.clamp(deltaTime, 0, 0.05)
end
function StaticRuntime.updateWalkSpeed(deltaTime)
    if not StaticRuntime.walkEnabled then return end
    StaticRuntime.walkElapsed = (StaticRuntime.walkElapsed or 0) + deltaTime
    if StaticRuntime.walkElapsed < 0.1 then return end
    StaticRuntime.walkElapsed = 0
    local humanoid = StaticRuntime.walkHumanoid
    if humanoid and humanoid.Parent and humanoid.Health > 0 then
        local speed = math.clamp(tonumber(Static.Tech.WalkSpeed) or 32, 0, 100)
        if humanoid.WalkSpeed ~= speed then humanoid.WalkSpeed = speed end
    end
end
function StaticRuntime.setWalkSpeed(enabled)
    StaticRuntime.walkEnabled = enabled
    StaticRuntime.walkElapsed = 0
    if StaticRuntime.walkHumanoid and StaticRuntime.walkHumanoid.Parent and StaticRuntime.walkOriginal then
        StaticRuntime.walkHumanoid.WalkSpeed = StaticRuntime.walkOriginal
    end
    StaticRuntime.walkHumanoid, StaticRuntime.walkOriginal = nil, nil
    if not enabled then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        StaticRuntime.walkHumanoid, StaticRuntime.walkOriginal = humanoid, humanoid.WalkSpeed
        humanoid.WalkSpeed = math.clamp(tonumber(Static.Tech.WalkSpeed) or 32, 0, 100)
    end
end
function StaticRuntime.stopFly()
    StaticRuntime.flyEnabled = false
    if StaticRuntime.flyStep then StaticRuntime.flyStep:Disconnect(); StaticRuntime.flyStep = nil end
    for _, key in ipairs({"flyVelocity", "flyOrientation", "flyAttachment"}) do
        if StaticRuntime[key] then StaticRuntime[key]:Destroy(); StaticRuntime[key] = nil end
    end
    local humanoid = StaticRuntime.flyHumanoid
    if humanoid and humanoid.Parent then
        humanoid.PlatformStand = StaticRuntime.flyPlatformStand
        humanoid.AutoRotate = StaticRuntime.flyAutoRotate
        humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
    StaticRuntime.flyHumanoid = nil
end
function StaticRuntime.setFly(enabled)
    StaticRuntime.stopFly()
    if not enabled then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then return end
    StaticRuntime.flyEnabled, StaticRuntime.flyHumanoid = true, humanoid
    StaticRuntime.flyPlatformStand, StaticRuntime.flyAutoRotate = humanoid.PlatformStand, humanoid.AutoRotate
    humanoid.PlatformStand, humanoid.AutoRotate = true, false
    local attachment = Instance.new("Attachment", root)
    local velocity = Instance.new("LinearVelocity", root)
    velocity.Attachment0 = attachment
    velocity.RelativeTo = Enum.ActuatorRelativeTo.World
    velocity.MaxForce = math.max(root.AssemblyMass * Workspace.Gravity * 5, 10000)
    velocity.VectorVelocity = Vector3.zero
    local orientation = Instance.new("AlignOrientation", root)
    orientation.Attachment0 = attachment
    orientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
    orientation.MaxTorque, orientation.Responsiveness = 100000, 20
    StaticRuntime.flyVelocity, StaticRuntime.flyOrientation, StaticRuntime.flyAttachment = velocity, orientation, attachment
    StaticRuntime.flyStep = RunService.Heartbeat:Connect(function()
        if StaticRuntime.flyVelocity ~= velocity then return end
        if LocalPlayer.Character ~= character or not root.Parent or humanoid.Health <= 0 then
            StaticRuntime.stopFly(); return
        end
        local camera = Workspace.CurrentCamera
        if not camera then return end
        local move = humanoid.MoveDirection
        local look = camera.CFrame.LookVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        local vertical = 0
        if flatLook.Magnitude > 0.001 then vertical = move:Dot(flatLook.Unit) * look.Y end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) or humanoid.Jump then vertical += 1 end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then vertical -= 1 end
        local desired = Vector3.new(move.X, vertical, move.Z)
        if desired.Magnitude > 1 then desired = desired.Unit end
        velocity.VectorVelocity = desired * math.clamp((tonumber(Static.Tech.speedvalue) or 1) * 30, 0, 150)
        orientation.CFrame = camera.CFrame.Rotation
    end)
end
LocalPlayer.CharacterAdded:Connect(function(character)
    StaticRuntime.stopFly()
    if StaticRuntime.walkEnabled then
        task.spawn(function()
            character:WaitForChild("Humanoid", 5)
            if LocalPlayer.Character == character then StaticRuntime.setWalkSpeed(true) end
        end)
    end
end)
RunService.Heartbeat:Connect(LPH_JIT(function(deltaTime)
    updateBreatheEffect()
    StaticRuntime.speedStep(deltaTime)
    StaticRuntime.updateWalkSpeed(deltaTime)
end))

GetClosestToMouse = function()
            local TargetPlr, Closest = nil, math.huge

            for _, v in pairs(Players:GetPlayers()) do
                if (v ~= Client and v.Character and v.Character:FindFirstChild("HumanoidRootPart")) then
                    local Position, OnScreen = Camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
                    local Distance = (Vector2.new(Position.X, Position.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude

                    if (Distance < Closest and OnScreen) then
                        Closest = Distance
                        TargetPlr = v
                    end
                end
            end
            return TargetPlr
        end

local skyboxEnabled = false
local skyboxType = 1

function changeSkybox()
    if skyboxEnabled then
        if skyboxType == 1 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "http://www.roblox.com/asset/?id=1279987105"
            Lighting.Sky.SkyboxDn = "http://www.roblox.com/asset/?id=1279987105"
            Lighting.Sky.SkyboxFt = "http://www.roblox.com/asset/?id=1279987105"
            Lighting.Sky.SkyboxLf = "http://www.roblox.com/asset/?id=1279987105"
            Lighting.Sky.SkyboxRt = "http://www.roblox.com/asset/?id=1279987105"
            Lighting.Sky.SkyboxUp = "http://www.roblox.com/asset/?id=1279987105"
        elseif skyboxType == 2 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "http://www.roblox.com/asset/?id=2571711090"
            Lighting.Sky.SkyboxDn = "http://www.roblox.com/asset/?id=2571711090"
            Lighting.Sky.SkyboxFt = "http://www.roblox.com/asset/?id=2571711090"
            Lighting.Sky.SkyboxLf = "http://www.roblox.com/asset/?id=2571711090"
            Lighting.Sky.SkyboxRt = "http://www.roblox.com/asset/?id=2571711090"
            Lighting.Sky.SkyboxUp = "http://www.roblox.com/asset/?id=2571711090"
        elseif skyboxType == 3 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "rbxassetid://6277563515"
            Lighting.Sky.SkyboxDn = "rbxassetid://6277565742"
            Lighting.Sky.SkyboxFt = "rbxassetid://6277567481"
            Lighting.Sky.SkyboxLf = "rbxassetid://6277569562"
            Lighting.Sky.SkyboxRt = "rbxassetid://6277583250"
            Lighting.Sky.SkyboxUp = "rbxassetid://6277586065"
        elseif skyboxType == 4 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "rbxassetid://6285719338"
            Lighting.Sky.SkyboxDn = "rbxassetid://6285721078"
            Lighting.Sky.SkyboxFt = "rbxassetid://6285722964"
            Lighting.Sky.SkyboxLf = "rbxassetid://6285724682"
            Lighting.Sky.SkyboxRt = "rbxassetid://6285726335"
            Lighting.Sky.SkyboxUp = "rbxassetid://6285730635"
        elseif skyboxType == 5 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "rbxassetid://877168885"
            Lighting.Sky.SkyboxDn = "rbxassetid://877169070"
            Lighting.Sky.SkyboxFt = "rbxassetid://877169154"
            Lighting.Sky.SkyboxLf = "rbxassetid://877169233"
            Lighting.Sky.SkyboxRt = "rbxassetid://877169317"
            Lighting.Sky.SkyboxUp = "rbxassetid://877169431"
        elseif skyboxType == 6 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "http://www.roblox.com/asset/?id=9971120429"
            Lighting.Sky.SkyboxDn = "http://www.roblox.com/asset/?id=9971120429"
            Lighting.Sky.SkyboxFt = "http://www.roblox.com/asset/?id=9971120429"
            Lighting.Sky.SkyboxLf = "http://www.roblox.com/asset/?id=9971120429"
            Lighting.Sky.SkyboxRt = "http://www.roblox.com/asset/?id=9971120429"
            Lighting.Sky.SkyboxUp = "http://www.roblox.com/asset/?id=9971120429"
        elseif skyboxType == 7 then
            Lighting.ClockTime = "12"
            Lighting.Sky.SkyboxBk = "http://www.roblox.com/asset/?id=8754359769"
            Lighting.Sky.SkyboxDn = "http://www.roblox.com/asset/?id=8754359769"
            Lighting.Sky.SkyboxFt = "http://www.roblox.com/asset/?id=8754359769"
            Lighting.Sky.SkyboxLf = "http://www.roblox.com/asset/?id=8754359769"
            Lighting.Sky.SkyboxRt = "http://www.roblox.com/asset/?id=8754359769"
            Lighting.Sky.SkyboxUp = "http://www.roblox.com/asset/?id=8754359769"

        end
    end
end


local howmany = 0
local MakeButton = LPH_NO_VIRTUALIZE(function(ButtonName, Color, callback)
    howmany = howmany + 1

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game:GetService("CoreGui")
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local Frame = Instance.new("Frame")
    local TextButton = Instance.new("ImageLabel")
    local TextLabel = Instance.new("TextButton")
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

    Frame.Parent = ScreenGui
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Frame.BackgroundTransparency = 0.3
    Frame.Position = UDim2.new(1, -150, 0, (howmany - 1) * 60)
    Frame.Size = UDim2.new(0, 120, 0, 40)

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Parent = Frame
    uiStroke.Color = Color
    uiStroke.Thickness = 1.2
    uiStroke.Transparency = 0

    TextButton.Parent = Frame
    TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TextButton.BackgroundTransparency = 1
    TextButton.Size = UDim2.new(0, 28, 0, 28)
    TextButton.AnchorPoint = Vector2.new(0, 0.5)
    TextButton.Position = UDim2.new(0.05, 0, 0.5, 0)
    TextButton.Image = "rbxassetid://10734923214"
    TextButton.ImageColor3 = Color

    TextLabel.Parent = Frame
    TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(0, 80, 0, 28)
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.new(0.65, 0, 0.5, 0)
    TextLabel.Font = Enum.Font.Arimo
    TextLabel.Text = ButtonName
    TextLabel.TextColor3 = Color
    TextLabel.TextScaled = true
    TextLabel.TextSize = 25
    TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.TextStrokeTransparency = 1

    local uiCorner = Instance.new("UICorner", Frame)
    uiCorner.CornerRadius = UDim.new(0, 8)

    local buttonState = false

    TextLabel.MouseButton1Down:Connect(function()
        buttonState = not buttonState
        callback(buttonState)

        if buttonState then
            TextButton.Image = "rbxassetid://10735024209"
        else
            TextButton.Image = "rbxassetid://10734923214"
        end
    end)

    local dragStart, startPos
    TextLabel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragStart = input.Position
            startPos = Frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragStart = nil
                end
            end)
        end
    end)

    TextLabel.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragStart then
                local delta = input.Position - dragStart
                Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)

    UITextSizeConstraint.Parent = TextLabel
    UITextSizeConstraint.MaxTextSize = 25
end)






-------

--------
local ScreenGui, Frame, gradient, UICorner, UIStroke, ballsarelife = Instance.new("ScreenGui"), Instance.new("Frame"), Instance.new("UIGradient"), Instance.new("UICorner"), Instance.new("UIStroke"), Color3.fromRGB(255, 255, 255)


ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
----------


local sama_sama_sama, whattheskibidi, mode, coluhhh, coluhhh2, HuhDrawing = false, 0.6, "Center", Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 255), 125

----------
Frame.Parent = ScreenGui
Frame.Visible = sama_sama_sama
Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame.BackgroundTransparency = whattheskibidi
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0

UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = Frame

UIStroke.Thickness = 1.3
UIStroke.Color = ballsarelife
UIStroke.Parent = Frame

gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, coluhhh),
    ColorSequenceKeypoint.new(1, coluhhh2)
}
gradient.Parent = Frame

local function UpdateStrokeColor()
    local color1 = gradient.Color.Keypoints[1].Value
    UIStroke.Color = Color3.new(color1.R, color1.G, color1.B)
end


local viewportSize = Camera.ViewportSize

local function UpdateFrameSize(fovRadius)
    Frame.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
    Frame.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
end

local fovRadius = 125
UpdateFrameSize(fovRadius)

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

mouse.Move:Connect(function()
    if mouse and mode == "Mouse" then
        Frame.Position = UDim2.new(0, mouse.X - Frame.Size.X.Offset / 2, 0, mouse.Y - Frame.Size.Y.Offset / 2)
    else
        Frame.Position = UDim2.new(0.5, -Frame.Size.X.Offset / 2, 0.5, -Frame.Size.Y.Offset / 2)
    end
end)

local RotateThisDick = 400
RunService.RenderStepped:Connect(function(deltaTime)
    if not gradient.Parent then return end
    gradient.Rotation = (gradient.Rotation + RotateThisDick * deltaTime) % 360
    UpdateStrokeColor()
end)







local function findClosestPlayer()
    local closestPlayer = nil
    local closestDistance = fovRadius * fovRadius
    local center = Frame.AbsolutePosition + Frame.AbsoluteSize / 2

    for _, Plr in ipairs(StaticRuntime.players) do
        if Plr == Players.LocalPlayer or not Plr.Character or not Plr.Character:FindFirstChild("HumanoidRootPart") then
            continue
        end

if Static.Tech.FriendCheck and StaticRuntime.isFriend(Plr) then
                continue
            end

if Static.Tech.TeamCheck and isPlayerOnSameTeam(Plr) then
    continue
end

            if Static.Tech.KOCheck and isPlayerKO(Plr) then
                continue
            end

            if Static.Tech.SeatedCheck and isPlayerSeated(Plr) then
                continue
            end

            if Static.Tech.WallCheck and BehindWall(Plr) then
                continue
            end

        local targetPart = Plr.Character:FindFirstChild("HumanoidRootPart")
        if targetPart then
            local humanoid = Plr.Character:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 then continue end
            local screenPos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(targetPart.Position)
            if onScreen and (not WallCheck or not BehindWall(Plr)) then
                local dx, dy = center.X - screenPos.X, center.Y - screenPos.Y
                local distanceToCenter = dx * dx + dy * dy
                if distanceToCenter < closestDistance then
                    closestPlayer = Plr
                    closestDistance = distanceToCenter
                end
            end
        end
    end

    return closestPlayer
end

RunService.Heartbeat:Connect(LPH_JIT(function(deltaTime)
    StaticRuntime.selectionElapsed += deltaTime
    if Static.Tech.SilentMode and StaticRuntime.selectionElapsed >= 0.05 then
        StaticRuntime.selectionElapsed = 0
        local nextTarget = findClosestPlayer()
        local changed = nextTarget ~= TargetPlr
        TargetPlr = nextTarget
        if changed then targetHealth = nil end
        if TargetPlr and TargetPlr.Character then
            local playerHumanoid = TargetPlr.Character:FindFirstChild("Humanoid")
            if playerHumanoid and changed then
                targetHealth = playerHumanoid.Health
            end
        end
    end

   if Flick and TargetPlr and TargetPlr.Character then
    local playerHumanoid = TargetPlr.Character:FindFirstChild("Humanoid")
    if playerHumanoid and playerHumanoid.Health > 0 then
        local targetPart = TargetPlr.Character:FindFirstChild("UpperTorso")
        if targetPart and playerHumanoid:GetState() == Enum.HumanoidStateType.Freefall then

            local targetPosition = TargetFuturePosition()


            if targetPosition then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, targetPosition)
            end
        end
    end
end 
end))







local guh = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
local dick = os.date("%Y-%m-%d")




Library:ChangeAccent(Color3.fromRGB(239, 177, 225))
local RealColor = "#" .. Library.Accent:ToHex()

local Window = Library:Window({
    Name = 'Static.<font color="'..RealColor..'">cc</font> | '..guh..' | '..dick,
    Amount = 4
})





local Watermark = Library:Watermark({Name = string.format("Static.cc")})






local stats = {
    fpsHighest = 0,
    fpsLowest = math.huge,
    pingTotal = 0,
    pingCount = 0,
    gameStartTime = tick(),
    Update = false,
    elapsed = 0
}

RunService.RenderStepped:Connect(function(frametime)
    if not stats.Update then return end
    
    if frametime <= 0 then return end
    local fps = math.floor(1 / frametime)
    stats.fpsHighest = math.max(stats.fpsHighest, fps)
    stats.fpsLowest = math.min(stats.fpsLowest, fps)
    stats.elapsed += frametime
    if stats.elapsed < 0.25 then return end
    stats.elapsed = 0

    local ping = 0
    local pingData = Stats.Network.ServerStatsItem:FindFirstChild("Data Ping")
    if pingData then
        local pingStr = pingData:GetValueString()
        ping = tonumber(string.split(pingStr, '(')[1]) or 0
    end
    stats.pingTotal = stats.pingTotal + ping
    stats.pingCount = stats.pingCount + 1
    local pingAverage = math.floor(stats.pingTotal / stats.pingCount)

    local memory = math.floor(Stats:GetTotalMemoryUsageMb()) .. "MB"
    local currentTime = os.date("%I:%M:%S %p")
    local uptime = math.floor(tick() - stats.gameStartTime)

    local fpsColor = "<font color='rgb(0, 255, 0)'>" .. fps .. "</font>"
    if fps < 20 then
        fpsColor = "<font color='rgb(255, 0, 0)'>" .. fps .. "</font>"
    elseif fps < 40 then
        fpsColor = "<font color='rgb(255, 165, 0)'>" .. fps .. "</font>"
    end

    local pingColor
    if ping < 105 then
        pingColor = "<font color='rgb(0, 255, 0)'>" .. ping .. "ms</font>"
    elseif ping >= 105 and ping < 170 then
        pingColor = "<font color='rgb(255, 165, 0)'>" .. ping .. "ms</font>"
    else
        pingColor = "<font color='rgb(255, 0, 0)'>" .. ping .. "ms</font>"
    end

    
    local targetName = (TargetPlr and TargetPlr.DisplayName) or "None"

    if stats.Update then
        Watermark:UpdateText(
            "FPS: " .. fpsColor ..
            " | Highest FPS: " .. stats.fpsHighest ..
            " | Lowest FPS: " .. stats.fpsLowest ..
            " | Ping: " .. pingColor ..
            " | Memory: " .. memory ..
            " | Uptime: " .. uptime .. "s" ..
            " | Current Time: " .. currentTime ..
            " | Target: " .. targetName
        )
    end
end)

local Page = Window:Page({Name = "Main", Weapons = true})
local Sat = Window:Page({Name = "Rage", Weapons = true})
local Visual = Window:Page({Name = "Visuals", Weapons = true})
local Settings = Window:Page({Name = "Settings"})


--
local SubPage1 = Page:Weapon({Icon = "rbxassetid://78117064682304"})
local SubPage2 = Page:Weapon({Icon = "rbxassetid://120304994615919"})
local SubPage3 = Page:Weapon({Icon = "rbxassetid://77469221937135"})
local SubPage4 = Page:Weapon({Icon = "rbxassetid://128385756502234"})
local SubPage7 = Visual:Weapon({Icon = "rbxassetid://73968584177310"})
local SubPage5 = Visual:Weapon({Icon = "rbxassetid://114736089502081"})
local SubPage6 = Sat:Weapon({Icon = "rbxassetid://119314170974601"})

local TargetAimSection = SubPage1:Section({Name = "Silent/Target", Side = "Left"})
TargetAimSection:Toggle({
    Name = "Enabled",
Flag = "Lock",
    Callback = function(a)
        Static.Tech.Enabled = a
        if a then
            if not TargetPlr then TargetPlr = findClosestPlayer() end
            if TargetPlr then TargBindEnabled = true end
            Library:Notification(TargetPlr and ("Aim target: " .. TargetPlr.DisplayName) or "Choose a target with Lock Button", 3)
        end
    end
})

TargetAimSection:Toggle({
    Name = "Look At",
Flag = "LookAt",
    Callback = function(a)
        Static.Tech.LookAt = a
        if not a then
            local character = LocalPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.AutoRotate = true end
        end
    end
})

TargetAimSection:Toggle({
    Name = "View",
    Callback = function(a)
        Static.Tech.ViewAt = a
    end
})

TargetAimSection:Toggle({
    Name = "Anti Aim Viewer",
Flag = "Anti Aim Viewer",
    Callback = function(a)
        Static.Tech.AntiAimViewer  = a
    end
})
TargetAimSection:Toggle({
    Name = "Auto Air",
Flag = "Auto Air",
    Callback = function(a)
        Static.Tech.AutoAir = a
    end
})
TargetAimSection:Textbox({
    Name = "Auto Air Delay",
Flag = "Auto Air Delay",
  Default = tostring(Static.Tech.ShootDelay),
    Callback = function(a)
        targetSigm99928  = tonumber(a)
    end
})

TargetAimSection:List({
    Name = "Lock Method",
Flag = "Locking Method",
    Options = {"Auto", "Index", "Namecall"},
    Default = Static.Tech.LockType,
    Callback = function(a)
        Static.Tech.LockType = a
    end
})

TargetAimSection:Button({Name = "Aim status", Callback = function()
    Library:Notification("Client rewrites: " .. StaticRuntime.redirectedPackets .. " | weapon rewrites: " .. StaticRuntime.weaponPackets, 8)
    Library:Notification(StaticRuntime.lastPacket and ("Outgoing: " .. StaticRuntime.lastPacket) or "No weapon remote data observed", 10)
    warn(StaticRuntime.getAimReport())
end})
TargetAimSection:Button({Name = "Copy aim report", Callback = function()
    local report = StaticRuntime.getAimReport()
    if type(setclipboard) == "function" then
        setclipboard(report)
        Library:Notification("Aim report copied", 3)
    else
        warn(report)
        Library:Notification("Aim report written to console", 5)
    end
end})

local BulletHaha = SubPage1:Section({Name = "Gun Modification", Side = "Left"})

BulletHaha:Toggle({
    Name = "Bullet TP",
    Callback = function(a)
        Static.Tech.bool_at_tp = a
    end
})

local idiotdelay = 0


BulletHaha:Toggle({
    Name = "Rapid Fire",
    Flag = "HoodCustom Fire Rate",
    Callback = function(a)
        Noobidiot = a
        while Noobidiot do
            local player = game:GetService("Players").LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()

            for _, tool in pairs(character:GetChildren()) do
                if tool:FindFirstChild("GunData") then
                    local gun_find = tool:FindFirstChild("GunData")

                    if gun_find and gun_find:IsA("ModuleScript") then
                        local Gun_Data = require(gun_find)

                        if Gun_Data.cooldown and Gun_Data.slowdown_time then
                            Gun_Data.cooldown = idiotdelay
                            Gun_Data.slowdown_time = 1
                        end
                    end
                end
            end
            task.wait(1)
        end
    end
})



BulletHaha:Textbox({
    Name = "Rapid Fire Delay",
Flag = "HoodCustomGunDelay",
  Default = tostring(idiotdelay),
    Callback = function(a)
        idiotdelay  = tonumber(a)
    end
})

local HitPartSection = SubPage1:Section({Name = "Hit Part", Side = "Left"})
HitPartSection:List({
    Name = "BodyPart",
Flag = "HitPart",
    Options = {
        "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart", 
        "LeftUpperArm", "LeftLowerArm", "LeftHand", 
        "RightUpperArm", "RightLowerArm", "RightHand", 
        "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", 
        "RightUpperLeg", "RightLowerLeg", "RightFoot"
    },
    Default = "HumanoidRootPart",
    Callback = function(a)
        Static.Tech.RealPart = a
    end
})
HitPartSection:List({
    Name = "AirPart",
Flag = "AirPart",
    Options = {
        "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart", 
        "LeftUpperArm", "LeftLowerArm", "LeftHand", 
        "RightUpperArm", "RightLowerArm", "RightHand", 
        "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", 
        "RightUpperLeg", "RightLowerLeg", "RightFoot"
    },
    Default = "RightFoot",
    Callback = function(a)
        Static.Tech.AirPart = a
    end
})

local PredictionSection = SubPage1:Section({Name = "Calculation", Side = "Right"})
PredictionSection:Toggle({
    Name = "Division",
Flag = "DivisionTarget",
    Default = false,
    Callback = function(a)
        Static.Tech.UseVertical = a
    end
})



PredictionSection:Textbox({
    Name = "Horizontal Prediction (X)",
Flag = "Horizontal Prediction X",
    Default = 0.1,
    Callback = function(a)
        Static.Tech.HorizontalPrediction2 = tonumber(a) or 0.1
task.wait(0.01)
Static.Tech.HorizontalPrediction = Static.Tech.HorizontalPrediction2
    Static.Tech.VerticalPrediction = Static.Tech.VerticalPrediction2
    end
})
PredictionSection:Textbox({
    Name = "Vertical Prediction (Y)",
Flag = "Vertical Prediction Y",
    Default = 0.1,
    Callback = function(a)
        Static.Tech.VerticalPrediction2 = tonumber(a) or 0.1
task.wait(0.01)
Static.Tech.HorizontalPrediction = Static.Tech.HorizontalPrediction2
    Static.Tech.VerticalPrediction = Static.Tech.VerticalPrediction2
    end
})
PredictionSection:Textbox({
    Name = "Jump offset",
Flag = "JumpOffset",
    Default = Static.Tech.jumpoffset2,
    Callback = function(a)
        Static.Tech.jumpoffset2 = tonumber(a)
    end
})
PredictionSection:Textbox({
    Name = "Fall offset",
Flag = "FallOffset",
    Default = Static.Tech.jumpoffset3,
    Callback = function(a)
        Static.Tech.jumpoffset3 = tonumber(a)
    end
})
PredictionSection:Toggle({
    Name = "Visualize",
Flag = "Visualize",
    Callback = function(a)
        Static.Tech.VelocityDot = a
    end
}) 

PredictionSection:Toggle({
    Name = "Resolver",
Flag = "Target Resolver",
    Callback = function(a)
        Static.Tech.ResolverEnabled = a
    end
})


PredictionSection:Toggle({
    Name = "Auto Prediction",
Flag = "Target Auto Prediction",
    Callback = function(a)
        Static.Tech.AutoPrediction = a
     Static.Tech.HorizontalPrediction = Static.Tech.HorizontalPrediction2
    Static.Tech.VerticalPrediction = Static.Tech.VerticalPrediction2
    end
})
PredictionSection:List({
    Name = "Auto Prediction Mode",
Flag = "Auto Prediction Mode",
    Options = {
         "Default",
        "Math Based", 
        "Sets Based",
        "Calculate"
    },
    Default = Static.Tech.APMODE,
    Callback = function(a)
        Static.Tech.APMODE = a
    end
})
PredictionSection:List({
    Name = "Resolver Method",
Flag = "Resolver Method",
    Options = {
        "Recalculate", 
        "MoveDirection",
        "LookVector"
    },
    Default = "MoveDirection",
    Callback = function(a)
        Static.Tech.RESOLVER  = a
    end
})

local Checks = SubPage1:Section({Name = "Checks", Side = "Right"})

Checks:Toggle({
    Name = "KnockOut",
Flag = "KO",
    Callback = function(a)
        Static.Tech.KOCheck = a
    end
})

Checks:Toggle({
    Name = "Wall",
Flag = "Wall",
    Callback = function(a)
        Static.Tech.WallCheck = a
    end
})

Checks:Toggle({
    Name = "Friend",
Flag = "Friend",
    Callback = function(a)
        Static.Tech.FriendCheck  = a
    end
})

Checks:Toggle({
    Name = "Vehicle",
Flag = "Vehicle",
    Callback = function(a)
        Static.Tech.SeatedCheck = a
    end
})

Checks:Toggle({
    Name = "Team", 
Flag = "Team",
    Callback = function(a)
        Static.Tech.TeamCheck = a
    end
})

MacroEmote = {
    YungBlud = "15610015346",
    Borocks = "3994129128",
    Fishing = "3236848555",
    VPose = "10214418283",
    BouncyTwirl = "14353423348",
    Nimbus = "10147924028"
}


local MTSectionS = SubPage4:Section({Name = "Macro", Side = "Right"})
MTSectionS:Button({Name = "Load Macro", Callback = function()
    if Macro22 then
        Library:Notification("Already Loaded.", 3)
        return
    end
    Macro22 = true
  local Vars = {
    Services = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        ReplicatedStorage = game:GetService("ReplicatedStorage"),
    },
    Player = {
        Player = game:GetService("Players").LocalPlayer,
        Character = nil,
        Root = nil,
        Humanoid = nil,
    },
    Camera = {
        Instance = workspace.CurrentCamera,
    },
    Settings = {
        MAX_LENGTH = 900000,
        ENABLED_OFFSET = CFrame.new(0, 0, 0),
        DISABLED_OFFSET = CFrame.new(0, 0, 0),
    },
    State = {
        RootPos = Vector3.new(0, 0, 0),
        Active = false,
        MCenabled = false,
    },
    BackpackData = {
        Character = nil,
        Humanoid = nil,
        Backpack = nil,
    },
}

Vars.Player.Character = Vars.Player.Player.Character or Vars.Player.Player.CharacterAdded:Wait()
Vars.Player.Root = Vars.Player.Character:WaitForChild("HumanoidRootPart")
Vars.Player.Humanoid = Vars.Player.Character.Humanoid

function UpdatePos()
    if Vars.Player.Player.Character and Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid") and Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid").RootPart then
        Vars.State.RootPos = Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid").RootPart.Position
    end
end

function UpdateAutoRotate(BOOL)
    if Vars.Player.Player.Character and Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid") then
        Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid").AutoRotate = BOOL
    end
end

function GetUpdatedCameraCFrame()
    if workspace.CurrentCamera then
        return CFrame.new(Vars.State.RootPos, Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X * Vars.Settings.MAX_LENGTH, Vars.State.RootPos.Y, workspace.CurrentCamera.CFrame.LookVector.Z * Vars.Settings.MAX_LENGTH))
    end
end

function EnableShiftlock()
    UpdatePos()
    UpdateAutoRotate(false)
    if Vars.Player.Player.Character and Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid") and Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid").RootPart then
        Vars.Player.Player.Character:FindFirstChildOfClass("Humanoid").RootPart.CFrame = GetUpdatedCameraCFrame()
    end
    if workspace.CurrentCamera then
        workspace.CurrentCamera.CFrame = Vars.Camera.Instance.CFrame * Vars.Settings.ENABLED_OFFSET
    end
end

function DisableShiftlock()
    UpdatePos()
    UpdateAutoRotate(true)
    if workspace.CurrentCamera then
        workspace.CurrentCamera.CFrame = Vars.Camera.Instance.CFrame * Vars.Settings.DISABLED_OFFSET
    end
    if Vars.State.Active then
        Vars.State.Active:Disconnect()
        Vars.State.Active = nil
    end
end

function ShiftLock()
    if Vars.State.MCenabled then
        if not Vars.State.Active then
            Vars.State.Active = Vars.Services.RunService.RenderStepped:Connect(function()
                EnableShiftlock()
            end)
        else
            DisableShiftlock()
        end
    end
end

MakeButton("Macro", Color3.fromRGB(255, 255, 255), function(a)
    Vars.State.MCenabled = a

if not a then
DisableShiftlock()
end

 if a then
    Vars.BackpackData.Character = Vars.Player.Player.Character or Vars.Player.Player.CharacterAdded:Wait()
    Vars.BackpackData.Humanoid = Vars.BackpackData.Character:FindFirstChild("Humanoid")
    Vars.BackpackData.Backpack = Vars.Player.Player.Backpack

    for _, item in pairs(Vars.BackpackData.Character:GetChildren()) do
        if item:IsA("Tool") then
            item.Parent = Vars.BackpackData.Backpack
        end
    end

    local function humanoidplayemote(humanoid, id)
        return humanoid:PlayEmoteAndGetAnimTrackById(id)
    end

   humanoidplayemote(Vars.BackpackData.Humanoid, MacroEmote[Static.Tech.MacroDance])
    task.wait(Static.Tech.MacroDanceDelay)

    local items = {}
    for _, item in pairs(Vars.BackpackData.Backpack:GetChildren()) do
        if item:IsA("Tool") then
            table.insert(items, item)
        end
    end

    if #items > 0 then
        local randomitem = items[math.random(1, #items)]
        randomitem.Parent = Vars.BackpackData.Character
        task.wait(0.100)
        if randomitem then
            randomitem.Parent = Vars.BackpackData.Backpack
        end
    end
end
end)

local TimeElapsed = 0
RunService.RenderStepped:Connect(function(DeltaTime)
    TimeElapsed += DeltaTime
    if not Vars.State.MCenabled then return end
    if TimeElapsed >= math.max(tonumber(Static.Tech.MacroSpeed) or 0.2, 0.01) then
        ShiftLock()
        TimeElapsed = 0
    end
end)


    
end})

MacroEmote = {
    YungBlud = "15610015346",
    Borocks = "3994129128",
    Fishing = "3236848555",
    VPose = "10214418283",
    BouncyTwirl = "14353423348",
    Nimbus = "10147924028"
}

MTSectionS:List({
    Name = "Emote To Play",
Flag = "Emote afro",
    Options = {"YungBlud", "Nimbus", "Fishing", "VPose", "BouncyTwirl", "Borocks"},
    Default = "YungBlud",
    Callback = function(a)
        Static.Tech.MacroDance = a
    end
})

MTSectionS:Textbox({
    Name = "Latency",
Flag = "Macro Latency",
    Default = tostring(Static.Tech.MacroDanceDelay),
    Callback = function(a)
        Static.Tech.MacroDanceDelay = tonumber(a)
    end
})


MTSectionS:Textbox({
    Name = "Speed",
Flag = "Macro Speed",
    Default = tostring(Static.Tech.MacroSpeed),
    Callback = function(a)
        Static.Tech.MacroSpeed = tonumber(a)
    end
})



MTSectionS:Divider({Name = "Blatant"})


MTSectionS:Slider({Name = "Walk Speed", Flag = "StaticWalkSpeed", Min = 0, Max = 100, Default = 32,
    Callback = function(value)
        Static.Tech.WalkSpeed = value
        local humanoid = StaticRuntime.walkHumanoid
        if StaticRuntime.walkEnabled and humanoid and humanoid.Parent then humanoid.WalkSpeed = value end
    end
})
MTSectionS:Toggle({Name = "WalkSpeed Enabled", Flag = "StaticWalkSpeedEnabled", Callback = StaticRuntime.setWalkSpeed})
MTSectionS:Button({Name = "Load WalkSpeed", Callback = function()
    if Macro23 then Library:Notification("Already Loaded.", 3); return end
    Macro23 = true
    MakeButton("WalkSpeed", Color3.fromRGB(255,255,255), StaticRuntime.setWalkSpeed)
end})

local MTP = SubPage4:Section({Name = "Load", Side = "Left"})
MTP:Button({
    Name = "Lock Button",
    Callback = function()
        if LockBut then
            Library:Notification("Already Fucking Loaded", 2)
            return
        end
        LockBut = true
        local FOV43 = Drawing.new("Circle")
        FOV43.Transparency = 0.5
        FOV43.Thickness = 2
        FOV43.Color = Color3.new(1, 0, 0)
        FOV43.Filled = false
        FOV43.Radius = 250
        FOV43.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
        FOV43.Visible = false

       
        local Sigmaballs = Instance.new("ScreenGui")
        Sigmaballs.Name = "Sigmaballs"
        Sigmaballs.Parent = game.CoreGui
        Sigmaballs.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        Sigmaballs.ResetOnSpawn = false

        local ImageButton = Instance.new("ImageButton")
        ImageButton.Name = "ImageButton"
        ImageButton.Parent = Sigmaballs
        ImageButton.Active = true
        ImageButton.Draggable = true
        ImageButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        ImageButton.BackgroundTransparency = 0.5
        ImageButton.Size = UDim2.new(0, 90, 0, 90)
        ImageButton.Image = ""
        ImageButton.ImageColor3 = Color3.new(1, 1, 1)
        local lockBody = Instance.new("Frame", ImageButton)
        lockBody.Name = "WhiteLockBody"
        lockBody.BackgroundColor3, lockBody.BorderSizePixel = Color3.new(1,1,1), 0
        lockBody.Position, lockBody.Size = UDim2.fromScale(0.28, 0.43), UDim2.fromScale(0.44, 0.35)
        local bodyCorner = Instance.new("UICorner", lockBody)
        bodyCorner.CornerRadius = UDim.new(0, 5)
        local shackle = Instance.new("Frame", ImageButton)
        shackle.Name, shackle.BackgroundTransparency = "WhiteLockShackle", 1
        shackle.Position, shackle.Size = UDim2.fromScale(0.35, 0.23), UDim2.fromScale(0.30, 0.36)
        local shackleCorner = Instance.new("UICorner", shackle)
        shackleCorner.CornerRadius = UDim.new(0.5, 0)
        local shackleStroke = Instance.new("UIStroke", shackle)
        shackleStroke.Color, shackleStroke.Thickness = Color3.new(1,1,1), 4
        local hole = Instance.new("Frame", lockBody)
        hole.BackgroundColor3, hole.BorderSizePixel = Color3.fromRGB(20,20,20), 0
        hole.Position, hole.Size = UDim2.fromScale(0.45,0.28), UDim2.fromScale(0.1,0.45)
        function StaticRuntime.setLockState(locked)
            shackle.Rotation = locked and 0 or -24
            shackle.Position = locked and UDim2.fromScale(0.35,0.23) or UDim2.fromScale(0.30,0.20)
        end
        StaticRuntime.setLockState(false)
        ImageButton.Position = UDim2.new(0.5, -25, 0.5, -25)

        local Ui2corner = Instance.new("UICorner")
        Ui2corner.CornerRadius = UDim.new(0.2, 0)
        Ui2corner.Parent = ImageButton

        local enabled = false




local function SigmaOhioPlayer()
    local player, CC = game.Players.LocalPlayer, workspace.CurrentCamera
    local screenCenter = Vector2.new(CC.ViewportSize.X / 2, CC.ViewportSize.Y / 2)
    local fovRadius, viewportSize = FOV43.Radius, CC.ViewportSize

    local closestPlayer, shortestDistance = nil, math.huge
    for _, v in ipairs(StaticRuntime.players) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") 
           and v.Character:FindFirstChildOfClass("Humanoid")
           and v.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
            if Static.Tech.FriendCheck and StaticRuntime.isFriend(v) then
                continue
            end

if Static.Tech.TeamCheck and isPlayerOnSameTeam(v) then
    continue
end

            if Static.Tech.KOCheck and isPlayerKO(v) then
                continue
            end

            if Static.Tech.SeatedCheck and isPlayerSeated(v) then
                continue
            end

            if Static.Tech.WallCheck and BehindWall(v) then
                continue
            end

            local pos, onScreen = CC:WorldToViewportPoint(v.Character.HumanoidRootPart.Position)
            if onScreen and pos.X > 0 and pos.Y > 0 and pos.X < viewportSize.X and pos.Y < viewportSize.Y then
                local dist = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude
                if dist < fovRadius and dist < shortestDistance then
                    closestPlayer, shortestDistance = v, dist
                end
            end
        end
    end

    return closestPlayer
end

        local function toggleLock()
    if TargetAimbot.Enabled then
        local Closest = SigmaOhioPlayer()
        
        if TargBindEnabled and TargetPlr then

            TargBindEnabled = false
            targetHealth = nil
            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = true
            TargetPlr = nil
            Workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
            if TargetAimbot.LookAt then
                LocalPlayer.Character.Humanoid.AutoRotate = true
            end
            StaticRuntime.setLockState(false)
            Library:Notification("Untargeted", 2)
        else
            if Closest then
                TargBindEnabled = true
                TargetPlr = Closest
                
                if TargetPlr.Character and TargetPlr.Character:FindFirstChild("Humanoid") then
                    targetHealth = TargetPlr.Character.Humanoid.Health




                else
                    return
               end
                
                StaticRuntime.setLockState(true)
                Library:Notification("Target Locked: <font color='" .. RealColor .. "'>" .. tostring(TargetPlr.DisplayName) .. "</font>", 2)
            else
                Library:Notification("No target found", 2)
            end
        end
    end
end

local PussyTime = 0

RunService.Heartbeat:Connect(function(DeltaTime)
    PussyTime = PussyTime + DeltaTime
    
    if PussyTime >= 0.1 and TargBindEnabled then
        if TargetPlr and TargetPlr.Character and TargetPlr.Character:FindFirstChild("Humanoid") then
            if Static.Tech.UnlockOnKO and isPlayerKO(TargetPlr)  then
                toggleLock()
                return
            end
        end
        
        PussyTime = 0
    end
end)

        ImageButton.MouseButton1Click:Connect(toggleLock)



        UserInputService.InputBegan:Connect(function(input, processed)
            if not processed and input.KeyCode == Enum.KeyCode.DPadDown then
                toggleLock()
            end
        end)
    end
})





MTP:Button({
    Name = "Load Tool",
    Callback = function()
        if game.Players.LocalPlayer.Backpack:FindFirstChild("Lock Tool") then
            Library:Notification("Already Loaded.", 5)
            return
        end

        ToolAlreadyLoaded = true
        local  Client, Mouse = game.Players.LocalPlayer, game.Players.LocalPlayer:GetMouse()



        local Tool = Instance.new("Tool")
        Tool.Name = "Lock Tool"
        Tool.RequiresHandle = false
        Tool.Parent = Client.Backpack
        Tool.TextureId = "rbxassetid://96086736054343"

        Tool.Activated:Connect(function()
            local Closest = GetClosestToMouse()
            if TargetAimbot.Enabled then
                if TargBindEnabled and TargetPlr then
                    TargBindEnabled, TargetPlr, targetHealth = false, nil, nil
                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = true
                    workspace.CurrentCamera.CameraSubject = Client.Character.Humanoid
                    Tool.TextureId = "rbxassetid://140623923630784"
                    Library:Notification("Untargeted", 2)
                else
                    TargBindEnabled, TargetPlr = true, Closest
                    if TargetPlr and TargetPlr.Character and TargetPlr.Character:FindFirstChild("Humanoid") then
                        targetHealth = TargetPlr.Character.Humanoid.Health
                        Tool.TextureId = "rbxassetid://96086736054343"
                        Library:Notification("Target Locked: <font color='" .. RealColor .. "'>" .. tostring(TargetPlr.DisplayName) .. "</font>", 2)
                    end
                end
            end
        end)
    end
})



MTP:Keybind({
        Name = "Lock Keybind",
        Flag = "Lock Keybind",
        UseKey = true,
        Default = Enum.KeyCode.Q,
        Callback = function(S)            
        TargLockBind = S
        end
    })


MTP:Toggle({
    Name = "Unlock On Death",
Flag = "Unlock On Death",
    Callback = function(a)
        Static.Tech.UnlockOnKO = a
    end
})






        local GetClose = function()
            local TargetPlr, Closest = nil, math.huge

            for _, v in pairs(Players:GetPlayers()) do
                if (v ~= Client and v.Character and v.Character:FindFirstChild("HumanoidRootPart")) then
                    local Position, OnScreen = Camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
                    local Distance = (Vector2.new(Position.X, Position.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude

                    if (Distance < Closest and OnScreen) then
                        Closest = Distance
                        TargetPlr = v
                    end
                end
            end
            return TargetPlr
        end

local function toggleTarget()
    local Closest = GetClosestToMouse()
    if TargetAimbot.Enabled then
        if TargBindEnabled and TargetPlr then
            TargBindEnabled = false
            targetHealth = nil
            TargetPlr = nil
            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = true
            workspace.CurrentCamera.CameraSubject = Client.Character.Humanoid
            if TargetAimbot.LookAt then
                Client.Character.Humanoid.AutoRotate = true
            end
            Library:Notification("Untargeted", 2)
        else
            TargBindEnabled = true
            TargetPlr = Closest

            if TargetPlr and TargetPlr.Character and TargetPlr.Character:FindFirstChild("Humanoid") then
                targetHealth = TargetPlr.Character.Humanoid.Health
            else
                return
            end
        end
    end
end

UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == TargLockBind then
        toggleTarget()
    end
end)


local PoAnimate2= SubPage4:Section({Name = "AutoShoot", Side = "Right"})

PoAnimate2:Button({
    Name = "Auto Shoot Button",
    Callback = function()
        if AutoShootButton then
            Library:Notification("Already Loaded.", 3)
            return
        end
        
        AutoShootButton = true
        MakeButton("Shoot", Color3.fromRGB(255, 0, 0), function(state)
            Static.Tech.AutoShoot = state
        end)
    end
})

local Bumt = SubPage2:Section({Name = "Main"})

Bumt:Toggle({
    Name = "Enabled",
Flag = "Camera",
    Callback = function(a)
        Static.Tech.Camera = a
    end
})
Bumt:Toggle({
    Name = "Flick",
Flag = "Flick",
    Callback = function(a)
        Flick = a
    end
})
Bumt:Toggle({
    Name = "Division",
Flag = "Cam Division",
    Callback = function(a)
        Static.Tech.UseExternal = a
    end
})
Bumt:Toggle({
    Name = "Resolver",
Flag = "Cam Resolver",
    Callback = function(a)
        Static.Tech.CamResolverEnabled = a
    end
})
Bumt:Textbox({
    Name = "Camera Smoothness",
Flag = "Cam Smoothness",
    Default = tostring(Static.Tech.smoothness),
    Callback = function(a)
        Static.Tech.smoothness = tonumber(a)
    end
})

Bumt:List({
    Name = "Easing Style",
    Options = {
        "Linear", "Quad", "Cubic", "Quart", "Quint", "Sine", 
        "Exponential", "Circular", "Back", "Bounce", "Elastic"
    },
    Default = Static.Tech.easingStyle,
    Callback = function(a)
        Static.Tech.easingStyle = a
    end
})

Bumt:List({
    Name = "Easing Direction",
    Options = {"In", "Out", "InOut"},
    Default = Static.Tech.easingDirection,
    Callback = function(a)
        Static.Tech.easingDirection = a
    end
})

Bumt:Divider({Name = "Checks"})

Bumt:Toggle({
    Name = "Wall",
Flag = "Cam WallCheck",
    Callback = function(a)
        Static.Tech.CamWallCheck = a
    end
})
Bumt:Toggle({
    Name = "Knocked",
Flag = "Cam Ko",
    Callback = function(a)
        Static.Tech.CAMKo = a
    end
})

local camgay = 0.1
local camgay2 = 0.1

local CamPred = SubPage2:Section({Name = "Prediction", Side = "Right"})

CamPred:Textbox({
    Name = "Horizontal Prediction",
Flag = "Cam HPred",
    Default = 0.1,
    Callback = function(a)
        camgay2 = tonumber(a)
task.wait(0.01)
Static.Tech.CamPrediction2 = camgay
      Static.Tech.CamPrediction1 = camgay2
    end
})
CamPred:Textbox({
    Name = "Vertical Prediction",
Flag = "Cam VPred",
    Default = 0.1,
    Callback = function(a)
        camgay = tonumber(a)
task.wait(0.01)
Static.Tech.CamPrediction2 = camgay
      Static.Tech.CamPrediction1 = camgay2
    end
})

CamPred:Toggle({
    Name = "AutoPred",
Flag = "Auto Prediction",
    Callback = function(a)
        Static.Tech.CamAutoprediction = a
       Static.Tech.CamPrediction2 = camgay
      Static.Tech.CamPrediction1 = camgay2
    end
})



local HitDetectionSection = SubPage3:Section({Name = "Hit Detection", Side = "Right"})
HitDetectionSection:Toggle({
    Name = "Hit Effect",
Flag = "Hit Effects",
    Callback = function(a) 
        TargetAimbot.HitEffect = a
    end
})
HitDetectionSection:Toggle({
    Name = "Hit Sound",
Flag = "Hit Sounds",
    Callback = function(a)
        TargetAimbot.HitSounds = a
    end
})
HitDetectionSection:Toggle({
    Name = "Notify",
Flag = "Notification",
    Callback = function(a) 
        Hitnotify = a
    end
})
HitDetectionSection:List({
    Name = "Effect Type",
Flag = "Effect Type",
    Options = {"Atomic Slash", "Crescent Slash", "Coom", "Nova", "Cosmic Explosion", "AuraBurst", "Thunder"},
    Default = TargetAimbot.HitEffectType,
    Callback = function(a)
        TargetAimbot.HitEffectType = a
    end
})
HitDetectionSection:List({
    Name = "Sound Type",
Flag = "Sound Type",
    Options = {
        "RIFK7", "Bubble", "Minecraft", "Cod", "Bameware", "Neverlose", "Gamesense", "Rust", 
        "BlackPencil", "UWU", "Plooh", "Moan", "Hentai", 
        "Bruh", "BoneBreakage", "Fein", "Unicorn", "Kitty", "Bird", "BirthdayCake", "KenCarson"
    },
    Default = TargetAimbot.HitSound,
    Callback = function(a)
        TargetAimbot.HitSound = a
    end
})
HitDetectionSection:Colorpicker({
    Name = "Hit Effect Color",
Flag = "Hit Effect Color",
    Default = TargetAimbot.HitEffectColor,
    Callback = function(a)
        TargetAimbot.HitEffectColor = a
    end
})
HitDetectionSection:Colorpicker({
    Name = "Visualizer",
Flag = "Visualizer Color",
    Default = TargetAimbot.CSync.Color,
    Callback = function(a)
        TargetAimbot.CSync.Color = a
    end
})

local MTSection1 = SubPage3:Section({Name = "Prediction Breaker", Side = "Left"})
MTSection1:Toggle({
    Name = "Jump Prediction",
Flag = "Jump Pred Anti",
    Callback = function(a)
        Static.Tech.JumpBreak = a
    end
})
MTSection1:Toggle({
    Name = "Enable Anti Lock",
Flag = "AntiLock",
    Callback = function(a)
        Desync = a
    end
})
MTSection1:Toggle({
    Name = "Anti Network",
Flag = "Network Desync",
    Callback = function(a)
        desyncsleep = a
    end
})
MTSection1:List({
    Name = "Anti Lock Type",
Flag = "AntiLock Type",
    Options = {"Multiply", "Shake", "Behind", "Down", "Forward", "Left", "One", "Right", "Up", "Zero"},
    Default = AntiLockType,
    Callback = function(a)
        AntiLockType = a
    end
})

local HitChamsSection = SubPage3:Section({Name = "Hit Chams", Side = "Left"})

HitChamsSection:Toggle({
    Name = "Hit Cham",
Flag = "Hit Chams",
    Callback = function(a)
        TargetAimbot.HitChams = a
    end
}):Colorpicker({
    Name = "Color",
Flag = "HitCham Color",
    Default = TargetAimbot.HitChamsColor,
    Callback = function(a)
        TargetAimbot.HitChamsColor = a
    end
})

HitChamsSection:Toggle({
    Name = "Hit Skeleton",
Flag = "Hit Skele",
    Callback = function(a)
        TargetAimbot.HitSkele = a
    end
}):Colorpicker({
    Name = "Color",
Flag = "Hit SkeletonColor",
    Default = TargetAimbot.SkeleColor, 
    Callback = function(a)
        TargetAimbot.SkeleColor = a
    end
})



HitChamsSection:Slider({
    Name = "Duration",
Flag = "HitChams Duration",
    Min = 0,
    Max = 10,
    Default = TargetAimbot.HitChamsDuration,
    Suffix = "",
    Decimals = 1.293,
    Callback = function(a)
        TargetAimbot.HitChamsDuration = a
    end
})
HitChamsSection:Slider({
    Name = "Transparency",
    Min = 0,
    Max = 1,
    Default = 0,
    Suffix = "",
    Decimals = 0.001,
    Callback = function(a)
        TargetAimbot.HitChamsTransparency = a
    end
})
HitChamsSection:List({
    Name = "Material",
    Options = {Enum.Material.Neon.Name, Enum.Material.SmoothPlastic.Name, Enum.Material.ForceField.Name},
    Default = TargetAimbot.HitChamsMaterial.Name,
    Callback = function(a)
        TargetAimbot.HitChamsMaterial = Enum.Material[a]
    end
})


local NIGA = SubPage7:Section({Name = "SkyBox", Side = "Left"})
local FogDick = SubPage7:Section({Name = "Fog", Side = "Left"})
local TargetVisual = SubPage5:Section({Name = "Target", Side = "Right"})
local Bullet1 = SubPage5:Section({Name = "Bullets", Side = "Right"})
local ESP1 = SubPage5:Section({Name = "Global", Side = "Left"})
local Sig2 = SubPage5:Section({Name = "Local Player", Side = "Right"})
local CrossHair = SubPage5:Section({Name = "Crosshair", Side = "Right"})
local Sig3 = SubPage7:Section({Name = "Enviroment", Side = "Right"})


NIGA:Toggle({
    Name = "Skybox Enabled",
    Callback = function(a)
        skyboxEnabled = a
        changeSkybox()
    end
})

NIGA:List({
    Name = "Skybox Type",
    Options = {
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7"
    },
    Default = "1",
    Callback = function(a)
        skyboxType = tonumber(a)
        changeSkybox()
    end
})

FogDick:Toggle({
    Name = "Fog Enabled",
Flag = "Fog",
    Callback = function(a)
        Environment.Settings.FogEnabled = a
        fogmaker()
    end
})

FogDick:Colorpicker({
    Name = "Fog Color",
Flag = "Fog Color",
    Default = Environment.Settings.FogColor,
    Callback = function(a)
        Environment.Settings.FogColor = a
fogmaker() 
    end
})

FogDick:Textbox({
    Name = "Fog Start",
Flag = "Fog Start",
    Default = Environment.Settings.FogStart,
    Callback = function(a)
        Environment.Settings.FogStart = tonumber(a)
fogmaker()
    end
})

FogDick:Textbox({
    Name = "Fog End",
Flag = "Fog End",
    Default = Environment.Settings.FogEnd,
    Callback = function(a)
        Environment.Settings.FogEnd = tonumber(a)
fogmaker() 
    end
})



NIGA:Button({
    Name = "Change",
    Callback = function()
        changeSkybox()
    end
})
CrossHair:Toggle({Name = "Enable", Callback = function(v)
            getgenv().crosshair.enabled  = v
                end}):Colorpicker({
    Name = "Color",
    Default = getgenv().crosshair.color,
    Callback = function(a)
        getgenv().crosshair.color = a
    end
})

CrossHair:Toggle({Name = "Spin", Callback = function(v)
            getgenv().crosshair.spin  = v
                end})
CrossHair:Toggle({Name = "Resize", Callback = function(v)
            getgenv().crosshair.resize  = v
                end})
CrossHair:Toggle({Name = "Stick To Target",  Callback = function(v)
            getgenv().crosshair.sticky   = v
                end}) 
CrossHair:List({
    Name = "Position",
    Options = {
        "Middle", "Mouse"
    },
    Default = "Middle",
    Callback = function(a)
        crosshair_position = a
    end
})

Bullet1:Toggle({Name = "Enable", Callback = function(v)
            Configurations.Visuals.Bullet_Trails.Enabled   = v
                end}):Colorpicker({
    Name = "Color",
    Default = Configurations.Visuals.Bullet_Trails.Color,
    Callback = function(a)
        Configurations.Visuals.Bullet_Trails.Color = a
    end
})
Bullet1:Toggle({Name = "Fade", Callback = function(v)
            Configurations.Visuals.Bullet_Trails.Fade   = v
                end}) 

Bullet1:Slider({
    Name = "Size",
    Min = 0.01,
    Max = 5,
    Default = Configurations.Visuals.Bullet_Trails.Width,
    Suffix = "%",
    Decimals = 0.01,
    Callback = function(a)
 Configurations.Visuals.Bullet_Trails.Width = a
    end
})
Bullet1:Slider({
    Name = "Duration",
    Min = 0.01,
    Max = 10,
    Default = Configurations.Visuals.Bullet_Trails.Duration,
    Suffix = "%",
    Decimals = 0.01,
    Callback = function(a)
        Configurations.Visuals.Bullet_Trails.Duration = a
    end
})


Bullet1:List({
    Name = "Texture",
    Options = {
        "Cool", "Cum",  "Electro", "None" 
    },
    Default = "Cool",
    Callback = function(a)
        Configurations.Visuals.Bullet_Trails.Texture = a
    end
})

        



-- 
ESP1:Toggle({Name = "Use Bounding Box", Callback = function(v)
    getgenv().esp.UseBoundingBox = v
end})



-- Box Settings
ESP1:Toggle({Name = "Box Enabled", Callback = function(v)
    getgenv().esp.BoxEnabled = v
end}):Colorpicker({
    Name = "Box Color",
    Default = getgenv().esp.BoxColor,
    Callback = function(a)
        getgenv().esp.BoxColor = a
    end
})

ESP1:Toggle({Name = "Box Corners", Callback = function(v)
    getgenv().esp.BoxCorners = v
end})

ESP1:Toggle({Name = "Box Dynamic", Callback = function(v)
    getgenv().esp.BoxDynamic = v
end})

ESP1:Slider({
    Name = "Box Width",
    Min = 0.1,
    Max = 3,
    Default = getgenv().esp.BoxStaticXFactor,
Decimals = 0.01,
    Suffix = "X",
    Callback = function(a)
        getgenv().esp.BoxStaticXFactor = a
    end
})

ESP1:Slider({
    Name = "Box Height",
    Min = 0.1,
    Max = 3,
    Default = getgenv().esp.BoxStaticYFactor,
Decimals = 0.01,
    Suffix = "Y",
    Callback = function(a)
        getgenv().esp.BoxStaticYFactor = a
    end
})



ESP1:Toggle({Name = "Skeleton Enabled", Callback = function(v)
    getgenv().esp.SkeletonEnabled = v
end}):Colorpicker({
    Name = "Skeleton Color",
    Default = getgenv().esp.SkeletonColor,
    Callback = function(a)
        getgenv().esp.SkeletonColor = a
    end
})

ESP1:Slider({
    Name = "Skeleton Max Distance",
    Min = 100,
    Max = 1000,
    Default = getgenv().esp.SkeletonMaxDistance,
    Suffix = "m",
    Callback = function(a)
        getgenv().esp.SkeletonMaxDistance = a
    end
})


ESP1:Toggle({Name = "Chams Enabled", Callback = function(v)
    getgenv().esp.ChamsEnabled = v
end})

ESP1:Colorpicker({
    Name = "Chams Inner Color",
    Default = getgenv().esp.ChamsInnerColor,
    Callback = function(a)
        getgenv().esp.ChamsInnerColor = a
    end
}):Colorpicker({
    Name = "Chams Outer Color",
    Default = getgenv().esp.ChamsOuterColor,
    Callback = function(a)
        getgenv().esp.ChamsOuterColor = a
    end
})

ESP1:Slider({
    Name = "Chams Inner Transparency",
    Min = 0,
    Max = 1,
    Default = getgenv().esp.ChamsInnerTransparency,
    Decimals = 0.01,
    Callback = function(a)
        getgenv().esp.ChamsInnerTransparency = a
    end
})

ESP1:Slider({
    Name = "Chams Outer Transparency",
    Min = 0,
    Max = 1,
    Default = getgenv().esp.ChamsOuterTransparency,
    Decimals = 0.01,
    Callback = function(a)
        getgenv().esp.ChamsOuterTransparency = a
    end
})


ESP1:Toggle({Name = "Text Enabled", Callback = function(v)
    getgenv().esp.TextEnabled = v
end}):Colorpicker({
    Name = "Text Color",
    Default = getgenv().esp.TextColor,
    Callback = function(a)
        getgenv().esp.TextColor = a
    end
})

ESP1:Toggle({Name = "Health Bar Enabled", Callback = function(v)
    getgenv().esp.BarLayout['health'].enabled = v
end})


ESP1:Toggle({
    Name = "Target Only Mode",
    Callback = function(v)
        getgenv().esp.TargetOnly = v
    end
})



getgenv().TrailColor = Color3.fromRGB(255, 209, 220)
Sig2:Toggle({
    Name = "Trail",
    Callback = function(v)
        utility = utility or {}

        local Settings = {
            Visuals = {
                SelfESP = {
                    Trail = {
                        InsideColor = getgenv().TrailColor,
                        OutsideColor = getgenv().TrailColor,
                        LifeTime = 5,
                        Width = 0.08
                    }
                }
            }
        }

        utility.trail_character = function(enabled)
            local trail = StaticRuntime.trail or {version = 0}
            StaticRuntime.trail = trail
            trail.version += 1
            local version = trail.version
            if trail.step then trail.step:Disconnect(); trail.step = nil end
            if trail.respawn then trail.respawn:Disconnect(); trail.respawn = nil end
            if trail.part then trail.part:Destroy(); trail.part = nil end
            if not enabled then return end
            local function createTrail(character)
                local root = character:WaitForChild("HumanoidRootPart", 5)
                if not root or version ~= trail.version or character ~= LocalPlayer.Character then return end
                if trail.step then trail.step:Disconnect() end
                if trail.part then trail.part:Destroy() end
                local part = Instance.new("Part")
                part.Name, part.Size = "TrailPart", Vector3.new(0.1, 0.1, 0.1)
                part.Transparency, part.Anchored, part.CanCollide = 1, true, false
                part.CanTouch, part.CanQuery = false, false
                part.CFrame, part.Parent = root.CFrame, Workspace
                trail.part = part
                local effect = Instance.new("Trail", part)
                local attachment0, attachment1 = Instance.new("Attachment", part), Instance.new("Attachment", part)
                attachment0.Position, attachment1.Position = Vector3.new(0, 1, 0), Vector3.new(0, -1, 0)
                effect.Attachment0, effect.Attachment1 = attachment0, attachment1
                effect.Lifetime = Settings.Visuals.SelfESP.Trail.LifeTime
                effect.WidthScale = NumberSequence.new(Settings.Visuals.SelfESP.Trail.Width)
                effect.Transparency = NumberSequence.new(0)
                effect.LightEmission, effect.Brightness, effect.LightInfluence = 1, 1500, 1
                local lastColor
                trail.step = RunService.RenderStepped:Connect(function()
                    if not root.Parent or not part.Parent then
                        if trail.step then trail.step:Disconnect(); trail.step = nil end
                        return
                    end
                    part.CFrame = root.CFrame
                    local color = getgenv().TrailColor
                    if color ~= lastColor then
                        lastColor, effect.Color = color, ColorSequence.new(color)
                    end
                end)
            end
            trail.respawn = LocalPlayer.CharacterAdded:Connect(createTrail)
            if LocalPlayer.Character then task.spawn(createTrail, LocalPlayer.Character) end
        end


        utility.trail_character(v)
    end
}):Colorpicker({
    Name = "Color",
    Default = getgenv().TrailColor,
    Callback = function(a)
        getgenv().TrailColor = a
    end
})

local localPlayerEsp = {
    ForcefieldBody = {
        Enabled = false,
        Color = Library.Accent,
    },
    ForcefieldTools = {
        Enabled = false,
        Color = Library.Accent,
    },
    ForcefieldHats = {
        Enabled = false,
        Color = Library.Accent,
    }
}

function applyForcefieldToParts(parts, isEnabled, color)
    for _, part in pairs(parts) do
        if part:IsA("BasePart") then
            if isEnabled then
                part.Material = Enum.Material.ForceField
                part.Color = color
            else
                part.Material = Enum.Material.Plastic
            end
        end
    end
end

function applyForcefieldToBody()
    local character = game.Players.LocalPlayer.Character
    if character then
        applyForcefieldToParts(character:GetChildren(), localPlayerEsp.ForcefieldBody.Enabled, localPlayerEsp.ForcefieldBody.Color)
    end
end

function applyForcefieldToTools()
    local backpack = game.Players.LocalPlayer.Backpack
    for _, tool in pairs(backpack:GetChildren()) do
        if tool:IsA("Tool") then
            applyForcefieldToParts(tool:GetChildren(), localPlayerEsp.ForcefieldTools.Enabled, localPlayerEsp.ForcefieldTools.Color)
        end
    end
end

function applyForcefieldToHats()
    local character = game.Players.LocalPlayer.Character
    if character then
        for _, accessory in pairs(character:GetChildren()) do
            if accessory:IsA("Accessory") then
                applyForcefieldToParts(accessory:GetChildren(), localPlayerEsp.ForcefieldHats.Enabled, localPlayerEsp.ForcefieldHats.Color)
            end
        end
    end
end

function onCharacterAdded(character)
    character:WaitForChild("HumanoidRootPart")
    applyForcefieldToBody()
    applyForcefieldToTools()
    applyForcefieldToHats()
end

game.Players.LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

if game.Players.LocalPlayer.Character then
    onCharacterAdded(game.Players.LocalPlayer.Character)
end



TargetVisual:Toggle({
    Name = "Highlight",
    Flag = "HighlightFlag",
    Callback = function(a)
        Highlight = a
    end
})

TargetVisual:Toggle({
    Name = "Animate Highlight",
    Flag = "AnimateHighlightFlag",
    Callback = function(a)
        AChams = a
    end
})

TargetVisual:Colorpicker({
    Name = "Color",
    Flag = "HighlightColor1Flag",
    Default = TargetAimbot.HighlightColor1,
    Callback = function(a)
        TargetAimbot.HighlightColor1 = a
    end
})

TargetVisual:Colorpicker({
    Name = "Color2",
    Flag = "HighlightColor2Flag",
    Default = TargetAimbot.HighlightColor2,
    Callback = function(a)
        TargetAimbot.HighlightColor2 = a
    end
})

Sig2:Toggle({
    Name = "Self Cham",
    Flag = "SelfChamFlag",
    Default = localPlayerEsp.ForcefieldBody.Enabled,
    Callback = function(a)
        localPlayerEsp.ForcefieldBody.Enabled = a
        applyForcefieldToBody()
    end
}):Colorpicker({
    Name = "Color",
    Flag = "SelfChamColorFlag",
    Default = localPlayerEsp.ForcefieldBody.Color,
    Callback = function(a)
        localPlayerEsp.ForcefieldBody.Color = a
        applyForcefieldToBody()
    end
})

Sig2:Toggle({
    Name = "Gun Chams",
    Flag = "GunChamFlag",
    Default = localPlayerEsp.ForcefieldTools.Enabled,
    Callback = function(a)
        localPlayerEsp.ForcefieldTools.Enabled = a
        applyForcefieldToTools()
    end
}):Colorpicker({
    Name = "Color gun",
    Flag = "GunChamColorFlag",
    Default = localPlayerEsp.ForcefieldTools.Color,
    Callback = function(a)
        localPlayerEsp.ForcefieldTools.Color = a
        applyForcefieldToTools()
    end
})

Sig2:Toggle({
    Name = "Accessories Chams",
    Flag = "AccessoriesChamFlag",
    Default = localPlayerEsp.ForcefieldHats.Enabled,
    Callback = function(a)
        localPlayerEsp.ForcefieldHats.Enabled = a
        applyForcefieldToHats()
    end
}):Colorpicker({
    Name = "Color1",
    Flag = "AccessoriesChamColorFlag",
    Default = localPlayerEsp.ForcefieldHats.Color,
    Callback = function(a)
        localPlayerEsp.ForcefieldHats.Color = a
        applyForcefieldToHats()
    end
})

Sig3:Toggle({
    Name = "Enable",
    Flag = "World",
    Default = Environment.Settings.Enabled,
    Callback = function(a)
        Environment.Settings.Enabled = a
        UpdateWorld()
    end
})

Sig3:Toggle({
    Name = "Global Shadow",
    Flag = "GlobalShadowFlag",
    Default = Environment.Settings.GlobalShadows,
    Callback = function(a)
        Environment.Settings.GlobalShadows = a
        UpdateWorld()
    end
})

Sig3:Textbox({
    Name = "Exposure",
    Flag = "ExposureFlag",
    Default = Environment.Settings.Exposure,
    Callback = function(a)
        Environment.Settings.Exposure = tonumber(a)
        UpdateWorld()
    end
})

Sig3:Colorpicker({
    Name = "Color Shift",
    Flag = "ColorShiftBottomFlag",
    Default = Environment.Settings.ColorShift_Bottom,
    Callback = function(a)
        Environment.Settings.ColorShift_Bottom = a
        UpdateWorld()
    end
}):Colorpicker({
    Name = "Top",
    Flag = "ColorShiftTopFlag",
    Default = Environment.Settings.ColorShift_Top,
    Callback = function(a)
        Environment.Settings.ColorShift_Top = a
        UpdateWorld()
    end
})

Sig3:Textbox({
    Name = "Clock Time",
    Flag = "ClockTimeFlag",
    Default = Environment.Settings.ClockTime,
    Callback = function(a)
        Environment.Settings.ClockTime = tonumber(a)
        UpdateWorld()
    end
})

Sig3:Colorpicker({
    Name = "Ambient Color",
    Flag = "AmbientColorFlag",
    Default = Environment.Settings.Ambient,
    Callback = function(a)
        Environment.Settings.Ambient = a
        UpdateWorld()
    end
})

Sig3:Colorpicker({
    Name = "OutdoorAmbient Color",
    Flag = "OutdoorAmbientColorFlag",
    Default = Environment.Settings.OutdoorAmbient,
    Callback = function(a)
        Environment.Settings.OutdoorAmbient = a
        UpdateWorld()
    end
})

Sig3:Textbox({
    Name = "Brightness",
    Flag = "WorldBrightnessFlag",
    Default = Environment.Settings.Brightness,
    Callback = function(a)
        Environment.Settings.Brightness = tonumber(a)
        UpdateWorld()
    end
})

local fuv = SubPage2:Section({Name = "Gradient Silent for Everything", Side = "Right"})

fuv:Toggle({
    Name = "Enabled",
Flag = "ShowSilent" ,
    Callback = function(dang)
        Frame.Visible = dang
    end
})


fuv:Toggle({
    Name = "Silent",
Flag = "SilentEnabled",
    Callback = function(dang)
        Static.Tech.SilentMode = dang
    end
})

fuv:List({
    Name = "Mode",
Flag = "FOV Gradient Position",
    Options = {
        "Mouse", "Center"
    },
    Default = "Center",
    Callback = function(a)
        mode = a
    end
})

fuv:Colorpicker({
    Name = "Color 1",
Flag = "Silent Gradient Color",
    Default = coluhhh,
    Callback = function(a)
        gradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, a),
            ColorSequenceKeypoint.new(1, coluhhh2)
        }
    end
})




fuv:Colorpicker({
    Name = "Gradient2",
Flag = "Silent Fov Gradient2",
    Default = coluhhh2,
    Callback = function(a)
        gradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, coluhhh),
            ColorSequenceKeypoint.new(1, a)
        }
    end
})


fuv:Slider({
    Name = "Size",
Flag = "Silent fov sjze",
    Min = 1,
    Max = 200,
    Default = 125,
    Suffix = "%",
    Decimals = 1,
    Callback = function(a)
        local fovRadius = a
UpdateFrameSize(a)
    end
})

local Dog11 = SubPage6:Section({Name = "CFrame Speed", Side = "Left"})



Dog11:Button({
    Name = "Load Invisible Button",
    Callback = function()
        if Hide11 then
            Library:Notification("Already Loaded.", 3)
            return
        end

        local HideEnabled = false
        Hide11 = true
        local LastCFrame

        MakeButton("Invisible", Color3.fromRGB(255, 0, 0), function(state)
            HideEnabled = state

            if not HideEnabled then
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = LastCFrame
                end
            else
                LastCFrame = nil
            end
        end)

        RunService.Heartbeat:Connect(function()
    if LocalPlayer.Character then
        local HumanoidRootPart = LocalPlayer.Character.HumanoidRootPart
        if HumanoidRootPart then
            local Offset = HumanoidRootPart.CFrame * CFrame.new(9e9, 0, 9e9)

            if HideEnabled then
                LastCFrame = HumanoidRootPart.CFrame
                HumanoidRootPart.CFrame = Offset
                RunService.RenderStepped:Wait()
                HumanoidRootPart.CFrame = LastCFrame
            end
        end
    end
end)

        local HookMethod
        HookMethod = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if not checkcaller() and key == "CFrame" and HideEnabled and 
               LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and 
               LocalPlayer.Character:FindFirstChild("Humanoid") and 
               LocalPlayer.Character.Humanoid.Health > 0 then
                if self == LocalPlayer.Character.HumanoidRootPart and LastCFrame then
                    return LastCFrame
                end
            end
            return HookMethod(self, key)
        end))

end
})

Dog11:Button({
    Name = "Load Cframe Button",
    Callback = function()
        if MacroAlreadLoaded then
            Library:Notification("Already Loaded.", 3)
            return
        end
        
        MacroAlreadLoaded = true
        MakeButton("Speed", Color3.fromRGB(155, 0, 155), function(state)
            Static.Tech.cframespeedtoggle = state
        end)
    end
})

Dog11:Button({Name = "Load Fly", Callback = function()
    if Macro2 then Library:Notification("Already Loaded.", 3); return end
    Macro2 = true
    MakeButton("Fly", Color3.fromRGB(255,255,255), StaticRuntime.setFly)
end})
Dog11:Slider({Name = "Movement Speed", Flag = "StaticMovementSpeed", Min = 0, Max = 5, Default = 1,
    Decimals = 0.1, Callback = function(value) Static.Tech.speedvalue = value end
})


local CSyncSection = SubPage6:Section({Name = "CSync", Side = "Right"})
CSyncSection:Toggle({
    Name = "Enabled",
Flag = "Strafe",
    Callback = function(a)
        TargetAimbot.CSync.Enabled = a
    end
})
CSyncSection:Toggle({
    Name = "Spoof",
Flag = "Strafe Spoof",
    Callback = function(a)
        TargetAimbot.CSync.Visualize = a
    end
})
CSyncSection:List({
    Name = "Type",
Flag = "TypeStrafe",
    Options = {"Orbit", "Random", "Spiral", "Spherical", "Attach"},
    Default = TargetAimbot.CSync.Type,
    Callback = function(a)
        TargetAimbot.CSync.Type = a
    end
})
CSyncSection:Slider({
    Name = "Distance",
Flag = "Strafe Distance",
    Min = 0,
    Max = 100,
    Default = TargetAimbot.CSync.Distance,
    Suffix = "",
    Decimals = 1,
    Callback = function(a)
        TargetAimbot.CSync.Distance = a
    end
})
CSyncSection:Slider({
    Name = "Height",
Flag = "Strafe Heigjt",
    Min = 0,
    Max = 100,
    Default = TargetAimbot.CSync.Height,
    Suffix = "",
    Decimals = 1,
    Callback = function(a)
        TargetAimbot.CSync.Height = a
    end
})
CSyncSection:Slider({
    Name = "Speed",
Flag = "Strafe Speed",
    Min = 0,
    Max = 100,
    Default = TargetAimbot.CSync.Speed,
    Suffix = "",
    Decimals = 1,
    Callback = function(a)
        TargetAimbot.CSync.Speed = a
    end
})
CSyncSection:Slider({
    Name = "Random Amount",
Flag = "Random Amount",
    Min = 0,
    Max = 100,
    Default = TargetAimbot.CSync.RandomAmount,
    Suffix = "",
    Decimals = 1,
    Callback = function(a)
        TargetAimbot.CSync.RandomAmount = a
    end
})








local Avatar = Settings:Section({Name = "Character", Side = "Right",  Zindex = 2})


local OutfitList = Avatar:List({
    Name = "Outfits",
    Flag = "OutfitSelection",
    Options = {}
})

local CurrentOutfits = {}



local function UpdateOutfitList()

    local Outfits = {}
    local userId = Players.LocalPlayer.UserId
    local url = "https://avatar.roblox.com/v1/users/" .. userId .. "/outfits"

    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(url))
    end)

    if success and response and response.data then
        for _, outfit in ipairs(response.data) do
            if outfit.isEditable then
                table.insert(Outfits, outfit.name)
                CurrentOutfits[outfit.name] = outfit.id
            end
        end

        if #Outfits ~= #OutfitList.Options or table.concat(Outfits) ~= table.concat(OutfitList.Options) then
            OutfitList.Options = Outfits
            if OutfitList.Refresh then
                OutfitList:Refresh(Outfits)
            end
        end
    end
end

local function EquipOutfit(outfitName)
    local outfitId = CurrentOutfits[outfitName]
    if outfitId then
        local description = Players:GetHumanoidDescriptionFromOutfitId(outfitId)
        AvatarEditorService:PromptSaveAvatar(description, Enum.HumanoidRigType.R15)

        local result = AvatarEditorService.PromptSaveAvatarCompleted:Wait()
        if result == Enum.AvatarPromptResult.Success then
            Players.LocalPlayer.Character.Humanoid.Health = 0
        end
    end
end

OutfitList.Callback = function(selectedOutfit)
    EquipOutfit(selectedOutfit)
end

local Nword = Settings:Section({Name = "Camera", Side = "Right"})

Nword:Slider({
    Name = "Field Of View",
Flag = "Field Of View",
    Min = 5,
    Max = 130,
    Default = 80,
    Suffix = "",
    Decimals = 0.1,
    Callback = function(a)
        Camera.FieldOfView = a
    end
})

Avatar:Button({
        Name = "Refresh",
        Callback = UpdateOutfitList
    })

local PoAnimate = Settings:Section({Name = "Dance", Side = "Right"})



local Configurations = {
    Misc = {
        Animation = {
            Enabled = false,
            SelectedDance = "Floss",
            Speed = 2
        }
    }
}

   
local Dances = {
    Floss = 10714340543,
Spin = 2516930867,
Sit = 807343012,
ArmSpin = 900850443,
Lay = 2695918332

}

local currentAnimation

local function AnimPlay(ID, SPEED)
    if currentAnimation then
        currentAnimation:Stop()
    end

    local animation = Instance.new('Animation')
    animation.AnimationId = 'rbxassetid://' .. ID

    currentAnimation = LocalPlayer.Character.Humanoid:LoadAnimation(animation)
    currentAnimation:Play()
    currentAnimation:AdjustSpeed(tonumber(SPEED) or 1)

    animation:Destroy()
end

PoAnimate:Slider({
    Name = "Speed",
Flag = "Dance Speed",
    Min = 0,
    Max = 1000, 
    Default = Configurations.Misc.Animation.Speed,
    Suffix = "",
    Decimals = 0.001,
    Callback = function(a)
        Configurations.Misc.Animation.Speed = a
    end
})

PoAnimate:List({
    Name = "Dance",
Flag = "Dance Type",
    Options = {"Floss", "Spin", "Sit", "ArmSpin", "Lay"},
    Default = "Floss",
    Callback = function(a)
        Configurations.Misc.Animation.SelectedDance = a
    end
})


PoAnimate:Toggle({
    Name = "Animate",
    Flag = "Animate",
    Callback = function(state)
        Configurations.Misc.Animation.Enabled = state
        if Configurations.Misc.Animation.Enabled then
            local selectedDance = Dances[Configurations.Misc.Animation.SelectedDance or "Floss"]
            if selectedDance then
                AnimPlay(selectedDance, Configurations.Misc.Animation.Speed or 1)
            end
        else
            if currentAnimation then
                currentAnimation:Stop()
                currentAnimation = nil
            end
        end
    end
})





LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    if Configurations.Misc.Animation.Enabled then
        local selectedDance = Dances[Configurations.Misc.Animation.SelectedDance or "Floss"]
        if selectedDance then
            AnimPlay(selectedDance, Configurations.Misc.Animation.Speed or 1)
        end
    end
end)


--
do
    local CFG = Settings:Section({Name = "Config", Zindex = 2})
--
if not isfolder("Static") then makefolder("Static") end
if not isfolder("Static/Configs") then makefolder("Static/Configs") end
-- Preserve existing configurations when upgrading the brand; never overwrite new saves.
pcall(function()
    if isfolder("Psalms/Configs") then
        for _, path in ipairs(listfiles("Psalms/Configs")) do
            local name = path:gsub("\\", "/"):match("([^/]+%.cfg)$")
            if name and not isfile("Static/Configs/" .. name) then
                writefile("Static/Configs/" .. name, readfile(path))
            end
        end
    end
end)

local ConfigList = CFG:List({Name = "Config", Flag = "SettingConfigurationList", Options = {}})
CFG:Textbox({Flag = "SettingsConfigurationName", Name = "Config Name"})

local CurrentList = {}

local function UpdateConfigList()
    local List = {}
    for _, file in ipairs(listfiles("Static/Configs")) do
        local FileName = file:match("Static/Configs/(.+)%.cfg")
        if FileName then
            table.insert(List, FileName)
        end
    end


    if #List ~= #CurrentList or table.concat(List) ~= table.concat(CurrentList) then
        CurrentList = List
        ConfigList:Refresh(CurrentList)
    end
end

CFG:Button({Name = "Create", Callback = function()
    local ConfigName = Flags.SettingsConfigurationName
    if ConfigName and ConfigName ~= "" and not isfile("Static/Configs/" .. ConfigName .. ".cfg") then
        writefile("Static/Configs/" .. ConfigName .. ".cfg", "")
        UpdateConfigList()
    end
end})

CFG:Button({Name = "Save", Callback = function()
    local SelectedConfig = Flags.SettingConfigurationList
    if SelectedConfig then
        writefile("Static/Configs/" .. SelectedConfig .. ".cfg", Library:GetConfig())
    end
end})

CFG:Button({Name = "Load", Callback = function()
    local SelectedConfig = Flags.SettingConfigurationList
    if SelectedConfig then
        local Content = readfile("Static/Configs/" .. SelectedConfig .. ".cfg")
        Library:LoadConfig(Content)
    end
end})

CFG:Button({Name = "Delete", Callback = function()
    local SelectedConfig = Flags.SettingConfigurationList
    if SelectedConfig and isfile("Static/Configs/" .. SelectedConfig .. ".cfg") then
        delfile("Static/Configs/" .. SelectedConfig .. ".cfg")
        UpdateConfigList()
    end
end})

CFG:Button({Name = "Refresh", Callback = function()
    pcall(UpdateConfigList)
end})



    CFG:Keybind({
        Name = "Menu Key",
        Flag = "MenuKey",
        UseKey = true,
        Default = Enum.KeyCode.End,
        Callback = function(State)
            Library.UIKey = State
        end
    })

    CFG:Colorpicker({
        Name = "Menu Accent",
        Flag = "MenuAccent",
        Default = Library.Accent,
        Callback = function(State)
            Library:ChangeAccent(State)
            if StaticBoot.updateMenuAccent then StaticBoot.updateMenuAccent(State) end
        end
    })

    CFG:Toggle({
        Name = "Show Watermark",
        Flag = "Watermark",
        Callback = function(State)
            Watermark:SetVisible(State)
        end
    })
local waterbitch = "Static.cc"
CFG:Toggle({
    Name = "Update",
    Flag = "CustomMark",
    Callback = function(State)
        stats.Update = State
        if not stats.Update then
            Watermark:UpdateText(waterbitch)
        end
    end
})

    CFG:Textbox({
        Flag = "WatermarkText",
        Name = "Watermark Text",
        State = "Static.cc",
        Callback = function(State)
            waterbitch = State
      if not stats.Update then
            Watermark:UpdateText(waterbitch)
        end
        end
    })
end

Library:SetOpen(false)

-- Apply the reference palette to the existing control tree, preserving callbacks and tabs.
function StaticBoot.applyDesign(window)
    local root = Library.ScreenGUI or (Library.Holder and Library.Holder:FindFirstAncestorOfClass("ScreenGui"))
    if not root then return end
    local palette = {
        AccentOutline = Color3.fromRGB(12, 12, 15), Inline = Color3.fromRGB(20, 20, 24),
        HolderOutline = Color3.fromRGB(25, 25, 29), HolderInline = Color3.fromRGB(15, 15, 18),
        PageOutline = Color3.fromRGB(17, 17, 20), PageInline = Color3.fromRGB(17, 17, 20),
        SectionOutline = Color3.fromRGB(35, 35, 41), SectionInline = Color3.fromRGB(20, 20, 24),
        Outline = Color3.fromRGB(47, 47, 54), ButtonInline = Color3.fromRGB(24, 24, 29),
        NewButton = Color3.fromRGB(37, 37, 43),
    }
    local function round(object, radius)
        if object:FindFirstChild("StaticCorner") then return end
        local corner = Instance.new("UICorner")
        corner.Name, corner.CornerRadius, corner.Parent = "StaticCorner", UDim.new(0, radius), object
    end
    local function style(object)
        if object:GetAttribute("StaticStyled") or not object:IsA("GuiObject") then return end
        object:SetAttribute("StaticStyled", true)
        object.BorderSizePixel = 0
        local parent = object.Parent
        local toggle = object:FindFirstAncestor("NewToggle")
        if palette[object.Name] then
            object.BackgroundColor3 = palette[object.Name]
            if object.BackgroundTransparency < 1 then round(object, toggle and 20 or 7) end
        end
        if object.Name == "Accent" and object:IsA("Frame") then
            if parent and parent.Name == "SectionInline" then
                object.BackgroundTransparency = 1
            else
                round(object, toggle and 20 or 6)
            end
        end
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            object.TextStrokeTransparency = 1
            object.Font = Enum.Font.GothamMedium
            if object.TextColor3 ~= Library.Accent and object.TextTransparency < 1 then
                object.TextColor3 = Color3.fromRGB(227, 226, 234)
            end
        end
        if object:IsA("ScrollingFrame") then
            object.ScrollBarThickness = 3
            object.ScrollBarImageColor3 = Library.Accent
        end
        if object.Name == "NewToggle" then
            -- Keep the complete row clickable on touch; round its existing indicator.
            local outline = object:FindFirstChild("Outline")
            if outline then round(outline, 20) end
        end
    end
    -- The window shell stays dark when the user changes the accent color.
    if Library.ThemeObjects then
        for index = #Library.ThemeObjects, 1, -1 do
            local object = Library.ThemeObjects[index]
            if typeof(object) == "Instance" and object.Name == "AccentOutline" then table.remove(Library.ThemeObjects, index) end
        end
    end
    for _, object in ipairs(root:GetDescendants()) do style(object) end
    root.DescendantAdded:Connect(function(object) task.defer(style, object) end)
    local base = window.Elements and window.Elements.Base or Library.Holder
    if base then
        -- Keep the original window dimensions and both section columns.
        round(base, 10)
        local stroke = Instance.new("UIStroke")
        stroke.Name, stroke.Color, stroke.Thickness, stroke.Parent = "StaticBorder", Color3.fromRGB(60, 53, 65), 1, base
        local inline = base:FindFirstChild("Inline")
        local title = inline and inline:FindFirstChild("Title")
        if title then title.Text = "Static.<font color='#efb1e1'>cc</font>  /  CONTROL PANEL" end
    end
end
StaticBoot.applyDesign(Window)

local Ui22 = Instance.new("ScreenGui")
Ui22.Name = "Ui22"
Ui22.Parent = game.CoreGui
Ui22.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Ui22.ResetOnSpawn = false
Ui22.DisplayOrder = 10000
Ui22.Enabled = true

local Image3 = Instance.new("ImageButton")
Image3.Name = "Image3"
Image3.Parent = Ui22
Image3.Active = true
Image3.Draggable = false
Image3.BackgroundColor3 = Library.Accent:Lerp(Color3.new(0,0,0), 0.72)
Image3.BackgroundTransparency = 0.08
Image3.Size = UDim2.fromOffset(64, 64)
Image3.Modal = false
Image3.AutoButtonColor = true
local menuStroke = Instance.new("UIStroke", Image3)
menuStroke.Color, menuStroke.Thickness = Library.Accent, 1.5
local menuLogo = Instance.new("ImageLabel", Image3)
menuLogo.Name = "StaticLogo"
menuLogo.BackgroundTransparency, menuLogo.Active = 1, false
menuLogo.Position, menuLogo.Size = UDim2.fromScale(0.13,0.13), UDim2.fromScale(0.74,0.74)
menuLogo.ImageColor3, menuLogo.ScaleType = Library.Accent, Enum.ScaleType.Fit
function StaticBoot.updateMenuAccent(color)
    Image3.BackgroundColor3 = color:Lerp(Color3.new(0,0,0), 0.72)
    menuLogo.ImageColor3, menuStroke.Color = color, color
end
Image3.Image = ""
Image3.ImageColor3 = Color3.new(1,1,1)
Image3.ScaleType = Enum.ScaleType.Fit
-- A local asset is downloaded once; the rest of the interface is ready immediately.
task.spawn(function()
    local ok, asset = pcall(function()
        local resolver = getcustomasset or getsynasset
        if not resolver then return nil end
        local path = "Static/Cache/static-logo-v1.png"
        if not isfolder("Static") then makefolder("Static") end
        if not isfolder("Static/Cache") then makefolder("Static/Cache") end
        if not isfile(path) then
            writefile(path, game:HttpGet("https://raw.githubusercontent.com/usinglua/Static.cc/main/assets/static-logo.png"))
        end
        return resolver(path)
    end)
    if ok and asset then menuLogo.Image = asset end
end)
Image3.Position = UDim2.new(1, -80, 0, 120)











local Ui2corner = Instance.new("UICorner")
Ui2corner.CornerRadius = UDim.new(0.2, 0)
Ui2corner.Parent = Image3

function StaticBoot.bindMenuButton(button, inputService, library, window)
    local press, origin, buttonOrigin, dragged
    local lastToggle, suppressClickUntil = -math.huge, 0
    local holder = window.Elements and window.Elements.Base or library.Holder
    local function syncVisibility()
        local root = holder and holder:FindFirstAncestorOfClass("ScreenGui")
        if root then root.Enabled = holder.Visible end
    end
    if holder and holder.GetPropertyChangedSignal then
        holder:GetPropertyChangedSignal("Visible"):Connect(syncVisibility)
    end
    syncVisibility()
    local function toggle()
        local now = os.clock()
        if now < suppressClickUntil or now - lastToggle < 0.2 then return end
        lastToggle = now
        local holder = window.Elements and window.Elements.Base or library.Holder
        local visible = holder and holder.Visible or false
        local nextOpen = not visible
        library:SetOpen(nextOpen)
        -- Both UI variants must agree with the real window visibility.
        library.Open = nextOpen
        if holder then holder.Visible = nextOpen end
        syncVisibility()
    end
    button.InputBegan:Connect(function(input)
        if press then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            press, origin, buttonOrigin, dragged = input, input.Position, button.Position, false
        end
    end)
    inputService.InputChanged:Connect(function(input)
        if not press then return end
        if input ~= press and not (press.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement) then return end
        local delta = input.Position - origin
        if delta.Magnitude >= 8 then dragged = true end
        if dragged then
            button.Position = UDim2.new(buttonOrigin.X.Scale, buttonOrigin.X.Offset + delta.X,
                buttonOrigin.Y.Scale, buttonOrigin.Y.Offset + delta.Y)
        end
    end)
    inputService.InputEnded:Connect(function(input)
        if not press or (input ~= press and not (press.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseButton1)) then return end
        -- A release can arrive without a final InputChanged event.
        if (input.Position - origin).Magnitude >= 8 then dragged = true end
        local wasDragged = dragged
        press, origin, buttonOrigin, dragged = nil, nil, nil, false
        if wasDragged then suppressClickUntil = os.clock() + 0.25 else toggle() end
    end)
    -- Compatibility path for clients that deliver a click without touch InputEnded.
    button.MouseButton1Click:Connect(toggle)
end
StaticBoot.bindMenuButton(Image3, UserInputService, Library, Window)






local loadingTime = os.clock() - startTime
Library:Notification(string.format("Already Loaded. Load time: %.3f seconds", loadingTime), 3)

toggleAimViewer()
end
end

if game.PlaceId == 9825515356 then
    local startTime = tick()
    local spoof = {
        pc = true,
        ping = false
    }

    while true do
        if game:GetService("Players").LocalPlayer:FindFirstChild("SPAWN_CHARACTER") then
            local a = game:GetService("ReplicatedStorage"):WaitForChild("MainEvent")
            local c

            if a and a:IsA("RemoteEvent") then
                c = hookmetamethod(game, "__namecall", function(self, ...)
                    local method = getnamecallmethod()
                    local args = {...}

                    if method == "FireServer" and self == a then
                        if table.find(args, "IS_MOBILE") and spoof.pc then
                            return
                        end

                        if table.find(args, "GetPing") and spoof.ping then
                            return
                        end
                    end

                    return c(self, ...)
                end)
            end
            cooked(true)
            return
        end

        if tick() - startTime >= 10 then
            local a = game:GetService("ReplicatedStorage"):WaitForChild("MainEvent")
            local c

            if a and a:IsA("RemoteEvent") then
                c = hookmetamethod(game, "__namecall", function(self, ...)
                    local method = getnamecallmethod()
                    local args = {...}

                    if method == "FireServer" and self == a then
                        if table.find(args, "IS_MOBILE") and spoof.pc then
                            return
                        end

                        if table.find(args, "GetPing") and spoof.ping then
                            return
                        end
                    end

                    return c(self, ...)
                end)
            end
            cooked(true)
            return
        end
        
        task.wait()
    end
end

cooked(true) 