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
    Size = UDim2.new(1, -20, 0, 235),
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


-- Cosmetic wings and user-supplied animation playback (local character only)
local animationsPage = createPage("Animations")
label(animationsPage, "Animations & cosmetics", 21)
label(animationsPage, "Your avatar only • cosmetic effects", 10, C.muted, 18)

local wingEnabled = false
local wingFlapping = false
local wingColor = Color3.fromRGB(224, 232, 255)
local wingMotors = {}
local wingModel
local flapToken = 0

local function clearWings()
    flapToken += 1
    wingMotors = {}
    if wingModel then
        wingModel:Destroy()
        wingModel = nil
    end
end

local function makeWingPart(parent, name, size, cf, color, material)
    local part = make("WedgePart", {
        Name = name,
        Size = size,
        CFrame = cf,
        Color = color,
        Material = material or Enum.Material.Neon,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Massless = true,
        Anchored = false,
        CastShadow = false
    }, parent)
    return part
end

local function createWings()
    clearWings()
    local character = player.Character
    if not character then return false end
    local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
    if not torso or not torso:IsA("BasePart") then return false end

    wingModel = make("Model", {Name = "MM2_LocalCosmeticWings"}, character)

    for _, sign in ipairs({-1, 1}) do
        local base = make("Part", {
            Name = sign == -1 and "LeftWingRoot" or "RightWingRoot",
            Size = Vector3.new(0.22, 0.22, 0.22),
            Transparency = 1,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            Massless = true,
            Anchored = false,
            CFrame = torso.CFrame
        }, wingModel)

        local motor = make("Motor6D", {
            Name = sign == -1 and "LeftWingMotor" or "RightWingMotor",
            Part0 = torso,
            Part1 = base,
            C0 = CFrame.new(sign * 0.72, 0.25, 0.52) * CFrame.Angles(0, math.rad(sign * 10), math.rad(sign * 12)),
            C1 = CFrame.new()
        }, torso)
        table.insert(wingMotors, {motor = motor, sign = sign})

        for featherIndex = 1, 5 do
            local spread = featherIndex - 1
            local feather = makeWingPart(
                wingModel,
                "Feather_" .. tostring(sign) .. "_" .. tostring(featherIndex),
                Vector3.new(0.16, 0.55 + spread * 0.09, 0.13),
                base.CFrame * CFrame.new(sign * (0.18 + spread * 0.16), 0.08 - spread * 0.055, 0.02),
                wingColor,
                Enum.Material.Neon
            )
            local weld = make("WeldConstraint", {
                Part0 = base,
                Part1 = feather
            }, feather)
        end
    end
    return true
end

local function setWings(enabled)
    wingEnabled = enabled
    if enabled then
        if not createWings() then
            wingEnabled = false
            return false
        end
    else
        clearWings()
    end
    return true
end

local function startWingFlap()
    flapToken += 1
    local thisToken = flapToken
    task.spawn(function()
        while wingFlapping and wingEnabled and thisToken == flapToken do
            for _, item in ipairs(wingMotors) do
                if item.motor.Parent then
                    TweenService:Create(item.motor, TweenInfo.new(0.34, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        C0 = CFrame.new(item.sign * 0.72, 0.25, 0.52)
                            * CFrame.Angles(0, math.rad(item.sign * 10), math.rad(item.sign * 48))
                    }):Play()
                end
            end
            task.wait(0.36)
            for _, item in ipairs(wingMotors) do
                if item.motor.Parent then
                    TweenService:Create(item.motor, TweenInfo.new(0.34, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        C0 = CFrame.new(item.sign * 0.72, 0.25, 0.52)
                            * CFrame.Angles(0, math.rad(item.sign * 10), math.rad(item.sign * 12))
                    }):Play()
                end
            end
            task.wait(0.36)
        end
    end)
end

local function makeActionButton(parent, text, xScale, width, callback)
    local button = make("TextButton", {
        Size = UDim2.new(xScale, width or 0, 0, 34),
        BackgroundColor3 = C.panel2,
        Text = text,
        TextColor3 = C.text,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, parent)
    corner(button, 8)
    outline(button, C.stroke, 0.45)
    button.MouseButton1Click:Connect(callback)
    return button
end

local wingCard = card(animationsPage, 148)
padding(wingCard, 13)
label(wingCard, "Wings", 13, C.text, 20)
make("TextLabel", {
    Position = UDim2.fromOffset(0, 21),
    Size = UDim2.new(1, 0, 0, 18),
    BackgroundTransparency = 1,
    Text = "Attach animated cosmetic wings to your own avatar.",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextColor3 = C.muted
}, wingCard)

local wingStatus = make("TextLabel", {
    Position = UDim2.fromOffset(0, 43),
    Size = UDim2.new(1, 0, 0, 16),
    BackgroundTransparency = 1,
    Text = "Wings: OFF",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.GothamMedium,
    TextSize = 9,
    TextColor3 = C.muted
}, wingCard)

local wingToggle, flapToggle
wingToggle = makeActionButton(wingCard, "Enable wings", 0, 112, function()
    if wingEnabled then
        setWings(false)
        wingStatus.Text = "Wings: OFF"
        wingToggle.Text = "Enable wings"
    else
        local ok = setWings(true)
        wingStatus.Text = ok and "Wings: ON" or "Wings: unavailable for this rig"
        wingToggle.Text = ok and "Disable wings" or "Enable wings"
    end
end)
wingToggle.Position = UDim2.new(0, 0, 0, 91)

flapToggle = makeActionButton(wingCard, "Start flapping", 0, 112, function()
    if not wingEnabled then
        wingStatus.Text = "Enable wings first"
        return
    end
    wingFlapping = not wingFlapping
    if wingFlapping then
        startWingFlap()
        flapToggle.Text = "Stop flapping"
    else
        flapToken += 1
        flapToggle.Text = "Start flapping"
    end
end)
flapToggle.Position = UDim2.new(0, 122, 0, 91)

local colorCard = card(animationsPage, 91)
padding(colorCard, 13)
label(colorCard, "Wing color", 12, C.text, 19)
local colorRow = make("Frame", {
    Position = UDim2.fromOffset(0, 34),
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundTransparency = 1
}, colorCard)
local colors = {
    {name = "Ice", color = Color3.fromRGB(190, 225, 255)},
    {name = "Violet", color = Color3.fromRGB(170, 120, 255)},
    {name = "Rose", color = Color3.fromRGB(255, 135, 190)},
    {name = "Gold", color = Color3.fromRGB(255, 211, 115)}
}
for index, preset in ipairs(colors) do
    local button = make("TextButton", {
        Size = UDim2.new(0.23, 0, 1, 0),
        Position = UDim2.new((index - 1) * 0.255, 0, 0, 0),
        BackgroundColor3 = preset.color,
        Text = preset.name,
        TextColor3 = Color3.fromRGB(20, 22, 30),
        TextSize = 9,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, colorRow)
    corner(button, 8)
    button.MouseButton1Click:Connect(function()
        wingColor = preset.color
        if wingEnabled then
            local wasFlapping = wingFlapping
            setWings(true)
            if wasFlapping then startWingFlap() end
        end
    end)
end

local animCard = card(animationsPage, 445)
padding(animCard, 13)
label(animCard, "Каталог анимаций", 13, C.text, 20)
make("TextLabel", {
    Position = UDim2.fromOffset(0, 22),
    Size = UDim2.new(1, 0, 0, 18),
    BackgroundTransparency = 1,
    Text = "Добавляй свои Animation ID и запускай их на своём персонаже.",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextColor3 = C.muted
}, animCard)

local nameInput = make("TextBox", {
    Position = UDim2.fromOffset(0, 46),
    Size = UDim2.new(0.42, -5, 0, 32),
    BackgroundColor3 = C.panel2,
    Text = "",
    PlaceholderText = "Название",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, animCard)
corner(nameInput, 8)
outline(nameInput, C.stroke, 0.4)

local animationInput = make("TextBox", {
    Position = UDim2.new(0.42, 5, 0, 46),
    Size = UDim2.new(0.58, -5, 0, 32),
    BackgroundColor3 = C.panel2,
    Text = "",
    PlaceholderText = "Animation ID",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, animCard)
corner(animationInput, 8)
outline(animationInput, C.stroke, 0.4)

local animationStatus = make("TextLabel", {
    Position = UDim2.fromOffset(0, 82),
    Size = UDim2.new(1, 0, 0, 17),
    BackgroundTransparency = 1,
    Text = "Список пуст — добавь название и ID.",
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextColor3 = C.muted
}, animCard)

local savedAnimations = {}
local currentTrack
local loopEnabled = true

local function stopCurrentAnimation()
    if currentTrack then
        pcall(function() currentTrack:Stop(0.2) end)
        currentTrack = nil
    end
end

local function playAnimationById(id)
    id = tostring(id or ""):match("%d+")
    if not id then
        animationStatus.Text = "Укажи числовой Animation ID."
        return false
    end

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        animationStatus.Text = "Персонаж ещё не загружен."
        return false
    end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = make("Animator", {}, humanoid)
    end

    stopCurrentAnimation()
    local animation = make("Animation", {
        Name = "MM2CustomAnimation",
        AnimationId = "rbxassetid://" .. id
    })
    local ok, result = pcall(function()
        local track = animator:LoadAnimation(animation)
        track.Priority = Enum.AnimationPriority.Action
        track.Looped = loopEnabled
        track:Play(0.2)
        return track
    end)
    animation:Destroy()

    if not ok then
        animationStatus.Text = "Не удалось загрузить ID — проверь доступ к анимации."
        return false
    end

    currentTrack = result
    animationStatus.Text = "Воспроизводится ID: " .. id
    return true
end

local searchInput = make("TextBox", {
    Position = UDim2.fromOffset(0, 105),
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = C.panel2,
    Text = "",
    PlaceholderText = "Поиск по названию или ID...",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, animCard)
corner(searchInput, 8)
outline(searchInput, C.stroke, 0.4)

local animationList = make("ScrollingFrame", {
    Name = "AnimationList",
    Position = UDim2.fromOffset(0, 143),
    Size = UDim2.new(1, 0, 0, 210),
    BackgroundColor3 = C.panel2,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.blue,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, animCard)
corner(animationList, 8)
padding(animationList, 7)
local animationListLayout = make("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, animationList)

local function refreshAnimationList()
    for _, child in ipairs(animationList:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end

    local query = searchInput.Text:lower()
    local shown = 0
    for index, item in ipairs(savedAnimations) do
        local matches = query == ""
            or item.name:lower():find(query, 1, true)
            or item.id:find(query, 1, true)

        if matches then
            shown += 1
            local row = make("Frame", {
                Name = "Animation_" .. index,
                Size = UDim2.new(1, -2, 0, 34),
                BackgroundColor3 = C.panel,
                BorderSizePixel = 0,
                LayoutOrder = index
            }, animationList)
            corner(row, 7)

            make("TextLabel", {
                Position = UDim2.fromOffset(8, 0),
                Size = UDim2.new(1, -126, 1, 0),
                BackgroundTransparency = 1,
                Text = item.name .. "  ·  " .. item.id,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Font = Enum.Font.GothamMedium,
                TextSize = 9,
                TextColor3 = C.text
            }, row)

            local play = make("TextButton", {
                Position = UDim2.new(1, -112, 0, 4),
                Size = UDim2.fromOffset(34, 26),
                BackgroundColor3 = C.blue,
                Text = "▶",
                TextColor3 = Color3.new(1, 1, 1),
                TextSize = 10,
                Font = Enum.Font.GothamBold,
                AutoButtonColor = false
            }, row)
            corner(play, 6)
            play.MouseButton1Click:Connect(function()
                playAnimationById(item.id)
            end)

            local favorite = make("TextButton", {
                Position = UDim2.new(1, -73, 0, 4),
                Size = UDim2.fromOffset(30, 26),
                BackgroundColor3 = C.panel2,
                Text = item.favorite and "★" or "☆",
                TextColor3 = Color3.fromRGB(255, 207, 105),
                TextSize = 14,
                Font = Enum.Font.GothamBold,
                AutoButtonColor = false
            }, row)
            corner(favorite, 6)
            favorite.MouseButton1Click:Connect(function()
                item.favorite = not item.favorite
                refreshAnimationList()
            end)

            local remove = make("TextButton", {
                Position = UDim2.new(1, -37, 0, 4),
                Size = UDim2.fromOffset(30, 26),
                BackgroundColor3 = Color3.fromRGB(65, 38, 51),
                Text = "×",
                TextColor3 = Color3.fromRGB(255, 145, 165),
                TextSize = 15,
                Font = Enum.Font.GothamBold,
                AutoButtonColor = false
            }, row)
            corner(remove, 6)
            remove.MouseButton1Click:Connect(function()
                table.remove(savedAnimations, index)
                refreshAnimationList()
                animationStatus.Text = "Анимация удалена из списка."
            end)
        end
    end

    if shown == 0 then
        local empty = make("TextLabel", {
            Size = UDim2.new(1, -4, 0, 34),
            BackgroundTransparency = 1,
            Text = query == "" and "Пока нет сохранённых анимаций." or "Совпадений не найдено.",
            TextColor3 = C.muted,
            Font = Enum.Font.Gotham,
            TextSize = 9
        }, animationList)
    end
end

local addAnimationButton = makeActionButton(animCard, "Добавить в каталог", 0.64, 0, function()
    local id = animationInput.Text:match("^%s*(%d+)%s*$")
    local name = nameInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
    if not id or name == "" then
        animationStatus.Text = "Заполни название и числовой ID."
        return
    end
    for _, item in ipairs(savedAnimations) do
        if item.id == id then
            animationStatus.Text = "Этот ID уже есть в каталоге."
            return
        end
    end
    table.insert(savedAnimations, {name = name, id = id, favorite = false})
    nameInput.Text = ""
    animationInput.Text = ""
    refreshAnimationList()
    animationStatus.Text = "Добавлено: " .. name
end)
addAnimationButton.Position = UDim2.new(0, 0, 0, 365)

local loopButton
loopButton = makeActionButton(animCard, "Повтор: ВКЛ", 0.32, 0, function()
    loopEnabled = not loopEnabled
    loopButton.Text = loopEnabled and "Повтор: ВКЛ" or "Повтор: ВЫКЛ"
    if currentTrack then currentTrack.Looped = loopEnabled end
end)
loopButton.Position = UDim2.new(0.68, 0, 0, 365)

local stopButton = makeActionButton(animCard, "Остановить воспроизведение", 1, 0, function()
    stopCurrentAnimation()
    animationStatus.Text = "Воспроизведение остановлено."
end)
stopButton.Position = UDim2.new(0, 0, 0, 403)

searchInput:GetPropertyChangedSignal("Text"):Connect(refreshAnimationList)
refreshAnimationList()

player.CharacterAdded:Connect(function()
    clearWings()
    wingEnabled = false
    wingFlapping = false
    wingToggle.Text = "Enable wings"
    flapToggle.Text = "Start flapping"
    wingStatus.Text = "Wings: OFF"
    stopCurrentAnimation()
end)

addNav("Animations", "✦", 5)

-- Small entrance animation
main.BackgroundTransparency = 1
main.Position = main.Position + UDim2.fromOffset(0, 12)
TweenService:Create(main, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0,
    Position = UDim2.new(0.5, -345, 0.5, -220)
}):Play()
