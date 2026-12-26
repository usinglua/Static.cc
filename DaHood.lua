-- Mobile Universal: no remotes, hooks, external libraries or game-specific paths.
-- Run on the client. A server may reject movement and Tool activations.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local player = Players.LocalPlayer
assert(player, "Client execution required")
local playerGui = player:WaitForChild("PlayerGui")
local NAME = "MobileUniversal_v1"

-- A BindableEvent also handles reinjection when executor globals are isolated.
local parents = {playerGui}
pcall(function() table.insert(parents, game:GetService("CoreGui")) end)
for _, parent in ipairs(parents) do
    pcall(function()
        local old = parent:FindFirstChild(NAME)
        if old then
            local stop = old:FindFirstChild("Unload")
            if stop then stop:Fire() end
            old:Destroy()
        end
    end)
end

local alive, connections = true, {}
local function connect(signal, callback)
    local c = signal:Connect(callback)
    table.insert(connections, c)
    return c
end
local function make(class, properties, parent)
    local obj = Instance.new(class)
    for k, v in pairs(properties) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local function round(obj, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, obj)
end
local gui = make("ScreenGui", {
    Name = NAME, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = false, DisplayOrder = 80,
}, playerGui)
pcall(function() gui.Parent = game:GetService("CoreGui") end)
local unloadEvent = make("BindableEvent", {Name = "Unload"}, gui)
local cfg = {enabled = true, smooth = 12, prediction = 0.13, auto = false,
    rapid = false, speed = false, speedValue = 175}
local target, targetCharacter, trackedPart
local velocity = Vector3.zero
local pingSeconds, pingTimer = 0.1, 0
local aimDirection, previousOutput
local lastTool, fireTimer, releaseTimer = nil, 0, nil
local fireBusy, fireErrors = false, 0
local speedHumanoid, oldWalkSpeed
local highlight = make("Highlight", {
    Name = "LockedTarget", Enabled = false, FillTransparency = 0.55,
    OutlineTransparency = 0, FillColor = Color3.fromRGB(160, 115, 255),
    OutlineColor = Color3.fromRGB(160, 115, 255),
    DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
}, gui)

local bg, accent = Color3.fromRGB(24, 25, 32), Color3.fromRGB(110, 82, 175)
local panel = make("Frame", {Size = UDim2.fromOffset(228, 490),
    Position = UDim2.new(0, 16, 0.5, -245), BackgroundColor3 = bg,
    BorderSizePixel = 0, Active = true}, gui)
round(panel, 14)
local function label(parent, text, pos, size)
    return make("TextLabel", {Text = text, Position = pos, Size = size,
        BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(228, 228, 238),
        Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left}, parent)
end
local function button(parent, text, pos, size)
    local b = make("TextButton", {Text = text, Position = pos, Size = size,
        BackgroundColor3 = Color3.fromRGB(44, 44, 57), BorderSizePixel = 0,
        TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamMedium,
        TextSize = 13, AutoButtonColor = true}, parent)
    round(b)
    return b
end
local header = label(panel, "MOBILE / CAMLOCK", UDim2.fromOffset(14, 0), UDim2.new(1, -28, 0, 42))
header.Active = true
local body = make("ScrollingFrame", {Position = UDim2.fromOffset(10, 44),
    Size = UDim2.new(1, -20, 1, -54), BackgroundTransparency = 1, BorderSizePixel = 0,
    CanvasSize = UDim2.fromOffset(0, 430), ScrollBarThickness = 3}, panel)
local camToggle = button(body, "", UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 32))
local smoothLabel = label(body, "", UDim2.fromOffset(0, 37), UDim2.new(1, 0, 0, 24))
local track = make("Frame", {Position = UDim2.fromOffset(4, 70), Size = UDim2.new(1, -8, 0, 7),
    BackgroundColor3 = Color3.fromRGB(60, 59, 72), BorderSizePixel = 0, Active = true}, body)
round(track)
local fill = make("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = accent, BorderSizePixel = 0}, track)
round(fill)
local sliderHit = make("TextButton", {Text = "", Position = UDim2.fromOffset(0, -12),
    Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1}, track)
label(body, "Prediction (seconds)", UDim2.fromOffset(0, 91), UDim2.new(1, 0, 0, 20))
local function input(text, y)
    local box = make("TextBox", {Text = text, Position = UDim2.fromOffset(0, y),
        Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = Color3.fromRGB(36, 37, 47),
        BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham,
        TextSize = 14, ClearTextOnFocus = false}, body)
    round(box, 7)
    return box
end
local predictionBox = input("0.13", 115)
local autoButton = button(body, "", UDim2.fromOffset(0, 153), UDim2.new(1, 0, 0, 31))
local colorButton = button(body, "Highlight color", UDim2.fromOffset(0, 191), UDim2.new(1, 0, 0, 31))
local status = label(body, "", UDim2.fromOffset(0, 227), UDim2.new(1, 0, 0, 22))
local rapidButton = button(body, "", UDim2.fromOffset(0, 259), UDim2.new(1, 0, 0, 32))
local speedButton = button(body, "", UDim2.fromOffset(0, 298), UDim2.new(1, 0, 0, 32))
label(body, "Speed (studs/s)", UDim2.fromOffset(0, 337), UDim2.new(1, 0, 0, 20))
local speedBox = input("175", 361)
local unloadButton = button(body, "Unload", UDim2.fromOffset(0, 399), UDim2.new(1, 0, 0, 29))
local openButton = button(gui, "MENU", UDim2.new(1, -75, 0.4, 0), UDim2.fromOffset(62, 42))
local lockButton = button(gui, "", UDim2.new(1, -79, 0.55, 0), UDim2.fromOffset(64, 64))
lockButton.BackgroundTransparency = 0.28
lockButton.TextSize = 28
local macroButton = button(gui, "", UDim2.new(1, -135, 0.72, 0), UDim2.fromOffset(120, 45))

local function finite(n) return n and n == n and math.abs(n) < math.huge end
local function validVector(v) return finite(v.X) and finite(v.Y) and finite(v.Z) end
local function partOf(character)
    if not character or not character:IsDescendantOf(workspace) then return nil end
    local hum = character:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health <= 0 then return nil end
    for _, name in ipairs({"HumanoidRootPart", "Head", "UpperTorso", "Torso"}) do
        local p = character:FindFirstChild(name)
        if p and p:IsA("BasePart") then return p end
    end
    if character.PrimaryPart then return character.PrimaryPart end
    for _, p in ipairs(character:GetDescendants()) do
        if p:IsA("BasePart") and not p:FindFirstAncestorOfClass("Accessory")
            and not p:FindFirstAncestorOfClass("Tool") then return p end
    end
end
local function refresh()
    camToggle.Text = "Camlock: " .. (cfg.enabled and "ON" or "OFF")
    autoButton.Text = "Auto prediction: " .. (cfg.auto and "ON" or "OFF")
    rapidButton.Text = "Rapid Fire: " .. (cfg.rapid and "ON" or "OFF")
    speedButton.Text = "Speed Macro: " .. (cfg.speed and "ON" or "OFF")
    macroButton.Text = "SPEED " .. (cfg.speed and "ON" or "OFF")
    macroButton.BackgroundColor3 = cfg.speed and accent or Color3.fromRGB(44, 44, 57)
    lockButton.Text = target and "🔒" or "🔓"
    smoothLabel.Text = string.format("Aim speed: %.1f / 18", cfg.smooth)
    fill.Size = UDim2.fromScale((cfg.smooth - 2) / 16, 1)
end
local function unlock()
    target, targetCharacter, trackedPart = nil, nil, nil
    aimDirection, previousOutput = nil, nil
    velocity = Vector3.zero
    highlight.Enabled, highlight.Adornee = false, nil
    refresh()
end
local function releaseTool()
    local tool = lastTool
    lastTool, releaseTimer = nil, nil
    if tool then pcall(function() tool:Deactivate() end) end
end
local function restoreSpeed()
    if speedHumanoid and speedHumanoid.Parent and oldWalkSpeed then
        -- Avoid overwriting an unrelated change made by the game.
        if math.abs(speedHumanoid.WalkSpeed - cfg.speedValue) < 0.01 then
            speedHumanoid.WalkSpeed = oldWalkSpeed
        end
    end
    speedHumanoid, oldWalkSpeed = nil, nil
end
local function setSpeed(on)
    if not on then restoreSpeed() end
    cfg.speed = on
    refresh()
end
local function cleanup()
    if not alive then return end
    alive = false
    RunService:UnbindFromRenderStep(NAME)
    releaseTool()
    restoreSpeed()
    for _, c in ipairs(connections) do c:Disconnect() end
    highlight:Destroy()
    gui:Destroy()
end
connect(unloadEvent.Event, cleanup)
connect(gui.Destroying, cleanup)
connect(unloadButton.Activated, cleanup)
connect(openButton.Activated, function() panel.Visible = not panel.Visible end)
connect(camToggle.Activated, function()
    cfg.enabled = not cfg.enabled
    if not cfg.enabled then unlock() end
    refresh()
end)
connect(autoButton.Activated, function() cfg.auto = not cfg.auto; refresh() end)
connect(rapidButton.Activated, function()
    cfg.rapid = not cfg.rapid
    fireErrors, fireTimer = 0, 0
    if not cfg.rapid then releaseTool() end
    refresh()
end)
connect(speedButton.Activated, function() setSpeed(not cfg.speed) end)
connect(macroButton.Activated, function() setSpeed(not cfg.speed) end)
local colors = {Color3.fromRGB(160, 115, 255), Color3.fromRGB(90, 210, 255),
    Color3.fromRGB(255, 110, 145), Color3.fromRGB(100, 240, 160), Color3.fromRGB(255, 205, 90)}
local colorIndex = 1
connect(colorButton.Activated, function()
    colorIndex = colorIndex % #colors + 1
    highlight.FillColor, highlight.OutlineColor = colors[colorIndex], colors[colorIndex]
    colorButton.TextColor3 = colors[colorIndex]
end)
connect(predictionBox.FocusLost, function()
    local n = tonumber(predictionBox.Text:gsub(",", "."))
    if finite(n) then cfg.prediction = math.clamp(n, 0, 0.35) end
    predictionBox.Text = string.format("%.3f", cfg.prediction)
end)
connect(speedBox.FocusLost, function()
    local n = tonumber(speedBox.Text:gsub(",", "."))
    restoreSpeed()
    if finite(n) then cfg.speedValue = math.clamp(n, 16, 200) end
    speedBox.Text = tostring(cfg.speedValue)
end)

-- Single touch identity per gesture: another finger cannot hijack dragging.
local dragInput, dragObject, dragStart, dragPosition, sliderInput
connect(header.InputBegan, function(i)
    if i.UserInputType == Enum.UserInputType.Touch and not dragInput then
        dragInput, dragObject, dragStart, dragPosition = i, panel, i.Position, panel.AbsolutePosition
    end
end)
local function moveSlider(i)
    local x = math.clamp((i.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
    cfg.smooth = 2 + x * 16
    refresh()
end
connect(sliderHit.InputBegan, function(i)
    if i.UserInputType == Enum.UserInputType.Touch and not sliderInput then
        sliderInput = i
        moveSlider(i)
    end
end)
connect(UIS.InputChanged, function(i)
    if i == sliderInput then moveSlider(i) end
    if i == dragInput then
        local delta = i.Position - dragStart
        local size = gui.AbsoluteSize
        dragObject.Position = UDim2.fromOffset(
            math.clamp(dragPosition.X + delta.X, 0, math.max(0, size.X - panel.AbsoluteSize.X)),
            math.clamp(dragPosition.Y + delta.Y, 0, math.max(0, size.Y - panel.AbsoluteSize.Y)))
    end
end)
connect(UIS.InputEnded, function(i)
    if i == sliderInput then sliderInput = nil end
    if i == dragInput then dragInput, dragObject = nil, nil end
end)
local function fitPanel()
    panel.Size = UDim2.fromOffset(math.min(228, math.max(160, gui.AbsoluteSize.X - 20)),
        math.min(490, math.max(180, gui.AbsoluteSize.Y - 20)))
    panel.Position = UDim2.fromOffset(
        math.clamp(panel.AbsolutePosition.X, 0, math.max(0, gui.AbsoluteSize.X - panel.AbsoluteSize.X)),
        math.clamp(panel.AbsolutePosition.Y, 0, math.max(0, gui.AbsoluteSize.Y - panel.AbsoluteSize.Y)))
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), fitPanel)
fitPanel()

connect(lockButton.Activated, function()
    if target then unlock(); return end
    if not cfg.enabled then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local center, best, chosen, chosenPart = camera.ViewportSize / 2, math.huge, nil, nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local part = partOf(p.Character)
            if part then
                local screen, visible = camera:WorldToViewportPoint(part.Position)
                local distance = (Vector2.new(screen.X, screen.Y) - center).Magnitude
                if visible and screen.Z > 0 and distance < best then
                    best, chosen, chosenPart = distance, p, part
                end
            end
        end
    end
    if chosen then
        target, targetCharacter, trackedPart = chosen, chosen.Character, chosenPart
        velocity = Vector3.zero
        aimDirection, previousOutput = camera.CFrame.LookVector, camera.CFrame.LookVector
        highlight.Adornee, highlight.Enabled = targetCharacter, true
        refresh()
    end
end)
connect(Players.PlayerRemoving, function(p) if p == target then unlock() end end)
connect(player.CharacterAdded, function()
    unlock()
    releaseTool()
    restoreSpeed()
end)

local function readPing()
    local ok, n = pcall(function()
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and finite(n) and n >= 0 then return math.clamp(n / 1000, 0, 0.6) end
    ok, n = pcall(function() return player:GetNetworkPing() end)
    -- Current API reports round-trip seconds: do not multiply by 2 again.
    if ok and finite(n) and n >= 0 then return math.clamp(n, 0, 0.6) end
    return pingSeconds
end
local function prediction()
    -- Common open-script approach: base lead + ping * factor, bounded.
    -- This is a conservative heuristic, not a ballistic model for all games.
    -- RTT / 2 estimates one-way delay; 35 ms allows for replication/interpolation.
    return cfg.auto and math.clamp(0.035 + pingSeconds * 0.5, 0.04, 0.25) or cfg.prediction
end
connect(RunService.Heartbeat, function(dt)
    if not alive then return end
    pingTimer += dt
    if pingTimer >= 0.5 then
        local elapsed = pingTimer
        pingTimer = 0
        pingSeconds += (readPing() - pingSeconds) * (1 - math.exp(-elapsed / 1.5))
        status.Text = string.format("Ping %.0f ms | Lead %.3f", pingSeconds * 1000, prediction())
    end
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if cfg.speed and hum and hum.Health > 0 then
        if speedHumanoid ~= hum then
            restoreSpeed()
            speedHumanoid, oldWalkSpeed = hum, hum.WalkSpeed
            hum.WalkSpeed = cfg.speedValue
        end
        -- Use Humanoid locomotion for collision/steps and smooth camera following.
        -- Do not repeatedly fight a server resetting WalkSpeed; no CFrame teleports.
    elseif speedHumanoid then restoreSpeed() end

    fireTimer = math.max(0, fireTimer - dt)
    if releaseTimer then
        releaseTimer -= dt
        if releaseTimer <= 0 then releaseTool() end
    end
    local tool = char and char:FindFirstChildOfClass("Tool")
    if lastTool and (not cfg.rapid or lastTool ~= tool) then releaseTool() end
    if cfg.rapid and hum and hum.Health <= 0 then releaseTool(); return end
    if cfg.rapid and tool and tool.Enabled and fireTimer <= 0 and not releaseTimer and not fireBusy then
        -- 10 activations/s maximum; no catch-up burst after a slow frame.
        fireTimer, fireBusy = 0.1, true
        lastTool, releaseTimer = tool, 0.035
        local ok = pcall(function() tool:Activate() end)
        fireBusy = false
        if not ok then
            fireErrors += 1
            fireTimer = 0.5
            releaseTool()
            if fireErrors >= 3 then cfg.rapid = false; refresh() end
        else fireErrors = 0 end
    end
end)

-- Run after the normal Roblox camera; retain our own aim direction between frames.
-- Otherwise the default camera resetting rotation can create alternating offsets.
RunService:BindToRenderStep(NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
    if not alive or not target then return end
    if target.Parent ~= Players or target.Character ~= targetCharacter then unlock(); return end
    local part = partOf(targetCharacter)
    local camera = workspace.CurrentCamera
    if not part then unlock(); return end
    if not camera or camera.CameraType == Enum.CameraType.Scriptable then return end
    local step = math.clamp(dt, 0, 0.05)
    if part ~= trackedPart then
        trackedPart, velocity = part, Vector3.zero
    end
    local raw = part.AssemblyLinearVelocity
    if not validVector(raw) then raw = Vector3.zero end
    if raw.Magnitude > 160 then raw = raw.Unit * 160 end
    velocity = velocity:Lerp(raw, 1 - math.exp(-8 * step))
    local offset = velocity * prediction()
    if offset.Magnitude > 24 then offset = offset.Unit * 24 end
    local delta = part.Position + offset - camera.CFrame.Position
    if not validVector(delta) or delta.Magnitude < 0.01 then return end
    local desired = delta.Unit
    -- Reseed after camera replacement or a large external camera turn.
    if not aimDirection or (previousOutput and camera.CFrame.LookVector:Dot(previousOutput) < 0.5) then
        aimDirection = camera.CFrame.LookVector
    end
    local angle = math.acos(math.clamp(aimDirection:Dot(desired), -1, 1))
    local deadzone = math.rad(0.09)
    if angle > deadzone then
        local alpha = 1 - math.exp(-math.clamp(cfg.smooth, 2, 18) * step)
        -- Also cap angular speed to 300 degrees/s, even at maximum slider value.
        local turn = math.min((angle - deadzone) * alpha, math.rad(300) * step)
        local axis = aimDirection:Cross(desired)
        if axis.Magnitude < 1e-5 then
            axis = aimDirection:Cross(Vector3.yAxis)
            if axis.Magnitude < 1e-5 then axis = aimDirection:Cross(Vector3.xAxis) end
        end
        aimDirection = CFrame.fromAxisAngle(axis.Unit, turn):VectorToWorldSpace(aimDirection).Unit
    end
    local up = Vector3.yAxis
    if math.abs(aimDirection:Dot(up)) > 0.995 then up = camera.CFrame.RightVector end
    camera.CFrame = CFrame.lookAt(camera.CFrame.Position, camera.CFrame.Position + aimDirection, up)
    previousOutput = aimDirection
end)
refresh()
