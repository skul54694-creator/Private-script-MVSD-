-- ============================================================
-- Rayfield UI + Key System (с сохранением в файл + мастер-ключ TEST)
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
-- СИСТЕМА СОХРАНЕНИЯ КЛЮЧЕЙ
-- ============================================================
local function GenerateRandomKey(prefix)
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local key = prefix .. "-"
    for i = 1, 12 do
        local rand = math.random(1, #chars)
        key = key .. string.sub(chars, rand, rand)
    end
    return key
end

-- Проверка существования файла
local function FileExists(name)
    if isfile and isfile(name) then return true end
    if readfile then
        local success, _ = pcall(readfile, name)
        return success
    end
    return false
end

-- Чтение файла
local function ReadFile(name)
    if readfile then
        local success, content = pcall(readfile, name)
        if success then return content end
    end
    return nil
end

-- Запись в файл
local function WriteFile(name, content)
    if writefile then
        pcall(writefile, name, content)
    end
end

-- Инициализация базы ключей
local KeyFile = "KeySystem_Keys.txt"
local TestKeyFile = "KeySystem_TEST.txt"

local KeysData = {}
local TestKeyData = { Expiration = 0 }

-- Загрузка или генерация ключей
if FileExists(KeyFile) then
    local content = ReadFile(KeyFile)
    if content then
        for line in content:gmatch("[^\r\n]+") do
            local keyType, key, exp = line:match("(%w+):(%w+%-%w+):(%d+)")
            if keyType and key and exp then
                KeysData[key] = { Type = keyType, Expiration = tonumber(exp) }
            end
        end
    end
end

-- Если ключей нет, генерируем новые
if next(KeysData) == nil then
    local generated = {}
    for i = 1, 5 do
        local k = GenerateRandomKey("LIFE")
        KeysData[k] = { Type = "Lifetime", Expiration = 9999999999 }
        table.insert(generated, "Lifetime:" .. k .. ":9999999999")
    end
    for i = 1, 10 do
        local k = GenerateRandomKey("DAY")
        KeysData[k] = { Type = "Daily", Expiration = os.time() + (24 * 60 * 60) }
        table.insert(generated, "Daily:" .. k .. ":" .. tostring(os.time() + (24 * 60 * 60)))
    end
    for i = 1, 10 do
        local k = GenerateRandomKey("WEEK")
        KeysData[k] = { Type = "Weekly", Expiration = os.time() + (7 * 24 * 60 * 60) }
        table.insert(generated, "Weekly:" .. k .. ":" .. tostring(os.time() + (7 * 24 * 60 * 60)))
    end
    for i = 1, 10 do
        local k = GenerateRandomKey("MONTH")
        KeysData[k] = { Type = "Monthly", Expiration = os.time() + (30 * 24 * 60 * 60) }
        table.insert(generated, "Monthly:" .. k .. ":" .. tostring(os.time() + (30 * 24 * 60 * 60)))
    end
    WriteFile(KeyFile, table.concat(generated, "\n"))
end

-- Загрузка мастер-ключа TEST
if FileExists(TestKeyFile) then
    local content = ReadFile(TestKeyFile)
    if content then
        local exp = tonumber(content)
        if exp then TestKeyData.Expiration = exp end
    end
end

-- Если TEST еще не создан, создаем на 1 день
if TestKeyData.Expiration == 0 then
    TestKeyData.Expiration = os.time() + (24 * 60 * 60)
    WriteFile(TestKeyFile, tostring(TestKeyData.Expiration))
end

-- Функция проверки ключа
local function ValidateKey(inputKey)
    -- Мастер-ключ TEST
    if inputKey == "TEST" then
        if os.time() < TestKeyData.Expiration then
            return "TEST (1 Day)", TestKeyData.Expiration
        else
            return nil, nil -- Истек
        end
    end
    
    -- Обычные ключи
    local data = KeysData[inputKey]
    if data then
        if os.time() < data.Expiration then
            return data.Type, data.Expiration
        else
            return nil, nil -- Истек
        end
    end
    
    return nil, nil
end

-- ============================================================
-- GUI ДЛЯ ВВОДА КЛЮЧА
-- ============================================================
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KeySystemGui"
keyGui.ResetOnSpawn = false
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Parent = keyGui
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.Size = UDim2.new(0, 300, 0, 220)
mainFrame.Visible = true

local title = Instance.new("TextLabel")
title.Parent = mainFrame
title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 0, 0.1, 0)
title.Size = UDim2.new(1, 0, 0.2, 0)
title.Font = Enum.Font.GothamBold
title.Text = "Введите ключ"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20

local textBox = Instance.new("TextBox")
textBox.Parent = mainFrame
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
textBox.BorderSizePixel = 0
textBox.Position = UDim2.new(0.1, 0, 0.4, 0)
textBox.Size = UDim2.new(0.8, 0, 0.15, 0)
textBox.Font = Enum.Font.Gotham
textBox.PlaceholderText = "Ключ..."
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextSize = 16

local statusLabel = Instance.new("TextLabel")
statusLabel.Parent = mainFrame
statusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.BackgroundTransparency = 1
statusLabel.Position = UDim2.new(0, 0, 0.6, 0)
statusLabel.Size = UDim2.new(1, 0, 0.1, 0)
statusLabel.Font = Enum.Font.Gotham
statusLabel.Text = ""
statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
statusLabel.TextSize = 14

local submitButton = Instance.new("TextButton")
submitButton.Parent = mainFrame
submitButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
submitButton.BorderSizePixel = 0
submitButton.Position = UDim2.new(0.3, 0, 0.75, 0)
submitButton.Size = UDim2.new(0.4, 0, 0.15, 0)
submitButton.Font = Enum.Font.GothamBold
submitButton.Text = "Проверить"
submitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
submitButton.TextSize = 16

local isAuthorized = false

submitButton.MouseButton1Click:Connect(function()
    local enteredKey = textBox.Text
    local keyType, expiration = ValidateKey(enteredKey)
    
    if keyType then
        isAuthorized = true
        LocalPlayer:SetAttribute("KeyType", keyType)
        LocalPlayer:SetAttribute("KeyExpiration", expiration)
        keyGui:Destroy()
    else
        statusLabel.Text = "Неверный или просроченный ключ!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end)

-- Ожидание авторизации
while not isAuthorized do
    task.wait(0.1)
end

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
        if not Value then
            for _, obj in pairs(ESPObjects) do obj:HideAll() end
        end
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
-- Вкладка Misc & Other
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
    Name = "Toggle Aimbot (Z)", 
    CurrentKeybind = "Z", 
    HoldToInteract = false, 
    Flag = "AimbotKeybind", 
    Callback = function() 
        Settings.AimbotEnabled = not Settings.AimbotEnabled 
        if AimbotToggle.Set then AimbotToggle:Set(Settings.AimbotEnabled) end 
    end 
})
MiscTab:CreateKeybind({ Name = "Toggle Speed (C)", CurrentKeybind = "C", HoldToInteract = false, Flag = "SpeedKeybind", Callback = function() Settings.SpeedhackEnabled = not Settings.SpeedhackEnabled end })
MiscTab:CreateKeybind({ Name = "Hide Menu (RightShift)", CurrentKeybind = "RightShift", HoldToInteract = false, Flag = "MenuKeybind", Callback = function() Window:SetVisible(not Window:IsVisible()) end })

MiscTab:CreateSection("Visual Effects")
MiscTab:CreateToggle({ Name = "Always Day", CurrentValue = false, Flag = "AlwaysDay", Callback = function(v) Settings.AlwaysDay = v end })
MiscTab:CreateToggle({ Name = "Boost FPS", CurrentValue = false, Flag = "BoostFPS", Callback = function(v)
    if v then Lighting.GlobalShadows = false; settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    else Lighting.GlobalShadows = originalLighting.GlobalShadows; settings().Rendering.QualityLevel = Enum.QualityLevel.Level10 end
end })
MiscTab:CreateToggle({ Name = "Xray", CurrentValue = false, Flag = "XrayEnabled", Callback = function(v) Settings.XrayEnabled = v end })
MiscTab:CreateToggle({ Name = "Spin RGB Crosshair", CurrentValue = false, Flag = "SpinRGB", Callback = function(v) Settings.SpinRGB = v end })

MiscTab:CreateSection("Crosshair")
MiscTab:CreateToggle({ Name = "Enable Crosshair", CurrentValue = false, Flag = "CrosshairToggle", Callback = function(v) Settings.CrosshairEnabled = v end })
MiscTab:CreateSlider({ Name = "Size", Range = {2, 50}, Increment = 1, CurrentValue = 10, Flag = "CrosshairSize", Callback = function(v) Settings.CrosshairSize = v end })
MiscTab:CreateSlider({ Name = "Thickness", Range = {1, 5}, Increment = 1, CurrentValue = 1, Flag = "CrosshairThick", Callback = function(v) Settings.CrosshairThickness = v end })

-- ============================================================
-- Инициализация Drawing
-- ============================================================
FOVCircle = Drawing.new("Circle"); FOVCircle.Color = Color3.new(1,1,1); FOVCircle.Thickness = 1; FOVCircle.Filled = false; FOVCircle.Visible = false
CrosshairSquare = Drawing.new("Square"); CrosshairSquare.Filled = false; CrosshairSquare.Color = Color3.new(1,1,1); CrosshairSquare.Visible = false; CrosshairSquare.Thickness = 1

-- ============================================================
-- Хитбокс (1-100, без застревания)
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
        if dist < shortestDist then
            shortestDist = dist
            closest = part
        end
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
        if root then
            root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(25), 0)
        end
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
for _, p in ipairs(Players:GetPlayers()) do CreateESP(p) end
table.insert(Connections, Players.PlayerAdded:Connect(CreateESP))
table.insert(Connections, Players.PlayerRemoving:Connect(function(p) if ESPObjects[p] then ESPObjects[p]:HideAll(); ESPObjects[p] = nil end end))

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
-- Главный цикл рендера
-- ============================================================
local CurrentHue = 0
table.insert(Connections, RunService.RenderStepped:Connect(function(deltaTime)
    if isUnloaded then return end

    if Settings.AlwaysDay then Lighting.ClockTime = 14 end
    if Settings.SpeedhackEnabled then
        local char = LocalPlayer.Character
        if char then local hum = char:FindFirstChild("Humanoid"); if hum and hum.WalkSpeed ~= Settings.SpeedValue then hum.WalkSpeed = Settings.SpeedValue end end
    end

    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    -- FOV Circle
    if Settings.AimbotEnabled and Settings.ShowFOVCircle then
        FOVCircle.Radius = Settings.AimbotFOV
        FOVCircle.Position = screenCenter; FOVCircle.Visible = true
    else FOVCircle.Visible = false end

    -- Crosshair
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

    -- Aimbot
    if Settings.AimbotEnabled then
        local target = GetClosestTarget()
        if target then
            local currentCF = Camera.CFrame
            Camera.CFrame = currentCF:Lerp(CFrame.new(currentCF.Position, target.predictedPos), Settings.AimbotSmoothness)
        end
    end

    -- ESP Render
    if not Settings.ESPEnabled and not Settings.XrayEnabled then
        for _, obj in pairs(ESPObjects) do obj:HideAll() end
    else
        for player, obj in pairs(ESPObjects) do
            if player == LocalPlayer then obj:HideAll(); continue end
            local char = player.Character
            if not char then obj:HideAll(); continue end
            local root = char:FindFirstChild("HumanoidRootPart"); local head = char:FindFirstChild("Head"); local hum = char:FindFirstChildOfClass("Humanoid")
            if not root or not head or not hum or hum.Health <= 0 then obj:HideAll(); continue end

            -- Chams/Xray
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

                -- Skeleton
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
end))

MiscTab:CreateButton({ Name = "Unload Script", Callback = function()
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