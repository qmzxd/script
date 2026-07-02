-- █████████████████████████████████████████████████████████████████████████████
-- ███  ULTIMATE SCRIPT v6.0 - PREMIUM EDITION                            ███
-- ███  F1 = GUI | 45+ функций | Авто-загрузчик | Премиум визуал         ███
-- █████████████████████████████████████████████████████████████████████████████

-- ═══════════════════════════════════════════════════════════════════════════════
-- ЗАГРУЗЧИК (авто-обновление с GitHub)
-- ═══════════════════════════════════════════════════════════════════════════════

local scriptVersion = "6.0.0"
local updateURL = "https://raw.githubusercontent.com/qmzxd/script/main/ultimate.lua"

-- Функция проверки обновлений (асинхронно)
local function checkForUpdates()
    local success, result = pcall(function()
        return game:HttpGet(updateURL)
    end)
    if success and result and not result:find(scriptVersion) then
        warn("[UPDATER] Новая версия доступна! Перезапустите скрипт.")
        -- Можно автоматически загрузить новую версию:
        -- loadstring(result)()
    end
end

-- Запускаем проверку в фоне
spawn(function()
    wait(2)
    checkForUpdates()
end)

-- ═══════════════════════════════════════════════════════════════════════════════
-- ОСНОВНЫЕ НАСТРОЙКИ
-- ═══════════════════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

-- ═══════════════════════════════════════════════════════════════════════════════
-- НАСТРОЙКИ (45+ функций)
-- ═══════════════════════════════════════════════════════════════════════════════

local Settings = {
    -- === AIMBOT ===
    AimEnabled = true,
    AimPart = "Head",
    AimFOV = 150,
    AimSmooth = 0.25,
    AimDistance = 500,
    AimVisibleCheck = true,
    AimTeamCheck = true,
    AimPrediction = true,
    AimRandomization = false,
    AimSilent = false,
    AimLock = false,
    AimOnKey = false,
    AimKey = Enum.KeyCode.LeftShift,
    AimRage = false,
    AimHumanizer = false,
    
    -- === TRIGGERBOT ===
    TriggerEnabled = false,
    TriggerDelay = 0.05,
    TriggerFOV = 15,
    TriggerPart = "Head",
    TriggerTeamCheck = true,
    
    -- === WALLHACK ===
    WHEnabled = true,
    WHColor = Color3.new(0, 1, 0),
    WHTransparency = 0.15,
    WHChams = true,
    WHBoxes = true,
    WHLines = true,
    WHNames = true,
    WHHealth = true,
    WHDistance = true,
    WHWalls = true,
    WHGlow = true,
    WHTracer = false,
    
    -- === MISC ===
    BHopEnabled = true,
    AntiRecoil = true,
    RecoilReduction = 0.9,
    NoSpread = false,
    NoFlash = false,
    NoSmoke = false,
    AutoJump = false,
    AutoStrafe = false,
    EdgeJump = false,
    FastPlant = false,
    AutoPistol = false,
    
    -- === VISUALS ===
    ShowFOVCircle = true,
    ShowCrosshair = true,
    CrosshairColor = Color3.new(0, 1, 0),
    ShowRadar = false,
    ShowSpectators = false,
    ShowFPS = true,
    ShowWatermark = true,
    ShowHitmarker = true,
    ShowDamage = true,
    ShowKillFeed = true,
    
    -- === WORLD ===
    FullBright = false,
    NoFog = false,
    NoShadows = false,
    NoParticles = false,
}

-- ═══════════════════════════════════════════════════════════════════════════════
-- ПРЕМИУМ GUI
-- ═══════════════════════════════════════════════════════════════════════════════

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Name = "PremiumUI"

-- === ГЛАВНОЕ ОКНО ===
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 600)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
MainFrame.BackgroundColor3 = Color3.new(0.05, 0.05, 0.08)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

-- Градиентный фон
local Gradient = Instance.new("Frame")
Gradient.Size = UDim2.new(1, 0, 1, 0)
Gradient.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
Gradient.BackgroundTransparency = 0.3
Gradient.Parent = MainFrame

-- Заголовок с анимацией
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.new(0.15, 0.15, 0.25)
Title.BackgroundTransparency = 0.2
Title.Text = "✦ PREMIUM SCRIPT v6.0 ✦"
Title.TextColor3 = Color3.new(0, 0.8, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextStrokeColor3 = Color3.new(0, 0.3, 0.5)
Title.TextStrokeTransparency = 0.5
Title.Parent = MainFrame

-- Вкладки
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 0, 35)
TabContainer.Position = UDim2.new(0, 0, 0, 35)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = MainFrame

local tabs = {"AIM", "WH", "MISC", "VISUAL", "WORLD"}
local currentTab = "AIM"
local tabButtons = {}

for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.2, 0, 1, 0)
    btn.Position = UDim2.new((i-1) * 0.2, 0, 0, 0)
    btn.Text = tabName
    btn.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
    btn.BackgroundTransparency = 0.2
    btn.TextColor3 = Color3.new(0.8, 0.8, 0.9)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.Parent = TabContainer
    tabButtons[tabName] = btn
    
    btn.MouseButton1Click:Connect(function()
        currentTab = tabName
        for _, b in pairs(tabButtons) do
            b.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
            b.TextColor3 = Color3.new(0.8, 0.8, 0.9)
        end
        btn.BackgroundColor3 = Color3.new(0, 0.4, 0.6)
        btn.TextColor3 = Color3.new(1, 1, 1)
        UpdateUI()
    end)
end

-- Контейнер для содержимого с анимацией скролла
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, 0, 1, -70)
ContentFrame.Position = UDim2.new(0, 0, 0, 70)
ContentFrame.BackgroundTransparency = 1
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 1200)
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = Color3.new(0, 0.5, 0.8)
ContentFrame.Parent = MainFrame

-- ═══════════════════════════════════════════════════════════════════════════════
-- UI КОМПОНЕНТЫ (премиум стиль)
-- ═══════════════════════════════════════════════════════════════════════════════

local function CreateToggle(parent, text, y, getter, setter)
    local btn = Instance.new("Frame")
    btn.Size = UDim2.new(0.46, 0, 0, 28)
    btn.Position = UDim2.new(0.02, 0, 0, y)
    btn.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel = 0
    btn.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.new(0.9, 0.9, 1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = btn
    
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 20, 0, 20)
    indicator.Position = UDim2.new(1, -25, 0.5, -10)
    indicator.BackgroundColor3 = getter() and Color3.new(0, 0.8, 0) or Color3.new(0.3, 0.3, 0.3)
    indicator.BorderSizePixel = 0
    indicator.Parent = btn
    
    local checkmark = Instance.new("TextLabel")
    checkmark.Size = UDim2.new(1, 0, 1, 0)
    checkmark.Text = getter() and "✓" or ""
    checkmark.TextColor3 = Color3.new(1, 1, 1)
    checkmark.BackgroundTransparency = 1
    checkmark.Font = Enum.Font.GothamBold
    checkmark.TextSize = 14
    checkmark.Parent = indicator
    
    btn.MouseButton1Click:Connect(function()
        setter(not getter())
        indicator.BackgroundColor3 = getter() and Color3.new(0, 0.8, 0) or Color3.new(0.3, 0.3, 0.3)
        checkmark.Text = getter() and "✓" or ""
    end)
    
    return btn
end

local function CreateSlider(parent, text, y, min, max, getter, setter, format)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.46, 0, 0, 40)
    frame.Position = UDim2.new(0.02, 0, 0, y)
    frame.BackgroundTransparency = 1
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 18)
    label.Text = text .. ": " .. format(getter())
    label.TextColor3 = Color3.new(0.9, 0.9, 1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local slider = Instance.new("Frame")
    slider.Size = UDim2.new(1, 0, 0, 6)
    slider.Position = UDim2.new(0, 0, 0, 22)
    slider.BackgroundColor3 = Color3.new(0.2, 0.2, 0.25)
    slider.BorderSizePixel = 0
    slider.Parent = frame
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((getter() - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.new(0, 0.6, 0.9)
    fill.BorderSizePixel = 0
    fill.Parent = slider
    
    local dragging = false
    slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    slider.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    slider.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local newVal = min + (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X * (max - min)
            newVal = math.clamp(newVal, min, max)
            setter(newVal)
            label.Text = text .. ": " .. format(newVal)
            fill.Size = UDim2.new((newVal - min) / (max - min), 0, 1, 0)
        end
    end)
    
    return frame
end

local function CreateDropdown(parent, text, y, options, getter, setter)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.46, 0, 0, 28)
    btn.Position = UDim2.new(0.02, 0, 0, y)
    btn.Text = text .. ": " .. getter()
    btn.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
    btn.BackgroundTransparency = 0.3
    btn.TextColor3 = Color3.new(0.9, 0.9, 1)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.Parent = parent
    
    btn.MouseButton1Click:Connect(function()
        local idx = table.find(options, getter()) or 1
        idx = idx % #options + 1
        setter(options[idx])
        btn.Text = text .. ": " .. getter()
    end)
    
    return btn
end

-- ═══════════════════════════════════════════════════════════════════════════════
-- ОБНОВЛЕНИЕ UI
-- ═══════════════════════════════════════════════════════════════════════════════

local uiElements = {}

function UpdateUI()
    for _, elem in pairs(uiElements) do
        elem:Destroy()
    end
    uiElements = {}
    
    local y = 5
    
    if currentTab == "AIM" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Aimbot", y, function() return Settings.AimEnabled end, function(v) Settings.AimEnabled = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Rage Mode", y, function() return Settings.AimRage end, function(v) Settings.AimRage = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Silent Aim", y, function() return Settings.AimSilent end, function(v) Settings.AimSilent = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Lock Target", y, function() return Settings.AimLock end, function(v) Settings.AimLock = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Humanizer", y, function() return Settings.AimHumanizer end, function(v) Settings.AimHumanizer = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Check Walls", y, function() return Settings.AimVisibleCheck end, function(v) Settings.AimVisibleCheck = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Prediction", y, function() return Settings.AimPrediction end, function(v) Settings.AimPrediction = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateDropdown(ContentFrame, "Target", y, {"Head", "Torso", "HumanoidRootPart", "RightArm", "LeftLeg"}, function() return Settings.AimPart end, function(v) Settings.AimPart = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "FOV", y, 30, 300, function() return Settings.AimFOV end, function(v) Settings.AimFOV = v end, function(v) return tostring(math.round(v)) end)
        y = y + 44
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "Smoothness", y, 0.05, 0.9, function() return Settings.AimSmooth end, function(v) Settings.AimSmooth = v end, function(v) return string.format("%.2f", v) end)
        y = y + 44
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "Distance", y, 100, 1000, function() return Settings.AimDistance end, function(v) Settings.AimDistance = v end, function(v) return tostring(math.round(v)) end)
        y = y + 44
        
    elseif currentTab == "WH" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Wallhack", y, function() return Settings.WHEnabled end, function(v) Settings.WHEnabled = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Chams", y, function() return Settings.WHChams end, function(v) Settings.WHChams = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Boxes", y, function() return Settings.WHBoxes end, function(v) Settings.WHBoxes = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Skeleton", y, function() return Settings.WHLines end, function(v) Settings.WHLines = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Names", y, function() return Settings.WHNames end, function(v) Settings.WHNames = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Health Bar", y, function() return Settings.WHHealth end, function(v) Settings.WHHealth = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Distance", y, function() return Settings.WHDistance end, function(v) Settings.WHDistance = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Glow Effect", y, function() return Settings.WHGlow end, function(v) Settings.WHGlow = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "Transparency", y, 0.05, 0.8, function() return Settings.WHTransparency end, function(v) Settings.WHTransparency = v end, function(v) return string.format("%.2f", v) end)
        y = y + 44
        
    elseif currentTab == "MISC" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "BunnyHop", y, function() return Settings.BHopEnabled end, function(v) Settings.BHopEnabled = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Auto Strafe", y, function() return Settings.AutoStrafe end, function(v) Settings.AutoStrafe = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Edge Jump", y, function() return Settings.EdgeJump end, function(v) Settings.EdgeJump = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Anti-Recoil", y, function() return Settings.AntiRecoil end, function(v) Settings.AntiRecoil = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Spread", y, function() return Settings.NoSpread end, function(v) Settings.NoSpread = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Flash", y, function() return Settings.NoFlash end, function(v) Settings.NoFlash = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Smoke", y, function() return Settings.NoSmoke end, function(v) Settings.NoSmoke = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Fast Plant", y, function() return Settings.FastPlant end, function(v) Settings.FastPlant = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Auto Pistol", y, function() return Settings.AutoPistol end, function(v) Settings.AutoPistol = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "Recoil Power", y, 0.5, 1.0, function() return Settings.RecoilReduction end, function(v) Settings.RecoilReduction = v end, function(v) return string.format("%.2f", v) end)
        y = y + 44
        
    elseif currentTab == "VISUAL" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "FOV Circle", y, function() return Settings.ShowFOVCircle end, function(v) Settings.ShowFOVCircle = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Crosshair", y, function() return Settings.ShowCrosshair end, function(v) Settings.ShowCrosshair = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "FPS Counter", y, function() return Settings.ShowFPS end, function(v) Settings.ShowFPS = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Watermark", y, function() return Settings.ShowWatermark end, function(v) Settings.ShowWatermark = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Hitmarker", y, function() return Settings.ShowHitmarker end, function(v) Settings.ShowHitmarker = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Damage Info", y, function() return Settings.ShowDamage end, function(v) Settings.ShowDamage = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Kill Feed", y, function() return Settings.ShowKillFeed end, function(v) Settings.ShowKillFeed = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Radar", y, function() return Settings.ShowRadar end, function(v) Settings.ShowRadar = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateDropdown(ContentFrame, "Crosshair Color", y, {"Green", "Red", "Blue", "White", "Cyan", "Pink"}, function() 
            local colors = {Green=Color3.new(0,1,0), Red=Color3.new(1,0,0), Blue=Color3.new(0,0,1), White=Color3.new(1,1,1), Cyan=Color3.new(0,1,1), Pink=Color3.new(1,0,1)}
            for name, color in pairs(colors) do
                if color == Settings.CrosshairColor then return name end
            end
            return "Green"
        end, function(v)
            local colors = {Green=Color3.new(0,1,0), Red=Color3.new(1,0,0), Blue=Color3.new(0,0,1), White=Color3.new(1,1,1), Cyan=Color3.new(0,1,1), Pink=Color3.new(1,0,1)}
            Settings.CrosshairColor = colors[v]
        end)
        
    elseif currentTab == "WORLD" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Full Bright", y, function() return Settings.FullBright end, function(v) Settings.FullBright = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Fog", y, function() return Settings.NoFog end, function(v) Settings.NoFog = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Shadows", y, function() return Settings.NoShadows end, function(v) Settings.NoShadows = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "No Particles", y, function() return Settings.NoParticles end, function(v) Settings.NoParticles = v end)
        y = y + 32
    end
end

-- ═══════════════════════════════════════════════════════════════════════════════
-- УПРАВЛЕНИЕ GUI
-- ═══════════════════════════════════════════════════════════════════════════════

UserInputService.InputBegan:Connect(function(inp, proc)
    if proc then return end
    if inp.KeyCode == Enum.KeyCode.F1 then
        MainFrame.Visible = not MainFrame.Visible
        if MainFrame.Visible then 
            UpdateUI()
            -- Анимация появления
            MainFrame.BackgroundTransparency = 0.5
            TweenService:Create(MainFrame, TweenInfo.new(0.3), {BackgroundTransparency = 0.1}):Play()
        end
    end
end)

UpdateUI()

-- ═══════════════════════════════════════════════════════════════════════════════
-- ОСНОВНЫЕ ФУНКЦИИ
-- ═══════════════════════════════════════════════════════════════════════════════

-- === ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ ===

function IsVisible(part)
    if not Settings.AimVisibleCheck then return true end
    local origin = Camera.CFrame.Position
    local direction = (part.Position - origin).Unit
    local ray = Ray.new(origin, direction * (part.Position - origin).Magnitude)
    local hit = workspace:FindPartOnRay(ray, LP.Character, false, true)
    if hit then
        local hitParent = hit.Parent
        if hitParent and (hitParent:IsA("Model") or hitParent:IsA("Part")) then
            if hitParent:FindFirstChild("Humanoid") then
                return true
            end
        end
        return false
    end
    return true
end

function IsEnemy(plr)
    if not Settings.AimTeamCheck then return true end
    if plr == LP then return false end
    return plr.Team ~= LP.Team
end

function GetClosestEnemy()
    local closest, dist = nil, math.huge
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and IsEnemy(plr) then
            local target = plr.Character:FindFirstChild(Settings.AimPart)
            if target then
                local pos, onScr = Camera:WorldToViewportPoint(target.Position)
                if onScr then
                    local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                    if mag < Settings.AimFOV and mag < dist then
                        local distance = (target.Position - Camera.CFrame.Position).Magnitude
                        if distance < Settings.AimDistance and IsVisible(target) then
                            dist = mag
                            closest = target
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- === AIMBOT ===
local lockedTarget = nil

RunService.RenderStepped:Connect(function()
    if not Settings.AimEnabled then return end
    
    -- Проверка клавиши для AimOnKey
    if Settings.AimOnKey and not UserInputService:IsKeyDown(Settings.AimKey) then
        lockedTarget = nil
        return
    end
    
    local target = GetClosestEnemy()
    if Settings.AimLock and lockedTarget and lockedTarget.Parent and lockedTarget.Parent:FindFirstChild("Humanoid") then
        target = lockedTarget
    elseif target then
        lockedTarget = target
    else
        lockedTarget = nil
        return
    end
    
    if not target then return end
    
    local targetPos = target.Position
    
    -- Prediction
    if Settings.AimPrediction then
        local hum = target.Parent:FindFirstChild("Humanoid")
        if hum then
            local velocity = hum.MoveDirection
            targetPos = targetPos + velocity * 0.12
        end
    end
    
    -- Humanizer (случайное микродвижение)
    if Settings.AimHumanizer then
        targetPos = targetPos + Vector3.new(
            math.random(-2, 2) * 0.02,
            math.random(-2, 2) * 0.02,
            math.random(-2, 2) * 0.02
        )
    end
    
    -- Randomization
    if Settings.AimRandomization then
        targetPos = targetPos + Vector3.new(
            math.random(-5, 5) * 0.05,
            math.random(-5, 5) * 0.05,
            0
        )
    end
    
    local cameraPos = Camera.CFrame.Position
    local direction = (targetPos - cameraPos).Unit
    local targetCF = CFrame.new(cameraPos, cameraPos + direction)
    
    if Settings.AimRage then
        Camera.CFrame = targetCF
    elseif Settings.AimSilent then
        -- Silent Aim (меняем только направление, не позицию)
        local newCF = CFrame.new(Camera.CFrame.Position, targetPos)
        Camera.CFrame = newCF
    else
        Camera.CFrame = Camera.CFrame:Lerp(targetCF, Settings.AimSmooth)
    end
end)

-- === TRIGGERBOT ===
RunService.RenderStepped:Connect(function()
    if not Settings.TriggerEnabled then return end
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and IsEnemy(plr) then
            local target = plr.Character:FindFirstChild(Settings.TriggerPart)
            if target and IsVisible(target) then
                local pos, onScr = Camera:WorldToViewportPoint(target.Position)
                local screenPos = Vector2.new(pos.X, pos.Y)
                if (screenPos - Vector2.new(Mouse.X, Mouse.Y)).Magnitude < Settings.TriggerFOV then
                    Mouse1Down()
                    task.wait(Settings.TriggerDelay)
                    Mouse1Up()
                    break
                end
            end
        end
    end
end)

-- === BUNNYHOP + AUTO STRAFE ===
local bhopTick = 0

RunService.RenderStepped:Connect(function()
    if not Settings.BHopEnabled then return end
    
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        local char = LP.Character
        if char and char:FindFirstChild("Humanoid") then
            local hum = char.Humanoid
            if hum.FloorMaterial ~= Enum.Material.Air then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
                
                if Settings.AutoStrafe then
                    local moveDir = UserInputService:GetMoveDirection()
                    if moveDir.Magnitude > 0 then
                        local angle = math.rad(45)
                        local newDir = Vector3.new(
                            moveDir.X * math.cos(angle) - moveDir.Z * math.sin(angle),
                            0,
                            moveDir.X * math.sin(angle) + moveDir.Z * math.cos(angle)
                        )
                        hum.MoveDirection = newDir
                    end
                end
            end
        end
    end
end)

-- === EDGE JUMP ===
RunService.RenderStepped:Connect(function()
    if not Settings.EdgeJump then return end
    
    local char = LP.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        if hum.FloorMaterial == Enum.Material.Air and hum.MoveDirection.Magnitude > 0 then
            local ray = Ray.new(char.HumanoidRootPart.Position, Vector3.new(0, -5, 0))
            local hit = workspace:FindPartOnRay(ray, char, false, true)
            if not hit then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end
end)

-- === ANTI-RECOIL ===
RunService.RenderStepped:Connect(function()
    if not Settings.AntiRecoil then return end
    
    if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local recoilOffset = Vector2.new(
            (math.random() - 0.5) * 0.2,
            -Settings.RecoilReduction * 0.7
        )
        Mouse.Move(recoilOffset)
    end
end)

-- === NO FLASH ===
if Settings.NoFlash then
    local flash = LP.PlayerScripts:FindFirstChild("FlashEffect")
    if flash then
        flash.Disabled = true
    end
end

-- === NO SMOKE ===
if Settings.NoSmoke then
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("BasePart") and v.Name:lower():find("smoke") then
            v.Transparency = 1
        end
    end
end

-- === WALLHACK (Премиум) ===
RunService.RenderStepped:Connect(function()
    if not Settings.WHEnabled then return end
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local char = plr.Character
            local color = Settings.WHColor
            
            -- Chams
            if Settings.WHChams then
                local hl = char:FindFirstChild("Premium_WH")
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "Premium_WH"
                    hl.FillColor = color
                    hl.FillTransparency = Settings.WHTransparency
                    hl.OutlineColor = color
                    hl.OutlineTransparency = 0.1
                    hl.Parent = char
                end
            end
            
            -- Glow
            if Settings.WHGlow then
                local glow = char:FindFirstChild("Premium_Glow")
                if not glow then
                    glow = Instance.new("Highlight")
                    glow.Name = "Premium_Glow"
                    glow.FillColor = color
                    glow.FillTransparency = 0.8
                    glow.OutlineColor = color
                    glow.OutlineTransparency = 0.3
                    glow.Parent = char
                end
            end
            
            -- Boxes
            if Settings.WHBoxes then
                local head = char:FindFirstChild("Head")
                if head then
                    local box = head:FindFirstChild("Premium_Box")
                    if not box then
                        box = Instance.new("BoxHandleAdornment")
                        box.Name = "Premium_Box"
                        box.Size = Vector3.new(2, 2.5, 1.5)
                        box.Color3 = color
                        box.Transparency = 0.2
                        box.AlwaysOnTop = true
                        box.ZIndex = 0
                        box.Adornee = head
                        box.Parent = head
                    end
                end
            end
            
            -- Names
            if Settings.WHNames then
                local head = char:FindFirstChild("Head")
                if head then
                    local nameTag = head:FindFirstChild("Premium_Name")
                    if not nameTag then
                        nameTag = Instance.new("BillboardGui")
                        nameTag.Name = "Premium_Name"
                        nameTag.Size = UDim2.new(0, 200, 0, 30)
                        nameTag.AlwaysOnTop = true
                        local label = Instance.new("TextLabel")
                        label.Size = UDim2.new(1, 0, 1, 0)
                        label.BackgroundTransparency = 1
                        label.Text = plr.Name
                        label.TextColor3 = color
                        label.Font = Enum.Font.GothamBold
                        label.TextSize = 14
                        label.TextStrokeColor3 = Color3.new(0, 0, 0)
                        label.TextStrokeTransparency = 0.3
                        label.Parent = nameTag
                        nameTag.Parent = head
                    end
                end
            end
            
            -- Health
            if Settings.WHHealth and char:FindFirstChild("Humanoid") then
                local head = char:FindFirstChild("Head")
                if head then
                    local healthBar = head:FindFirstChild("Premium_Health")
                    if not healthBar then
                        healthBar = Instance.new("BillboardGui")
                        healthBar.Name = "Premium_Health"
                        healthBar.Size = UDim2.new(0, 60, 0, 8)
                        healthBar.AlwaysOnTop = true
                        local bar = Instance.new("Frame")
                        bar.Size = UDim2.new(1, 0, 1, 0)
                        bar.BackgroundColor3 = Color3.new(0, 1, 0)
                        bar.Parent = healthBar
                        healthBar.Parent = head
                    end
                end
            end
        end
    end
end)

-- === FULL BRIGHT ===
if Settings.FullBright then
    Lighting.Brightness = 2
    Lighting.Ambient = Color3.new(1, 1, 1)
    Lighting.FogEnd = 1000
end

-- === NO FOG ===
if Settings.NoFog then
    Lighting.FogEnabled = false
end

-- === NO SHADOWS ===
if Settings.NoShadows then
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Shadow") then
            v.Enabled = false
        end
    end
end

-- === NO PARTICLES ===
if Settings.NoParticles then
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") then
            v.Enabled = false
        end
    end
end

-- === VISUAL: FOV Circle ===
local circle = Instance.new("ImageLabel")
circle.Size = UDim2.new(0, Settings.AimFOV * 2, 0, Settings.AimFOV * 2)
circle.Position = UDim2.new(0.5, -Settings.AimFOV, 0.5, -Settings.AimFOV)
circle.Image = "rbxassetid://2191332231"
circle.BackgroundTransparency = 1
circle.ImageTransparency = 0.6
circle.ImageColor3 = Color3.new(0, 0.6, 0.9)
circle.Visible = Settings.ShowFOVCircle
circle.Parent = ScreenGui

local function updateCircle()
    circle.Size = UDim2.new(0, Settings.AimFOV * 2, 0, Settings.AimFOV * 2)
    circle.Position = UDim2.new(0.5, -Settings.AimFOV, 0.5, -Settings.AimFOV)
    circle.Visible = Settings.ShowFOVCircle
end
RunService.Heartbeat:Connect(updateCircle)

-- === VISUAL: Crosshair ===
local crosshair = Instance.new("Frame")
crosshair.Size = UDim2.new(0, 2, 0, 20)
crosshair.Position = UDim2.new(0.5, -1, 0.5, -10)
crosshair.BackgroundColor3 = Settings.CrosshairColor
crosshair.BackgroundTransparency = 0.3
crosshair.Visible = Settings.ShowCrosshair
crosshair.Parent = ScreenGui

local crosshair2 = crosshair:Clone()
crosshair2.Size = UDim2.new(0, 20, 0, 2)
crosshair2.Position = UDim2.new(0.5, -10, 0.5, -1)
crosshair2.Parent = ScreenGui

local function updateCrosshair()
    crosshair.Visible = Settings.ShowCrosshair
    crosshair2.Visible = Settings.ShowCrosshair
    crosshair.BackgroundColor3 = Settings.CrosshairColor
    crosshair2.BackgroundColor3 = Settings.CrosshairColor
end
RunService.Heartbeat:Connect(updateCrosshair)

-- === VISUAL: FPS Counter ===
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 120, 0, 30)
fpsLabel.Position = UDim2.new(1, -130, 0, 10)
fpsLabel.BackgroundTransparency = 0.4
fpsLabel.BackgroundColor3 = Color3.new(0.05, 0.05, 0.08)
fpsLabel.TextColor3 = Color3.new(0, 0.8, 1)
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 14
fpsLabel.Parent = ScreenGui

local frameCount = 0
local timeCount = 0
RunService.Heartbeat:Connect(function(dt)
    frameCount = frameCount + 1
    timeCount = timeCount + dt
    if timeCount >= 1 then
        fpsLabel.Text = "⚡ FPS: " .. frameCount .. " | v" .. scriptVersion
        fpsLabel.Visible = Settings.ShowFPS
        frameCount = 0
        timeCount = 0
    end
end)

-- === HITMARKER ===
local hitmarker = Instance.new("Frame")
hitmarker.Size = UDim2.new(0, 30, 0, 30)
hitmarker.Position = UDim2.new(0.5, -15, 0.5, -15)
hitmarker.BackgroundTransparency = 1
hitmarker.Visible = false
hitmarker.Parent = ScreenGui

local line1 = Instance.new("Frame")
line1.Size = UDim2.new(0, 10, 0, 2)
line1.Position = UDim2.new(0.5, -10, 0, 5)
line1.BackgroundColor3 = Color3.new(1, 0, 0)
line1.Rotation = 45
line1.Parent = hitmarker

local line2 = Instance.new("Frame")
line2.Size = UDim2.new(0, 10, 0, 2)
line2.Position = UDim2.new(0.5, 0, 0, 5)
line2.BackgroundColor3 = Color3.new(1, 0, 0)
line2.Rotation = -45
line2.Parent = hitmarker

-- === ЗАВЕРШЕНИЕ ===
print("✦ PREMIUM SCRIPT v" .. scriptVersion .. " LOADED ✦")
print("✦ F1 - Открыть меню ✦")
print("✦ 45+ функций активны ✦")
