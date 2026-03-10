

do
    local old = gethui and gethui() or game:GetService("CoreGui")
    for _, v in ipairs(old:GetChildren()) do
        if v.Name == "BatzHub" then v:Destroy() end
    end
    
    local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, v in ipairs(pg:GetChildren()) do
            if v.Name == "BatzHub" then v:Destroy() end
        end
    end
end

local VALID_KEYS = {
    ["Batzhub26"] = true,
}

local KEY_FILE = "batzhub_key.txt"

local Players_pre    = game:GetService("Players")
local TweenService_pre = game:GetService("TweenService")
local UserInputService_pre = game:GetService("UserInputService")
local LocalPlayer_pre = Players_pre.LocalPlayer

local keyVerified = false

local function loadSavedKey()
    if isfile and isfile(KEY_FILE) then
        local saved = readfile(KEY_FILE)
        if VALID_KEYS[saved] then
            keyVerified = true
            return true
        end
    end
    return false
end

local function saveKey(key)
    if writefile then
        pcall(function() writefile(KEY_FILE, key) end)
    end
end

if not loadSavedKey() then
    
    local KeyGui = Instance.new("ScreenGui")
    KeyGui.Name = "BatzHubKey"
    KeyGui.ResetOnSpawn = false
    KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    KeyGui.DisplayOrder = 9999
    pcall(function() KeyGui.Parent = gethui and gethui() or game:GetService("CoreGui") end)
    if not KeyGui.Parent then KeyGui.Parent = LocalPlayer_pre:WaitForChild("PlayerGui") end

    
    local Overlay = Instance.new("Frame", KeyGui)
    Overlay.Size = UDim2.new(1,0,1,0)
    Overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
    Overlay.BackgroundTransparency = 0.35
    Overlay.BorderSizePixel = 0
    Overlay.ZIndex = 1

    
    local StarBG = Instance.new("Frame", Overlay)
    StarBG.Size = UDim2.new(1,0,1,0)
    StarBG.BackgroundTransparency = 1
    StarBG.ZIndex = 2

    
    local Card = Instance.new("Frame", KeyGui)
    Card.Size = UDim2.new(0, 340, 0, 280)
    Card.Position = UDim2.new(0.5, -170, 0.5, -140)
    Card.BackgroundColor3 = Color3.fromRGB(10, 5, 28)
    Card.BorderSizePixel = 0
    Card.ZIndex = 10
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 16)
    local cardStroke = Instance.new("UIStroke", Card)
    cardStroke.Color = Color3.fromRGB(120, 40, 220)
    cardStroke.Thickness = 1.5
    cardStroke.Transparency = 0.2

    
    local function blob(parent, color, pos, size, trans)
        local n = Instance.new("Frame", parent)
        n.BackgroundColor3 = color
        n.BackgroundTransparency = trans
        n.BorderSizePixel = 0
        n.Position = UDim2.new(pos.X, 0, pos.Y, 0)
        n.Size     = UDim2.new(size.X, 0, size.Y, 0)
        n.ZIndex   = 11
        Instance.new("UICorner", n).CornerRadius = UDim.new(1,0)
    end
    blob(Card, Color3.fromRGB(80,0,160),  Vector2.new(-0.1,-0.1), Vector2.new(0.6,0.5), 0.8)
    blob(Card, Color3.fromRGB(140,20,200),Vector2.new(0.5, 0.5),  Vector2.new(0.6,0.6), 0.82)

    
    local Logo = Instance.new("TextLabel", Card)
    Logo.Size = UDim2.new(1,0,0,36)
    Logo.Position = UDim2.new(0,0,0,18)
    Logo.BackgroundTransparency = 1
    Logo.Text = " BATZ HUB"
    Logo.TextColor3 = Color3.fromRGB(200,150,255)
    Logo.Font = Enum.Font.GothamBold
    Logo.TextSize = 20
    Logo.ZIndex = 12

    local Sub = Instance.new("TextLabel", Card)
    Sub.Size = UDim2.new(1,0,0,18)
    Sub.Position = UDim2.new(0,0,0,52)
    Sub.BackgroundTransparency = 1
    Sub.Text = "Enter your key to continue"
    Sub.TextColor3 = Color3.fromRGB(120,80,180)
    Sub.Font = Enum.Font.Gotham
    Sub.TextSize = 11
    Sub.ZIndex = 12

    
    local BoxBG = Instance.new("Frame", Card)
    BoxBG.Size = UDim2.new(1,-40,0,38)
    BoxBG.Position = UDim2.new(0,20,0,88)
    BoxBG.BackgroundColor3 = Color3.fromRGB(20,8,52)
    BoxBG.BorderSizePixel = 0
    BoxBG.ZIndex = 12
    Instance.new("UICorner", BoxBG).CornerRadius = UDim.new(0,10)
    local boxStroke = Instance.new("UIStroke", BoxBG)
    boxStroke.Color = Color3.fromRGB(100,40,200)
    boxStroke.Thickness = 1.2

    local KeyBox = Instance.new("TextBox", BoxBG)
    KeyBox.Size = UDim2.new(1,-16,1,0)
    KeyBox.Position = UDim2.new(0,8,0,0)
    KeyBox.BackgroundTransparency = 1
    KeyBox.PlaceholderText = "Enter key here..."
    KeyBox.PlaceholderColor3 = Color3.fromRGB(80,50,120)
    KeyBox.Text = ""
    KeyBox.TextColor3 = Color3.fromRGB(220,180,255)
    KeyBox.Font = Enum.Font.GothamBold
    KeyBox.TextSize = 12
    KeyBox.ClearTextOnFocus = false
    KeyBox.ZIndex = 13

    
    local Status = Instance.new("TextLabel", Card)
    Status.Size = UDim2.new(1,-40,0,20)
    Status.Position = UDim2.new(0,20,0,134)
    Status.BackgroundTransparency = 1
    Status.Text = ""
    Status.TextColor3 = Color3.fromRGB(255,80,120)
    Status.Font = Enum.Font.Gotham
    Status.TextSize = 10
    Status.ZIndex = 12

    
    local SubmitBtn = Instance.new("TextButton", Card)
    SubmitBtn.Size = UDim2.new(1,-40,0,36)
    SubmitBtn.Position = UDim2.new(0,20,0,162)
    SubmitBtn.BackgroundColor3 = Color3.fromRGB(80,20,170)
    SubmitBtn.Text = "  UNLOCK"
    SubmitBtn.TextColor3 = Color3.fromRGB(220,180,255)
    SubmitBtn.Font = Enum.Font.GothamBold
    SubmitBtn.TextSize = 13
    SubmitBtn.BorderSizePixel = 0
    SubmitBtn.ZIndex = 13
    Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,10)
    local btnStroke = Instance.new("UIStroke", SubmitBtn)
    btnStroke.Color = Color3.fromRGB(140,60,255)
    btnStroke.Thickness = 1.2

    
    local GetKeyBtn = Instance.new("TextButton", Card)
    GetKeyBtn.Size = UDim2.new(1,-40,0,26)
    GetKeyBtn.Position = UDim2.new(0,20,0,208)
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(16,6,40)
    GetKeyBtn.Text = "  Get the key!"
    GetKeyBtn.TextColor3 = Color3.fromRGB(140,90,220)
    GetKeyBtn.Font = Enum.Font.Gotham
    GetKeyBtn.TextSize = 11
    GetKeyBtn.BorderSizePixel = 0
    GetKeyBtn.ZIndex = 13
    Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0,8)

    local NoteLabel = Instance.new("TextLabel", Card)
    NoteLabel.Size = UDim2.new(1,0,0,18)
    NoteLabel.Position = UDim2.new(0,0,0,244)
    NoteLabel.BackgroundTransparency = 1
    NoteLabel.Text = "Key is saved  you only enter it once"
    NoteLabel.TextColor3 = Color3.fromRGB(70,45,110)
    NoteLabel.Font = Enum.Font.Gotham
    NoteLabel.TextSize = 9
    NoteLabel.ZIndex = 12

    
    Card.Size = UDim2.new(0,0,0,0)
    Card.Position = UDim2.new(0.5,0,0.5,0)
    TweenService_pre:Create(Card, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0,340,0,280),
        Position = UDim2.new(0.5,-170,0.5,-140)
    }):Play()

    
    SubmitBtn.MouseEnter:Connect(function()
        TweenService_pre:Create(SubmitBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(110,35,210)}):Play()
    end)
    SubmitBtn.MouseLeave:Connect(function()
        TweenService_pre:Create(SubmitBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(80,20,170)}):Play()
    end)

    GetKeyBtn.MouseButton1Click:Connect(function()
        
        Status.TextColor3 = Color3.fromRGB(100,200,255)
        Status.Text = "Link copied to clipboard!"
        task.delay(2, function() Status.Text = "" end)
    end)

    
    local function tryKey()
        local input = KeyBox.Text:gsub("%s+","")
        if VALID_KEYS[input] then
            Status.TextColor3 = Color3.fromRGB(80,255,140)
            Status.Text = "  Key accepted! Loading..."
            saveKey(input)
            TweenService_pre:Create(SubmitBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30,140,80)}):Play()
            task.delay(0.8, function()
                TweenService_pre:Create(Card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                    Size = UDim2.new(0,0,0,0),
                    Position = UDim2.new(0.5,0,0.5,0)
                }):Play()
                task.delay(0.45, function()
                    KeyGui:Destroy()
                    keyVerified = true
                end)
            end)
        else
            Status.TextColor3 = Color3.fromRGB(255,80,100)
            Status.Text = "  Invalid key! Please try again."
            TweenService_pre:Create(boxStroke, TweenInfo.new(0.1), {Color = Color3.fromRGB(255,50,80)}):Play()
            task.delay(0.5, function()
                TweenService_pre:Create(boxStroke, TweenInfo.new(0.3), {Color = Color3.fromRGB(100,40,200)}):Play()
            end)
            
            local origPos = Card.Position
            for i = 1, 4 do
                task.delay(i*0.06, function()
                    Card.Position = UDim2.new(origPos.X.Scale, origPos.X.Offset + (i%2==0 and 8 or -8), origPos.Y.Scale, origPos.Y.Offset)
                end)
            end
            task.delay(0.3, function() Card.Position = origPos end)
        end
    end

    SubmitBtn.MouseButton1Click:Connect(tryKey)
    KeyBox.FocusLost:Connect(function(enter) if enter then tryKey() end end)

    
    repeat task.wait(0.1) until keyVerified or not KeyGui.Parent
    if not keyVerified then return end
end

local Players        = game:GetService("Players")
local RunService     = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService   = game:GetService("TweenService")
local Workspace      = game:GetService("Workspace")

local LocalPlayer    = Players.LocalPlayer
local Mouse          = LocalPlayer:GetMouse()
local Camera         = Workspace.CurrentCamera

local State = {
    infiniteJump   = false,
    walkSpeed      = 16,
    jumpPower      = 50,
    savedPosition  = nil,
    orbitTarget    = nil,
    orbitAngle     = 0,
    orbitConnection= nil,
    followTarget   = nil,
    followConnection= nil,
    currentTab     = nil,
    clickTPEnabled = false,
}

local function getChar()    return LocalPlayer.Character end
local function getHRP()     local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end
local function getHuman()   local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end

local function tween(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quad
    dir   = dir   or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t or 0.25, style, dir), props):Play()
end

local function lerp(a, b, t) return a + (b - a) * t end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name           = "BatzHub"
ScreenGui.ResetOnSpawn   = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder   = 999

local ok, err = pcall(function()
    ScreenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
end)
if not ok then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
if isMobile then
    local vp = Camera.ViewportSize
    local scaleX = math.min(1, vp.X / 560)
    local scaleY = math.min(1, vp.Y / 400)
    local scale  = math.min(scaleX, scaleY)
    local uiScale = Instance.new("UIScale", ScreenGui)
    uiScale.Scale = scale
end

local MainFrame = Instance.new("Frame")
MainFrame.Name            = "MainFrame"
MainFrame.Size            = UDim2.new(0, 520, 0, 360)
MainFrame.Position        = UDim2.new(0.5, -260, 0.5, -180)
MainFrame.BackgroundColor3= Color3.fromRGB(10, 5, 28)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants= true
MainFrame.Parent          = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", MainFrame)
stroke.Color     = Color3.fromRGB(120, 40, 220)
stroke.Thickness = 1.5
stroke.Transparency = 0.3

local StarCanvas = Instance.new("Frame")
StarCanvas.Name              = "Stars"
StarCanvas.Size              = UDim2.new(1, 0, 1, 0)
StarCanvas.BackgroundTransparency = 1
StarCanvas.ZIndex            = 0
StarCanvas.Parent            = MainFrame

local starData = {}
local RNG = Random.new()

local function makeNebula(color, pos, size, trans)
    local n = Instance.new("Frame", StarCanvas)
    n.BackgroundColor3 = color
    n.BackgroundTransparency = trans
    n.BorderSizePixel = 0
    n.Position = UDim2.new(pos.X, 0, pos.Y, 0)
    n.Size     = UDim2.new(size.X, 0, size.Y, 0)
    n.ZIndex   = 1
    Instance.new("UICorner", n).CornerRadius = UDim.new(1, 0)
    local blur = Instance.new("UIGradient", n)
    blur.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(1, 1),
    })
    return n
end
makeNebula(Color3.fromRGB(80, 0, 160),  Vector2.new(0.05, 0.1),  Vector2.new(0.5, 0.7), 0.78)
makeNebula(Color3.fromRGB(20, 0, 100),  Vector2.new(0.4,  0.3),  Vector2.new(0.6, 0.6), 0.82)
makeNebula(Color3.fromRGB(140, 20, 200),Vector2.new(0.6,  0.05), Vector2.new(0.4, 0.5), 0.85)

for i = 1, 70 do
    local dot = Instance.new("Frame", StarCanvas)
    local sz  = RNG:NextNumber(1, 3.5)
    dot.Size              = UDim2.new(0, sz, 0, sz)
    dot.BackgroundColor3  = Color3.fromRGB(
        RNG:NextInteger(180,255),
        RNG:NextInteger(150,220),
        255
    )
    dot.BackgroundTransparency = RNG:NextNumber(0.1, 0.6)
    dot.BorderSizePixel   = 0
    dot.ZIndex            = 2
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)

    local px = RNG:NextNumber(0, 1)
    local py = RNG:NextNumber(0, 1)
    local spd= RNG:NextNumber(0.003, 0.012)
    local twinklePhase = RNG:NextNumber(0, math.pi*2)
    dot.Position = UDim2.new(px, 0, py, 0)
    starData[i] = {dot=dot, px=px, py=py, spd=spd, twinkle=twinklePhase}
end

local starT = 0
RunService.RenderStepped:Connect(function(dt)
    starT = starT + dt
    for _, s in ipairs(starData) do
        s.py = s.py + s.spd * dt
        if s.py > 1.05 then s.py = -0.05 end
        local twinkle = 0.1 + 0.5 * (0.5 + 0.5 * math.sin(starT * 1.5 + s.twinkle))
        s.dot.BackgroundTransparency = twinkle
        s.dot.Position = UDim2.new(s.px, 0, s.py, 0)
    end
end)

local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.Size              = UDim2.new(1, 0, 0, 38)
TitleBar.BackgroundColor3  = Color3.fromRGB(18, 6, 48)
TitleBar.BorderSizePixel   = 0
TitleBar.ZIndex            = 10

local tbCorner = Instance.new("UICorner", TitleBar)
tbCorner.CornerRadius = UDim.new(0, 14)

local tbCover = Instance.new("Frame", TitleBar)
tbCover.Size = UDim2.new(1, 0, 0, 14)
tbCover.Position = UDim2.new(0, 0, 1, -14)
tbCover.BackgroundColor3 = Color3.fromRGB(18, 6, 48)
tbCover.BorderSizePixel  = 0
tbCover.ZIndex = 10

local TitleLabel = Instance.new("TextLabel", TitleBar)
TitleLabel.Size               = UDim2.new(1, -60, 1, 0)
TitleLabel.Position           = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text               = " BATZ HUB"
TitleLabel.TextColor3         = Color3.fromRGB(200, 160, 255)
TitleLabel.Font               = Enum.Font.GothamBold
TitleLabel.TextSize           = 14
TitleLabel.TextXAlignment     = Enum.TextXAlignment.Left
TitleLabel.ZIndex             = 11

local SubLabel = Instance.new("TextLabel", TitleBar)
SubLabel.Size               = UDim2.new(0, 200, 1, 0)
SubLabel.Position           = UDim2.new(0, 160, 0, 0)
SubLabel.BackgroundTransparency = 1
SubLabel.Text               = "v1.0"
SubLabel.TextColor3         = Color3.fromRGB(120, 80, 180)
SubLabel.Font               = Enum.Font.Gotham
SubLabel.TextSize            = 10
SubLabel.TextXAlignment     = Enum.TextXAlignment.Left
SubLabel.ZIndex             = 11

local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size               = UDim2.new(0, 24, 0, 24)
CloseBtn.Position           = UDim2.new(1, -30, 0.5, -12)
CloseBtn.BackgroundColor3   = Color3.fromRGB(180, 30, 80)
CloseBtn.Text               = ""
CloseBtn.TextColor3         = Color3.white
CloseBtn.Font               = Enum.Font.GothamBold
CloseBtn.TextSize           = 11
CloseBtn.BorderSizePixel    = 0
CloseBtn.ZIndex             = 12
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1,0)

local function closeHub()
    tween(MainFrame, {Size = UDim2.new(0,520,0,0), Position = UDim2.new(MainFrame.Position.X.Scale, MainFrame.Position.X.Offset, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset + 180)}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    task.delay(0.35, function() ScreenGui:Destroy() end)
end
CloseBtn.MouseButton1Click:Connect(closeHub)
CloseBtn.TouchTap:Connect(closeHub)

local MinBtn = Instance.new("TextButton", TitleBar)
MinBtn.Size             = UDim2.new(0, 24, 0, 24)
MinBtn.Position         = UDim2.new(1, -58, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 120)
MinBtn.Text             = ""
MinBtn.TextColor3       = Color3.fromRGB(200, 160, 255)
MinBtn.Font             = Enum.Font.GothamBold
MinBtn.TextSize         = 11
MinBtn.BorderSizePixel  = 0
MinBtn.ZIndex           = 12
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1,0)

local minimized = false
local function toggleMinimize()
    minimized = not minimized
    if minimized then
        tween(MainFrame, {Size = UDim2.new(0,520,0,38)}, 0.3, Enum.EasingStyle.Back)
    else
        tween(MainFrame, {Size = UDim2.new(0,520,0,360)}, 0.3, Enum.EasingStyle.Back)
    end
end
MinBtn.MouseButton1Click:Connect(toggleMinimize)
MinBtn.TouchTap:Connect(toggleMinimize)

do
    local dragging, dragStart, startPos

    local function onInputBegan(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = inp.Position
            startPos  = MainFrame.Position
        end
    end

    local function onInputChanged(inp)
        if not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement
        or inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end

    local function onInputEnded(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end

    TitleBar.InputBegan:Connect(onInputBegan)
    UserInputService.InputChanged:Connect(onInputChanged)
    UserInputService.InputEnded:Connect(onInputEnded)
end

local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Name             = "Sidebar"
Sidebar.Size             = UDim2.new(0, 100, 1, -38)
Sidebar.Position         = UDim2.new(0, 0, 0, 38)
Sidebar.BackgroundColor3 = Color3.fromRGB(14, 4, 36)
Sidebar.BorderSizePixel  = 0
Sidebar.ZIndex           = 5

local SBLayout = Instance.new("UIListLayout", Sidebar)
SBLayout.Padding         = UDim.new(0, 6)
SBLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SBLayout.VerticalAlignment   = Enum.VerticalAlignment.Top

local SBPad = Instance.new("UIPadding", Sidebar)
SBPad.PaddingTop  = UDim.new(0, 10)
SBPad.PaddingLeft = UDim.new(0, 6)
SBPad.PaddingRight= UDim.new(0, 6)

local ContentArea = Instance.new("Frame", MainFrame)
ContentArea.Name             = "Content"
ContentArea.Size             = UDim2.new(1, -100, 1, -38)
ContentArea.Position         = UDim2.new(0, 100, 0, 38)
ContentArea.BackgroundTransparency = 1
ContentArea.ZIndex           = 5
ContentArea.ClipsDescendants = true

local Divider = Instance.new("Frame", MainFrame)
Divider.Size             = UDim2.new(0, 1, 1, -38)
Divider.Position         = UDim2.new(0, 100, 0, 38)
Divider.BackgroundColor3 = Color3.fromRGB(80, 30, 150)
Divider.BorderSizePixel  = 0
Divider.ZIndex           = 6

local function makeLabel(parent, text, yPos, size)
    local l = Instance.new("TextLabel", parent)
    l.Size               = UDim2.new(1, -20, 0, 18)
    l.Position           = UDim2.new(0, 10, 0, yPos)
    l.BackgroundTransparency = 1
    l.Text               = text
    l.TextColor3         = Color3.fromRGB(180, 130, 255)
    l.Font               = Enum.Font.GothamBold
    l.TextSize           = size or 11
    l.TextXAlignment     = Enum.TextXAlignment.Left
    l.ZIndex             = 8
    return l
end

local function makeValueLabel(parent, text, xPos, yPos)
    local l = Instance.new("TextLabel", parent)
    l.Size               = UDim2.new(0, 50, 0, 18)
    l.Position           = UDim2.new(1, xPos, 0, yPos)
    l.BackgroundTransparency = 1
    l.Text               = text
    l.TextColor3         = Color3.fromRGB(220, 190, 255)
    l.Font               = Enum.Font.GothamBold
    l.TextSize           = 11
    l.TextXAlignment     = Enum.TextXAlignment.Right
    l.ZIndex             = 8
    return l
end

local function makeSlider(parent, yPos, minVal, maxVal, defaultVal, callback)
    local track = Instance.new("Frame", parent)
    track.Size             = UDim2.new(1, -30, 0, 6)
    track.Position         = UDim2.new(0, 15, 0, yPos)
    track.BackgroundColor3 = Color3.fromRGB(40, 10, 80)
    track.BorderSizePixel  = 0
    track.ZIndex           = 8
    Instance.new("UICorner", track).CornerRadius = UDim.new(1,0)

    
    local touchTarget = Instance.new("TextButton", track)
    touchTarget.Size               = UDim2.new(1, 0, 0, 40)
    touchTarget.Position           = UDim2.new(0, 0, 0.5, -20)
    touchTarget.BackgroundTransparency = 1
    touchTarget.Text               = ""
    touchTarget.ZIndex             = 11

    local fill = Instance.new("Frame", track)
    fill.Size             = UDim2.new((defaultVal - minVal)/(maxVal - minVal), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
    fill.BorderSizePixel  = 0
    fill.ZIndex           = 9
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1,0)

    local fillGrad = Instance.new("UIGradient", fill)
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 40, 200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 100, 255)),
    })

    local knob = Instance.new("Frame", track)
    knob.Size             = UDim2.new(0, 22, 0, 22)
    knob.AnchorPoint      = Vector2.new(0.5, 0.5)
    knob.Position         = UDim2.new((defaultVal - minVal)/(maxVal - minVal), 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.fromRGB(220, 160, 255)
    knob.BorderSizePixel  = 0
    knob.ZIndex           = 10
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local knobStroke = Instance.new("UIStroke", knob)
    knobStroke.Color     = Color3.fromRGB(180, 80, 255)
    knobStroke.Thickness = 1.5

    local dragging = false

    local function updateFromPosition(posX)
        local trackAbs = track.AbsolutePosition
        local trackSz  = track.AbsoluteSize
        local rel = math.clamp((posX - trackAbs.X) / trackSz.X, 0, 1)
        local val = math.floor(lerp(minVal, maxVal, rel))
        fill.Size     = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        tween(knob, {Size = UDim2.new(0, 24, 0, 24)}, 0.05)
        tween(knob, {Size = UDim2.new(0, 22, 0, 22)}, 0.1)
        callback(val)
    end

    
    local function onBegan(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromPosition(i.Position.X)
        end
    end

    knob.InputBegan:Connect(onBegan)
    track.InputBegan:Connect(onBegan)
    touchTarget.InputBegan:Connect(onBegan)

    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(i)
        if not dragging then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement
        or i.UserInputType == Enum.UserInputType.Touch then
            updateFromPosition(i.Position.X)
        end
    end)

    return track, fill, knob
end

local function makeToggle(parent, yPos, label, defaultVal, callback)
    local container = Instance.new("Frame", parent)
    container.Size             = UDim2.new(1, -20, 0, 34)
    container.Position         = UDim2.new(0, 10, 0, yPos)
    container.BackgroundColor3 = Color3.fromRGB(20, 8, 50)
    container.BorderSizePixel  = 0
    container.ZIndex           = 8
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel", container)
    lbl.Size               = UDim2.new(1, -60, 1, 0)
    lbl.Position           = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text               = label
    lbl.TextColor3         = Color3.fromRGB(200, 170, 255)
    lbl.Font               = Enum.Font.Gotham
    lbl.TextSize           = 11
    lbl.TextXAlignment     = Enum.TextXAlignment.Left
    lbl.ZIndex             = 9

    local track = Instance.new("Frame", container)
    track.Size             = UDim2.new(0, 38, 0, 18)
    track.Position         = UDim2.new(1, -48, 0.5, -9)
    track.BackgroundColor3 = defaultVal and Color3.fromRGB(100, 30, 200) or Color3.fromRGB(40, 10, 80)
    track.BorderSizePixel  = 0
    track.ZIndex           = 9
    Instance.new("UICorner", track).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", track)
    knob.Size             = UDim2.new(0, 14, 0, 14)
    knob.Position         = defaultVal and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
    knob.BackgroundColor3 = Color3.white
    knob.BorderSizePixel  = 0
    knob.ZIndex           = 10
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local state = defaultVal
    local btn   = Instance.new("TextButton", container)
    btn.Size               = UDim2.new(1,0,1,0)
    btn.BackgroundTransparency = 1
    btn.Text               = ""
    btn.ZIndex             = 11

    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            tween(track, {BackgroundColor3 = Color3.fromRGB(120, 40, 220)}, 0.2)
            tween(knob,  {Position = UDim2.new(1,-16,0.5,-7)}, 0.2, Enum.EasingStyle.Back)
            tween(container, {BackgroundColor3 = Color3.fromRGB(30, 10, 65)}, 0.2)
        else
            tween(track, {BackgroundColor3 = Color3.fromRGB(40, 10, 80)}, 0.2)
            tween(knob,  {Position = UDim2.new(0,2,0.5,-7)}, 0.2, Enum.EasingStyle.Back)
            tween(container, {BackgroundColor3 = Color3.fromRGB(20, 8, 50)}, 0.2)
        end
        callback(state)
    end)
    return container, state
end

local function makeButton(parent, yPos, label, width, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size             = UDim2.new(0, width or 160, 0, 28)
    btn.Position         = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(70, 20, 150)
    btn.Text             = label
    btn.TextColor3       = Color3.fromRGB(220, 180, 255)
    btn.Font             = Enum.Font.GothamBold
    btn.TextSize         = 11
    btn.BorderSizePixel  = 0
    btn.ZIndex           = 8
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local btnStroke = Instance.new("UIStroke", btn)
    btnStroke.Color = Color3.fromRGB(120, 50, 220)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.5

    btn.MouseEnter:Connect(function()
        tween(btn, {BackgroundColor3 = Color3.fromRGB(100, 40, 200)}, 0.15)
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, {BackgroundColor3 = Color3.fromRGB(70, 20, 150)}, 0.15)
    end)
    btn.MouseButton1Down:Connect(function()
        tween(btn, {Size = UDim2.new(0, (width or 160)-4, 0, 26)}, 0.08)
        tween(btn, {Position = UDim2.new(0, 12, 0, yPos+1)}, 0.08)
    end)
    btn.MouseButton1Up:Connect(function()
        tween(btn, {Size = UDim2.new(0, width or 160, 0, 28)}, 0.12, Enum.EasingStyle.Back)
        tween(btn, {Position = UDim2.new(0, 10, 0, yPos)}, 0.12, Enum.EasingStyle.Back)
    end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local tabButtons = {}
local panels     = {}
local activeTab  = nil

local function makeTab(icon, label, panel)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size             = UDim2.new(1, 0, 0, 72)
    btn.BackgroundColor3 = Color3.fromRGB(20, 6, 50)
    btn.Text             = ""
    btn.BorderSizePixel  = 0
    btn.ZIndex           = 6
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local ico = Instance.new("TextLabel", btn)
    ico.Size               = UDim2.new(1,0,0,30)
    ico.Position           = UDim2.new(0,0,0,8)
    ico.BackgroundTransparency = 1
    ico.Text               = icon
    ico.TextColor3         = Color3.fromRGB(160, 100, 240)
    ico.Font               = Enum.Font.GothamBold
    ico.TextSize           = 22
    ico.ZIndex             = 7

    local lbl = Instance.new("TextLabel", btn)
    lbl.Size               = UDim2.new(1,0,0,16)
    lbl.Position           = UDim2.new(0,0,0,40)
    lbl.BackgroundTransparency = 1
    lbl.Text               = label
    lbl.TextColor3         = Color3.fromRGB(150, 100, 220)
    lbl.Font               = Enum.Font.Gotham
    lbl.TextSize           = 9
    lbl.ZIndex             = 7

    local activeBar = Instance.new("Frame", btn)
    activeBar.Size             = UDim2.new(0, 3, 0.7, 0)
    activeBar.Position         = UDim2.new(1,-3, 0.15, 0)
    activeBar.BackgroundColor3 = Color3.fromRGB(160, 60, 255)
    activeBar.BorderSizePixel  = 0
    activeBar.ZIndex           = 8
    activeBar.Visible          = false
    Instance.new("UICorner", activeBar).CornerRadius = UDim.new(1,0)

    btn.MouseEnter:Connect(function()
        if activeTab ~= btn then
            tween(btn, {BackgroundColor3 = Color3.fromRGB(30, 10, 65)}, 0.15)
        end
    end)
    btn.MouseLeave:Connect(function()
        if activeTab ~= btn then
            tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 6, 50)}, 0.15)
        end
    end)

    btn.MouseButton1Click:Connect(function()
        
        for _, p in pairs(panels) do
            tween(p, {Position = UDim2.new(1, 20, 0, 0)}, 0.2)
            task.delay(0.2, function() p.Visible = false end)
        end
        
        for _, tb in pairs(tabButtons) do
            tween(tb.btn, {BackgroundColor3 = Color3.fromRGB(20, 6, 50)}, 0.2)
            tb.bar.Visible = false
            tween(tb.ico, {TextColor3 = Color3.fromRGB(160, 100, 240)}, 0.2)
        end
        
        activeTab = btn
        activeBar.Visible = true
        tween(btn, {BackgroundColor3 = Color3.fromRGB(50, 15, 110)}, 0.2)
        tween(ico, {TextColor3 = Color3.fromRGB(220, 160, 255)}, 0.2)
        task.delay(0.05, function()
            panel.Visible = true
            panel.Position = UDim2.new(1, 20, 0, 0)
            tween(panel, {Position = UDim2.new(0, 0, 0, 0)}, 0.25, Enum.EasingStyle.Back)
        end)
    end)

    table.insert(tabButtons, {btn=btn, bar=activeBar, ico=ico, lbl=lbl})
    return btn
end

local MovPanel = Instance.new("ScrollingFrame", ContentArea)
MovPanel.Name              = "MovPanel"
MovPanel.Size              = UDim2.new(1, -10, 1, -10)
MovPanel.Position          = UDim2.new(0, 5, 0, 5)
MovPanel.BackgroundTransparency = 1
MovPanel.BorderSizePixel   = 0
MovPanel.ScrollBarThickness = 3
MovPanel.ScrollBarImageColor3 = Color3.fromRGB(120, 50, 220)
MovPanel.CanvasSize        = UDim2.new(0, 0, 0, 340)
MovPanel.Visible           = false
MovPanel.ZIndex            = 7
panels["Movement"] = MovPanel

makeLabel(MovPanel, "  WALK SPEED", 10, 12)
local wsValueLbl = makeValueLabel(MovPanel, "16", -60, 10)
makeSlider(MovPanel, 32, 1, 200, 16, function(v)
    State.walkSpeed = v
    wsValueLbl.Text = tostring(v)
    local h = getHuman()
    if h then h.WalkSpeed = v end
end)

makeLabel(MovPanel, "  JUMP POWER", 55, 12)
local jpValueLbl = makeValueLabel(MovPanel, "50", -60, 55)
makeSlider(MovPanel, 77, 1, 300, 50, function(v)
    State.jumpPower = v
    jpValueLbl.Text = tostring(v)
    local h = getHuman()
    if h then h.JumpPower = v end
end)

makeLabel(MovPanel, "  INFINITE JUMP", 105, 12)
makeToggle(MovPanel, 122, "Infinite Jump", false, function(val)
    State.infiniteJump = val
end)

makeLabel(MovPanel, "  NO CLIP", 166, 12)
local noclipActive = false
makeToggle(MovPanel, 183, "No Clip", false, function(val)
    noclipActive = val
end)

RunService.Stepped:Connect(function()
    if noclipActive then
        local char = getChar()
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end)

makeLabel(MovPanel, "  SPEED PRESETS", 225, 12)
makeButton(MovPanel, 242, "Normal  (16)",  130, function()
    local h = getHuman(); if h then h.WalkSpeed = 16 end
    State.walkSpeed = 16
end)
makeButton(MovPanel, 278, "Fast  (50)",    130, function()
    local h = getHuman(); if h then h.WalkSpeed = 50 end
    State.walkSpeed = 50
end)
makeButton(MovPanel, 314, "Sonic  (100)", 130, function()
    local h = getHuman(); if h then h.WalkSpeed = 100 end
    State.walkSpeed = 100
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    local h = char:WaitForChild("Humanoid")
    h.WalkSpeed = State.walkSpeed
    h.JumpPower = State.jumpPower
end)

local UtilPanel = Instance.new("ScrollingFrame", ContentArea)
UtilPanel.Name              = "UtilPanel"
UtilPanel.Size              = UDim2.new(1, -10, 1, -10)
UtilPanel.Position          = UDim2.new(0, 5, 0, 5)
UtilPanel.BackgroundTransparency = 1
UtilPanel.BorderSizePixel   = 0
UtilPanel.ScrollBarThickness = 3
UtilPanel.ScrollBarImageColor3 = Color3.fromRGB(120, 50, 220)
UtilPanel.CanvasSize        = UDim2.new(0, 0, 0, 480)
UtilPanel.Visible           = false
UtilPanel.ZIndex            = 7
panels["Utility"] = UtilPanel

makeLabel(UtilPanel, "  TELEPORT", 10, 12)

local clickTPToggle
clickTPToggle, _ = makeToggle(UtilPanel, 27, "Click to Teleport", false, function(val)
    State.clickTPEnabled = val
end)

local clickTPConn
UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if State.clickTPEnabled then
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            local hrp = getHRP()
            if hrp then
                local unitRay = Camera:ScreenPointToRay(inp.Position.X, inp.Position.Y)
                local rayResult = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000)
                if rayResult then
                    hrp.CFrame = CFrame.new(rayResult.Position + Vector3.new(0, 3, 0))
                end
            end
        end
    end
end)

makeLabel(UtilPanel, "  POSITION SAVE/LOAD", 70, 12)
makeButton(UtilPanel, 88, "  Save Position", 155, function()
    local hrp = getHRP()
    if hrp then State.savedPosition = hrp.CFrame end
end)
makeButton(UtilPanel, 122, "  Load Position", 155, function()
    local hrp = getHRP()
    if hrp and State.savedPosition then hrp.CFrame = State.savedPosition end
end)

makeLabel(UtilPanel, "  WORLD TP", 165, 12)
makeButton(UtilPanel, 183, "  Fling Up", 155, function()
    local hrp = getHRP()
    if hrp then
        hrp.Velocity = Vector3.new(0, 500, 0)
    end
end)

makeButton(UtilPanel, 217, "  Go to Spawn", 155, function()
    local sp = Workspace:FindFirstChild("SpawnLocation")
    local hrp = getHRP()
    if hrp and sp then hrp.CFrame = sp.CFrame + Vector3.new(0,5,0) end
end)

makeButton(UtilPanel, 251, "  Random TP", 155, function()
    local hrp = getHRP()
    if hrp then
        hrp.CFrame = CFrame.new(
            math.random(-200,200),
            hrp.Position.Y,
            math.random(-200,200)
        )
    end
end)

makeLabel(UtilPanel, "  PLAYER TOOLS", 295, 12)

makeButton(UtilPanel, 313, "  Kill Aura (local)", 155, function()
    
    local hrp = getHRP()
    if hrp then hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0,-500,0)) end
end)

makeButton(UtilPanel, 347, "  Rejoin Server", 155, function()
    local TS = game:GetService("TeleportService")
    TS:Teleport(game.PlaceId, LocalPlayer)
end)

makeButton(UtilPanel, 381, "  Copy UserID", 155, function()
    setclipboard(tostring(LocalPlayer.UserId))
end)

makeLabel(UtilPanel, "  AMBIENT FX", 420, 12)
makeToggle(UtilPanel, 438, "Fullbright", false, function(val)
    if val then
        game:GetService("Lighting").Brightness = 10
        game:GetService("Lighting").ClockTime  = 14
    else
        game:GetService("Lighting").Brightness = 1
        game:GetService("Lighting").ClockTime  = 14
    end
end)

local TgtPanel = Instance.new("ScrollingFrame", ContentArea)
TgtPanel.Name              = "TgtPanel"
TgtPanel.Size              = UDim2.new(1, -10, 1, -10)
TgtPanel.Position          = UDim2.new(0, 5, 0, 5)
TgtPanel.BackgroundTransparency = 1
TgtPanel.BorderSizePixel   = 0
TgtPanel.ScrollBarThickness = 3
TgtPanel.ScrollBarImageColor3 = Color3.fromRGB(120, 50, 220)
TgtPanel.CanvasSize        = UDim2.new(0, 0, 0, 500)
TgtPanel.Visible           = false
TgtPanel.ZIndex            = 7
panels["Target"] = TgtPanel

makeLabel(TgtPanel, "  SELECT TARGET", 10, 12)

local playerListFrame = Instance.new("Frame", TgtPanel)
playerListFrame.Size             = UDim2.new(1,-20, 0, 160)
playerListFrame.Position         = UDim2.new(0,10, 0, 28)
playerListFrame.BackgroundColor3 = Color3.fromRGB(14, 4, 36)
playerListFrame.BorderSizePixel  = 0
playerListFrame.ZIndex           = 8
Instance.new("UICorner", playerListFrame).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke", playerListFrame).Color = Color3.fromRGB(80,30,150)

local playerScroll = Instance.new("ScrollingFrame", playerListFrame)
playerScroll.Size              = UDim2.new(1,-6, 1,-6)
playerScroll.Position          = UDim2.new(0,3,0,3)
playerScroll.BackgroundTransparency = 1
playerScroll.BorderSizePixel   = 0
playerScroll.ScrollBarThickness = 3
playerScroll.ScrollBarImageColor3 = Color3.fromRGB(120,50,220)
playerScroll.CanvasSize        = UDim2.new(0,0,0,0)
playerScroll.ZIndex            = 9

local pLayout = Instance.new("UIListLayout", playerScroll)
pLayout.Padding = UDim.new(0,3)

local selectedTarget = nil
local playerBtns     = {}

local function refreshPlayerList()
    for _, b in ipairs(playerBtns) do b:Destroy() end
    playerBtns = {}
    local count = 0
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local pb = Instance.new("TextButton", playerScroll)
            pb.Size             = UDim2.new(1,0,0,24)
            pb.BackgroundColor3 = Color3.fromRGB(25,8,60)
            pb.Text             = "  " .. plr.Name
            pb.TextColor3       = Color3.fromRGB(200,160,255)
            pb.Font             = Enum.Font.Gotham
            pb.TextSize         = 10
            pb.TextXAlignment   = Enum.TextXAlignment.Left
            pb.BorderSizePixel  = 0
            pb.ZIndex           = 10
            Instance.new("UICorner", pb).CornerRadius = UDim.new(0,6)
            pb.MouseButton1Click:Connect(function()
                selectedTarget = plr
                for _, b2 in ipairs(playerBtns) do
                    tween(b2, {BackgroundColor3 = Color3.fromRGB(25,8,60)}, 0.15)
                end
                tween(pb, {BackgroundColor3 = Color3.fromRGB(70,20,150)}, 0.15)
            end)
            table.insert(playerBtns, pb)
            count = count + 1
        end
    end
    playerScroll.CanvasSize = UDim2.new(0,0,0, count*27)
end

refreshPlayerList()

makeButton(TgtPanel, 195, "  Refresh List", 140, refreshPlayerList)

makeLabel(TgtPanel, "  VIEW / CAMERA", 235, 12)

makeButton(TgtPanel, 252, "  View Player", 155, function()
    if not selectedTarget then return end
    local tChar = selectedTarget.Character
    if tChar then
        local hrp = tChar:FindFirstChild("HumanoidRootPart")
        if hrp then Camera.CameraSubject = hrp end
    end
end)

makeButton(TgtPanel, 286, "  Reset Camera", 155, function()
    local h = getHuman()
    if h then Camera.CameraSubject = h end
end)

makeLabel(TgtPanel, "  ORBIT / FOLLOW", 325, 12)

local orbitActive = false
makeToggle(TgtPanel, 342, "Orbit Target", false, function(val)
    orbitActive = val
    if State.orbitConnection then
        State.orbitConnection:Disconnect()
        State.orbitConnection = nil
    end
    if val and selectedTarget then
        local radius = 12
        State.orbitAngle = 0
        State.orbitConnection = RunService.RenderStepped:Connect(function(dt)
            if not orbitActive then return end
            local tChar = selectedTarget and selectedTarget.Character
            local tHRP  = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local hrp   = getHRP()
            if tHRP and hrp then
                State.orbitAngle = State.orbitAngle + dt * 1.2
                local ox = tHRP.Position.X + radius * math.cos(State.orbitAngle)
                local oz = tHRP.Position.Z + radius * math.sin(State.orbitAngle)
                hrp.CFrame = CFrame.new(Vector3.new(ox, tHRP.Position.Y + 5, oz), tHRP.Position)
            end
        end)
    end
end)

local followActive = false
makeToggle(TgtPanel, 382, "Follow Target", false, function(val)
    followActive = val
    if State.followConnection then
        State.followConnection:Disconnect()
        State.followConnection = nil
    end
    if val and selectedTarget then
        State.followConnection = RunService.RenderStepped:Connect(function()
            if not followActive then return end
            local tChar = selectedTarget and selectedTarget.Character
            local tHRP  = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local hrp   = getHRP()
            if tHRP and hrp then
                local dir = (tHRP.Position - hrp.Position)
                if dir.Magnitude > 6 then
                    hrp.CFrame = hrp.CFrame + dir.Unit * 0.6
                end
            end
        end)
    end
end)

makeLabel(TgtPanel, "  INSTANT ACTIONS", 425, 12)

makeButton(TgtPanel, 442, "  TP to Target", 155, function()
    if not selectedTarget then return end
    local tHRP = selectedTarget.Character and selectedTarget.Character:FindFirstChild("HumanoidRootPart")
    local hrp  = getHRP()
    if tHRP and hrp then
        hrp.CFrame = tHRP.CFrame * CFrame.new(4, 0, 0)
    end
end)

makeButton(TgtPanel, 476, "  Spectate", 155, function()
    if not selectedTarget then return end
    local tChar = selectedTarget.Character
    if tChar then
        local h = tChar:FindFirstChildOfClass("Humanoid")
        if h then Camera.CameraSubject = h end
    end
end)

local ExtPanel = Instance.new("ScrollingFrame", ContentArea)
ExtPanel.Name              = "ExtPanel"
ExtPanel.Size              = UDim2.new(1, -10, 1, -10)
ExtPanel.Position          = UDim2.new(0, 5, 0, 5)
ExtPanel.BackgroundTransparency = 1
ExtPanel.BorderSizePixel   = 0
ExtPanel.ScrollBarThickness = 3
ExtPanel.ScrollBarImageColor3 = Color3.fromRGB(120, 50, 220)
ExtPanel.CanvasSize        = UDim2.new(0, 0, 0, 480)
ExtPanel.Visible           = false
ExtPanel.ZIndex            = 7
panels["Extras"] = ExtPanel

makeLabel(ExtPanel, "  FOG CONTROL", 10, 12)
makeButton(ExtPanel, 28, "Remove Fog", 155, function()
    game:GetService("Lighting").FogEnd = 100000
    game:GetService("Lighting").FogStart = 99999
end)

makeLabel(ExtPanel, "  SPEED BOOST", 70, 12)
makeButton(ExtPanel, 88, "Boost (5 sec)", 155, function()
    local h = getHuman()
    if h then
        local prev = h.WalkSpeed
        h.WalkSpeed = 150
        task.delay(5, function()
            local h2 = getHuman()
            if h2 then h2.WalkSpeed = prev end
        end)
    end
end)

makeLabel(ExtPanel, "  GRAVITY", 130, 12)
makeButton(ExtPanel, 148, "Low Gravity", 155, function()
    Workspace.Gravity = 30
end)
makeButton(ExtPanel, 182, "Zero Gravity", 155, function()
    Workspace.Gravity = 1
end)
makeButton(ExtPanel, 216, "Normal Gravity", 155, function()
    Workspace.Gravity = 196.2
end)

makeLabel(ExtPanel, "  APPEARANCE", 255, 12)
makeButton(ExtPanel, 273, "Invisible", 155, function()
    local char = getChar()
    if char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 1 end
        end
    end
end)
makeButton(ExtPanel, 307, "Visible Again", 155, function()
    local char = getChar()
    if char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                p.Transparency = 0
            end
        end
    end
end)

makeLabel(ExtPanel, "  MISC", 350, 12)
makeButton(ExtPanel, 368, "Super Jump (1x)", 155, function()
    local h = getHuman()
    if h then
        local prev = h.JumpPower
        h.JumpPower = 500
        task.delay(1, function()
            local h2 = getHuman()
            if h2 then h2.JumpPower = prev end
        end)
    end
end)

makeButton(ExtPanel, 402, "Dance (emote)", 155, function()
    local h = getHuman()
    if h then h:MoveTo(getHRP().Position) end
    
    pcall(function()
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
            :FindFirstChild("SayMessageRequest"):FireServer("/e dance", "All")
    end)
end)

makeTab("", "Movement", MovPanel)
makeTab("", "Utility",  UtilPanel)
makeTab("", "Target",   TgtPanel)
makeTab("", "Extras",   ExtPanel)

task.delay(0.3, function()
    tabButtons[1].btn:Fire and tabButtons[1].btn:Fire() or
    (function()
        tabButtons[1].btn.MouseButton1Click:Wait()
    end)()
    
    MovPanel.Visible  = true
    MovPanel.Position = UDim2.new(0,0,0,0)
    tabButtons[1].bar.Visible = true
    tween(tabButtons[1].btn, {BackgroundColor3 = Color3.fromRGB(50,15,110)}, 0.2)
    activeTab = tabButtons[1].btn
end)

UserInputService.JumpRequest:Connect(function()
    if State.infiniteJump then
        local h = getHuman()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
task.defer(function()
    tween(MainFrame, {
        Size     = UDim2.new(0, 520, 0, 360),
        Position = UDim2.new(0.5, -260, 0.5, -180)
    }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end)

task.delay(0.55, function()
    MovPanel.Visible = true
    MovPanel.Position = UDim2.new(0, 0, 0, 0)
    if tabButtons[1] then
        tabButtons[1].bar.Visible = true
        tween(tabButtons[1].btn, {BackgroundColor3 = Color3.fromRGB(50,15,110)}, 0.2)
        tween(tabButtons[1].ico, {TextColor3 = Color3.fromRGB(220,160,255)}, 0.2)
        activeTab = tabButtons[1].btn
    end
end)

local notif = Instance.new("Frame", ScreenGui)
notif.Size             = UDim2.new(0, 240, 0, 42)
notif.Position         = UDim2.new(0.5, -120, 1, 0)
notif.BackgroundColor3 = Color3.fromRGB(20, 6, 50)
notif.BorderSizePixel  = 0
notif.ZIndex           = 999
Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", notif).Color = Color3.fromRGB(120, 50, 220)

local notifLbl = Instance.new("TextLabel", notif)
notifLbl.Size               = UDim2.new(1,0,1,0)
notifLbl.BackgroundTransparency = 1
notifLbl.Text               = " Batz Hub Loaded!"
notifLbl.TextColor3         = Color3.fromRGB(200,160,255)
notifLbl.Font               = Enum.Font.GothamBold
notifLbl.TextSize           = 12
notifLbl.ZIndex             = 1000

tween(notif, {Position = UDim2.new(0.5,-120, 1, -55)}, 0.5, Enum.EasingStyle.Back)
task.delay(3, function()
    tween(notif, {Position = UDim2.new(0.5,-120, 1, 10)}, 0.4)
    task.delay(0.5, function() notif:Destroy() end)
end)

print(" Batz Hub v1.0 loaded successfully!")
