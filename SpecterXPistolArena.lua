local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
for _, v in pairs(PlayerGui:GetChildren()) do
    if v.Name == "SpecterXPA" then v:Destroy() end
end

-- GUI Init
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SpecterXPA"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

-- Key System Configuration
local CorrectKey = "57450894362176735-beta"
local KeyLink = "https://loot-link.com/s?jNgcxhwz"

-- ==================
-- KEY SYSTEM GUI (FIXED)
-- ==================
local KeyFrame = Instance.new("Frame")
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 320, 0, 220)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
KeyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
KeyFrame.BorderSizePixel = 0
KeyFrame.ZIndex = 20
KeyFrame.Active = true
KeyFrame.Parent = ScreenGui
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 14)

local KeyTopBar = Instance.new("Frame")
KeyTopBar.Name = "KeyTopBar"
KeyTopBar.Size = UDim2.new(1, 0, 0, 42)
KeyTopBar.BackgroundColor3 = Color3.fromRGB(30, 15, 15)
KeyTopBar.BorderSizePixel = 0
KeyTopBar.ZIndex = 21
KeyTopBar.Parent = KeyFrame
Instance.new("UICorner", KeyTopBar).CornerRadius = UDim.new(0, 14)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 1, 0)
KeyTitle.Position = UDim2.new(0, 12, 0, 0)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "SPECTER X • Key System"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 13
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
KeyTitle.ZIndex = 22
KeyTitle.Parent = KeyTopBar

-- Key Dragging
local kDrag, kDragStart, kStartPos
KeyTopBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        kDrag = true kDragStart = i.Position kStartPos = KeyFrame.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then kDrag = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if kDrag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - kDragStart
        KeyFrame.Position = UDim2.new(kStartPos.X.Scale, kStartPos.X.Offset + d.X, kStartPos.Y.Scale, kStartPos.Y.Offset + d.Y)
    end
end)

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0.9, 0, 0, 40)
TextBox.Position = UDim2.new(0.05, 0, 0, 60)
TextBox.BackgroundColor3 = Color3.fromRGB(25, 20, 20)
TextBox.Text = ""
TextBox.PlaceholderText = "Enter Key Here..."
TextBox.PlaceholderColor3 = Color3.fromRGB(150, 120, 120)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.Font = Enum.Font.GothamMedium
TextBox.TextSize = 13
TextBox.ZIndex = 22
TextBox.Parent = KeyFrame
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 8)

local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(0.9, 0, 0, 25)
StatusLbl.Position = UDim2.new(0.05, 0, 0, 110)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "Please verify your key to continue."
StatusLbl.TextColor3 = Color3.fromRGB(180, 160, 160)
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.TextSize = 12
StatusLbl.ZIndex = 22
StatusLbl.Parent = KeyFrame

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0.42, 0, 0, 40)
CheckBtn.Position = UDim2.new(0.05, 0, 0, 150)
CheckBtn.BackgroundColor3 = Color3.fromRGB(50, 20, 20)
CheckBtn.Text = "Check Key"
CheckBtn.TextColor3 = Color3.fromRGB(255, 210, 210)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 13
CheckBtn.ZIndex = 22
CheckBtn.Parent = KeyFrame
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 8)

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0.42, 0, 0, 40)
GetKeyBtn.Position = UDim2.new(0.53, 0, 0, 150)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
GetKeyBtn.Text = "Get Key (Copy)"
GetKeyBtn.TextColor3 = Color3.fromRGB(210, 210, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 12
GetKeyBtn.ZIndex = 22
GetKeyBtn.Parent = KeyFrame
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 8)

GetKeyBtn.MouseButton1Click:Connect(function()
    setclipboard(KeyLink)
    StatusLbl.Text = "Link copied to clipboard!"
    StatusLbl.TextColor3 = Color3.fromRGB(100, 200, 255)
end)

-- ==================
-- MAIN CHEAT GUI
-- ==================
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 56, 0, 56)
ToggleBtn.Position = UDim2.new(1, -70, 1, -80)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleBtn.Text = "SX"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 14
ToggleBtn.ZIndex = 10
ToggleBtn.Visible = false
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 28)

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 400)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.ZIndex = 5
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 46)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 10, 10)
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 6
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(0.75, 0, 1, 0)
TitleLbl.Position = UDim2.new(0, 12, 0, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "SPECTER X • Fixed Edition"
TitleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.TextSize = 13
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
TitleLbl.ZIndex = 6
TitleLbl.Parent = TopBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -38, 0.5, -16)
CloseBtn.BackgroundColor3 = Color3.fromRGB(60, 10, 10)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 150, 150)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.ZIndex = 7
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- Key Verification Trigger
CheckBtn.MouseButton1Click:Connect(function()
    if TextBox.Text == CorrectKey then
        StatusLbl.Text = "Access Granted! Loading..."
        StatusLbl.TextColor3 = Color3.fromRGB(100, 255, 100)
        task.wait(1)
        KeyFrame:Destroy()
        ToggleBtn.Visible = true
        MainFrame.Visible = true
    else
        StatusLbl.Text = "Invalid Key! Try again."
        StatusLbl.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

-- Menu Dragging System
local mDrag, mDragStart, mStartPos
TopBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        mDrag = true mDragStart = i.Position mStartPos = MainFrame.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then mDrag = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if mDrag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - mDragStart
        MainFrame.Position = UDim2.new(mStartPos.X.Scale, mStartPos.X.Offset + d.X, mStartPos.Y.Scale, mStartPos.Y.Offset + d.Y)
    end
end)

-- Scroll Container
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -12, 1, -52)
ScrollFrame.Position = UDim2.new(0, 6, 0, 48)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 50, 50)
ScrollFrame.ZIndex = 5
ScrollFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 5)
ListLayout.Parent = ScrollFrame
ListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 10)
end)

-- Toggle Button Dragging & Clicking System
local tbMoved, tbDragging, tbDragStart, tbStartPos
ToggleBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        tbDragging = true tbMoved = false tbDragStart = i.Position tbStartPos = ToggleBtn.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then tbDragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if tbDragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - tbDragStart
        if math.abs(d.X) > 5 or math.abs(d.Y) > 5 then tbMoved = true end
        ToggleBtn.Position = UDim2.new(tbStartPos.X.Scale, tbStartPos.X.Offset + d.X, tbStartPos.Y.Scale, tbStartPos.Y.Offset + d.Y)
    end
end)
ToggleBtn.MouseButton1Click:Connect(function()
    if tbMoved then tbMoved = false return end
    MainFrame.Visible = not MainFrame.Visible
    ToggleBtn.BackgroundColor3 = MainFrame.Visible and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
end)

-- UI Creator Helpers
local function MakeLabel(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = "  " .. text
    l.TextColor3 = Color3.fromRGB(220, 60, 60)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.ZIndex = 6
    l.Parent = ScrollFrame
end

local function MakeToggle(text, cb)
    local state = false
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 42)
    Btn.BackgroundColor3 = Color3.fromRGB(18, 12, 12)
    Btn.Text = ""
    Btn.ZIndex = 6
    Btn.Parent = ScrollFrame
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 10)

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.75, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 12, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = text
    Lbl.TextColor3 = Color3.fromRGB(220, 180, 180)
    Lbl.Font = Enum.Font.GothamMedium
    Lbl.TextSize = 13
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.ZIndex = 7
    Lbl.Parent = Btn

    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 14, 0, 14)
    Dot.Position = UDim2.new(1, -26, 0.5, -7)
    Dot.BackgroundColor3 = Color3.fromRGB(70, 30, 30)
    Dot.ZIndex = 7
    Dot.Parent = Btn
    Instance.new("UICorner", Dot).CornerRadius = UDim.new(0, 7)

    Btn.MouseButton1Click:Connect(function()
        state = not state
        cb(state)
        Dot.BackgroundColor3 = state and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(70, 30, 30)
        Btn.BackgroundColor3 = state and Color3.fromRGB(30, 10, 10) or Color3.fromRGB(18, 12, 12)
        Lbl.TextColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 180, 180)
    end)
end

local function getHum() local c = LocalPlayer.Character return c and c:FindFirstChild("Humanoid") end

-- ==================
-- COMBAT
-- ==================
MakeLabel("🎯 COMBAT")

local aimbotActive = false
MakeToggle("Aimbot", function(state) aimbotActive = state end)

RunService.RenderStepped:Connect(function()
    if not aimbotActive then return end
    local closest, closestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            local hum = plr.Character:FindFirstChild("Humanoid")
            if head and hum and hum.Health > 0 then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    -- Wallcheck
                    local parts = Camera:GetPartsObscuringTarget({Camera.CFrame.Position, head.Position}, {LocalPlayer.Character, plr.Character})
                    if #parts == 0 then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                        if dist < closestDist then closestDist = dist; closest = head end
                    end
                end
            end
        end
    end
    if closest then Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Position) end
end)

-- ==================
-- PLAYER
-- ==================
MakeLabel("🏃 PLAYER")

MakeToggle("Speed Boost (60)", function(state)
    _G.SXSpeed = state
    local hum = getHum()
    if hum then hum.WalkSpeed = state and 60 or 16 end
    LocalPlayer.CharacterAdded:Connect(function(c)
        local h = c:WaitForChild("Humanoid")
        if _G.SXSpeed then h.WalkSpeed = 60 end
    end)
end)

MakeToggle("Infinite Jump", function(state) _G.SXInfJump = state end)
UserInputService.JumpRequest:Connect(function()
    if _G.SXInfJump then
        local hum = getHum()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

MakeToggle("Full Bright", function(state)
    local l = game:GetService("Lighting")
    l.Brightness = state and 10 or 1
    l.ClockTime = state and 14 or 6
end)

MakeToggle("Anti AFK", function(state) _G.SXAntiAFK = state end)
LocalPlayer.Idled:Connect(function()
    if not _G.SXAntiAFK then return end
    pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController() vu:ClickButton2(Vector2.new())
    end)
end)

-- ==================
-- VISUALS
-- ==================
MakeLabel("👁️ VISUALS")

local espActive = false
MakeToggle("Player ESP", function(state) espActive = state end)

local chamActive = false
MakeToggle("Chams (Advanced)", function(state) chamActive = state end)

RunService.RenderStepped:Connect(function()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            local hum = plr.Character:FindFirstChild("Humanoid")
            
            -- ESP Update / Clean
            if head and hum and hum.Health > 0 and espActive then
                local esp = head:FindFirstChild("SX_ESP")
                if not esp then
                    local bb = Instance.new("BillboardGui")
                    bb.Name = "SX_ESP"
                    bb.Size = UDim2.new(0, 100, 0, 40)
                    bb.AlwaysOnTop = true
                    bb.StudsOffset = Vector3.new(0, 3, 0)
                    bb.Parent = head
                    
                    local tl = Instance.new("TextLabel")
                    tl.Size = UDim2.new(1, 0, 1, 0)
                    tl.BackgroundTransparency = 1
                    tl.TextColor3 = Color3.fromRGB(255, 80, 80)
                    tl.Font = Enum.Font.GothamBold
                    tl.TextSize = 13
                    tl.Text = plr.Name
                    tl.Parent = bb
                end
            else
                if head then
                    local esp = head:FindFirstChild("SX_ESP")
                    if esp then esp:Destroy() end
                end
            end
            
            -- Chams Update / Clean (Highlight Engine)
            if hum and hum.Health > 0 and chamActive then
                local cham = plr.Character:FindFirstChild("SX_CHAM")
                if not cham then
                    local hl = Instance.new("Highlight")
                    hl.Name = "SX_CHAM"
                    hl.FillColor = Color3.fromRGB(255, 50, 50)
                    hl.FillTransparency = 0.5
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.OutlineTransparency = 0
                    hl.Parent = plr.Character
                end
            else
                local cham = plr.Character:FindFirstChild("SX_CHAM")
                if cham then cham:Destroy() end
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if plr.Character then
        local cham = plr.Character:FindFirstChild("SX_CHAM")
        if cham then cham:Destroy() end
    end
end)

print("[Specter X] Loaded successfully with Key System!")
