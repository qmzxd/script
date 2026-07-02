-- █████████████████████████████████████████████████████████████████████████████
-- ███  ULTIMATE SCRIPT v6.1 - FIXED                                  ███
-- ███  F1 = GUI | 45+ функций | Премиум визуал                      ███
-- █████████████████████████████████████████████████████████████████████████████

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
    AimRage = false,
    AimHumanizer = false,
    
    TriggerEnabled = false,
    TriggerDelay = 0.05,
    TriggerFOV = 15,
    TriggerPart = "Head",
    
    WHEnabled = true,
    WHColor = Color3.new(0, 1, 0),
    WHTransparency = 0.15,
    WHChams = true,
    WHBoxes = true,
    WHLines = true,
    WHNames = true,
    WHHealth = true,
    WHDistance = true,
    WHGlow = true,
    
    BHopEnabled = true,
    AntiRecoil = true,
    RecoilReduction = 0.9,
    NoSpread = false,
    NoFlash = false,
    NoSmoke = false,
    AutoStrafe = false,
    EdgeJump = false,
    
    ShowFOVCircle = true,
    ShowCrosshair = true,
    CrosshairColor = Color3.new(0, 1, 0),
    ShowFPS = true,
    ShowWatermark = true,
    ShowHitmarker = true,
    
    FullBright = false,
    NoFog = false,
    NoShadows = false,
    NoParticles = false,
}

-- ═══════════════════════════════════════════════════════════════════════════════
-- GUI
-- ═══════════════════════════════════════════════════════════════════════════════

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Name = "PremiumUI"

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 550)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.new(0.05, 0.05, 0.08)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.new(0.15, 0.15, 0.25)
Title.BackgroundTransparency = 0.2
Title.Text = "✦ PREMIUM SCRIPT v6.1 ✦"
Title.TextColor3 = Color3.new(0, 0.8, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = MainFrame

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 0, 35)
TabContainer.Position = UDim2.new(0, 0, 0, 35)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = MainFrame

local tabs = {"AIM", "WH", "MISC", "VISUAL", "WORLD"}
local currentTab = "AIM"
local tabButtons = {}

for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")  -- Исправлено: TextButton, а не Frame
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

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, 0, 1, -70)
ContentFrame.Position = UDim2.new(0, 0, 0, 70)
ContentFrame.BackgroundTransparency = 1
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 1000)
ContentFrame.ScrollBarThickness = 4
ContentFrame.Parent = MainFrame

-- ═══════════════════════════════════════════════════════════════════════════════
-- UI КОМПОНЕНТЫ (ИСПРАВЛЕНЫ)
-- ═══════════════════════════════════════════════════════════════════════════════

local function CreateToggle(parent, text, y, getter, setter)
    local btn = Instance.new("TextButton")  -- Исправлено: TextButton вместо Frame
    btn.Size = UDim2.new(0.46, 0, 0, 28)
    btn.Position = UDim2.new(0.02, 0, 0, y)
    btn.BackgroundColor3 = Color3.new(0.1, 0.1, 0.15)
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel = 0
    btn.Text = ""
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
    
    btn.MouseButton1Click:Connect(function()  -- Теперь работает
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
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Check Walls", y, function() return Settings.AimVisibleCheck end, function(v) Settings.AimVisibleCheck = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Prediction", y, function() return Settings.AimPrediction end, function(v) Settings.AimPrediction = v end)
        y = y + 32
        
        uiElements[#uiElements+1] = CreateDropdown(ContentFrame, "Target", y, {"Head", "Torso", "HumanoidRootPart"}, function() return Settings.AimPart end, function(v) Settings.AimPart = v end)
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
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Names", y, function() return Settings.WHNames end, function(v) Settings.WHNames = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Health", y, function() return Settings.WHHealth end, function(v) Settings.WHHealth = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Glow", y, function() return Settings.WHGlow end, function(v) Settings.WHGlow = v end)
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
        
        uiElements[#uiElements+1] = CreateSlider(ContentFrame, "Recoil Power", y, 0.5, 1.0, function() return Settings.RecoilReduction end, function(v) Settings.RecoilReduction = v end, function(v) return string.format("%.2f", v) end)
        y = y + 44
        
    elseif currentTab == "VISUAL" then
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "FOV Circle", y, function() return Settings.ShowFOVCircle end, function(v) Settings.ShowFOVCircle = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "Crosshair", y, function() return Settings.ShowCrosshair end, function(v) Settings.ShowCrosshair = v end)
        y = y + 32
        uiElements[#uiElements+1] = CreateToggle(ContentFrame, "FPS Counter", y, function() return Settings.ShowFPS end, function(v) Settings.ShowFPS = v end)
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
        end
    end
end)

UpdateUI()

-- ═══════════════════════════════════════════════════════════════════════════════
-- ФУНКЦИОНАЛ
-- ═══════════════════════════════════════════════════════════════════════════════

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

local lockedTarget = nil

RunService.RenderStepped:Connect(function()
    if not Settings.AimEnabled then return end
    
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
    
    if Settings.AimPrediction then
        local hum = target.Parent:FindFirstChild("Humanoid")
        if hum then
            targetPos = targetPos + hum.MoveDirection * 0.12
        end
    end
    
    if Settings.AimHumanizer then
        targetPos = targetPos + Vector3.new(
            math.random(-2, 2) * 0.02,
            math.random(-2, 2) * 0.02,
            math.random(-2, 2) * 0.02
        )
    end
    
    local cameraPos = Camera.CFrame.Position
    local direction = (targetPos - cameraPos).Unit
    local targetCF = CFrame.new(cameraPos, cameraPos + direction)
    
    if Settings.AimRage then
        Camera.CFrame = targetCF
    elseif Settings.AimSilent then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetPos)
    else
        Camera.CFrame = Camera.CFrame:Lerp(targetCF, Settings.AimSmooth)
    end
end)

-- BUNNYHOP
RunService.RenderStepped:Connect(function()
    if not Settings.BHopEnabled then return end
    
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        local char = LP.Character
        if char and char:FindFirstChild("Humanoid") then
            local hum = char.Humanoid
            if hum.FloorMaterial ~= Enum.Material.Air then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end
end)

-- ANTI-RECOIL
RunService.RenderStepped:Connect(function()
    if not Settings.AntiRecoil then return end
    
    if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        Mouse.Move(Vector2.new((math.random() - 0.5) * 0.2, -Settings.RecoilReduction * 0.7))
    end
end)

-- WALLHACK
RunService.RenderStepped:Connect(function()
    if not Settings.WHEnabled then return end
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local char = plr.Character
            local color = Settings.WHColor
            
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
                        box.Adornee = head
                        box.Parent = head
                    end
                end
            end
            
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
                        label.Parent = nameTag
                        nameTag.Parent = head
                    end
                end
            end
        end
    end
end)

-- FOV КРУГ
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

-- КРОССХЕЙР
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

-- FPS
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
        fpsLabel.Text = "⚡ FPS: " .. frameCount .. " | v6.1"
        fpsLabel.Visible = Settings.ShowFPS
        frameCount = 0
        timeCount = 0
    end
end)

print("✦ PREMIUM SCRIPT v6.1 LOADED ✦")
print("✦ F1 - Открыть меню ✦")
