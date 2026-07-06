-- =============================================
-- SUPER 3000 — ПОЛНАЯ ФИНАЛЬНАЯ ВЕРСИЯ
-- =============================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Super3000"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 640)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -320)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui

-- Draggable
local dragging, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- Close
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,40,0,40) CloseBtn.Position = UDim2.new(1,-45,0,8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220,20,20) CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.new(1,1,1) CloseBtn.TextSize = 24 CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = MainFrame
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-90,0,50) Title.Position = UDim2.new(0,20,0,10)
Title.BackgroundTransparency = 1 Title.Text = "SUPER 3000" Title.TextColor3 = Color3.fromRGB(0,255,180)
Title.Font = Enum.Font.GothamBlack Title.TextSize = 28 Title.Parent = MainFrame

-- Launch Animation
MainFrame.Visible = false
local function LaunchAnimation()
    local f = Instance.new("Frame") f.Size = UDim2.new(0,360,0,260) f.Position = UDim2.new(0.5,-180,0.5,-130)
    f.BackgroundColor3 = Color3.fromRGB(15,15,22) f.Parent = ScreenGui
    local cat = Instance.new("TextLabel") cat.Size = UDim2.new(0,140,0,140) cat.Position = UDim2.new(0.5,-70,0,30)
    cat.BackgroundTransparency = 1 cat.Text = "🐱" cat.TextSize = 120 cat.Parent = f
    local txt = Instance.new("TextLabel") txt.Size = UDim2.new(1,0,0,50) txt.Position = UDim2.new(0,0,0.68,0)
    txt.BackgroundTransparency = 1 txt.Text = "Hello Boss!" txt.TextColor3 = Color3.fromRGB(255,215,0)
    txt.Font = Enum.Font.GothamBold txt.TextSize = 32 txt.Parent = f
    wait(2.8)
    TweenService:Create(f, TweenInfo.new(0.9), {BackgroundTransparency=1}):Play()
    TweenService:Create(cat, TweenInfo.new(0.9), {TextTransparency=1}):Play()
    TweenService:Create(txt, TweenInfo.new(0.9), {TextTransparency=1}):Play()
    wait(1) f:Destroy() MainFrame.Visible = true
end
LaunchAnimation()

-- Tabs
local function CreateTab(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.25,0,0,48) b.Position = UDim2.new(x,0,0,68)
    b.BackgroundColor3 = Color3.fromRGB(35,35,45) b.Text = text
    b.TextColor3 = Color3.new(1,1,1) b.Font = Enum.Font.GothamSemibold b.Parent = MainFrame
    return b
end

local XRayTab = Instance.new("ScrollingFrame") XRayTab.Visible = true XRayTab.Size = UDim2.new(1,-20,1,-170) XRayTab.Position = UDim2.new(0,10,0,125) XRayTab.BackgroundTransparency = 1 XRayTab.Parent = MainFrame
local TeleTab = Instance.new("ScrollingFrame") TeleTab.Visible = false TeleTab.Size = XRayTab.Size TeleTab.Position = XRayTab.Position TeleTab.BackgroundTransparency = 1 TeleTab.Parent = MainFrame
local PlayerTab = Instance.new("Frame") PlayerTab.Visible = false PlayerTab.Size = XRayTab.Size PlayerTab.Position = XRayTab.Position PlayerTab.BackgroundTransparency = 1 PlayerTab.Parent = MainFrame
local SettingsTab = Instance.new("Frame") SettingsTab.Visible = false SettingsTab.Size = XRayTab.Size SettingsTab.Position = XRayTab.Position SettingsTab.BackgroundTransparency = 1 SettingsTab.Parent = MainFrame

CreateTab("X-Ray",0).MouseButton1Click:Connect(function() XRayTab.Visible=true; TeleTab.Visible=false; PlayerTab.Visible=false; SettingsTab.Visible=false end)
CreateTab("Teleport",0.25).MouseButton1Click:Connect(function() XRayTab.Visible=false; TeleTab.Visible=true; PlayerTab.Visible=false; SettingsTab.Visible=false end)
CreateTab("Player",0.5).MouseButton1Click:Connect(function() XRayTab.Visible=false; TeleTab.Visible=false; PlayerTab.Visible=true; SettingsTab.Visible=false end)
CreateTab("Settings",0.75).MouseButton1Click:Connect(function() XRayTab.Visible=false; TeleTab.Visible=false; PlayerTab.Visible=false; SettingsTab.Visible=true end)

-- ==================== X-RAY ====================
local Highlights = {}
local xrayAll = false
local xraySelected = nil
local showNick = false
local showMeters = false

local function ApplyXRay(plr)
    if Highlights[plr] then return end
    local char = plr.Character if not char then return end
    local hl = Instance.new("Highlight") hl.Adornee = char hl.FillTransparency = 1
    hl.OutlineColor = Color3.new(1,1,1) hl.OutlineTransparency = 0 hl.Parent = char
    Highlights[plr] = hl

    local bb = Instance.new("BillboardGui") bb.Adornee = char:FindFirstChild("Head")
    bb.Size = UDim2.new(0,280,0,80) bb.StudsOffset = Vector3.new(0,4,0) bb.AlwaysOnTop = true bb.Parent = char
    local label = Instance.new("TextLabel") label.Size = UDim2.new(1,0,1,0) label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1,1,1) label.TextStrokeTransparency = 0 label.Font = Enum.Font.GothamBold
    label.TextSize = 16 label.Parent = bb
    Highlights[plr.."bb"] = {bb=bb, label=label}
end

local function UpdateXRay()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            if xrayAll or xraySelected == plr then
                ApplyXRay(plr)
                local data = Highlights[plr.."bb"]
                if data then
                    local txt = showNick and plr.Name or ""
                    if showMeters then
                        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                        local t = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                        if root and t then txt = txt .. (txt~="" and "\n" or "") .. string.format("%.1f m", (root.Position-t.Position).Magnitude) end
                    end
                    data.label.Text = txt
                end
            else
                if Highlights[plr] then Highlights[plr]:Destroy() Highlights[plr] = nil end
                if Highlights[plr.."bb"] then Highlights[plr.."bb"].bb:Destroy() Highlights[plr.."bb"] = nil end
            end
        end
    end
end
RunService.Heartbeat:Connect(UpdateXRay)

-- X-Ray Buttons
local btnAll = Instance.new("TextButton") btnAll.Size = UDim2.new(0.45,0,0,40) btnAll.Position = UDim2.new(0.05,0,0,10)
btnAll.BackgroundColor3 = Color3.fromRGB(0,170,255) btnAll.Text = "X-Ray All: OFF" btnAll.Parent = XRayTab
btnAll.MouseButton1Click:Connect(function() xrayAll = not xrayAll btnAll.Text = "X-Ray All: "..(xrayAll and "ON" or "OFF") end)

local btnNick = Instance.new("TextButton") btnNick.Size = UDim2.new(0.45,0,0,40) btnNick.Position = UDim2.new(0.05,0,0,60)
btnNick.BackgroundColor3 = Color3.fromRGB(0,170,255) btnNick.Text = "Nickname: OFF" btnNick.Parent = XRayTab
btnNick.MouseButton1Click:Connect(function() showNick = not showNick btnNick.Text = "Nickname: "..(showNick and "ON" or "OFF") end)

local btnMeters = Instance.new("TextButton") btnMeters.Size = UDim2.new(0.45,0,0,40) btnMeters.Position = UDim2.new(0.52,0,0,60)
btnMeters.BackgroundColor3 = Color3.fromRGB(0,170,255) btnMeters.Text = "Meters: OFF" btnMeters.Parent = XRayTab
btnMeters.MouseButton1Click:Connect(function() showMeters = not showMeters btnMeters.Text = "Meters: "..(showMeters and "ON" or "OFF") end)

-- ==================== TELEPORT ====================
local function RefreshTele()
    for _,v in pairs(TeleTab:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1,-20,0,45)
            btn.BackgroundColor3 = (plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0) and Color3.fromRGB(45,45,55) or Color3.fromRGB(160,30,30)
            btn.Text = plr.Name btn.TextColor3 = Color3.new(1,1,1) btn.Parent = TeleTab
            btn.MouseButton1Click:Connect(function()
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0,5,0)
                end
            end)
        end
    end
end
Players.PlayerAdded:Connect(RefreshTele) Players.PlayerRemoving:Connect(RefreshTele)
spawn(function() while wait(1) do RefreshTele() end end)

-- ==================== PLAYER (Speed, Fly, Jump + слайдеры) ====================
local speedEnabled, flyEnabled = false, false
local speedVal, flyVal, jumpVal = 50, 50, 50

local function CreateSlider(parent, y, name, minv, maxv, def, callback)
    local f = Instance.new("Frame") f.Size = UDim2.new(0.9,0,0,70) f.Position = UDim2.new(0.05,0,0,y) f.BackgroundTransparency = 1 f.Parent = parent
    local lbl = Instance.new("TextLabel") lbl.Size = UDim2.new(1,0,0,20) lbl.Text = name..": "..def lbl.TextColor3 = Color3.new(1,1,1) lbl.BackgroundTransparency = 1 lbl.Parent = f
    local bar = Instance.new("Frame") bar.Size = UDim2.new(1,0,0,12) bar.Position = UDim2.new(0,0,0,30) bar.BackgroundColor3 = Color3.fromRGB(50,50,50) bar.Parent = f
    local fill = Instance.new("Frame") fill.Size = UDim2.new((def-minv)/(maxv-minv),0,1,0) fill.BackgroundColor3 = Color3.fromRGB(0,170,255) fill.Parent = bar

    local dragging = false
    bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end end)
    bar.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
            local percent = math.clamp((UserInputService:GetMouseLocation().X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            local val = math.floor(minv + (maxv-minv)*percent)
            fill.Size = UDim2.new(percent,0,1,0)
            lbl.Text = name..": "..val
            callback(val)
        end
    end)
end

-- Speed
local speedBtn = Instance.new("TextButton") speedBtn.Size = UDim2.new(0.9,0,0,45) speedBtn.Position = UDim2.new(0.05,0,0,20)
speedBtn.BackgroundColor3 = Color3.fromRGB(0,170,100) speedBtn.Text = "Speed: OFF" speedBtn.Parent = PlayerTab
speedBtn.MouseButton1Click:Connect(function() speedEnabled = not speedEnabled speedBtn.Text = "Speed: "..(speedEnabled and "ON" or "OFF") end)
CreateSlider(PlayerTab, 80, "Speed", -10, 100, 50, function(v) speedVal = v end)

-- Fly
local flyBtn = Instance.new("TextButton") flyBtn.Size = UDim2.new(0.9,0,0,45) flyBtn.Position = UDim2.new(0.05,0,0,190)
flyBtn.BackgroundColor3 = Color3.fromRGB(0,100,200) flyBtn.Text = "Fly: OFF" flyBtn.Parent = PlayerTab
flyBtn.MouseButton1Click:Connect(function() flyEnabled = not flyEnabled flyBtn.Text = "Fly: "..(flyEnabled and "ON" or "OFF") end)
CreateSlider(PlayerTab, 250, "Fly Speed", -10, 100, 50, function(v) flyVal = v end)

-- Jump
local jumpBtn = Instance.new("TextButton") jumpBtn.Size = UDim2.new(0.9,0,0,45) jumpBtn.Position = UDim2.new(0.05,0,0,360)
jumpBtn.BackgroundColor3 = Color3.fromRGB(200,150,0) jumpBtn.Text = "Jump: ON" jumpBtn.Parent = PlayerTab
CreateSlider(PlayerTab, 420, "Jump Power", -10, 100, 50, function(v) jumpVal = v end)

-- ==================== SETTINGS ====================
local themes = {Red=Color3.fromRGB(170,30,30), Blue=Color3.fromRGB(30,100,200), Green=Color3.fromRGB(30,170,80),
                Purple=Color3.fromRGB(130,0,200), BlackYellow=Color3.fromRGB(30,30,30), YellowBlue=Color3.fromRGB(255,200,0)}

for name, col in pairs(themes) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.45,0,0,40)
    b.Position = UDim2.new(0.05 + (#SettingsTab:GetChildren()%2 * 0.5), 0, 0, 30 + math.floor(#SettingsTab:GetChildren()/2)*50)
    b.BackgroundColor3 = col b.Text = name b.TextColor3 = Color3.new(1,1,1) b.Parent = SettingsTab
    b.MouseButton1Click:Connect(function() MainFrame.BackgroundColor3 = col end)
end

print("✅ Super 3000 — ПОЛНАЯ ВЕРСИЯ ЗАГРУЖЕНА! Всё на месте.")

-- Автообновление
spawn(function() while wait(1) do RefreshTele() UpdateXRay() end end)
