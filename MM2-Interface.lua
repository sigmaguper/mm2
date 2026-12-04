--[[
MM2 Interface
Pulse-inspired visual layout, independently implemented for Roblox Studio.
UI demonstration only: no ESP, farming, teleportation, combat, or game automation.
Place this LocalScript in StarterPlayer > StarterPlayerScripts.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("MM2Interface")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(13, 15, 24),
    panel = Color3.fromRGB(20, 23, 35),
    panel2 = Color3.fromRGB(27, 30, 45),
    stroke = Color3.fromRGB(54, 60, 83),
    text = Color3.fromRGB(239, 241, 250),
    muted = Color3.fromRGB(143, 151, 177),
    blue = Color3.fromRGB(93, 133, 255),
    purple = Color3.fromRGB(151, 105, 255),
    green = Color3.fromRGB(93, 214, 164),
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function outline(parent, color, transparency)
    make("UIStroke", {
        Color = color or C.stroke,
        Transparency = transparency or 0.35,
        Thickness = 1
    }, parent)
end

local function padding(parent, amount)
    make("UIPadding", {
        PaddingTop = UDim.new(0, amount),
        PaddingBottom = UDim.new(0, amount),
        PaddingLeft = UDim.new(0, amount),
        PaddingRight = UDim.new(0, amount)
    }, parent)
end

local gui = make("ScreenGui", {
    Name = "MM2Interface",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, playerGui)

local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(690, 440),
    Position = UDim2.new(0.5, -345, 0.5, -220),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, gui)
corner(main, 16)
outline(main, C.stroke, 0.12)

local scale = make("UIScale", {Scale = 1}, main)
local camera = workspace.CurrentCamera
local function updateScale()
    if camera then
        local viewport = camera.ViewportSize
        scale.Scale = math.clamp(math.min(viewport.X / 760, viewport.Y / 510), 0.62, 1)
    end
end
updateScale()
if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale) end

-- Header
local header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)
corner(header, 16)
make("Frame", {
    Size = UDim2.new(1, 0, 0, 16),
    Position = UDim2.new(0, 0, 1, -16),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, header)

local brandIcon = make("Frame", {
    Size = UDim2.fromOffset(34, 34),
    Position = UDim2.fromOffset(17, 12),
    BackgroundColor3 = C.blue,
    BorderSizePixel = 0
}, header)
corner(brandIcon, 10)
make("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "M",
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextColor3 = Color3.new(1, 1, 1)
}, brandIcon)

make("TextLabel", {
    Position = UDim2.fromOffset(62, 10),
    Size = UDim2.fromOffset(180, 22),
    BackgroundTransparency = 1,
    Text = "MM2  HUB",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextColor3 = C.text
}, header)
make("TextLabel", {
    Position = UDim2.fromOffset(62, 30),
    Size = UDim2.fromOffset(220, 16),
    BackgroundTransparency = 1,
    Text = "INTERFACE PREVIEW  •  v1.0",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamMedium,
    TextSize = 9,
    TextColor3 = C.muted
}, header)

local close = make("TextButton", {
    Name = "Close",
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -45, 0, 14),
    BackgroundColor3 = Color3.fromRGB(48, 34, 49),
    Text = "×",
    TextSize = 22,
    Font = Enum.Font.Gotham,
    TextColor3 = Color3.fromRGB(255, 135, 157),
    AutoButtonColor = false
}, header)
corner(close, 9)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local minimize = make("TextButton", {
    Name = "Minimize",
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -82, 0, 14),
    BackgroundColor3 = C.panel2,
    Text = "—",
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    TextColor3 = C.muted,
    AutoButtonColor = false
}, header)
corner(minimize, 9)

-- Sidebar
local sidebar = make("Frame", {
    Name = "Sidebar",
    Position = UDim2.fromOffset(0, 58),
    Size = UDim2.new(0, 174, 1, -58),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)
make("Frame", {
    Position = UDim2.new(1, -1, 0, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0
}, sidebar)

make("TextLabel", {
    Position = UDim2.fromOffset(18, 19),
    Size = UDim2.fromOffset(130, 18),
    BackgroundTransparency = 1,
    Text = "WORKSPACE",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextColor3 = C.muted
}, sidebar)

local nav = make("Frame", {
    Position = UDim2.fromOffset(10, 48),
    Size = UDim2.new(1, -20, 0, 180),
    BackgroundTransparency = 1
}, sidebar)
make("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, nav)

local content = make("Frame", {
    Name = "Content",
    Position = UDim2.fromOffset(175, 58),
    Size = UDim2.new(1, -175, 1, -58),
    BackgroundTransparency = 1
}, main)

local pages = {}
local navButtons = {}
local currentPage

local function createPage(name)
    local page = make("ScrollingFrame", {
        Name = name,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.blue,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, content)
    padding(page, 22)
    make("UIListLayout", {Padding = UDim.new(0, 13), SortOrder = Enum.SortOrder.LayoutOrder}, page)
    pages[name] = page
    return page
end

local function showPage(name)
    currentPage = name
    for pageName, page in pairs(pages) do page.Visible = pageName == name end
    for pageName, button in pairs(navButtons) do
        local active = pageName == name
        button.BackgroundColor3 = active and Color3.fromRGB(39, 49, 78) or C.panel
        button.TextColor3 = active and C.text or C.muted
        local bar = button:FindFirstChild("ActiveBar")
        if bar then bar.BackgroundTransparency = active and 0 or 1 end
    end
end

local function addNav(name, icon, order)
    local button = make("TextButton", {
        Name = name .. "Button",
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = C.panel,
        BackgroundTransparency = 0,
        Text = "   " .. icon .. "     " .. name,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = C.muted,
        AutoButtonColor = false,
        LayoutOrder = order
    }, nav)
    corner(button, 9)
    local bar = make("Frame", {
        Name = "ActiveBar",
        Size = UDim2.new(0, 3, 0, 19),
        Position = UDim2.new(0, 0, 0.5, -9),
        BackgroundColor3 = C.blue,
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }, button)
    corner(bar, 3)
    navButtons[name] = button
    button.MouseButton1Click:Connect(function() showPage(name) end)
end

local function label(parent, text, size, color, height)
    return make("TextLabel", {
        Size = UDim2.new(1, 0, 0, height or 24),
        BackgroundTransparency = 1,
        Text = text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Enum.Font.GothamBold,
        TextSize = size or 18,
        TextColor3 = color or C.text
    }, parent)
end

local function card(parent, height)
    local frame = make("Frame", {
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = C.panel,
        BorderSizePixel = 0
    }, parent)
    corner(frame, 12)
    outline(frame, C.stroke, 0.55)
    return frame
end

local function section(parent, titleText, description)
    local frame = card(parent, description and 70 or 54)
    padding(frame, 13)
    label(frame, titleText, 13, C.text, 22)
    if description then
        local sub = make("TextLabel", {
            Position = UDim2.fromOffset(0, 24),
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundTransparency = 1,
            Text = description,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = C.muted
        }, frame)
    end
    return frame
end

local function toggle(parent, titleText, subtitle, default)
    local frame = card(parent, 58)
    padding(frame, 12)
    label(frame, titleText, 12, C.text, 19)
    local sub = make("TextLabel", {
        Position = UDim2.fromOffset(0, 20),
        Size = UDim2.new(1, -65, 0, 18),
        BackgroundTransparency = 1,
        Text = subtitle or "Visual setting",
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextColor3 = C.muted
    }, frame)
    local state = default == true
    local switch = make("TextButton", {
        Size = UDim2.fromOffset(38, 21),
        Position = UDim2.new(1, -48, 0.5, -10),
        BackgroundColor3 = state and C.blue or C.panel2,
        Text = "",
        AutoButtonColor = false
    }, frame)
    corner(switch, 20)
    local knob = make("Frame", {
        Size = UDim2.fromOffset(15, 15),
        Position = state and UDim2.new(1, -18, 0.5, -7) or UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0
    }, switch)
    corner(knob, 20)
    switch.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(switch, TweenInfo.new(0.16), {
            BackgroundColor3 = state and C.blue or C.panel2
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = state and UDim2.new(1, -18, 0.5, -7) or UDim2.fromOffset(3, 3)
        }):Play()
    end)
end

-- Pages
local home = createPage("Overview")
label(home, "Overview", 21)
label(home, "Welcome back. Your interface is ready.", 10, C.muted, 18)

local stats = make("Frame", {
    Size = UDim2.new(1, 0, 0, 82),
    BackgroundTransparency = 1
}, home)
make("UIGridLayout", {
    CellSize = UDim2.new(0.32, 0, 1, 0),
    CellPadding = UDim2.new(0.02, 0, 0, 0),
    SortOrder = Enum.SortOrder.LayoutOrder
}, stats)

local function stat(titleText, value, accent)
    local f = card(stats, 82)
    f.Size = UDim2.fromScale(1, 1)
    padding(f, 12)
    label(f, titleText, 9, C.muted, 17)
    label(f, value, 20, accent or C.text, 29)
end
stat("INTERFACE", "ONLINE", C.green)
stat("VERSION", "1.0.0", C.blue)
stat("MODE", "VISUAL", C.purple)

section(home, "Quick information", "This is a standalone interface mockup. Controls only change their visual state.")
section(home, "Design", "Dark panels, blue-violet accents, rounded cards and a draggable window.")

local visuals = createPage("Visuals")
label(visuals, "Visual settings", 21)
label(visuals, "Demonstration switches — no game interaction.", 10, C.muted, 18)
toggle(visuals, "Show interface effects", "Example visual toggle", true)
toggle(visuals, "Compact layout", "Example visual toggle", false)
toggle(visuals, "Accent animation", "Example visual toggle", true)
toggle(visuals, "Show status labels", "Example visual toggle", true)

local settings = createPage("Settings")
label(settings, "Settings", 21)
label(settings, "Customize the interface preview.", 10, C.muted, 18)
toggle(settings, "Remember window position", "Visual demo only", false)
toggle(settings, "Show welcome panel", "Visual demo only", true)
toggle(settings, "Reduced motion", "Visual demo only", false)

local about = createPage("About")
label(about, "About MM2 Hub", 21)
section(about, "MM2 Interface", "An original Pulse-inspired layout experiment made for Roblox Studio.")
section(about, "No gameplay features", "This project contains interface elements only. It does not include cheats, ESP, farming, teleportation or combat automation.")
section(about, "Usage", "Place this file as a LocalScript in StarterPlayerScripts.")

addNav("Overview", "⌂", 1)
addNav("Visuals", "◈", 2)
addNav("Settings", "⚙", 3)
addNav("About", "ⓘ", 4)
showPage("Overview")

-- Minimize / restore
local minimized = false
local fullSize = main.Size
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        content.Visible = false
        sidebar.Visible = false
        TweenService:Create(main, TweenInfo.new(0.2), {
            Size = UDim2.fromOffset(690, 58)
        }):Play()
        minimize.Text = "+"
    else
        TweenService:Create(main, TweenInfo.new(0.2), {
            Size = fullSize
        }):Play()
        task.delay(0.2, function()
            if main.Parent then
                content.Visible = true
                sidebar.Visible = true
            end
        end)
        minimize.Text = "—"
    end
end)

-- Drag window from header
local dragging = false
local dragStart
local startPosition
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Small entrance animation
main.BackgroundTransparency = 1
main.Position = main.Position + UDim2.fromOffset(0, 12)
TweenService:Create(main, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0,
    Position = UDim2.new(0.5, -345, 0.5, -220)
}):Play()
