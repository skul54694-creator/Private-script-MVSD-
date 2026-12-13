-- ============================================================
-- Rayfield UI + ESP + Aimbot + TriggerBot + Hitbox + Keys
-- (Версия для ПК и Мобилок)
-- ============================================================

local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- ============================================================
-- ВСТРОЕННЫЕ КЛЮЧИ
-- ============================================================
local LifetimeKeys = {
    "LIFE-9K2L4M7N1P3Q", "LIFE-4R5T6Y8U9I0O", "LIFE-2W3E4R5T6Y7U", "LIFE-8I9O0P1A2S3D", "LIFE-5F6G7H8J9K0L"
}
local DailyKeys = {
    "DAY-1Q2W3E4R5T6Y", "DAY-7U8I9O0P1A2S", "DAY-3D4F5G6H7J8K", "DAY-9L0Z1X2C3V4B", "DAY-5N6M7Q8W9E0R",
    "DAY-2T3Y4U5I6O7P", "DAY-8A9S0D1F2G3H", "DAY-4J5K6L7Z8X9C", "DAY-1V2B3N4M5Q6W", "DAY-7E8R9T0Y1U2I"
}
local WeeklyKeys = {
    "WEEK-3Q4W5E6R7T8Y", "WEEK-9U0I1O2P3A4S", "WEEK-5D6F7G8H9J0K", "WEEK-1L2Z3X4C5V6B", "WEEK-7N8M9Q0W1E2R",
    "WEEK-4T5Y6U7I8O9P", "WEEK-0A1S2D3F4G5H", "WEEK-6J7K8L9Z0X1C", "WEEK-2V3B4N5M6Q7W", "WEEK-8E9R0T1Y2U3I"
}
local MonthlyKeys = {
    "MONTH-4Q5W6E7R8T9Y", "MONTH-0U1I2O3P4A5S", "MONTH-6D7F8G9H0J1K", "MONTH-2L3Z4X5C6V7B", "MONTH-8N9M0Q1W2E3R",
    "MONTH-5T6Y7U8I9O0P", "MONTH-1A2S3D4F5G6H", "MONTH-7J8K9L0Z1X2C", "MONTH-3V4B5N6M7Q8W", "MONTH-9E0R1T2Y3U4I"
}

local function ValidateKey(inputKey)
    if inputKey == "TEST" then return true, "TEST" end
    for _, k in ipairs(LifetimeKeys) do if k == inputKey then return true, "Lifetime" end end
    for _, k in ipairs(DailyKeys) do if k == inputKey then return true, "Daily" end end
    for _, k in ipairs(WeeklyKeys) do if k == inputKey then return true, "Weekly" end end
    for _, k in ipairs(MonthlyKeys) do if k == inputKey then return true, "Monthly" end end
    return false, nil
end

-- ============================================================
-- ОКНО ВВОДА КЛЮЧА
-- ============================================================
local isAuthorized = false

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KeyGUI"
keyGui.ResetOnSpawn = false
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 180)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -90)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = keyGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "Введите ключ"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = mainFrame

local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.8, 0, 0, 35)
textBox.Position = UDim2.new(0.1, 0, 0.25, 0)
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
textBox.PlaceholderText = "Введите ключ..."
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextSize = 14
textBox.Parent = mainFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.8, 0, 0, 20)
statusLabel.Position = UDim2.new(0.1, 0, 0.5, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.Parent = mainFrame

local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.8, 0, 0, 35)
submitBtn.Position = UDim2.new(0.1, 0, 0.7, 0)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
submitBtn.Text = "Проверить"
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
submitBtn.Font = Enum.Font.GothamBold
submitBtn.TextSize = 14
submitBtn.Parent = mainFrame

submitBtn.MouseButton1Click:Connect(function()
    local enteredKey = textBox.Text
    if enteredKey == "" then return end
    local isValid = ValidateKey(enteredKey)
    if isValid then
        isAuthorized = true
        keyGui:Destroy()
    else
        statusLabel.Text = "Неверный ключ!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end)

while not isAuthorized do task.wait(0.1) end

-- ============================================================
-- НАСТРОЙКИ
-- ============================================================
local Settings = {
    ESPEnabled = false, Box = true, Skeleton = true, Name = true, Distance = true, HP = true,
    Tracers = true, Chams = true,
    AimbotEnabled = false, AimbotSmoothness = 0.15, AimbotFOV = 120, AimbotPart = "Head",
    ShowFOVCircle = true, Prediction = 0.1,
    HitboxEnabled = false, HitboxSize = 7, HitboxPart = "Head", HitboxTransparency = 0.5,
    HitboxMaterial = Enum.Material.ForceField, HitboxColor = Color3.fromRGB(102, 0, 101),
    HitboxTeamCheck = true,
    TriggerBotEnabled = false, TriggerDelay = 0.05,
    TeamCheck = false, WallCheck = false, IgnoreList = {},
    CrosshairEnabled = false, CrosshairColor = Color3.fromRGB(255, 255, 255), CrosshairSize = 10, CrosshairThickness = 1,
    AlwaysDay = false, BoostFPS = false, SpeedhackEnabled = false, SpeedValue = 16,
    XrayEnabled = false, SpinRGB = false,
    SpinbotEnabled = false,
}

local ESPObjects = {}
local HitboxMemory = {}
local FOVCircle, CrosshairSquare
local Connections = {}
local isUnloaded = false
local spinAngle = 0
local lastTriggerTime = 0

local originalLighting = {
    ClockTime = Lighting.ClockTime, Brightness = Lighting.Brightness, GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
}

-- ============================================================
-- Rayfield Window
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "Test script",
    LoadingTitle = "Loading...",
    LoadingSubtitle = "ESP Optimized",
    ConfigurationSaving = { Enabled = true, FileName = "TestScriptConfig" },
    KeySystem = false,
})

-- ============================================================
-- Вкладка Visuals
-- ============================================================
local VisualsTab = Window:CreateTab("Visuals", 4483362458)
VisualsTab:CreateSection("Main ESP")
VisualsTab:CreateToggle({
    Name = "ESP Global Toggle", CurrentValue = false, Flag = "ESPGlobal",
    Callback = function(Value)
        Settings.ESPEnabled = Value
        if not Value then for _, obj in pairs(ESPObjects) do obj:HideAll() end end
    end,
})
VisualsTab:CreateToggle({ Name = "Box", CurrentValue = true, Flag = "ESPBox", Callback = function(v) Settings.Box = v end })
VisualsTab:CreateToggle({ Name = "Skeleton", CurrentValue = true, Flag = "ESPSkeleton", Callback = function(v) Settings.Skeleton = v end })
VisualsTab:CreateToggle({ Name = "Name", CurrentValue = true, Flag = "ESPName", Callback = function(v) Settings.Name = v end })
VisualsTab:CreateToggle({ Name = "Distance", CurrentValue = true, Flag = "ESPDistance", Callback = function(v) Settings.Distance = v end })
VisualsTab:CreateToggle({ Name = "HP Bar", CurrentValue = true, Flag = "ESPHP", Callback = function(v) Settings.HP = v end })
VisualsTab:CreateToggle({ Name = "Tracers", CurrentValue = true, Flag = "ESPTracers", Callback = function(v) Settings.Tracers = v end })
VisualsTab:CreateToggle({ Name = "Chams", CurrentValue = true, Flag = "ESPChams", Callback = function(v) Settings.Chams = v end })

-- ============================================================
-- Вкладка Combat
-- ============================================================
local CombatTab = Window:CreateTab("Combat", 4483362458)
CombatTab:CreateSection("Aimbot")
local AimbotToggle = CombatTab:CreateToggle({ Name = "Aimbot Enable", CurrentValue = false, Flag = "AimbotToggle", Callback = function(v) Settings.AimbotEnabled = v end })
CombatTab:CreateSlider({ Name = "Prediction", Range = {0, 0.5}, Increment = 0.01, CurrentValue = 0.1, Flag = "AimbotPrediction", Callback = function(v) Settings.Prediction = v end })
CombatTab:CreateSlider({ Name = "Smoothness", Range = {0.01, 1}, Increment = 0.01, CurrentValue = 0.15, Flag = "AimbotSmooth", Callback = function(v) Settings.AimbotSmoothness = v end })
CombatTab:CreateSlider({ Name = "FOV Radius", Range = {50, 600}, Increment = 10, CurrentValue = 120, Flag = "AimbotFOV", Callback = function(v) Settings.AimbotFOV = v end })
CombatTab:CreateToggle({ Name = "Show FOV Circle", CurrentValue = true, Flag = "ShowFOV", Callback = function(v) Settings.ShowFOVCircle = v end })

CombatTab:CreateSection("Trigger Bot")
CombatTab:CreateToggle({ Name = "Enable Trigger Bot", CurrentValue = false, Flag = "TriggerBot", Callback = function(v) Settings.TriggerBotEnabled = v end })
CombatTab:CreateSlider({ Name = "Trigger Delay", Range = {0.01, 0.5}, Increment = 0.01, CurrentValue = 0.05, Flag = "TriggerDelay", Callback = function(v) Settings.TriggerDelay = v end })

CombatTab:CreateSection("Hitbox Extender")
CombatTab:CreateToggle({ Name = "Enable Hitbox", CurrentValue = false, Flag = "HitboxEnabled", Callback = function(v) Settings.HitboxEnabled = v end })
CombatTab:CreateDropdown({
    Name = "Hitbox Part", Options = {"Head", "HumanoidRootPart"}, CurrentOption = {"Head"}, MultipleOptions = false, Flag = "HitboxPart",
    Callback = function(opt) Settings.HitboxPart = opt[1] end
})
CombatTab:CreateSlider({ Name = "Hitbox Size", Range = {1, 100}, Increment = 1, CurrentValue = 7, Flag = "HitboxSize", Callback = function(v) Settings.HitboxSize = v end })
CombatTab:CreateSlider({ Name = "Transparency", Range = {0, 1}, Increment = 0.1, CurrentValue = 0.5, Flag = "HitboxTransparency", Callback = function(v) Settings.HitboxTransparency = v end })
CombatTab:CreateToggle({ Name = "Team Check", CurrentValue = true, Flag = "HitboxTeamCheck", Callback = function(v) Settings.HitboxTeamCheck = v end })

-- ============================================================
-- Вкладка Misc
-- ============================================================
local MiscTab = Window:CreateTab("Misc", 4483362458)
MiscTab:CreateSection("Movement")
MiscTab:CreateToggle({ Name = "Speedhack", CurrentValue = false, Flag = "SpeedhackEnabled", Callback = function(v) 
    Settings.SpeedhackEnabled = v
    local char = LocalPlayer.Character
    if char then local hum = char:FindFirstChild("Humanoid"); if hum then hum.WalkSpeed = v and Settings.SpeedValue or 16 end end
end })
MiscTab:CreateSlider({ Name = "Speed Value", Range = {16, 100}, Increment = 1, CurrentValue = 16, Flag = "SpeedValue", Callback = function(v) 
    Settings.SpeedValue = v
    if Settings.SpeedhackEnabled then
        local char = LocalPlayer.Character
        if char then local hum = char:FindFirstChild("Humanoid"); if hum then hum.WalkSpeed = v end end
    end
end })

MiscTab:CreateSection("Exploits")
MiscTab:CreateToggle({ Name = "Spinbot", CurrentValue = false, Flag = "Spinbot", Callback = function(v) Settings.SpinbotEnabled = v end })

MiscTab:CreateSection("Keybinds")
MiscTab:CreateKeybind({ 
    Name = "Toggle Aimbot (Z)", CurrentKeybind = "Z", HoldToInteract = false, Flag = "AimbotKeybind", 
    Callback = function() Settings.AimbotEnabled = not Settings.AimbotEnabled; if AimbotToggle.Set then AimbotToggle:Set(Settings.AimbotEnabled) end end 
})
MiscTab:CreateKeybind({ Name = "Hide Menu (RightShift)", CurrentKeybind = "RightShift", HoldToInteract = false, Flag = "MenuKeybind", Callback = function() Window:SetVisible(not Window:IsVisible()) end })

MiscTab:CreateSection("Visual Effects")
MiscTab:CreateToggle({ Name = "Always Day", CurrentValue = false, Flag = "AlwaysDay", Callback = function(v) Settings.AlwaysDay = v end })
MiscTab:CreateToggle({ Name = "Boost FPS", CurrentValue = false, Flag = "BoostFPS", Callback = function(v)
    if v then Lighting.GlobalShadows = false; settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    else Lighting.GlobalShadows = originalLighting.GlobalShadows; settings().Rendering.QualityLevel = Enum.QualityLevel.Level10 end
end })
MiscTab:CreateToggle({ Name = "Xray", CurrentValue = false, Flag = "XrayEnabled", Callback = function(v) Settings.XrayEnabled = v end })
MiscTab:CreateToggle({ Name = "Spin RGB Crosshair", CurrentValue = false, Flag = "SpinRGB", Callback = function(v) Settings.SpinRGB = v end })

-- ============================================================
-- Инициализация Drawing
-- ============================================================
FOVCircle = Drawing.new("Circle"); FOVCircle.Color = Color3.new(1,1,1); FOVCircle.Thickness = 1; FOVCircle.Filled = false; FOVCircle.Visible = false
CrosshairSquare = Drawing.new("Square"); CrosshairSquare.Filled = false; CrosshairSquare.Color = Color3.new(1,1,1); CrosshairSquare.Visible = false; CrosshairSquare.Thickness = 1

-- ============================================================
-- Хитбокс (Безопасный)
-- ============================================================
table.insert(Connections, RunService.Stepped:Connect(function()
    if isUnloaded then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        local char = player.Character
        if not char then continue end
        local part = char:FindFirstChild(Settings.HitboxPart)
        if not part then continue end
        
        if Settings.HitboxEnabled then
            if Settings.HitboxTeamCheck and player.Team == LocalPlayer.Team then
                if HitboxMemory[part] then
                    part.Size = HitboxMemory[part].Size
                    part.Transparency = HitboxMemory[part].Trans
                    part.CanCollide = HitboxMemory[part].Coll
                    HitboxMemory[part] = nil
                end
                continue
            end
            
            if not HitboxMemory[part] then 
                HitboxMemory[part] = {Size=part.Size, Trans=part.Transparency, Coll=part.CanCollide} 
            end
            
            part.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize)
            part.Transparency = Settings.HitboxTransparency
            part.Material = Settings.HitboxMaterial
            part.Color = Settings.HitboxColor
            part.CanCollide = false
        else
            if HitboxMemory[part] then
                part.Size = HitboxMemory[part].Size
                part.Transparency = HitboxMemory[part].Trans
                part.CanCollide = HitboxMemory[part].Coll
                HitboxMemory[part] = nil
            end
        end
    end
end))

-- ============================================================
-- Trigger Bot
-- ============================================================
local function GetTriggerTarget()
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local closest, shortestDist = nil, 200 
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if Settings.TeamCheck and player.Team == LocalPlayer.Team then continue end
        local char = player.Character
        if not char then continue end
        local part = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not part or not hum or hum.Health <= 0 then continue end
        local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
        if not onScreen then continue end
        local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
        if dist < shortestDist then shortestDist = dist; closest = part end
    end
    return closest, shortestDist
end

table.insert(Connections, RunService.Heartbeat:Connect(function()
    if isUnloaded or not Settings.TriggerBotEnabled then return end
    local targetPart, dist = GetTriggerTarget()
    if targetPart and dist < 50 then
        local currentTime = tick()
        if currentTime - lastTriggerTime >= Settings.TriggerDelay then
            pcall(function()
                if mouse1click then mouse1click() end
                if keypress then keypress(0x01) end 
            end)
            lastTriggerTime = currentTime
        end
    end
end))

-- ============================================================
-- Spinbot
-- ============================================================
table.insert(Connections, RunService.Heartbeat:Connect(function()
    if isUnloaded then return end
    local char = LocalPlayer.Character
    if not char then return end
    if Settings.SpinbotEnabled then
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(25), 0) end
    end
end))

-- ============================================================
-- ESP Logic
-- ============================================================
local function CreateESP(player)
    if player == LocalPlayer or ESPObjects[player] then return end
    local obj = {}
    obj.Box = Drawing.new("Square"); obj.Box.Color = Color3.new(0,1,0); obj.Box.Thickness = 1; obj.Box.Filled = false; obj.Box.Visible = false
    obj.Name = Drawing.new("Text"); obj.Name.Size = 14; obj.Name.Center = true; obj.Name.Outline = true; obj.Name.Color = Color3.new(1,1,1); obj.Name.Visible = false
    obj.Distance = Drawing.new("Text"); obj.Distance.Size = 12; obj.Distance.Center = true; obj.Distance.Outline = true; obj.Distance.Color = Color3.new(1,1,1); obj.Distance.Visible = false
    obj.HealthBarBg = Drawing.new("Square"); obj.HealthBarBg.Color = Color3.new(0,0,0); obj.HealthBarBg.Thickness = 1; obj.HealthBarBg.Filled = true; obj.HealthBarBg.Visible = false
    obj.HealthBarFill = Drawing.new("Square"); obj.HealthBarFill.Color = Color3.new(0,1,0); obj.HealthBarFill.Thickness = 1; obj.HealthBarFill.Filled = true; obj.HealthBarFill.Visible = false
    obj.Tracer = Drawing.new("Line"); obj.Tracer.Color = Color3.new(1,1,1); obj.Tracer.Thickness = 1; obj.Tracer.Visible = false
    obj.Chams = Instance.new("Highlight"); obj.Chams.FillColor = Color3.new(1,0,0); obj.Chams.FillTransparency = 0.7; obj.Chams.Enabled = false
    obj.SkeletonLines = {}
    function obj:HideAll()
        self.Box.Visible = false; self.Name.Visible = false; self.Distance.Visible = false
        self.HealthBarBg.Visible = false; self.HealthBarFill.Visible = false; self.Tracer.Visible = false
        if self.Chams then self.Chams.Enabled = false end
        for _, line in pairs(self.SkeletonLines) do if line then line.Visible = false end end
    end
    ESPObjects[player] = obj
end
for _, p in ipairs(Players:GetPlayers()) do pcall(function() CreateESP(p) end) end
table.insert(Connections, Players.PlayerAdded:Connect(function(p) pcall(function() CreateESP(p) end) end))
table.insert(Connections, Players.PlayerRemoving:Connect(function(p) if ESPObjects[p] then pcall(function() ESPObjects[p]:HideAll() end); ESPObjects[p] = nil end end))

-- ============================================================
-- Aimbot Logic
-- ============================================================
local function GetClosestTarget()
    local closest, shortestDist = nil, Settings.AimbotFOV
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local localChar = LocalPlayer.Character
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if Settings.TeamCheck and player.Team == LocalPlayer.Team then continue end
        local isIgnored = false
        for _, name in ipairs(Settings.IgnoreList) do if player.Name == name then isIgnored = true; break end end
        if isIgnored then continue end
        local char = player.Character
        if not char then continue end
        local part = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not part or not hum or hum.Health <= 0 then continue end
        local predictedPos = part.Position + (part.AssemblyLinearVelocity * Settings.Prediction)
        local screenPos, onScreen = Camera:WorldToViewportPoint(predictedPos)
        if not onScreen then continue end
        local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
        if dist < shortestDist then
            if Settings.WallCheck and localChar and localChar:FindFirstChild("Head") then
                local rayParams = RaycastParams.new()
                rayParams.FilterDescendantsInstances = {localChar, char}
                rayParams.FilterType = Enum.RaycastFilterType.Exclude
                if workspace:Raycast(localChar.Head.Position, (part.Position - localChar.Head.Position), rayParams) then continue end
            end
            shortestDist = dist
            closest = {part = part, predictedPos = predictedPos}
        end
    end
    return closest
end

-- ============================================================
-- Главный цикл
-- ============================================================
local CurrentHue = 0
table.insert(Connections, RunService.RenderStepped:Connect(function(deltaTime)
    if isUnloaded then return end

    pcall(function()
        if Settings.AlwaysDay then Lighting.ClockTime = 14 end
        if Settings.SpeedhackEnabled then
            local char = LocalPlayer.Character
            if char then local hum = char:FindFirstChild("Humanoid"); if hum and hum.WalkSpeed ~= Settings.SpeedValue then hum.WalkSpeed = Settings.SpeedValue end end
        end
    end)

    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    pcall(function()
        if Settings.AimbotEnabled and Settings.ShowFOVCircle then
            FOVCircle.Radius = Settings.AimbotFOV
            FOVCircle.Position = screenCenter; FOVCircle.Visible = true
        else FOVCircle.Visible = false end
    end)

    pcall(function()
        CrosshairSquare.Visible = Settings.CrosshairEnabled
        if Settings.CrosshairEnabled then
            local size = Settings.CrosshairSize
            if Settings.SpinRGB then
                CurrentHue = (CurrentHue + deltaTime * 0.2) % 1
                CrosshairSquare.Color = Color3.fromHSV(CurrentHue, 1, 1)
                spinAngle = (spinAngle + deltaTime * 180) % 360
                CrosshairSquare.Rotation = spinAngle
            else
                CrosshairSquare.Color = Settings.CrosshairColor; CrosshairSquare.Rotation = 0
            end
            CrosshairSquare.Size = Vector2.new(size*2, size*2)
            CrosshairSquare.Position = screenCenter - Vector2.new(size, size)
        end
    end)

    pcall(function()
        if Settings.AimbotEnabled then
            local target = GetClosestTarget()
            if target then
                local currentCF = Camera.CFrame
                Camera.CFrame = currentCF:Lerp(CFrame.new(currentCF.Position, target.predictedPos), Settings.AimbotSmoothness)
            end
        end
    end)

    pcall(function()
        if not Settings.ESPEnabled and not Settings.XrayEnabled then
            for _, obj in pairs(ESPObjects) do obj:HideAll() end
        else
            for player, obj in pairs(ESPObjects) do
                if player == LocalPlayer then obj:HideAll(); continue end
                local char = player.Character
                if not char then obj:HideAll(); continue end
                local root = char:FindFirstChild("HumanoidRootPart"); local head = char:FindFirstChild("Head"); local hum = char:FindFirstChildOfClass("Humanoid")
                if not root or not head or not hum or hum.Health <= 0 then obj:HideAll(); continue end

                if obj.Chams then
                    if obj.Chams.Parent ~= char then obj.Chams.Parent = char end
                    if Settings.XrayEnabled then obj.Chams.Enabled = true; obj.Chams.FillTransparency = 0.5; obj.Chams.OutlineTransparency = 1
                    elseif Settings.Chams then obj.Chams.Enabled = true; obj.Chams.FillTransparency = 0.7; obj.Chams.OutlineTransparency = 0.5
                    else obj.Chams.Enabled = false end
                end

                if Settings.ESPEnabled then
                    local rootS, rootOn = Camera:WorldToViewportPoint(root.Position)
                    local headS, headOn = Camera:WorldToViewportPoint(head.Position)
                    if not (rootOn and headOn) then obj:HideAll(); continue end

                    local h = math.abs(headS.Y - rootS.Y) + 24; local w = (math.abs(headS.Y - rootS.Y) * 0.6) + 12
                    local bx = rootS.X - w/2; local by = headS.Y - 12
                    
                    obj.Box.Size = Vector2.new(w, h); obj.Box.Position = Vector2.new(bx, by); obj.Box.Visible = Settings.Box
                    
                    obj.Name.Text = player.Name
                    obj.Name.Color = Color3.new(1,1,1)
                    obj.Name.Position = Vector2.new(rootS.X, by - 16); obj.Name.Visible = Settings.Name

                    local dist = LocalPlayer.Character and (root.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude or 0
                    obj.Distance.Text = string.format("[%dm]", math.floor(dist/3)); obj.Distance.Position = Vector2.new(rootS.X, by + h + 2); obj.Distance.Visible = Settings.Distance

                    local hp = math.clamp(hum.Health/hum.MaxHealth, 0, 1)
                    obj.HealthBarBg.Size = Vector2.new(3, h); obj.HealthBarBg.Position = Vector2.new(bx - 5, by); obj.HealthBarBg.Visible = Settings.HP
                    obj.HealthBarFill.Size = Vector2.new(3, h*hp); obj.HealthBarFill.Position = Vector2.new(bx - 5, by + (h - h*hp))
                    obj.HealthBarFill.Color = Color3.fromRGB(255*(1-hp), 255*hp, 0); obj.HealthBarFill.Visible = Settings.HP

                    obj.Tracer.From = Vector2.new(screenCenter.X, Camera.ViewportSize.Y); obj.Tracer.To = Vector2.new(rootS.X, rootS.Y); obj.Tracer.Visible = Settings.Tracers

                    if Settings.Skeleton then
                        local joints, connections
                        if hum.RigType == Enum.HumanoidRigType.R15 then
                            joints = {["Head"] = head, ["UpperTorso"] = char:FindFirstChild("UpperTorso"), ["LowerTorso"] = char:FindFirstChild("LowerTorso"), ["LeftUpperArm"] = char:FindFirstChild("LeftUpperArm"), ["LeftLowerArm"] = char:FindFirstChild("LeftLowerArm"), ["LeftHand"] = char:FindFirstChild("LeftHand"), ["RightUpperArm"] = char:FindFirstChild("RightUpperArm"), ["RightLowerArm"] = char:FindFirstChild("RightLowerArm"), ["RightHand"] = char:FindFirstChild("RightHand"), ["LeftUpperLeg"] = char:FindFirstChild("LeftUpperLeg"), ["LeftLowerLeg"] = char:FindFirstChild("LeftLowerLeg"), ["RightUpperLeg"] = char:FindFirstChild("RightUpperLeg"), ["RightLowerLeg"] = char:FindFirstChild("RightLowerLeg")}
                            connections = {{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"}, {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"}}
                        else
                            joints = {["Head"] = head, ["Torso"] = char:FindFirstChild("Torso"), ["LeftLeg"] = char:FindFirstChild("Left Leg"), ["RightLeg"] = char:FindFirstChild("Right Leg"), ["LeftArm"] = char:FindFirstChild("Left Arm"), ["RightArm"] = char:FindFirstChild("Right Arm")}
                            connections = {{"Head", "Torso"}, {"Torso", "LeftArm"}, {"Torso", "RightArm"}, {"Torso", "LeftLeg"}, {"Torso", "RightLeg"}}
                        end

                        for i, conn in ipairs(connections) do
                            local jointA, jointB = joints[conn[1]], joints[conn[2]]
                            if jointA and jointB then
                                if not obj.SkeletonLines[i] then
                                    obj.SkeletonLines[i] = Drawing.new("Line"); obj.SkeletonLines[i].Color = Color3.new(1,1,1); obj.SkeletonLines[i].Thickness = 1
                                end
                                local posA, onA = Camera:WorldToViewportPoint(jointA.Position)
                                local posB, onB = Camera:WorldToViewportPoint(jointB.Position)
                                if onA and onB then
                                    obj.SkeletonLines[i].From = Vector2.new(posA.X, posA.Y); obj.SkeletonLines[i].To = Vector2.new(posB.X, posB.Y); obj.SkeletonLines[i].Visible = true
                                else obj.SkeletonLines[i].Visible = false end
                            end
                        end
                    else
                        for _, line in pairs(obj.SkeletonLines) do if line then line.Visible = false end end
                    end
                end
            end
        end
    end)
end))

Window:CreateTab("Unload", 4483362458):CreateButton({ Name = "Unload Script", Callback = function()
    isUnloaded = true
    for _, obj in pairs(ESPObjects) do obj:HideAll() end
    for part, data in pairs(HitboxMemory) do 
        if part and part.Parent then pcall(function() part.Size = data.Size; part.Transparency = data.Trans; part.CanCollide = data.Coll end) end
    end
    if FOVCircle then FOVCircle:Remove() end
    if CrosshairSquare then CrosshairSquare:Remove() end
    for _, conn in pairs(Connections) do if typeof(conn) == "RBXScriptConnection" then conn:Disconnect() end end
    Window:Destroy()
end })

Rayfield:LoadConfiguration()
