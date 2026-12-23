--[[
    2/22/2026
    Library.lua
    Purpose:
        NH ui library

    Author: @joestar._3
    Dependencies:
        None
]]

-- hi guys

if getgenv().Library and getgenv().Library.Exit then
    getgenv().Library:Exit()
end

-- Bad executor support (atleast by a bit)
cloneref = cloneref or function(Object) return Object end

--#region Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = cloneref(game:GetService("CoreGui"))
local GuiService = game:GetService("GuiService")
--#endregion

gethui = gethui or function() return CoreGui end

--#region Variables
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = cloneref(LocalPlayer:GetMouse())
local GuiInset = GuiService:GetGuiInset().Y
local BlockedWindowInputs = {
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
    Enum.KeyCode.Space,
    Enum.KeyCode.LeftShift,
    Enum.KeyCode.RightShift,
    Enum.KeyCode.LeftControl,
    Enum.KeyCode.RightControl,
    Enum.KeyCode.LeftAlt,
    Enum.KeyCode.RightAlt,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.Return,
    Enum.KeyCode.KeypadEnter,
    Enum.KeyCode.Slash,
    Enum.KeyCode.Backquote,
    Enum.KeyCode.Tab,
    Enum.KeyCode.E,
    Enum.KeyCode.Q,
    Enum.KeyCode.R,
    Enum.KeyCode.F,
    Enum.KeyCode.C,
    Enum.KeyCode.Z,
    Enum.KeyCode.X,
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.Six,
    Enum.KeyCode.Seven,
    Enum.KeyCode.Eight,
    Enum.KeyCode.Nine,
    Enum.KeyCode.Zero
}
--#endregion

local Library = {
    Flags = {},
    MenuKeybind = tostring(Enum.KeyCode.X),

    Directory = "universal",
    Folders = {
        Assets = "/Assets",
        Configs = "/Configs"
    },

    FontSize = 9,

    Animation = {
        Time = 0.3,
        Style = "Quint",
        Direction = "Out"
    },

    Theme = nil,

    -- Ignore below
    Threads = {},
    Connections = {},
    Notifications = {},
    SetFlags = {},

    ThemingStuff = {},
    ThemeMap = {},

    OpenFrames = {},
    WindowVisibilityBindings = {},
    WindowOpenState = true,
    InputBlockAction = "NH_UI_INPUT_BLOCK",
    BackgroundEffects = nil,
    BackgroundBlurEnabled = true,
    BackgroundSnowEnabled = true,
    CopiedColor = nil,
    LayoutRegistry = {},
    SettingsWidgets = {},
    ActiveConfirmDialog = nil,
    MouseCursor = nil,
    MouseStateBeforeOpen = nil,

    Holder = nil,
    UnusedHolder = nil,

    Font = nil
}
do
    Library.__index = Library

    local Flags = Library.Flags
    local SetFlags = Library.SetFlags

    local Keys = {
        ["Unknown"]          = "Unknown",
        ["Backspace"]        = "Back",
        ["Tab"]              = "Tab",
        ["Clear"]            = "Clear",
        ["Return"]           = "Return",
        ["Pause"]            = "Pause",
        ["Escape"]           = "Escape",
        ["Space"]            = "Space",
        ["QuotedDouble"]     = '"',
        ["Hash"]             = "#",
        ["Dollar"]           = "$",
        ["Percent"]          = "%",
        ["Ampersand"]        = "&",
        ["Quote"]            = "'",
        ["LeftParenthesis"]  = "(",
        ["RightParenthesis"] = " )",
        ["Asterisk"]         = "*",
        ["Plus"]             = "+",
        ["Comma"]            = ",",
        ["Minus"]            = "-",
        ["Period"]           = ".",
        ["Slash"]            = "`",
        ["Three"]            = "3",
        ["Seven"]            = "7",
        ["Eight"]            = "8",
        ["Colon"]            = ":",
        ["Semicolon"]        = ";",
        ["LessThan"]         = "<",
        ["GreaterThan"]      = ">",
        ["Question"]         = "?",
        ["Equals"]           = "=",
        ["At"]               = "@",
        ["LeftBracket"]      = "LeftBracket",
        ["RightBracket"]     = "RightBracked",
        ["BackSlash"]        = "BackSlash",
        ["Caret"]            = "^",
        ["Underscore"]       = "_",
        ["Backquote"]        = "`",
        ["LeftCurly"]        = "{",
        ["Pipe"]             = "|",
        ["RightCurly"]       = "}",
        ["Tilde"]            = "~",
        ["Delete"]           = "Delete",
        ["End"]              = "End",
        ["KeypadZero"]       = "Keypad0",
        ["KeypadOne"]        = "Keypad1",
        ["KeypadTwo"]        = "Keypad2",
        ["KeypadThree"]      = "Keypad3",
        ["KeypadFour"]       = "Keypad4",
        ["KeypadFive"]       = "Keypad5",
        ["KeypadSix"]        = "Keypad6",
        ["KeypadSeven"]      = "Keypad7",
        ["KeypadEight"]      = "Keypad8",
        ["KeypadNine"]       = "Keypad9",
        ["KeypadPeriod"]     = "KeypadP",
        ["KeypadDivide"]     = "KeypadD",
        ["KeypadMultiply"]   = "KeypadM",
        ["KeypadMinus"]      = "KeypadM",
        ["KeypadPlus"]       = "KeypadP",
        ["KeypadEnter"]      = "KeypadE",
        ["KeypadEquals"]     = "KeypadE",
        ["Insert"]           = "Insert",
        ["Home"]             = "Home",
        ["PageUp"]           = "PageUp",
        ["PageDown"]         = "PageDown",
        ["RightShift"]       = "RightShift",
        ["LeftShift"]        = "LeftShift",
        ["RightControl"]     = "RightControl",
        ["LeftControl"]      = "LeftControl",
        ["LeftAlt"]          = "LeftAlt",
        ["RightAlt"]         = "RightAlt"
    }

    -- Folders
    if not isfolder(Library.Directory) then
        makefolder(Library.Directory)
    end

    for _, Folder in Library.Folders do
        if not isfolder(Library.Directory .. Folder) then
            makefolder(Library.Directory .. Folder)
        end
    end

    local Themes = {
        ["Preset"] = {
            ["Background"] = Color3.fromRGB(16, 17, 20),
            ["Outline"] = Color3.fromRGB(36, 38, 45),
            ["Border"] = Color3.fromRGB(7, 8, 10),
            ["Accent"] = Color3.fromRGB(152, 188, 255),
            ["Risky"] = Color3.fromRGB(255, 50, 50),
            ["Light Border"] = Color3.fromRGB(12, 8, 12),
            ["Border 2"] = Color3.fromRGB(5, 10, 14),
            ["Text"] = Color3.fromRGB(180, 180, 180),
            ["Section"] = Color3.fromRGB(20, 21, 25),
            ["Element"] = Color3.fromRGB(28, 29, 35),
            ["Hovered Element"] = Color3.fromRGB(36, 38, 45),
            ["Inactive Text"] = Color3.fromRGB(100, 100, 100)
        }
    }

    Library.Theme = Themes.Preset

    -- Custom Font
    local CustomFont = {}
    do
        function CustomFont:New(Name, Weight, Style, Data)
            if not isfile(Data.Id) then
                writefile(Data.Id, game:HttpGet(Data.Url))
            end

            local Data = {
                name = Name,
                faces = {
                    {
                        name = Name,
                        weight = Weight,
                        style = Style,
                        assetId = getcustomasset(Data.Id)
                    }
                }
            }

            writefile(`{Library.Directory .. Library.Folders.Assets}/{Name}.font`, HttpService:JSONEncode(Data))
            return Font.new(getcustomasset(`{Library.Directory .. Library.Folders.Assets}/{Name}.font`))
        end

        Library.Font = CustomFont:New("SmallestPixel7", 400, "Regular", {
            Id = "SmallestPixel7",
            Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/smallest_pixel-7.ttf"
        })
    end

    Library.Exit = function(Self)
        Self:ApplyWindowInputState(false)

        if Self.BackgroundEffects then
            Self.BackgroundEffects.IsSnowing = false

            if Self.BackgroundEffects.BlurEffect and Self.BackgroundEffects.BlurEffect.Parent then
                Self.BackgroundEffects.BlurEffect:Destroy()
            end

            if Self.BackgroundEffects.Background and Self.BackgroundEffects.Background.Parent then
                Self.BackgroundEffects.Background:Destroy()
            end
        end

        for _, Connection in Library.Connections do
            Connection:Disconnect()
        end

        for _, Thread in Library.Threads do
            coroutine.close(Thread)
        end

        if Self.Holder then
            Self.Holder.Instance:Destroy()
        end

        if Self.UnusedHolder then
            Self.UnusedHolder.Instance:Destroy()
        end

        Library = nil
        getgenv().Library = nil
    end

    Library.Create = function(Self, Class, Properties)
        local Data = {
            Class = Class,
            Properties = Properties,
            Instance = Instance.new(Class)
        }

        for Index, Property in Properties do
            if Property == "FontFace" then
                Data.Instance[Property] = Library.Font
                continue
            end

            if Property == "TextSize" then
                Data.Instance[Property] = Library.FontSize
                continue
            end

            if Property == "Name" then
                Data.Instance[Property] = "\0"
                continue
            end

            if Class == "TextButton" then
                if Property == "AutoButtonColor" then
                    Data.Instance[Property] = false
                    continue
                end

                if Property == "Text" then
                    Data.Instance[Property] = ""
                    continue
                end
            end

            Data.Instance[Index] = Property
        end

        return setmetatable(Data, Library)
    end

    Library.Thread = function(Self, Function)
        local NewThread = coroutine.create(Function)

        coroutine.wrap(function()
            coroutine.resume(NewThread)
        end)()

        table.insert(Library.Threads, NewThread)
        return NewThread
    end

    Library.Connect = function(Self, Signal, Callback)
        local Connection

        if Self.Instance then
            if Self.Instance[Signal] then
                Connection = Self.Instance[Signal]:Connect(Callback)
            else
                Connection = Signal:Connect(Callback)
            end
        else
            Connection = Signal:Connect(Callback)
        end

        table.insert(Library.Connections, Connection)
        return Connection
    end

    Library.Tween = function(Self, Properties, Info, IsRawItem)
        local Object = Self.Instance or IsRawItem
        Info = Info or
            TweenInfo.new(Library.Animation.Time, Enum.EasingStyle[Library.Animation.Style],
                Enum.EasingDirection[Library.Animation.Direction])

        if not Object then
            return
        end

        local NewTween = TweenService:Create(Object, Info, Properties)
        NewTween:Play()

        return NewTween
    end

    Library.GetTweenProperty = function(Self, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then
            return {}
        end

        if Object:IsA("Frame") then
            return { "BackgroundTransparency" }
        elseif Object:IsA("TextLabel") or Object:IsA("TextButton") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
            return { "BackgroundTransparency", "ImageTransparency" }
        elseif Object:IsA("ScrollingFrame") then
            return { "BackgroundTransparency", "ScrollBarImageTransparency" }
        elseif Object:IsA("TextBox") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("UIStroke") then
            return { "Transparency" }
        end
    end

    Library.Fade = function(Self, Property, Visibility, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then
            return
        end

        local OldTransparency = Object[Property]
        Object[Property] = Visibility and 1 or OldTransparency

        local NewTween = Library:Tween({
            [Property] = Visibility and OldTransparency or 1
        }, nil, Object)

        Library:Connect(NewTween.Completed, function()
            if not Visibility then
                task.wait()
                Object[Property] = OldTransparency
            end
        end)

        return NewTween
    end

    Library.FadeDescendants = function(Self, Visibility, Callback)
        if Visibility then
            Self.Instance.Visible = true
        end

        local NewTween

        local Children = Self.Instance:GetDescendants()
        table.insert(Children, Self.Instance)

        for _, Child in Children do
            local TransparencyProperty = Library:GetTweenProperty(Child)

            if not TransparencyProperty then
                continue
            end

            if type(TransparencyProperty) == "table" then
                for _, Property in TransparencyProperty do
                    NewTween = Library:Fade(Property, Visibility, Child)
                end
            else
                NewTween = Library:Fade(TransparencyProperty, Visibility, Child)
            end
        end

        Library:Connect(NewTween.Completed, function()
            if Callback and type(Callback) == "function" then
                Callback()
            end

            Self.Instance.Visible = Visibility
        end)
    end

    Library.MakeDraggable = function(Self)
        if not Self.Instance then
            return
        end

        local Gui = Self.Instance
        local Dragging = false
        local DragStart
        local StartPosition

        local Set = function(Input)
            local DragDelta = Input.Position - DragStart
            local NewX = StartPosition.X.Offset + DragDelta.X
            local NewY = StartPosition.Y.Offset + DragDelta.Y

            local ScreenSize = Gui.Parent.AbsoluteSize
            local GuiSize = Gui.AbsoluteSize

            NewX = math.clamp(NewX, 0, ScreenSize.X - GuiSize.X)
            NewY = math.clamp(NewY, 0, ScreenSize.Y - GuiSize.Y)

            local MainWindow = Library.MainWindowFrame
            if Gui ~= MainWindow
                and Library.WindowOpenState
                and MainWindow
                and MainWindow.Parent == Gui.Parent
                and MainWindow.Visible
            then
                local PanelPosition = MainWindow.AbsolutePosition
                local PanelSize = MainWindow.AbsoluteSize
                local PanelLeft = PanelPosition.X
                local PanelTop = PanelPosition.Y
                local PanelRight = PanelLeft + PanelSize.X
                local PanelBottom = PanelTop + PanelSize.Y

                local OverlapsX = (NewX < PanelRight) and ((NewX + GuiSize.X) > PanelLeft)
                local OverlapsY = (NewY < PanelBottom) and ((NewY + GuiSize.Y) > PanelTop)

                if OverlapsX and OverlapsY then
                    local LeftGap = math.abs((NewX + GuiSize.X) - PanelLeft)
                    local RightGap = math.abs(NewX - PanelRight)
                    local TopGap = math.abs((NewY + GuiSize.Y) - PanelTop)
                    local BottomGap = math.abs(NewY - PanelBottom)
                    local MinGap = math.min(LeftGap, RightGap, TopGap, BottomGap)

                    if MinGap == LeftGap then
                        NewX = PanelLeft - GuiSize.X
                    elseif MinGap == RightGap then
                        NewX = PanelRight
                    elseif MinGap == TopGap then
                        NewY = PanelTop - GuiSize.Y
                    else
                        NewY = PanelBottom
                    end
                end
            end

            Gui.Position = UDim2.new(0, math.floor(NewX + 0.5), 0, math.floor(NewY + 0.5))
        end

        local InputChanged

        Self:Connect("InputBegan", function(Input)
            if not Library.WindowOpenState then
                return
            end

            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = true
                DragStart = Input.Position
                StartPosition = Gui.Position

                if InputChanged then
                    return
                end

                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End then
                        Dragging = false
                        InputChanged:Disconnect()
                        InputChanged = nil
                    end
                end)
            end
        end)

        Library:Connect(UserInputService.InputChanged, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                if Dragging and not Library.WindowOpenState then
                    Dragging = false
                    return
                end

                if Dragging then
                    Set(Input)
                end
            end
        end)

        return Dragging
    end

    Library.MakeResizeable = function(Self, Minimum)
        if not Self.Instance then
            return
        end

        local Gui = Self.Instance

        local Resizing = false
        local CurrentSide = nil

        local StartMouse = nil
        local StartPosition = nil
        local StartSize = nil

        local EdgeThickness = 2

        local MakeEdge = function(Name, Position, Size)
            local Button = Library:Create("TextButton", {
                Name = "\0",
                Size = Size,
                Position = Position,
                BackgroundColor3 = Color3.fromRGB(166, 147, 243),
                BackgroundTransparency = 1,
                Text = "",
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Parent = Gui,
                ZIndex = 99999,
            })
            Button:AddToTheme({ BackgroundColor3 = "Accent" })

            return Button
        end

        local Edges = {
            {
                Button = MakeEdge(
                    "Left",
                    UDim2.new(0, 0, 0, 0),
                    UDim2.new(0, EdgeThickness, 1, 0)),
                Side = "L"
            },

            {
                Button = MakeEdge(
                    "Right",
                    UDim2.new(1, -EdgeThickness, 0, 0),
                    UDim2.new(0, EdgeThickness, 1, 0)),
                Side = "R"
            },

            {
                Button = MakeEdge(
                    "Top", UDim2.new(0, 0, 0, 0),
                    UDim2.new(1, 0, 0, EdgeThickness)),
                Side = "T"
            },

            {
                Button = MakeEdge(
                    "Bottom",
                    UDim2.new(0, 0, 1, -EdgeThickness),
                    UDim2.new(1, 0, 0, EdgeThickness)),
                Side = "B"
            },
        }

        local BeginResizing = function(Side)
            Resizing = true
            CurrentSide = Side

            StartMouse = UserInputService:GetMouseLocation()

            StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
            StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)

            for Index, Value in Edges do
                Value.Button.Instance.BackgroundTransparency = (Value.Side == Side) and 0 or 1
            end
        end

        local EndResizing = function()
            Resizing = false
            CurrentSide = nil

            for Index, Value in Edges do
                Value.Button.Instance.BackgroundTransparency = 1
            end
        end

        for Index, Value in Edges do
            Value.Button:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginResizing(Value.Side)
                end
            end)
        end

        Library:Connect(UserInputService.InputEnded, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                if Resizing then
                    EndResizing()
                end
            end
        end)

        Library:Connect(RunService.RenderStepped, function()
            if not Resizing or not CurrentSide then
                return
            end

            local MouseLocation = UserInputService:GetMouseLocation()
            local dx = MouseLocation.X - StartMouse.X
            local dy = MouseLocation.Y - StartMouse.Y

            local x, y = StartPosition.X, StartPosition.Y
            local w, h = StartSize.X, StartSize.Y

            if CurrentSide == "L" then
                x = StartPosition.X + dx
                w = StartSize.X - dx
            elseif CurrentSide == "R" then
                w = StartSize.X + dx
            elseif CurrentSide == "T" then
                y = StartPosition.Y + dy
                h = StartSize.Y - dy
            elseif CurrentSide == "B" then
                h = StartSize.Y + dy
            end

            if w < Minimum.X then
                if CurrentSide == "L" then
                    x = x - (Minimum.X - w)
                end
                w = Minimum.X
            end
            if h < Minimum.Y then
                if CurrentSide == "T" then
                    y = y - (Minimum.Y - h)
                end
                h = Minimum.Y
            end

            Self:Tween({ Position = UDim2.fromOffset(x, y) },
                TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
            Self:Tween({ Size = UDim2.fromOffset(w, h) },
                TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
        end)
    end

    Library.IsMouseOverFrame = function(Self)
        if not Self.Instance then
            return
        end

        local Object = Self.Instance

        local MousePosition = Vector2.new(Mouse.X, Mouse.Y)

        return MousePosition.X >= Object.AbsolutePosition.X and
            MousePosition.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X
            and MousePosition.Y >= Object.AbsolutePosition.Y and
            MousePosition.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
    end

    Library.CompareVectors = function(Self, PointA, PointB)
        return (PointA.X < PointB.X) or (PointA.Y < PointB.Y)
    end

    Library.IsClipped = function(Self, Column)
        if not Self.Instance then
            return
        end

        local Parent = Column
        local Object = Self.Instance

        local BoundryTop = Parent.AbsolutePosition
        local BoundryBottom = BoundryTop + Parent.AbsoluteSize

        local Top = Object.AbsolutePosition
        local Bottom = Top + Object.AbsoluteSize

        return Library:CompareVectors(Top, BoundryTop) or Library:CompareVectors(BoundryBottom, Bottom)
    end

    Library.SafeCall = function(Self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, table.unpack(Arguements))

        if not Success then
            warn(Result)
            return false
        end

        return Success, Result
    end

    Library.BindToWindowVisibility = function(Self, Callback)
        if type(Callback) ~= "function" then
            return
        end

        table.insert(Library.WindowVisibilityBindings, Callback)
        Library:SafeCall(Callback, Library.WindowOpenState)
    end

    Library.ApplyWindowInputState = function(Self, Bool)
        if Self.InputBlocker and Self.InputBlocker.Instance then
            Self.InputBlocker.Instance.Visible = Bool and true or false
        end

        if Bool then
            ContextActionService:BindActionAtPriority(Self.InputBlockAction, function(_, State, Input)
                    if State ~= Enum.UserInputState.Begin and State ~= Enum.UserInputState.Change then
                        return Enum.ContextActionResult.Pass
                    end

                    if not Self.WindowOpenState or UserInputService:GetFocusedTextBox() then
                        return Enum.ContextActionResult.Pass
                    end

                    if Input and (tostring(Input.KeyCode) == Self.MenuKeybind or tostring(Input.UserInputType) == Self.MenuKeybind) then
                        return Enum.ContextActionResult.Pass
                    end

                    return Enum.ContextActionResult.Sink
                end, false, 5000,
                Enum.UserInputType.Gamepad1,
                Enum.UserInputType.Gamepad2,
                Enum.UserInputType.Gamepad3,
                Enum.UserInputType.Gamepad4,
                Enum.UserInputType.Gamepad5,
                Enum.UserInputType.Gamepad6,
                Enum.UserInputType.Gamepad7,
                Enum.UserInputType.Gamepad8,
                Enum.UserInputType.MouseWheel,
                Enum.UserInputType.MouseButton2,
                Enum.UserInputType.MouseButton3
            )

            ContextActionService:BindActionAtPriority(Self.InputBlockAction .. "_KEYS", function(_, State)
                if State ~= Enum.UserInputState.Begin and State ~= Enum.UserInputState.Change then
                    return Enum.ContextActionResult.Pass
                end

                if not Self.WindowOpenState or UserInputService:GetFocusedTextBox() then
                    return Enum.ContextActionResult.Pass
                end

                return Enum.ContextActionResult.Sink
            end, false, 5000, table.unpack(BlockedWindowInputs))
            return
        end

        ContextActionService:UnbindAction(Self.InputBlockAction)
        ContextActionService:UnbindAction(Self.InputBlockAction .. "_KEYS")
    end

    Library.SetWindowVisibilityState = function(Self, Bool)
        Library.WindowOpenState = Bool and true or false
        Library:ApplyWindowInputState(Library.WindowOpenState)

        if Library.WindowOpenState then
            Library.MouseStateBeforeOpen = {
                MouseBehavior = UserInputService.MouseBehavior,
                MouseIconEnabled = UserInputService.MouseIconEnabled,
            }
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = false
        elseif Library.MouseStateBeforeOpen then
            UserInputService.MouseBehavior = Library.MouseStateBeforeOpen.MouseBehavior or Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = Library.MouseStateBeforeOpen.MouseIconEnabled ~= false
            Library.MouseStateBeforeOpen = nil
        else
            UserInputService.MouseIconEnabled = true
        end

        if Library.MouseCursor and Library.MouseCursor.Instance then
            Library.MouseCursor.Instance.Visible = Library.WindowOpenState
        end

        if not Library.WindowOpenState then
            for _, OpenFrame in Library.OpenFrames do
                if OpenFrame and OpenFrame.IsOpen and OpenFrame.SetOpen then
                    OpenFrame:SetOpen(false)
                end
            end
        end

        for _, Callback in Library.WindowVisibilityBindings do
            Library:SafeCall(Callback, Library.WindowOpenState)
        end
    end

    Library.RegisterSettingsWidget = function(Self, Data)
        if type(Data) ~= "table" then
            return
        end

        local Name = Data.Name or Data.name
        local Callback = Data.Callback or Data.callback
        if type(Name) ~= "string" or type(Callback) ~= "function" then
            return
        end

        table.insert(Library.SettingsWidgets, {
            Name = Name,
            Flag = Data.Flag or Data.flag or ("UIWidget" .. Name:gsub("%s+", "")),
            Default = Data.Default ~= false,
            Callback = Callback,
            Settings = Data.Settings or Data.settings
        })
    end

    Library.SetupBackgroundEffects = function(Self)
        if Library.BackgroundEffects then
            return
        end

        local Background = Library:Create("Frame", {
            Name = "\0",
            Parent = Library.Holder.Instance,
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            Visible = false,
            ZIndex = 0
        })

        local SnowHolder = Library:Create("Frame", {
            Name = "\0",
            Parent = Background.Instance,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 0
        })

        local BlurEffect = Instance.new("BlurEffect")
        BlurEffect.Size = 0
        BlurEffect.Parent = Camera

        Library.BackgroundEffects = {
            Background = Background.Instance,
            SnowHolder = SnowHolder.Instance,
            BlurEffect = BlurEffect,
            SnowAsset = "http://www.roblox.com/asset/?id=6871196088",
            IsSnowing = false
        }

        Library:Thread(function()
            while Library and Library.BackgroundEffects do
                local Effects = Library.BackgroundEffects

                if not Effects.IsSnowing then
                    task.wait(0.1)
                    continue
                end

                local Holder = Effects.SnowHolder
                if not Holder or not Holder.Parent then
                    task.wait(0.1)
                    continue
                end

                local Width = Holder.AbsoluteSize.X
                local Height = Holder.AbsoluteSize.Y
                if Width <= 0 or Height <= 0 then
                    task.wait(0.1)
                    continue
                end

                local Image = Instance.new("ImageLabel")
                Image.Name = "\0"
                Image.Parent = Holder
                Image.BackgroundTransparency = 1
                Image.Image = Effects.SnowAsset
                Image.ZIndex = 0

                local RandomSize = math.random(5, 8)
                local SpawnX = math.random(0, math.max(0, Width - RandomSize))

                Image.Size = UDim2.new(0, RandomSize, 0, RandomSize)
                Image.Position = UDim2.new(0, SpawnX, 0, -10)

                local FallDuration = math.random(20, 40) / 10
                local SwayX = math.random(-18, 18)
                local GoalPosition = UDim2.new(0, SpawnX + SwayX, 0, Height + 10)

                local FallTween = TweenService:Create(Image,
                    TweenInfo.new(FallDuration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Position = GoalPosition,
                        ImageTransparency = 1
                    })

                FallTween:Play()
                Library:Connect(FallTween.Completed, function()
                    if Image and Image.Parent then
                        Image:Destroy()
                    end
                end)

                task.wait(0.1)
            end
        end)
    end

    Library.SetBackgroundEffectsVisible = function(Self, Bool, Instant)
        local Effects = Library.BackgroundEffects
        if not Effects then
            return
        end

        local HasAnyEffect = Library.BackgroundBlurEnabled or Library.BackgroundSnowEnabled
        local IsVisible = Bool and true or false
        Effects.IsSnowing = IsVisible and Library.BackgroundSnowEnabled

        local TargetTransparency = (IsVisible and HasAnyEffect) and 0.5 or 1
        local TargetBlur = (IsVisible and Library.BackgroundBlurEnabled) and 20 or 0

        if IsVisible and HasAnyEffect then
            Effects.Background.Visible = true
        end

        if Instant then
            Effects.Background.BackgroundTransparency = TargetTransparency
            Effects.BlurEffect.Size = TargetBlur
        else
            local FadeTween = TweenService:Create(Effects.Background,
                TweenInfo.new(0.33, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    BackgroundTransparency = TargetTransparency
                })

            local BlurTween = TweenService:Create(Effects.BlurEffect,
                TweenInfo.new(0.33, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Size = TargetBlur
                })

            FadeTween:Play()
            BlurTween:Play()
        end

        if (not IsVisible) or (not HasAnyEffect) then
            task.delay(0.35, function()
                if not Library or not Library.BackgroundEffects then
                    return
                end

                local CurrentEffects = Library.BackgroundEffects
                if CurrentEffects.IsSnowing then
                    return
                end

                CurrentEffects.Background.Visible = false

                for _, Child in CurrentEffects.SnowHolder:GetChildren() do
                    if Child:IsA("ImageLabel") then
                        Child:Destroy()
                    end
                end
            end)
        end
    end

    Library.SetBackgroundBlurEnabled = function(Self, Bool)
        Library.BackgroundBlurEnabled = Bool and true or false
        Library:SetBackgroundEffectsVisible(Library.WindowOpenState, true)
    end

    Library.SetBackgroundSnowEnabled = function(Self, Bool)
        Library.BackgroundSnowEnabled = Bool and true or false
        Library:SetBackgroundEffectsVisible(Library.WindowOpenState, true)
    end

    Library.Round = function(Self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        return math.floor(Number * Multiplier) / Multiplier
    end

    Library.RegisterLayout = function(Self, Id, Data)
        if type(Id) ~= "string" or Id == "" or type(Data) ~= "table" or not Data.Instance then
            return
        end

        Library.LayoutRegistry[Id] = Data
        return Data
    end

    Library.GetLayoutConfig = function(Self)
        local Layout = {}

        for Id, Data in Library.LayoutRegistry do
            local Instance = Data and Data.Instance
            if not Instance or not Instance.Parent then
                continue
            end

            local Entry = {}
            local Position = Instance.Position

            if Data.SavePosition ~= false then
                Entry.Position = {
                    X = math.floor((tonumber(Position.X.Offset) or 0) + 0.5),
                    Y = math.floor((tonumber(Position.Y.Offset) or 0) + 0.5)
                }
            end

            if Data.SaveSize == true then
                local Size = Instance.Size
                Entry.Size = {
                    X = math.floor((tonumber(Size.X.Offset) or 0) + 0.5),
                    Y = math.floor((tonumber(Size.Y.Offset) or 0) + 0.5)
                }
            end

            if next(Entry) ~= nil then
                Layout[Id] = Entry
            end
        end

        return Layout
    end

    Library.ApplyLayoutConfig = function(Self, Layout)
        if type(Layout) ~= "table" then
            return
        end

        for Id, State in Layout do
            local Data = Library.LayoutRegistry[Id]
            local Instance = Data and Data.Instance
            if not Instance or not Instance.Parent or type(State) ~= "table" then
                continue
            end

            local ParentSize = Instance.Parent.AbsoluteSize
            local MinimumSize = Data.MinimumSize or Vector2.new(0, 0)
            local MaximumSize = Data.MaximumSize

            if Data.SaveSize == true and type(State.Size) == "table" then
                local MaxWidth = math.max(ParentSize.X, MinimumSize.X)
                local MaxHeight = math.max(ParentSize.Y, MinimumSize.Y)

                if typeof(MaximumSize) == "Vector2" then
                    MaxWidth = math.min(MaxWidth, MaximumSize.X)
                    MaxHeight = math.min(MaxHeight, MaximumSize.Y)
                end

                local Width = math.clamp(
                    tonumber(State.Size.X) or Instance.AbsoluteSize.X,
                    math.min(MinimumSize.X, MaxWidth),
                    MaxWidth
                )
                local Height = math.clamp(
                    tonumber(State.Size.Y) or Instance.AbsoluteSize.Y,
                    math.min(MinimumSize.Y, MaxHeight),
                    MaxHeight
                )

                Instance.Size = UDim2.fromOffset(
                    math.floor(Width + 0.5),
                    math.floor(Height + 0.5)
                )
            end

            if Data.SavePosition ~= false and type(State.Position) == "table" then
                local CurrentSize = Instance.AbsoluteSize
                local Width = CurrentSize.X > 0 and CurrentSize.X or (tonumber(Instance.Size.X.Offset) or 0)
                local Height = CurrentSize.Y > 0 and CurrentSize.Y or (tonumber(Instance.Size.Y.Offset) or 0)
                local X = tonumber(State.Position.X) or Instance.Position.X.Offset
                local Y = tonumber(State.Position.Y) or Instance.Position.Y.Offset

                Instance.AnchorPoint = Vector2.new(0, 0)
                Instance.Position = UDim2.fromOffset(
                    math.clamp(math.floor(X + 0.5), 0, math.max(ParentSize.X - Width, 0)),
                    math.clamp(math.floor(Y + 0.5), 0, math.max(ParentSize.Y - Height, 0))
                )
            end
        end
    end

    Library.GetConfig = function(Self)
        local Config = {}

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do
                if type(Value) == "table" and Value.Key then
                    Config[Index] = { Key = tostring(Value.Key), Mode = Value.Mode, Toggled = Value.Toggled }
                elseif type(Value) == "table" and Value.Color then
                    Config[Index] = { Color = "#" .. Value.HexValue, Alpha = Value.Alpha }
                else
                    Config[Index] = Value
                end
            end
        end)

        if not Success then
            warn("Failed to get config:\n" .. Result)
            return
        end

        return HttpService:JSONEncode({
            Flags = Config,
            Layout = Library:GetLayoutConfig()
        })
    end

    Library.LoadConfig = function(Self, Config)
        local Decoded = HttpService:JSONDecode(Config)
        local FlagData = type(Decoded) == "table" and Decoded.Flags or Decoded
        local LayoutData = type(Decoded) == "table" and Decoded.Layout

        local Success, Result = Library:SafeCall(function()
            for Index, Value in FlagData do
                local SetFunction = Library.SetFlags[Index]

                if not SetFunction then
                    continue
                end

                if type(Value) == "table" and Value.Key then
                    SetFunction(Value)
                elseif type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                else
                    SetFunction(Value)
                end
            end

            for Index, Value in FlagData do
                if type(Value) ~= "table" or not Value.Key then
                    continue
                end

                local SetFunction = Library.SetFlags[Index]
                if not SetFunction then
                    continue
                end

                SetFunction(Value)
            end
        end)

        if Success and type(LayoutData) == "table" then
            task.defer(function()
                task.wait()
                Library:ApplyLayoutConfig(LayoutData)
            end)
        end

        return Success, Result
    end

    Library.GetConfigsList = function(Self, Element)
        local List = {}
        local ReturnList = {}

        List = listfiles(Library.Directory .. Library.Folders.Configs)

        for Index = 1, #List do
            local File = List[Index]

            if File:sub(-5) == ".json" then
                local Position = File:find(".json", 1, true)
                local StartPosition = Position

                local Character = File:sub(Position, Position)
                while Character ~= "/" and Character ~= "\\" and Character ~= "" do
                    Position = Position - 1
                    Character = File:sub(Position, Position)
                end

                if Character == "/" or Character == "\\" then
                    table.insert(ReturnList, File:sub(Position + 1, StartPosition - 1))
                end
            end
        end

        Element:Refresh(ReturnList)
    end

    Library.AddToTheme = function(Self, Properties)
        local Object = Self.Instance

        local ThemeData = {
            Item = Object,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                if not Library.Theme[Value] then
                    Object[Property] = Value
                end

                Object[Property] = Library.Theme[Value]
            else
                Object[Property] = Value()
            end
        end

        table.insert(Library.ThemingStuff, ThemeData)
        Library.ThemeMap[Object] = ThemeData
        return Self
    end

    Library.ChangeItemTheme = function(Self, Properties)
        local Object = Self.Instance

        if not Library.ThemingStuff[Object] then
            return
        end

        Library.ThemingStuff[Object].Properties = Properties
        Library.ThemingStuff[Object] = Library.ThemeMap[Object]
    end

    Library.ChangeTheme = function(Self, Theme, Color)
        Library.Theme[Theme] = Color

        for _, Item in Library.ThemingStuff do
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    Item.Item[Property] = Color
                elseif type(Value) == "function" then
                    Item.Item[Property] = Value()
                end
            end
        end
    end

    Library.OnHover = function(Self, OnHoverEnter, OnHoverLeave)
        local Object = Self.Instance

        if not Object then
            return
        end

        Library:Connect(Object.MouseEnter, OnHoverEnter)
        Library:Connect(Object.MouseLeave, OnHoverLeave)
    end

    Library.GlobalUpdateOpenFrames = function(Self)
        local StaleEntries = {}

        for Key, Item in Library.OpenFrames do
            if not Item then
                table.insert(StaleEntries, Key)
                continue
            end

            local IsOpen = Item.IsOpen
            local AttachedButton = Item.AttachedButton
            local Frame = Item.Frame

            local CanUpdateNow = Item.CanUpdateNow

            if not IsOpen then
                table.insert(StaleEntries, Key)
                continue
            end

            if not CanUpdateNow then
                continue
            end

            if not AttachedButton or not AttachedButton.Parent or not Frame or not Frame.Parent then
                table.insert(StaleEntries, Key)
                continue
            end

            if CanUpdateNow and IsOpen then
                local ParentSize = Frame.Parent.AbsoluteSize
                local FrameSize = Frame.AbsoluteSize
                local X = AttachedButton.AbsolutePosition.X
                local Y = AttachedButton.AbsolutePosition.Y + AttachedButton.AbsoluteSize.Y + 10 + GuiInset

                if ParentSize.X > 0 and FrameSize.X > 0 then
                    X = math.clamp(X, 0, math.max(ParentSize.X - FrameSize.X, 0))
                end

                if ParentSize.Y > 0 and FrameSize.Y > 0 then
                    Y = math.clamp(Y, 0, math.max(ParentSize.Y - FrameSize.Y, 0))
                end

                Frame.Position = UDim2.fromOffset(X, Y)
            end
        end

        for _, Key in StaleEntries do
            Library.OpenFrames[Key] = nil
        end
    end

    Library.Holder = Library:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    })

    Library.InputBlocker = Library:Create("TextButton", {
        Parent = Library.Holder.Instance,
        Name = "\0",
        Visible = false,
        Modal = true,
        AutoButtonColor = false,
        Active = true,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 0
    })

    Library.MouseCursor = Library:Create("ImageLabel", {
        Parent = Library.Holder.Instance,
        Name = "\0",
        Visible = false,
        BackgroundTransparency = 1,
        Image = "http://www.roblox.com/asset/?id=5545698398",
        Size = UDim2.new(0, 36, 0, 36),
        ZIndex = 10000
    })

    Library.UnusedHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library:SetupBackgroundEffects()
    Library:SetBackgroundEffectsVisible(false, true)

    Library.NotifHolder = Library:Create("Frame", {
        Name = "\0",
        Parent = Library.Holder.Instance,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 10 + GuiInset),
        Size = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.X
    })

    Library:Create("UIListLayout", {
        Name = "\0",
        Parent = Library.NotifHolder.Instance,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, 6)
    })

    Library:Create("UIPadding", {
        Name = "\0",
        Parent = Library.NotifHolder.Instance,
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8)
    })

    Library:Connect(RunService.RenderStepped, function()
        local MouseCursor = Library.MouseCursor
        if not (MouseCursor and MouseCursor.Instance and Library.WindowOpenState) then
            return
        end

        local MouseLocation = UserInputService:GetMouseLocation()
        MouseCursor.Instance.Position = UDim2.new(0, MouseLocation.X - 18, 0, MouseLocation.Y - 18)
    end)

    do
        Library.CreateColorpicker = function(Self, Data)
            local Colorpicker = {
                Hue = 0,
                Saturation = 0,
                Value = 0,

                Alpha = 0,

                Color = Color3.fromRGB(255, 255, 255),
                HexValue = "#FFFFFF",

                Flag = Data.Flag,
                IsOpen = false,

                Items = {}
            }

            local Items = {}
            do
                Items["ColorpickerButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 22, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(158, 255, 252)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["ColorpickerWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.UnusedHolder.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 1056, 0, 203),
                    Size = UDim2.new(0, 230, 0, 205),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["Shadow"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    ImageColor3 = Color3.fromRGB(103, 164, 255),
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = 0.699999988079071,
                    Size = UDim2.new(1, 25, 1, 25),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = "http://www.roblox.com/asset/?id=18245826428",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    ZIndex = -1,
                    BorderSizePixel = 0,
                    SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79))
                })

                Items["Palette"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 10, 0, 12),
                    Size = UDim2.new(1, -46, 1, -48),
                    BorderSizePixel = 0,
                })

                Items["Saturation"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Saturation"].Instance,
                    Transparency = NumberSequence.new {
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["Value"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Value"].Instance,
                    Rotation = 90,
                    Transparency = NumberSequence.new {
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                })

                Items["PaletteDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(0, 1, 0, 1),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["PaletteDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Hue"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Position = UDim2.new(1, -10, 0, 12),
                    Size = UDim2.new(0, 15, 1, -20),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                    }
                })

                Items["HueDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HueDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["Alpha"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -10),
                    Size = UDim2.new(1, -46, 0, 15),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["AlphaColor"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(158, 255, 252)
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["AlphaColor"].Instance,
                    Transparency = NumberSequence.new {
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                })

                Items["AlphaDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Size = UDim2.new(0, 1, 1, 0),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["AlphaDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["CopyPasteWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.UnusedHolder.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 1056, 0, 203),
                    Size = UDim2.new(0, 96, 0, 44),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"],
                    Visible = false
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CopyPasteWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CopyPasteWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["CopyButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["CopyPasteWindow"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "Copy",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 4, 0, 4),
                    Size = UDim2.new(1, -8, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({
                    BackgroundColor3 = "Element",
                    TextColor3 = "Text"
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CopyButton"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CopyButton"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["CopyButton"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["PasteButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["CopyPasteWindow"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "Paste",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 4, 0, 24),
                    Size = UDim2.new(1, -8, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({
                    BackgroundColor3 = "Element",
                    TextColor3 = "Text"
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["PasteButton"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["PasteButton"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["PasteButton"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Colorpicker.Items = Items
            end

            function Colorpicker:SetVisibility(Bool)
                Items["ColorpickerButton"].Instance.Visible = Bool
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                Colorpicker.Color = Color3.fromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()

                Items["ColorpickerButton"]:Tween({ BackgroundColor3 = Colorpicker.Color })
                Items["Palette"]:Tween({ BackgroundColor3 = Color3.fromHSV(Hue, 1, 1) })

                Flags[Colorpicker.Flag] = {
                    Alpha = Colorpicker.Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Transparency = 1 - Colorpicker.Alpha
                }

                if not IsFromAlpha then
                    Items["AlphaColor"]:Tween({ BackgroundColor3 = Colorpicker.Color })
                end

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                end
            end

            local Debounce = false
            local RenderStepped
            local ColorpickerWindow = Items["ColorpickerWindow"].Instance
            local ColorpickerButton = Items["ColorpickerButton"].Instance
            local CopyPasteDebounce = false
            local CopyPasteWindow = Items["CopyPasteWindow"].Instance
            local CopyToClipboard = setclipboard or toclipboard

            Colorpicker.AttachedButton = ColorpickerButton
            Colorpicker.CanUpdateNow = false
            Colorpicker.Frame = ColorpickerWindow

            local function ResolveAttachedFramePosition(Frame)
                local Parent = Frame and Frame.Parent
                local ParentSize = Parent and Parent.AbsoluteSize or Vector2.new(0, 0)
                local FrameSize = Frame and Frame.AbsoluteSize or Vector2.new(0, 0)
                local X = ColorpickerButton.AbsolutePosition.X
                local Y = ColorpickerButton.AbsolutePosition.Y + ColorpickerButton.AbsoluteSize.Y + 10 + GuiInset

                if ParentSize.X > 0 and FrameSize.X > 0 then
                    X = math.clamp(X, 0, math.max(ParentSize.X - FrameSize.X, 0))
                end

                if ParentSize.Y > 0 and FrameSize.Y > 0 then
                    Y = math.clamp(Y, 0, math.max(ParentSize.Y - FrameSize.Y, 0))
                end

                return UDim2.fromOffset(X, Y)
            end

            local CopyPasteMenu = {
                IsOpen = false,
                AttachedButton = ColorpickerButton,
                CanUpdateNow = false,
                Frame = CopyPasteWindow
            }

            function CopyPasteMenu:SetOpen(Bool)
                if CopyPasteDebounce then
                    return
                end

                CopyPasteMenu.IsOpen = Bool and true or false
                CopyPasteDebounce = true

                if CopyPasteMenu.IsOpen then
                    if Colorpicker.IsOpen then
                        Colorpicker:SetOpen(false)
                    end

                    CopyPasteWindow.Parent = Library.Holder.Instance
                    CopyPasteWindow.Position = ResolveAttachedFramePosition(CopyPasteWindow)
                    CopyPasteWindow.Visible = true

                    Items["CopyPasteWindow"]:Tween({
                        Position = ResolveAttachedFramePosition(CopyPasteWindow)
                    })

                    Items["CopyPasteWindow"]:FadeDescendants(true, function()
                        CopyPasteMenu.CanUpdateNow = true
                        CopyPasteDebounce = false
                    end)

                    for _, Value in Library.OpenFrames do
                        if not Data.Section.IsSettings and Value ~= CopyPasteMenu then
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[CopyPasteMenu] = CopyPasteMenu
                else
                    Items["CopyPasteWindow"]:Tween({
                        Position = ResolveAttachedFramePosition(CopyPasteWindow)
                    })

                    Items["CopyPasteWindow"]:FadeDescendants(false, function()
                        CopyPasteWindow.Parent = Library.UnusedHolder.Instance
                        CopyPasteMenu.CanUpdateNow = false
                        CopyPasteDebounce = false
                    end)

                    if Library.OpenFrames[CopyPasteMenu] then
                        Library.OpenFrames[CopyPasteMenu] = nil
                    end
                end

                local Descendants = CopyPasteWindow:GetDescendants()
                table.insert(Descendants, CopyPasteWindow)

                for _, Value in Descendants do
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    Value.ZIndex = CopyPasteMenu.IsOpen and 4 or 1
                end
            end

            function Colorpicker:SetOpen(Bool)
                if Debounce then
                    return
                end

                Colorpicker.IsOpen = Bool

                Debounce = true

                if Colorpicker.IsOpen then
                    ColorpickerWindow.Parent = Library.Holder.Instance
                    ColorpickerWindow.Position = ResolveAttachedFramePosition(ColorpickerWindow)
                    ColorpickerWindow.Visible = true
                    Items["ColorpickerWindow"]:Tween({
                        Position = ResolveAttachedFramePosition(ColorpickerWindow)
                    })

                    Items["ColorpickerWindow"]:FadeDescendants(true, function()
                        Colorpicker.CanUpdateNow = true
                        Debounce = false
                    end)

                    for Index, Value in Library.OpenFrames do
                        if not Data.Section.IsSettings then
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[Colorpicker] = Colorpicker
                else
                    Items["ColorpickerWindow"]:Tween({
                        Position = ResolveAttachedFramePosition(ColorpickerWindow)
                    })
                    Items["ColorpickerWindow"]:FadeDescendants(false, function()
                        ColorpickerWindow.Parent = Library.UnusedHolder.Instance
                        Colorpicker.CanUpdateNow = false
                        Debounce = false
                    end)

                    if Library.OpenFrames[Colorpicker] then
                        Library.OpenFrames[Colorpicker] = nil
                    end

                    if RenderStepped then
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end
                end

                local Descendants = ColorpickerWindow:GetDescendants()
                table.insert(Descendants, ColorpickerWindow)

                for Index, Value in Descendants do
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    Value.ZIndex = Colorpicker.IsOpen and 4 or 1
                end

                Items["PaletteDragger"].Instance.ZIndex = 5
                Items["HueDragger"].Instance.ZIndex = 5
                Items["AlphaDragger"].Instance.ZIndex = 5
                Items["Shadow"].Instance.ZIndex = 3
            end

            local SlidingPalette = false
            local PaletteChanged

            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then
                    return
                end

                local ValueX = math.clamp(
                    1 -
                    (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) /
                    Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = math.clamp(
                    1 -
                    (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) /
                    Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                Colorpicker.Saturation = ValueX
                Colorpicker.Value = ValueY

                local SlideX = math.clamp(
                    (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) /
                    Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local SlideY = math.clamp(
                    (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) /
                    Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                Items["PaletteDragger"]:Tween({ Position = UDim2.new(SlideX, 0, SlideY, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update()
            end

            local SlidingHue = false
            local HueChanged

            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then
                    return
                end

                local ValueY = math.clamp(
                    (Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y,
                    0,
                    1)

                Colorpicker.Hue = ValueY

                local SlideY = math.clamp(
                    (Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y,
                    0,
                    1)

                Items["HueDragger"]:Tween({ Position = UDim2.new(0, 0, SlideY, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update()
            end

            local SlidingAlpha = false
            local AlphaChanged

            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then
                    return
                end

                local ValueX = math.clamp(
                    (Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) /
                    Items["Alpha"].Instance.AbsoluteSize.X,
                    0, 1)

                Colorpicker.Alpha = ValueX

                local SlideX = math.clamp(
                    (Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) /
                    Items["Alpha"].Instance.AbsoluteSize.X,
                    0, 1)

                Items["AlphaDragger"]:Tween({ Position = UDim2.new(SlideX, 0, 0, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update(true)
            end

            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then
                    Color = Color3.fromRGB(Color[1], Color[2], Color[3])
                elseif type(Color) == "string" then
                    Color = Color3.fromHex(Color)
                else
                    Color = Color -- lul
                end

                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = Alpha or 0

                local PaletteValueX = math.clamp(1 - Colorpicker.Saturation, 0, 1)
                local PaletteValueY = math.clamp(1 - Colorpicker.Value, 0, 1)

                local AlphaPositionX = math.clamp(Colorpicker.Alpha, 0, 1)

                local HuePositionY = math.clamp(Colorpicker.Hue, 0, 1)

                Items["PaletteDragger"]:Tween({ Position = UDim2.new(PaletteValueX, 0, PaletteValueY, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Items["HueDragger"]:Tween({ Position = UDim2.new(0, 0, HuePositionY, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Items["AlphaDragger"]:Tween({ Position = UDim2.new(AlphaPositionX, 0, 0, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update()
            end

            Items["ColorpickerButton"]:Connect("MouseButton1Down", function()
                if CopyPasteMenu.IsOpen then
                    CopyPasteMenu:SetOpen(false)
                end

                Colorpicker:SetOpen(not Colorpicker.IsOpen)
            end)

            Items["ColorpickerButton"]:Connect("MouseButton2Down", function()
                CopyPasteMenu:SetOpen(not CopyPasteMenu.IsOpen)
            end)

            Items["CopyButton"]:Connect("MouseButton1Down", function()
                Library.CopiedColor = Colorpicker.Color

                if CopyToClipboard then
                    pcall(CopyToClipboard, "#" .. Colorpicker.HexValue)
                end

                CopyPasteMenu:SetOpen(false)
            end)

            Items["PasteButton"]:Connect("MouseButton1Down", function()
                if Library.CopiedColor then
                    Colorpicker:Set(Library.CopiedColor, Colorpicker.Alpha)
                end

                CopyPasteMenu:SetOpen(false)
            end)

            Items["Palette"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingPalette = true

                    Colorpicker:SlidePalette(Input)

                    if PaletteChanged then
                        return
                    end

                    PaletteChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingPalette = false

                            PaletteChanged:Disconnect()
                            PaletteChanged = nil
                        end
                    end)
                end
            end)

            Items["Hue"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingHue = true

                    Colorpicker:SlideHue(Input)

                    if HueChanged then
                        return
                    end

                    HueChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingHue = false

                            HueChanged:Disconnect()
                            HueChanged = nil
                        end
                    end)
                end
            end)

            Items["Alpha"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingAlpha = true

                    Colorpicker:SlideAlpha(Input)

                    if AlphaChanged then
                        return
                    end

                    AlphaChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingAlpha = false

                            AlphaChanged:Disconnect()
                            AlphaChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if SlidingPalette then
                        Colorpicker:SlidePalette(Input)
                    end

                    if SlidingHue then
                        Colorpicker:SlideHue(Input)
                    end

                    if SlidingAlpha then
                        Colorpicker:SlideAlpha(Input)
                    end
                end
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if not Colorpicker.IsOpen then
                        if CopyPasteMenu.IsOpen and not Items["CopyPasteWindow"]:IsMouseOverFrame() then
                            CopyPasteMenu:SetOpen(false)
                        end

                        return
                    end

                    if Items["ColorpickerWindow"]:IsMouseOverFrame() then
                        return
                    end

                    Colorpicker:SetOpen(false)
                end
            end)

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end

            SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            return Colorpicker, Items
        end

        Library.CreateKeybind = function(Self, Data)
            local Keybind = {
                Flag = Data.Flag,
                IsOpen = false,

                Key = "",
                Mode = "",
                Value = "",

                Toggled = false,
                Picking = false,

                Items = {}
            }

            local Items = {}
            do
                Items["KeyButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "[...]",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["KeybindWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.UnusedHolder.Instance,
                    Visible = false,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0.7021276354789734, 0, 0.4859813153743744, 0),
                    Size = UDim2.new(0, 200, 0, 82),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Keybind.Items = Items
            end

            local KeybindObject

            if Library.KeyList then
                KeybindObject = Library.KeyList:Add("", "", "")
            end

            local Update = function()
                if KeybindObject then
                    KeybindObject:SetStatus(Keybind.Toggled)
                    KeybindObject:Set(Keybind.Value, Data.Name, Keybind.Mode)
                end
            end

            local Debounce = false
            local RenderStepped
            local KeybindWindow = Items["KeybindWindow"].Instance
            local KeyButton = Items["KeyButton"].Instance

            Keybind.AttachedButton = KeyButton
            Keybind.CanUpdateNow = false
            Keybind.Frame = KeybindWindow

            local ModeDropdown = Library:Dropdown({
                Name = "Mode",
                Flag = Data.Flag .. "Mode",
                Parent = Items["KeybindWindow"],
                Items = { "Toggle", "Hold", "Always" },
                Default = "Toggle",
                Callback = function(Value)
                    Keybind.Mode = Value
                    if Value == "Always" then
                        Keybind.Toggled = true
                    end

                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end
            })

            local ShowInKeybindsList = Library:Toggle({
                Name = "Show in keybinds list",
                Flag = Data.Flag .. "ShowInKeybindsList",
                Parent = Items["KeybindWindow"],
                Default = true,
                Callback = function(Value)
                    if KeybindObject then
                        KeybindObject:SetVis(Value)
                        Update()
                    end
                end
            })

            ShowInKeybindsList.Items.Toggle.Instance.Position = UDim2.new(0, 8, 1, -8)
            ShowInKeybindsList.Items.Toggle.Instance.Size = UDim2.new(1, -16, 0, 12)
            ShowInKeybindsList.Items.Toggle.Instance.AnchorPoint = Vector2.new(0, 1)
            ShowInKeybindsList.Items.Indicator.Instance.Position = UDim2.new(0, 0, 0.5, 0)
            ShowInKeybindsList.Items.Text.Instance.Position = UDim2.new(0, 15, 0.5, -1)

            ModeDropdown.Items.Dropdown.Instance.Position = UDim2.new(0, 8, 0, 8)
            ModeDropdown.Items.Dropdown.Instance.Size = UDim2.new(1, -16, 0, 40)

            function Keybind:SetOpen(Bool)
                if Debounce then
                    return
                end

                Keybind.IsOpen = Bool

                Debounce = true

                if Keybind.IsOpen then
                    KeybindWindow.Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0,
                        KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y + GuiInset)

                    KeybindWindow.Parent = Library.Holder.Instance
                    KeybindWindow.Visible = true
                    Items["KeybindWindow"]:Tween({
                        Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0,
                            KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y + 10 + GuiInset)
                    })

                    Items["KeybindWindow"]:FadeDescendants(true, function()
                        Debounce = false
                        Keybind.CanUpdateNow = true
                    end)

                    for Index, Value in Library.OpenFrames do
                        if not Data.Section.IsSettings then
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[Keybind] = Keybind
                else
                    Items["KeybindWindow"]:Tween({
                        Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0,
                            KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y - 10 + GuiInset)
                    })
                    Items["KeybindWindow"]:FadeDescendants(false, function()
                        Items["KeybindWindow"].Instance.Parent = Library.UnusedHolder.Instance
                        Debounce = false
                        Keybind.CanUpdateNow = false
                    end)

                    if Library.OpenFrames[Keybind] then
                        Library.OpenFrames[Keybind] = nil
                    end

                    if RenderStepped then
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end
                end

                local Descendants = KeybindWindow:GetDescendants()
                table.insert(Descendants, KeybindWindow)

                for Index, Value in Descendants do
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    Value.ZIndex = Keybind.IsOpen and 4 or 1
                end
            end

            function Keybind:SetMode(Mode)
                ModeDropdown:Set(Mode)
                if Mode == "Always" then
                    Keybind.Toggled = true
                end

                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            function Keybind:Press(Bool)
                if Keybind.Mode == "Toggle" then
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.Mode == "Hold" then
                    Keybind.Toggled = Bool
                elseif Keybind.Mode == "Always" then
                    Keybind.Toggled = true
                end

                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            function Keybind:Set(Key)
                if string.find(tostring(Key), "Enum") then
                    Keybind.Key = tostring(Key)

                    Key = Key.Name == "Backspace" and "None" or Key.Name

                    local KeyString = Keys[Keybind.Key] or string.gsub(Key, "Enum.", "") or "None"
                    local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or
                        "None"

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = "[" .. TextToDisplay .. "]"

                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif type(Key) == "table" then
                    local RealKey = Key.Key == "Backspace" and "None" or Key.Key
                    Keybind.Key = tostring(Key.Key)

                    if Key.Mode then
                        Keybind.Mode = Key.Mode
                        Keybind:SetMode(Key.Mode)
                    else
                        Keybind.Mode = "Toggle"
                        Keybind:SetMode("Toggle")
                    end

                    local KeyString = Keys[Keybind.Key] or string.gsub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = KeyString and
                        string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                    TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "")

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = "[" .. TextToDisplay .. "]"
                    if Keybind.Mode == "Always" then
                        Keybind.Toggled = true
                    elseif type(Key.Toggled) == "boolean" then
                        Keybind.Toggled = Key.Toggled
                    end

                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif table.find({ "Toggle", "Hold", "Always" }, Key) then
                    Keybind.Mode = Key
                    Keybind:SetMode(Key)

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                Keybind.Picking = false
            end

            Items["KeyButton"]:Connect("MouseButton1Click", function()
                if Keybind.Disabled then
                    return
                end

                Keybind.Picking = true

                Items["KeyButton"].Instance.Text = "press a key"

                local InputBegan
                InputBegan = UserInputService.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.Keyboard then
                        Keybind:Set(Input.KeyCode)
                    else
                        Keybind:Set(Input.UserInputType)
                    end

                    InputBegan:Disconnect()
                    InputBegan = nil
                end)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input, GPE)
                if Keybind.Value == "None" then
                    return
                end

                if not GPE then
                    if tostring(Input.KeyCode) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then
                            Keybind:Press(true)
                        end
                    elseif tostring(Input.UserInputType) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then
                            Keybind:Press(true)
                        end
                    end
                end

                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if not Keybind.IsOpen then
                        return
                    end

                    if Items["KeybindWindow"]:IsMouseOverFrame() or ModeDropdown.Items.OptionHolder:IsMouseOverFrame() then
                        return
                    end

                    Keybind:SetOpen(false)
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input, GPE)
                if GPE then
                    return
                end

                if Keybind.Value == "None" then
                    return
                end

                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.Mode == "Hold" then
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Hold" then
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then
                        Keybind:Press(true)
                    end
                end
            end)

            Items["KeyButton"]:Connect("MouseButton2Down", function()
                Keybind:SetOpen(not Keybind.IsOpen)
            end)

            if Data.Default then
                Keybind:Set({
                    Mode = Data.Mode or "Toggle",
                    Key = Data.Default,
                })
            end

            SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value)
            end

            return Keybind, Items
        end

        Library.Watermark = function(Self, Params)
            local Watermark = {}
            local PrefixText = tostring((Params and Params.Name) or "universal")
            local WatermarkTick = tick()
            local WatermarkFps = 0
            local WatermarkDisplayedFps = 0
            local WatermarkStatsText = ""
            local DynamicTextProvider = nil
            local DynamicText = PrefixText
            local DynamicTextTick = 0
            local WatermarkLastShimmerTime = tick()
            local WatermarkShimmerPhase = 0

            local Items = {}
            do
                Items["Watermark"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 42),
                    Size = UDim2.new(0, 0, 0, 25),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["Watermark"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    Position = UDim2.new(0, -8, 0, 1),
                    Size = UDim2.new(1, 16, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    Position = UDim2.new(0, -8, 0, 0),
                    Size = UDim2.new(1, 16, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["AccentGradient"] = Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["AccentLiner"].Instance,
                    Offset = Vector2.new(0, 0),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1, 0),
                    })
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Watermark"].Instance,
                    RichText = true,
                    TextColor3 = Library.Theme["Text"],
                    Text = PrefixText,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })
            end

            function Watermark:SetVisibility(Bool)
                Items["Watermark"].Instance.Visible = Bool
            end

            function Watermark:Center()
                local AbsPos = Items["Watermark"].Instance.AbsolutePosition
                Items["Watermark"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["Watermark"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Watermark:SetText(Text)
                DynamicTextProvider = nil
                PrefixText = tostring(Text or "")
                DynamicText = PrefixText
                Items["Text"].Instance.Text = PrefixText
            end

            function Watermark:SetDynamicTextProvider(Callback)
                DynamicTextProvider = type(Callback) == "function" and Callback or nil
                DynamicTextTick = 0
                DynamicText = PrefixText
            end

            function Watermark:SetName(Text)
                self:SetText(Text)
            end

            function Watermark:GetBounds()
                local Instance = Items["Watermark"].Instance
                return Instance.AbsolutePosition, Instance.AbsoluteSize
            end

            Library:RegisterLayout("Watermark", {
                Instance = Items["Watermark"].Instance
            })

            Library:Connect(RunService.RenderStepped, function()
                if not Items["Watermark"].Instance.Visible then
                    return
                end

                local CurrentTick = tick()
                WatermarkFps += 1

                if CurrentTick - WatermarkLastShimmerTime >= (1 / 30) then
                    WatermarkShimmerPhase = (WatermarkShimmerPhase + (CurrentTick - WatermarkLastShimmerTime) * (1 / 1.2)) %
                        1
                    WatermarkLastShimmerTime = CurrentTick
                    if DynamicTextProvider and (CurrentTick - DynamicTextTick) >= 0.25 then
                        DynamicTextTick = CurrentTick
                        DynamicText = tostring(DynamicTextProvider(WatermarkDisplayedFps) or "")
                    end
                    local PlainText = DynamicTextProvider and DynamicText or (PrefixText .. WatermarkStatsText)
                    local ShineWidth = 6
                    local ShinePos = WatermarkShimmerPhase * (#PlainText + ShineWidth)
                    local Rich = {}
                    for Index = 1, #PlainText do
                        local Distance = math.abs(Index - ShinePos)
                        local Alpha = math.clamp(1 - (Distance / ShineWidth), 0, 1)
                        local Color = Library.Theme["Text"]:Lerp(Library.Theme["Accent"], Alpha)
                        Rich[#Rich + 1] = string.format(
                            '<font color="rgb(%d,%d,%d)">%s</font>',
                            math.floor(Color.R * 255),
                            math.floor(Color.G * 255),
                            math.floor(Color.B * 255),
                            PlainText:sub(Index, Index)
                        )
                    end

                    Items["AccentGradient"].Instance.Offset = Vector2.new((WatermarkShimmerPhase * 2) - 1, 0)
                    Items["Text"].Instance.Text = table.concat(Rich)
                end

                if CurrentTick - WatermarkTick >= 1 then
                    WatermarkTick = CurrentTick
                    WatermarkDisplayedFps = WatermarkFps
                    if not DynamicTextProvider then
                        WatermarkStatsText = string.format(
                            ' / %s / %sfps',
                            os.date("%a %b %d %X %Y"),
                            WatermarkDisplayedFps
                        )
                    else
                        WatermarkStatsText = ""
                    end
                    WatermarkFps = 0
                end
            end)

            Watermark:Center()

            return Watermark
        end

        Library.KeybindList = function(Self, Params)
            local KeybindList = {}
            Library.KeyList = KeybindList

            local Items = {}
            do
                Items["KeybindList"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["KeybindList"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["KeybindList"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Params.Name,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    Position = UDim2.new(0, -2, 0, 20),
                    Size = UDim2.new(1, 4, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 25),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })
            end

            function KeybindList:SetVisibility(Bool)
                Items["KeybindList"].Instance.Visible = Bool
            end

            function KeybindList:Center()
                local AbsPos = Items["KeybindList"].Instance.AbsolutePosition
                Items["KeybindList"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["KeybindList"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function KeybindList:SetText(Text)
                Items["KeybindList"].Instance.Text = Text
            end

            function KeybindList:Add(Key, Name, Mode)
                local CanShowInKeybindsList = true

                local NewKey = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Content"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Key .. " - " .. Name .. " - " .. Mode,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                function NewKey:Set(Key, Name, Mode)
                    NewKey.Instance.Text = Key .. " - " .. Name .. " - " .. Mode
                end

                function NewKey:SetStatus(Bool)
                    if not CanShowInKeybindsList then
                        Bool = false
                    end

                    NewKey.Instance.Visible = Bool
                end

                function NewKey:SetVis(Bool)
                    CanShowInKeybindsList = Bool
                end

                return NewKey
            end

            KeybindList.Items = Items

            Library:RegisterLayout("KeybindList", {
                Instance = Items["KeybindList"].Instance
            })

            return KeybindList
        end

        Library.Notification = function(Self, Name, Duration, Color)
            local Items = {}
            do
                Items["Notification"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.NotifHolder.Instance,
                    Size = UDim2.new(0, 0, 0, 20),
                    Position = UDim2.new(0, 471, 0, 678),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })

                Items["Stroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Stroke1"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    Position = UDim2.new(0, -8, 0, 0),
                    Size = UDim2.new(0, 1, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Notification"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 2, 0.5, -1),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })
            end

            for Index, Value in Items do
                if Value.Instance:IsA("Frame") then
                    Value.Instance.BackgroundTransparency = 1
                elseif Value.Instance:IsA("TextLabel") then
                    Value.Instance.TextTransparency = 1
                elseif Value.Instance:IsA("UIStroke") then
                    Value.Instance.Transparency = 1
                end
            end

            local GetSize = function()
                local AbsSize = Items["Notification"].Instance.AbsoluteSize
                Items["Notification"].Instance.AutomaticSize = Enum.AutomaticSize.None
                task.wait()
                Items["Notification"].Instance.Size = UDim2.new(0, AbsSize.X, 0, AbsSize.Y)
                return AbsSize
            end

            local Size = GetSize()
            task.wait()
            Items["Notification"].Instance.Size = UDim2.new(0, 0, 0, Size.Y)

            local Info = TweenInfo.new(0.85, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0)

            Library:Thread(function()
                for Index, Value in Items do
                    if Value.Instance:IsA("Frame") then
                        Value:Tween({ BackgroundTransparency = 0 }, Info)
                    elseif Value.Instance:IsA("TextLabel") then
                        Value:Tween({ TextTransparency = 0 }, Info)
                    elseif Value.Instance:IsA("UIStroke") then
                        Value:Tween({ Transparency = 0 }, Info)
                    end
                end

                Items["Notification"]:Tween({ Size = UDim2.new(0, Size.X, 0, Size.Y) }, Info)

                task.delay(Duration + 0.1, function()
                    for Index, Value in Items do
                        if Value.Instance:IsA("Frame") then
                            Value:Tween({ BackgroundTransparency = 1 })
                        elseif Value.Instance:IsA("TextLabel") then
                            Value:Tween({ TextTransparency = 1 })
                        elseif Value.Instance:IsA("UIStroke") then
                            Value:Tween({ Transparency = 1 })
                        end
                    end

                    Items["Notification"]:Tween({ Size = UDim2.new(0, 0, 0, Size.Y) }, Info)
                    task.wait(0.5)
                    Items["Notification"].Instance:Destroy()
                end)
            end)
        end

        Library.ESPPreview = function(Self, Params)
            local Preview = {
                Player = nil
            }

            local AlignPreviewToWindow = function(Frame)
                local MainWindow = Library.MainWindowFrame

                if not MainWindow then
                    return
                end

                local MainPos = MainWindow.Position
                local MainSize = MainWindow.AbsoluteSize

                Frame.Position = UDim2.new(0, MainPos.X.Offset + MainSize.X + 10, 0, MainPos.Y.Offset)
            end

            local Items = {}
            do
                Items["ESPPreview"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Position = UDim2.new(0, 860, 0, 430),
                    Size = UDim2.new(0, 258, 0, 334),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["ESPPreview"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ESPPreview"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params.Name,
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 10, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Accent' })

                Items["Background"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    Active = false,
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 10, 0, 30),
                    Size = UDim2.new(1, -20, 1, -40),
                    Selectable = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Viewport"] = Library:Create("ViewportFrame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })
            end

            AlignPreviewToWindow(Items["ESPPreview"].Instance)

            local IsVisible = true
            local ApplyVisibility = function(IsWindowOpen)
                Items["ESPPreview"].Instance.Visible = IsVisible and IsWindowOpen
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            function Preview:SetVisibility(Bool)
                IsVisible = Bool
                ApplyVisibility(Library.WindowOpenState)
            end

            function Preview:SetText(Text)
                Items["Text"].Instance.Text = Text
            end

            local ViewportCamera = Instance.new("Camera")

            Items["Viewport"].Instance.CurrentCamera = ViewportCamera
            ViewportCamera.CameraType = Enum.CameraType.Track
            ViewportCamera.Focus = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            ViewportCamera.CFrame = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)

            local PreviewModel = nil
            local RenderObjects = table.create(25)
            local Connections = {}

            local OFFSET = CFrame.new(0, 2.5, -8.5)

            local ValidClasses = {
                MeshPart = true,
                Part = true,
                Accoutrement = true,
                Pants = true,
                Shirt = true,
                Humanoid = true,
                BoxHandleAdornment = true,
                CylinderHandleAdornment = true,
                Highlight = true
            }

            local function DisconnectAll()
                for _, Connection in ipairs(Connections) do
                    Connection:Disconnect()
                end
                table.clear(Connections)
            end

            local function ClearViewport()
                table.clear(RenderObjects)
                for _, Obj in ipairs(Items["Viewport"].Instance:GetChildren()) do
                    if not Obj:IsA("Camera") then
                        Obj:Destroy()
                    end
                end
            end

            function Preview:RemoveObject(Object)
                local Clone = RenderObjects[Object]
                if not Clone then
                    return
                end

                RenderObjects[Object] = nil

                if Clone.Parent and Clone.Parent:IsA("Accoutrement") then
                    Clone.Parent:Destroy()
                else
                    Clone:Destroy()
                end
            end

            function Preview:AddObject(Object)
                if not Object or not ValidClasses[Object.ClassName] then
                    return
                end

                local IsArchivable = Object.Archivable
                Object.Archivable = true
                local Clone = Object:Clone()
                Object.Archivable = IsArchivable

                if Object:IsA("BasePart") then
                    RenderObjects[Object] = Clone
                elseif Object:IsA("Accoutrement") then
                    if Object:FindFirstChild("Handle") and Clone:FindFirstChild("Handle") then
                        RenderObjects[Object.Handle] = Clone.Handle
                    end
                elseif Object:IsA("Humanoid") then
                    Clone:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Running, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Flying, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                    Clone:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                    Clone.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end

                return Clone
            end

            function Preview:BuildFromModel(Model)
                ClearViewport()
                DisconnectAll()

                PreviewModel = Model
                Preview.Player = Model

                if not Model then
                    return
                end

                local Viewmodel = Instance.new("Model")
                Viewmodel.Name = "Viewmodel"
                Viewmodel.Parent = Items["Viewport"].Instance

                for _, Object in ipairs(Model:GetDescendants()) do
                    local Clone = self:AddObject(Object)
                    if Clone then
                        Clone.Parent = Viewmodel
                    end
                end

                table.insert(Connections, Model.DescendantAdded:Connect(function(Object)
                    local Clone = self:AddObject(Object)
                    if Clone then
                        Clone.Parent = Viewmodel
                    end
                end))

                table.insert(Connections, Model.DescendantRemoving:Connect(function(Object)
                    self:RemoveObject(Object)
                end))
            end

            Library:Connect(RunService.Heartbeat, function()
                if not PreviewModel or not Items["ESPPreview"].Instance.Visible then
                    return
                end

                local Root = PreviewModel:FindFirstChild("HumanoidRootPart")
                if not Root then
                    return
                end

                ViewportCamera.CFrame = CFrame.new(Root.CFrame:ToWorldSpace(OFFSET).Position, Root.Position)

                for Original, Clone in pairs(RenderObjects) do
                    if Original and Original.Parent then
                        Clone.CFrame = Original.CFrame
                    else
                        Preview:RemoveObject(Original)
                    end
                end
            end)

            task.spawn(function()
                local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                Preview:BuildFromModel(Character)
            end)

            Library:Connect(LocalPlayer.CharacterAdded, function(NewCharacter)
                task.wait(1)
                Preview:BuildFromModel(NewCharacter)
            end)

            Library:RegisterLayout("ESPPreview", {
                Instance = Items["ESPPreview"].Instance
            })

            return Preview
        end

        Library.ModeratorList = function(Self, Params)
            local ModeratorList = {
                Entries = {}
            }

            local AlignModeratorListToWindow = function(Frame)
                local MainWindow = Library.MainWindowFrame

                if not MainWindow then
                    return
                end

                local MainPos = MainWindow.Position
                local MainSize = MainWindow.AbsoluteSize

                Frame.Position = UDim2.new(0, MainPos.X.Offset + MainSize.X + 10, 0, MainPos.Y.Offset + 96)
            end

            local Items = {}
            do
                Items["ModeratorList"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Position = UDim2.new(0, 860, 0, 410),
                    Size = UDim2.new(0, 228, 0, 170),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["ModeratorList"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ModeratorList"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ModeratorList"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ModeratorList"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ModeratorList"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ModeratorList"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params.Name,
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 10, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Accent' })

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ModeratorList"].Instance,
                    Position = UDim2.new(0, 10, 0, 30),
                    Size = UDim2.new(1, -20, 1, -40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Active = true,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 6),
                    Size = UDim2.new(1, -12, 1, -12),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    ScrollBarThickness = 1,
                    ScrollingDirection = Enum.ScrollingDirection.Y
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Empty"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "No moderators detected",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, -2, 0, 15),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text' })
            end

            AlignModeratorListToWindow(Items["ModeratorList"].Instance)

            local IsVisible = true
            local ApplyVisibility = function()
                Items["ModeratorList"].Instance.Visible = IsVisible
            end

            local UpdateCanvas = function()
                local Layout = Items["Holder"].Instance:FindFirstChildOfClass("UIListLayout")
                if Layout then
                    Items["Holder"].Instance.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y)
                end
            end

            local UpdateEmptyState = function()
                Items["Empty"].Instance.Visible = next(ModeratorList.Entries) == nil
                UpdateCanvas()
            end

            local Layout = Items["Holder"].Instance:FindFirstChildOfClass("UIListLayout")
            if Layout then
                Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
            end

            function ModeratorList:SetVisibility(Bool)
                IsVisible = Bool
                ApplyVisibility()
            end

            function ModeratorList:Center()
                local AbsPos = Items["ModeratorList"].Instance.AbsolutePosition
                Items["ModeratorList"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["ModeratorList"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function ModeratorList:SetText(Text)
                Items["Text"].Instance.Text = Text
            end

            function ModeratorList:Add(PlayerName, Reason)
                local Entry = ModeratorList.Entries[PlayerName]
                if Entry then
                    Entry:Set(Reason)
                    return Entry
                end

                local EntryItems = {}
                do
                    EntryItems["Row"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Holder"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, -2, 0, 28),
                        BorderSizePixel = 0
                    })

                    EntryItems["Name"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = EntryItems["Row"].Instance,
                        TextColor3 = Library.Theme["Accent"],
                        Text = PlayerName,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, 0, 0, 13),
                        BorderSizePixel = 0
                    }):AddToTheme({ TextColor3 = 'Accent' })

                    EntryItems["Reason"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = EntryItems["Row"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Reason,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, 0, 0, 13),
                        Position = UDim2.new(0, 0, 0, 15),
                        BorderSizePixel = 0
                    }):AddToTheme({ TextColor3 = 'Text' })
                end

                Entry = EntryItems

                function Entry:Set(NewReason)
                    EntryItems["Reason"].Instance.Text = NewReason
                end

                function Entry:Remove()
                    ModeratorList.Entries[PlayerName] = nil
                    EntryItems["Row"].Instance:Destroy()
                    UpdateEmptyState()
                end

                ModeratorList.Entries[PlayerName] = Entry
                UpdateEmptyState()

                return Entry
            end

            function ModeratorList:Remove(PlayerName)
                local Entry = ModeratorList.Entries[PlayerName]
                if not Entry then
                    return
                end

                ModeratorList.Entries[PlayerName] = nil
                Entry["Row"].Instance:Destroy()
                UpdateEmptyState()
            end

            function ModeratorList:Clear()
                for PlayerName, Entry in next, ModeratorList.Entries do
                    ModeratorList.Entries[PlayerName] = nil
                    Entry["Row"].Instance:Destroy()
                end

                UpdateEmptyState()
            end

            ApplyVisibility()
            UpdateEmptyState()

            Library:RegisterLayout("ModeratorList", {
                Instance = Items["ModeratorList"].Instance
            })

            return ModeratorList
        end

        Library.ConsoleLogger = function(Self, Params)
            local Logger = {}
            local CommandCallback = Params.Callback or Params.callback or function() end

            local AlignLoggerToWindow = function(Frame)
                local MainWindow = Library.MainWindowFrame

                if not MainWindow then
                    return
                end

                local MainPos = MainWindow.Position
                local MainSize = MainWindow.AbsoluteSize

                -- Match main window width, keep logger shorter, and place it clearly below the main window.
                Frame.Size = UDim2.new(0, MainSize.X, 0, 220)
                Frame.Position = UDim2.new(0, MainPos.X.Offset, 0, MainPos.Y.Offset + MainSize.Y + 10)
            end

            local Items = {}
            do
                Items["CallLogger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Visible = true,
                    Position = UDim2.new(0, 860, 0, 132),
                    Size = UDim2.new(0, 474, 0, 262),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["CallLogger"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["CallLogger"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params.Name,
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 10, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Accent' })

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    Position = UDim2.new(0, 10, 0, 30),
                    Size = UDim2.new(1, -20, 1, -82),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://129030709932941",
                    ScrollBarThickness = 1,
                    Size = UDim2.new(1, -16, 1, -8),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 4),
                    BottomImage = "rbxassetid://129030709932941",
                    TopImage = "rbxassetid://129030709932941"
                }):AddToTheme({ ScrollBarImageColor3 = 'Accent' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingRight = UDim.new(0, 8)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["InputBackground"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["CallLogger"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -10),
                    Size = UDim2.new(1, -20, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["InputBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["InputBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["InputBackground"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["InputBackground"].Instance,
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "type command and press enter",
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Size = UDim2.new(1, -12, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0.5, -7),
                    ClearTextOnFocus = false,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    CursorPosition = -1
                }):AddToTheme({ TextColor3 = 'Text' })
            end

            AlignLoggerToWindow(Items["CallLogger"].Instance)

            local IsVisible = true
            local ApplyVisibility = function(IsWindowOpen)
                Items["CallLogger"].Instance.Visible = IsVisible and IsWindowOpen
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            function Logger:SetVisibility(Bool)
                IsVisible = Bool
                ApplyVisibility(Library.WindowOpenState)
            end

            function Logger:Center()
                local AbsPos = Items["CallLogger"].Instance.AbsolutePosition
                Items["CallLogger"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["CallLogger"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Logger:SetText(Text)
                Items["Title"].Instance.Text = Text
            end

            function Logger:SetCommandCallback(Callback)
                CommandCallback = Callback or function() end
            end

            function Logger:AddError(Text)
                return Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Color3.fromRGB(255, 41, 45),
                    Text = Text,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 15),
                    BorderSizePixel = 0
                })
            end

            function Logger:AddWarning(Text)
                return Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Color3.fromRGB(255, 222, 32),
                    Text = Text,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 15),
                    BorderSizePixel = 0
                })
            end

            function Logger:AddOutput(Text)
                return Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Color3.fromRGB(255, 222, 32),
                    Text = Text,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 15),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text' })
            end

            function Logger:Clear()
                Items["InputBackground"]:ChangeItemTheme({ BackgroundColor3 = "Accent" })
                Items["InputBackground"]:Tween({ BackgroundColor3 = Library.Theme.Accent })
                task.wait(0.1)
                Items["InputBackground"]:ChangeItemTheme({ BackgroundColor3 = "Element" })
                Items["InputBackground"]:Tween({ BackgroundColor3 = Library.Theme.Element })

                for Index, Value in Items["Holder"].Instance:GetChildren() do
                    if Value:IsA("TextLabel") then
                        Value:Destroy()
                    end
                end
            end

            Items["Input"]:Connect("FocusLost", function(PressedEnter)
                if not PressedEnter then
                    return
                end

                local Text = Items["Input"].Instance.Text
                Items["Input"].Instance.Text = ""

                if Text == "" then
                    return
                end

                Library:SafeCall(CommandCallback, Text, Logger)
            end)

            Library:RegisterLayout("CallLogger", {
                Instance = Items["CallLogger"].Instance
            })

            return Logger
        end

        Library.RadarWidget = function(Self, Params)
            local Radar = {
                Entries = {},
                Range = 250,
                Visible = true
            }

            local Items = {}
            do
                Items["RadarWidget"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Visible = true,
                    Position = UDim2.new(0, 860, 0, 132),
                    Size = UDim2.new(0, 220, 0, 262),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Items["RadarWidget"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RadarWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RadarWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RadarWidget"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RadarWidget"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = "Light Border" })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["RadarWidget"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params.Name or "Radar",
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 10, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = "Accent" })

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RadarWidget"].Instance,
                    Position = UDim2.new(0, 10, 0, 30),
                    Size = UDim2.new(1, -20, 1, -64),
                    ZIndex = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["RadarBounds"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, -6),
                    Size = UDim2.new(1, -20, 1, -20),
                    ZIndex = 1,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = "Element" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RadarBounds"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RadarBounds"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["CenterDot"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RadarBounds"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 6, 0, 6),
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["CenterDot"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                for _, LineData in next, {
                    { Name = "CrossX",     Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0.5, 0) },
                    { Name = "CrossY",     Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) },
                    { Name = "GridTop",    Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0.25, 0) },
                    { Name = "GridBottom", Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0.75, 0) },
                    { Name = "GridLeft",   Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(0.25, 0, 0, 0) },
                    { Name = "GridRight",  Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(0.75, 0, 0, 0) }
                } do
                    Items[LineData.Name] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["RadarBounds"].Instance,
                        Size = LineData.Size,
                        Position = LineData.Position,
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline"],
                        BackgroundTransparency = LineData.Name:find("Cross") and 0.3 or 0.55
                    }):AddToTheme({ BackgroundColor3 = "Outline" })
                end

                Items["Footer"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["RadarWidget"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "0 contacts | 250 studs",
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -8),
                    Size = UDim2.new(1, -20, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })
            end

            local function ApplyVisibility()
                Items["RadarWidget"].Instance.Visible = Radar.Visible
            end

            local function CreateEntry(Key)
                local Entry = {}

                Entry.Dot = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RadarBounds"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 4, 0, 4),
                    ZIndex = 4,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Entry.Dot.Instance,
                    CornerRadius = UDim.new(0, 1)
                })

                Radar.Entries[Key] = Entry
                return Entry
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            function Radar:SetVisibility(Bool)
                Radar.Visible = Bool
                ApplyVisibility()
            end

            function Radar:Center()
                local AbsPos = Items["RadarWidget"].Instance.AbsolutePosition
                Items["RadarWidget"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["RadarWidget"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Radar:SetText(Text)
                Items["Text"].Instance.Text = Text
            end

            function Radar:SetFooter(Text)
                Items["Footer"].Instance.Text = Text
            end

            function Radar:SetRange(Value)
                Radar.Range = Value
                Radar:SetFooter(("%d contacts | %d studs"):format(0, math.floor(Value or 0)))
            end

            function Radar:SetSweep(Angle)
                return Angle
            end

            function Radar:SetHeading(Angle)
                return Angle
            end

            function Radar:Upsert(Key, Data)
                local Entry = Radar.Entries[Key] or CreateEntry(Key)
                local Dot = Entry.Dot.Instance
                local Position = Data and Data.Position
                local Size = Data and Data.Size
                local Visible = Data and Data.Visible
                local Transparency = Data and Data.Transparency

                if typeof(Position) == "Vector2" then
                    Dot.Position = UDim2.new(0, Position.X, 0, Position.Y)
                end

                if typeof(Size) == "number" then
                    Dot.Size = UDim2.new(0, Size, 0, Size)
                end

                if typeof(Transparency) == "number" then
                    Dot.BackgroundTransparency = Transparency
                else
                    Dot.BackgroundTransparency = 0
                end

                Dot.Visible = Visible ~= false
                return Entry
            end

            function Radar:Remove(Key)
                local Entry = Radar.Entries[Key]
                if not Entry then
                    return
                end

                Radar.Entries[Key] = nil
                Entry.Dot.Instance:Destroy()
            end

            function Radar:Clear()
                for Key, Entry in next, Radar.Entries do
                    Radar.Entries[Key] = nil
                    Entry.Dot.Instance:Destroy()
                end
            end

            function Radar:GetBounds()
                return Items["RadarBounds"].Instance.AbsoluteSize
            end

            Radar.Items = Items

            Library:RegisterLayout("RadarWidget", {
                Instance = Items["RadarWidget"].Instance
            })

            Radar:Center()

            return Radar
        end

        Library.TargetIndicator = function(Self)
            local Indicator = {}

            local Items = {}
            do
                Items["TargetIndicator"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Position = UDim2.new(0.4242021143436432, 0, 0.7932242751121521, 0),
                    Size = UDim2.new(0, 256, 0, 80),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["TargetIndicator"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["TargetIndicator"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["TargetIndicator"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Avatar"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["TargetIndicator"].Instance,
                    Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(0, 60, 0, 60),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Avatar"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Avatar"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Healthbar"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["TargetIndicator"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 80, 1, -10),
                    Size = UDim2.new(1, -90, 0, 10),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Healthbar"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["HealthbarFill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Healthbar"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(70, 255, 144)
                })

                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["HealthbarFill"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "100/100",
                    Size = UDim2.new(0, 0, 0, 15),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -4, 0.5, -1),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Value"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["HealthbarFill"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Stuff"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["TargetIndicator"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 80, 0, 10),
                    Size = UDim2.new(1, -90, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                })

                Items["Name"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Stuff"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "sametexe009",
                    Size = UDim2.new(1, -90, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 80, 0, 10),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Stuff"].Instance,
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            local HealthConnection = nil
            local BoundTarget = nil
            local BoundHumanoid = nil

            function Indicator:SetVisibility(Bool)
                Items["TargetIndicator"].Instance.Visible = Bool
            end

            function Indicator:Center()
                local AbsPos = Items["TargetIndicator"].Instance.AbsolutePosition
                Items["TargetIndicator"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["TargetIndicator"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Indicator:SetPosition(Position)
                Items["TargetIndicator"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["TargetIndicator"].Instance.Position = Position
            end

            function Indicator:GetBounds()
                local Instance = Items["TargetIndicator"].Instance
                return Instance.AbsolutePosition, Instance.AbsoluteSize
            end

            function Indicator:ResetConnection()
                if HealthConnection then
                    HealthConnection:Disconnect()
                    HealthConnection = nil
                end
                BoundTarget = nil
                BoundHumanoid = nil
            end

            function Indicator:SetTarget(Target)
                Indicator:ResetConnection()

                if not Target then
                    Items["Name"].Instance.Text = "No target selected"
                    Items["Avatar"].Instance.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
                    Items["Value"].Instance.Text = "0/0"
                    Items["HealthbarFill"]:Tween({ Size = UDim2.new(0, 0, 1, 0) })
                    return false
                end

                local Name = Target.Name

                Items["Name"].Instance.Text = Name
                Items["Avatar"].Instance.Image = Players:GetUserThumbnailAsync(Target.UserId, Enum.ThumbnailType
                    .HeadShot, Enum.ThumbnailSize.Size420x420)

                local Character = Target.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                if not Humanoid then
                    Items["Value"].Instance.Text = "0/0"
                    Items["HealthbarFill"]:Tween({ Size = UDim2.new(0, 0, 1, 0) })
                    return false
                end

                BoundTarget = Target
                BoundHumanoid = Humanoid

                local function UpdateHealth(Health)
                    if BoundTarget ~= Target or BoundHumanoid ~= Humanoid then
                        return
                    end
                    local MaxHealth = Humanoid.MaxHealth
                    local SafeMaxHealth = math.max(MaxHealth, 1)
                    local SafeHealth = math.max(Health, 0)
                    local DisplayHealth = math.floor(SafeHealth + 0.5)
                    local DisplayMaxHealth = math.floor(math.max(MaxHealth, 0) + 0.5)

                    Items["Value"].Instance.Text = DisplayHealth .. "/" .. DisplayMaxHealth

                    local HealthPercent = math.clamp(SafeHealth / SafeMaxHealth, 0, 1)
                    Items["HealthbarFill"]:Tween({ Size = UDim2.new(HealthPercent, 0, 1, 0) })
                end

                UpdateHealth(Humanoid.Health)
                HealthConnection = Humanoid.HealthChanged:Connect(UpdateHealth)
                return true
            end

            function Indicator:AddItem(Text)
                return Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Stuff"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Text,
                    Size = UDim2.new(1, -90, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 80, 0, 24),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text' })
            end

            Library:RegisterLayout("TargetIndicator", {
                Instance = Items["TargetIndicator"].Instance
            })

            Indicator:Center()

            return Indicator
        end

        Library.ChargeShotWidget = function(Self, Params)
            local Widget = {
                Visible = false,
                Minimum = 1,
                Maximum = 30,
            }

            local Items = {}
            do
                Items["ChargeShotWidget"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Visible = false,
                    Position = UDim2.new(0.4242021143436432, 40, 0.7932242751121521, 82),
                    Size = UDim2.new(0, 176, 0, 44),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Items["ChargeShotWidget"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ChargeShotWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ChargeShotWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ChargeShotWidget"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ChargeShotWidget"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = "Light Border" })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ChargeShotWidget"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params and Params.Name or "Charge Shot",
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 9, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = "Accent" })

                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ChargeShotWidget"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "x1",
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -9, 0, 6),
                    Size = UDim2.new(0, 32, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })

                Items["Bar"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ChargeShotWidget"].Instance,
                    Position = UDim2.new(0, 10, 0, 26),
                    Size = UDim2.new(0, 154, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Bar"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Bar"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["Fill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bar"].Instance,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 45, 45)
                })
            end

            local function UpdateValueText(Value)
                Items["Value"].Instance.Text = ("x%d"):format(math.floor(Value + 0.5))
            end

            function Widget:SetVisibility(Bool)
                Widget.Visible = Bool and true or false
                Items["ChargeShotWidget"].Instance.Visible = Widget.Visible
            end

            function Widget:Center()
                local AbsPos = Items["ChargeShotWidget"].Instance.AbsolutePosition
                Items["ChargeShotWidget"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["ChargeShotWidget"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Widget:SetText(Text)
                Items["Text"].Instance.Text = Text
            end

            function Widget:SetPosition(Position)
                Items["ChargeShotWidget"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["ChargeShotWidget"].Instance.Position = Position
            end

            function Widget:SetRange(Minimum, Maximum)
                Widget.Minimum = tonumber(Minimum) or 1
                Widget.Maximum = math.max(tonumber(Maximum) or 30, Widget.Minimum)
                return Widget
            end

            function Widget:SetValue(Value)
                local Min = Widget.Minimum
                local Max = Widget.Maximum
                local SafeValue = math.clamp(tonumber(Value) or Min, Min, Max)
                local Alpha = Max > Min and ((SafeValue - Min) / (Max - Min)) or 1

                Items["Fill"].Instance.Size = UDim2.new(Alpha, 0, 1, 0)
                UpdateValueText(SafeValue)
            end

            function Widget:SetAlpha(Alpha)
                local SafeAlpha = math.clamp(tonumber(Alpha) or 0, 0, 1)
                local Min = Widget.Minimum
                local Max = Widget.Maximum
                local Value = Min + ((Max - Min) * SafeAlpha)

                Items["Fill"].Instance.Size = UDim2.new(SafeAlpha, 0, 1, 0)
                UpdateValueText(Value)
            end

            function Widget:SetFillColor(Color)
                if typeof(Color) == "Color3" then
                    Items["Fill"].Instance.BackgroundColor3 = Color
                end
            end

            Widget.Items = Items

            Library:RegisterLayout("ChargeShotWidget", {
                Instance = Items["ChargeShotWidget"].Instance
            })

            Widget:Center()
            Widget:SetValue(Widget.Minimum)

            return Widget
        end

        Library.StatListWidget = function(Self, Params)
            local Widget = {
                Visible = true,
                MinimumSize = Vector2.new(208, 102),
            }

            local Items = {}
            do
                Items["StatListWidget"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Visible = true,
                    Position = UDim2.new(0, 860, 0, 916),
                    Size = UDim2.fromOffset(Widget.MinimumSize.X, Widget.MinimumSize.Y),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Items["StatListWidget"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["StatListWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["StatListWidget"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["StatListWidget"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["StatListWidget"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = "Light Border" })

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["StatListWidget"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params and Params.Name or "Stats",
                    Position = UDim2.new(0, 9, 0, 6),
                    Size = UDim2.new(1, -18, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                Items["Content"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["StatListWidget"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 9, 0, 24),
                    Size = UDim2.new(1, -18, 1, -30),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextWrapped = false,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })
            end

            local function ApplyVisibility()
                Items["StatListWidget"].Instance.Visible = Widget.Visible
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            function Widget:SetVisibility(Bool)
                Widget.Visible = Bool and true or false
                ApplyVisibility()
            end

            function Widget:Center()
                local AbsPos = Items["StatListWidget"].Instance.AbsolutePosition
                Items["StatListWidget"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["StatListWidget"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Widget:SetText(Text)
                Items["Title"].Instance.Text = tostring(Text or "")
            end

            function Widget:SetPosition(Position)
                Items["StatListWidget"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["StatListWidget"].Instance.Position = Position
            end

            function Widget:SetLines(Lines)
                if type(Lines) == "table" then
                    Items["Content"].Instance.Text = table.concat(Lines, "\n")
                else
                    Items["Content"].Instance.Text = tostring(Lines or "")
                end
            end

            function Widget:GetBounds()
                local Instance = Items["StatListWidget"].Instance
                return Instance.AbsolutePosition, Instance.AbsoluteSize
            end

            Widget.Items = Items

            Library:RegisterLayout("StatListWidget", {
                Instance = Items["StatListWidget"].Instance
            })

            Widget:Center()
            Widget:SetLines({})

            return Widget
        end

        Library.InventoryViewer = function(Self, Params)
            local Viewer = {
                Visible = true,
                Entries = {},
                Sections = {},
                Columns = 4,
                MinimumSize = Vector2.new(336, 140),
                MaximumWidth = 420,
                MaximumHeight = 460,
                CellSize = Vector2.new(62, 70),
                CellPadding = 4,
                HeaderHeight = 48,
                ScrollBarThickness = 2,
                MinimumVisibleRows = 1,
                SectionSpacing = 4,
                SectionHeaderHeight = 14,
            }

            local Items = {}
            do
                Items["InventoryViewer"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Visible = true,
                    Position = UDim2.new(0, 860, 0, 776),
                    Size = UDim2.new(0, Viewer.MinimumSize.X, 0, Viewer.MinimumSize.Y),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Items["InventoryViewer"]:MakeDraggable()
                Items["InventoryViewer"]:MakeResizeable(Viewer.MinimumSize)

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["InventoryViewer"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["InventoryViewer"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["InventoryViewer"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["InventoryViewer"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = "Light Border" })

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["InventoryViewer"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params and Params.Name or "Inventory Viewer",
                    Position = UDim2.new(0, 9, 0, 6),
                    Size = UDim2.new(1, -18, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                Items["Summary"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["InventoryViewer"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "0 items, $0",
                    Position = UDim2.new(0, 9, 0, 20),
                    Size = UDim2.new(1, -18, 0, 14),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })

                Items["Target"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["InventoryViewer"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "No target selected",
                    Position = UDim2.new(0, 9, 0, 22),
                    Size = UDim2.new(1, -18, 0, 14),
                    BackgroundTransparency = 1,
                    TextTransparency = 0.35,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["InventoryViewer"].Instance,
                    Position = UDim2.new(0, 9, 0, Viewer.HeaderHeight),
                    Size = UDim2.new(1, -18, 1, -(Viewer.HeaderHeight + 9)),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    ScrollBarThickness = Viewer.ScrollBarThickness,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 6),
                    Size = UDim2.new(1, -18, 1, -12),
                    ScrollingDirection = Enum.ScrollingDirection.Y
                }):AddToTheme({ ScrollBarImageColor3 = "Accent" })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                    Size = UDim2.fromOffset(0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })

                Items["ContentList"] = Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, Viewer.SectionSpacing),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            local function ApplyVisibility()
                Items["InventoryViewer"].Instance.Visible = Viewer.Visible
            end

            local function RecalculateLayout()
                local Holder = Items["Holder"].Instance
                local Columns = math.max(math.floor(Viewer.Columns or 4), 1)
                local CellWidth = Viewer.CellSize.X
                local CellHeight = Viewer.CellSize.Y
                local Padding = Viewer.CellPadding
                local Frame = Items["InventoryViewer"].Instance
                local UsedWidth = (Columns * CellWidth) + (math.max(Columns - 1, 0) * Padding)
                local SectionWidth = UsedWidth + 12
                local ContentHeight = 0
                local VisibleSectionCount = 0

                for _, Section in ipairs(Viewer.Sections) do
                    local EntryCount = #(Section.Entries or {})
                    local Rows = EntryCount > 0 and math.max(math.ceil(EntryCount / Columns), 1) or 0
                    local GridHeight = Rows > 0 and ((Rows * CellHeight) + (math.max(Rows - 1, 0) * Padding)) or 0
                    local SectionHeight = Viewer.SectionHeaderHeight + 4

                    if Section.EmptyLabel and Section.EmptyLabel.Instance then
                        Section.EmptyLabel.Instance.Visible = EntryCount == 0
                    end
                    if Section.Content and Section.Content.Instance then
                        Section.Content.Instance.Visible = EntryCount > 0
                        Section.Content.Instance.Size = UDim2.fromOffset(UsedWidth, GridHeight)
                    end
                    if Section.Grid and Section.Grid.Instance then
                        Section.Grid.Instance.FillDirectionMaxCells = Columns
                    end
                    if Section.Title and Section.Title.Instance then
                        if EntryCount > 0 then
                            Section.Title.Instance.Text = ("%s (%d)"):format(Section.Name or "Section", EntryCount)
                        else
                            Section.Title.Instance.Text = tostring(Section.Name or "Section")
                        end
                    end

                    if EntryCount > 0 then
                        SectionHeight = SectionHeight + GridHeight + 2
                    elseif Section.EmptyLabel and Section.EmptyLabel.Instance then
                        SectionHeight = SectionHeight + 14
                    end

                    if Section.Frame and Section.Frame.Instance then
                        Section.Frame.Instance.Size = UDim2.fromOffset(SectionWidth, SectionHeight)
                    end

                    ContentHeight = ContentHeight + SectionHeight
                    VisibleSectionCount = VisibleSectionCount + 1
                end

                if VisibleSectionCount > 1 then
                    ContentHeight = ContentHeight + ((VisibleSectionCount - 1) * Viewer.SectionSpacing)
                end

                local FramePaddingX = 36
                local FramePaddingY = 21
                local AvailableHeight = math.max(Frame.AbsoluteSize.Y - Viewer.HeaderHeight - FramePaddingY, 0)
                local NeedsScrollbar = ContentHeight > (AvailableHeight + 1)
                local DesiredWidth = math.clamp(
                    SectionWidth + FramePaddingX + (NeedsScrollbar and Viewer.ScrollBarThickness or 0),
                    Viewer.MinimumSize.X,
                    Viewer.MaximumWidth
                )
                local DesiredHeight = math.clamp(ContentHeight + Viewer.HeaderHeight + FramePaddingY,
                    Viewer.MinimumSize.Y,
                    Viewer.MaximumHeight)

                Items["Content"].Instance.Size = UDim2.fromOffset(SectionWidth, ContentHeight)
                Items["Content"].Instance.Position = UDim2.new(0.5, 0, 0, 0)
                Holder.CanvasSize = UDim2.new(0, 0, 0, ContentHeight)
                Holder.ScrollBarThickness = NeedsScrollbar and Viewer.ScrollBarThickness or 0

                if math.abs(Frame.AbsoluteSize.X - DesiredWidth) > 1
                    or math.abs(Frame.AbsoluteSize.Y - DesiredHeight) > 1
                then
                    Items["InventoryViewer"]:Tween(
                        { Size = UDim2.fromOffset(DesiredWidth, DesiredHeight) },
                        TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    )
                end
            end

            local function ClearEntries()
                for _, Section in ipairs(Viewer.Sections) do
                    if Section and Section.Frame and Section.Frame.Instance then
                        Section.Frame.Instance:Destroy()
                    end
                end
                table.clear(Viewer.Entries)
                table.clear(Viewer.Sections)
            end

            local function CreateEntry(Section, Data)
                local Entry = {}
                local Amount = tonumber(Data.Amount) or 1
                local AmountText = Amount > 1 and ("x" .. tostring(math.floor(Amount + 0.5))) or ""

                Entry.Frame = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Section.Content.Instance,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = "Element" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Entry.Frame.Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Entry.Frame.Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Entry.Image = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Entry.Frame.Instance,
                    Image = Data.Image or "rbxasset://textures/ui/GuiImagePlaceholder.png",
                    AnchorPoint = Vector2.new(0.5, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0, 6),
                    Size = UDim2.new(1, -14, 1, -30),
                    BorderSizePixel = 0
                })

                Entry.Image.Instance.ScaleType = Enum.ScaleType.Fit

                Entry.Name = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = math.max(Library.FontSize - 2, 9),
                    Parent = Entry.Frame.Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = tostring(Data.DisplayName or Data.Name or ""),
                    Position = UDim2.new(0, 4, 1, -22),
                    Size = UDim2.new(1, -8, 0, 12),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd
                }):AddToTheme({ TextColor3 = "Text" })

                Entry.Amount = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = math.max(Library.FontSize - 2, 9),
                    Parent = Entry.Frame.Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = AmountText,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, -4, 1, -4),
                    Size = UDim2.new(1, -8, 0, 12),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                Viewer.Entries[#Viewer.Entries + 1] = Entry
                Section.Entries[#Section.Entries + 1] = Entry
                return Entry
            end

            local function CreateSection(Data)
                local Section = {
                    Name = tostring(Data.Name or "Section"),
                    Entries = {},
                }

                Section.Frame = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, 0),
                    BorderSizePixel = 0
                })

                Section.Title = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = 9,
                    Parent = Section.Frame.Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Section.Name,
                    Position = UDim2.new(0, 2, 0, 0),
                    Size = UDim2.new(1, -4, 0, Viewer.SectionHeaderHeight),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                Section.Divider = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Section.Frame.Instance,
                    Position = UDim2.new(0, 0, 0, Viewer.SectionHeaderHeight),
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundColor3 = Library.Theme["Light Border"],
                    BorderSizePixel = 0
                }):AddToTheme({ BackgroundColor3 = "Light Border" })

                Section.Content = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Section.Frame.Instance,
                    Position = UDim2.new(0.5, 0, 0, Viewer.SectionHeaderHeight + 4),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Size = UDim2.fromOffset(0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })

                Section.Grid = Library:Create("UIGridLayout", {
                    Name = "\0",
                    Parent = Section.Content.Instance,
                    CellSize = UDim2.fromOffset(Viewer.CellSize.X, Viewer.CellSize.Y),
                    CellPadding = UDim2.fromOffset(Viewer.CellPadding, Viewer.CellPadding),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Section.EmptyLabel = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = math.max(Library.FontSize - 1, 10),
                    Parent = Section.Frame.Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "None",
                    Position = UDim2.new(0, 2, 0, Viewer.SectionHeaderHeight + 5),
                    Size = UDim2.new(1, -4, 0, 12),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    Visible = false
                }):AddToTheme({ TextColor3 = "Inactive Text" })

                Viewer.Sections[#Viewer.Sections + 1] = Section
                return Section
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            Items["InventoryViewer"].Instance:GetPropertyChangedSignal("AbsoluteSize"):Connect(RecalculateLayout)
            Items["ContentList"].Instance:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(RecalculateLayout)
            Library:Connect(UserInputService.InputBegan, function(Input, Processed)
                if Processed or not Viewer.Visible then
                    return
                end

                if UserInputService:GetFocusedTextBox() then
                    return
                end

                local Holder = Items["Holder"].Instance
                local MaxScroll = math.max(Holder.CanvasSize.Y.Offset - Holder.AbsoluteWindowSize.Y, 0)
                if MaxScroll <= 0 then
                    return
                end

                local Step = Viewer.CellSize.Y + Viewer.CellPadding
                if Input.KeyCode == Enum.KeyCode.Up then
                    Holder.CanvasPosition = Vector2.new(0, math.max(Holder.CanvasPosition.Y - Step, 0))
                elseif Input.KeyCode == Enum.KeyCode.Down then
                    Holder.CanvasPosition = Vector2.new(0, math.min(Holder.CanvasPosition.Y + Step, MaxScroll))
                end
            end)

            function Viewer:SetVisibility(Bool)
                Viewer.Visible = Bool and true or false
                ApplyVisibility()
            end

            function Viewer:Center()
                local AbsPos = Items["InventoryViewer"].Instance.AbsolutePosition
                Items["InventoryViewer"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["InventoryViewer"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Viewer:SetPosition(Position)
                Items["InventoryViewer"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["InventoryViewer"].Instance.Position = Position
            end

            function Viewer:GetBounds()
                local Instance = Items["InventoryViewer"].Instance
                return Instance.AbsolutePosition, Instance.AbsoluteSize
            end

            function Viewer:SetText(Text)
                Items["Title"].Instance.Text = tostring(Text or "")
            end

            function Viewer:SetSummary(Text)
                local SummaryText = tostring(Text or "")
                local ShowSummary = SummaryText ~= ""

                Items["Summary"].Instance.Visible = ShowSummary
                Items["Summary"].Instance.Text = SummaryText
                Items["Target"].Instance.Position = ShowSummary and UDim2.new(0, 9, 0, 34) or UDim2.new(0, 9, 0, 22)
                Viewer.HeaderHeight = ShowSummary and 60 or 48
                Items["Background"].Instance.Position = UDim2.new(0, 9, 0, Viewer.HeaderHeight)
                Items["Background"].Instance.Size = UDim2.new(1, -18, 1, -(Viewer.HeaderHeight + 9))
                RecalculateLayout()
            end

            function Viewer:SetTarget(Text)
                Items["Target"].Instance.Text = tostring(Text or "")
            end

            function Viewer:Clear()
                ClearEntries()
                RecalculateLayout()
            end

            function Viewer:SetSections(List)
                ClearEntries()

                for _, SectionData in ipairs(List or {}) do
                    local Section = CreateSection(SectionData)
                    for _, Data in ipairs(SectionData.Entries or {}) do
                        CreateEntry(Section, Data)
                    end
                end

                RecalculateLayout()
            end

            function Viewer:SetItems(List)
                Viewer:SetSections({
                    {
                        Name = "Items",
                        Entries = List or {},
                    }
                })
            end

            Viewer.Items = Items

            Library:RegisterLayout("InventoryViewer", {
                Instance = Items["InventoryViewer"].Instance
            })

            Viewer:Center()
            RecalculateLayout()

            return Viewer
        end

        Library.SpotifyPlayer = function(Self)
            local Spotify = {}

            local Request = request
                or http_request
                or (syn and syn.request)
                or (getgenv and getgenv().http and getgenv().http.request)
            local GetCustomAsset = getcustomasset or getsynasset

            local SpotifyFolder = Library.Directory .. "/Spotify"
            local CacheFolder = SpotifyFolder .. "/Cache"
            local TokenPath = Library.Directory .. "/token.txt"
            local PlaceholderImage = "rbxasset://textures/ui/GuiImagePlaceholder.png"
            local PollInterval = 1

            if not isfolder(SpotifyFolder) then
                makefolder(SpotifyFolder)
            end

            if not isfolder(CacheFolder) then
                makefolder(CacheFolder)
            end

            local function ReadToken()
                if not isfile(TokenPath) then
                    writefile(TokenPath, "")
                    return ""
                end

                return (readfile(TokenPath):gsub("^%s*(.-)%s*$", "%1"))
            end

            local function DecodeTokenConfig(RawToken)
                local CleanToken = (RawToken or ""):gsub("^%s*(.-)%s*$", "%1")
                if CleanToken == "" then
                    return {
                        Raw = "",
                        AccessToken = "",
                        RefreshToken = "",
                        ClientId = "",
                        ClientSecret = "",
                        ExpiresAt = 0,
                        LyricsApi = "",
                        LyricsFormat = "raw"
                    }
                end

                if CleanToken:sub(1, 1) ~= "{" then
                    return {
                        Raw = CleanToken,
                        AccessToken = CleanToken,
                        RefreshToken = "",
                        ClientId = "",
                        ClientSecret = "",
                        ExpiresAt = math.huge,
                        LyricsApi = "",
                        LyricsFormat = "raw"
                    }
                end

                local DecodeSuccess, Parsed = pcall(HttpService.JSONDecode, HttpService, CleanToken)
                if not DecodeSuccess or type(Parsed) ~= "table" then
                    return {
                        Raw = CleanToken,
                        AccessToken = "",
                        RefreshToken = "",
                        ClientId = "",
                        ClientSecret = "",
                        ExpiresAt = 0,
                        LyricsApi = "",
                        LyricsFormat = "raw",
                        ParseFailed = true
                    }
                end

                return {
                    Raw = CleanToken,
                    AccessToken = tostring(Parsed.access_token or Parsed.token or ""):gsub("^%s*(.-)%s*$", "%1"),
                    RefreshToken = tostring(Parsed.refresh_token or ""):gsub("^%s*(.-)%s*$", "%1"),
                    ClientId = tostring(Parsed.client_id or ""):gsub("^%s*(.-)%s*$", "%1"),
                    ClientSecret = tostring(Parsed.client_secret or ""):gsub("^%s*(.-)%s*$", "%1"),
                    ExpiresAt = tonumber(Parsed.expires_at) or 0,
                    LyricsApi = tostring(Parsed.lyrics_api or ""):gsub("^%s*(.-)%s*$", "%1"),
                    LyricsFormat = tostring(Parsed.lyrics_format or "raw"):gsub("^%s*(.-)%s*$", "%1")
                }
            end

            local function EncodeTokenConfig(Config)
                if not Config then
                    return ""
                end

                if (Config.RefreshToken or "") == "" then
                    return Config.AccessToken or ""
                end

                local EncodeSuccess, Encoded = pcall(HttpService.JSONEncode, HttpService, {
                    access_token = Config.AccessToken or "",
                    refresh_token = Config.RefreshToken or "",
                    client_id = Config.ClientId or "",
                    client_secret = Config.ClientSecret or "",
                    expires_at = math.floor(tonumber(Config.ExpiresAt) or 0),
                    lyrics_api = Config.LyricsApi or "",
                    lyrics_format = Config.LyricsFormat or "raw"
                })

                return EncodeSuccess and Encoded or ""
            end

            local function WriteToken(ConfigOrToken)
                if type(ConfigOrToken) == "table" then
                    writefile(TokenPath, EncodeTokenConfig(ConfigOrToken))
                    return
                end

                writefile(TokenPath, ConfigOrToken or "")
            end

            local TokenConfig = DecodeTokenConfig(ReadToken())
            local Token = TokenConfig.AccessToken

            local CollapsedSize = UDim2.new(0, 248, 0, 88)
            local ExpandedSize = UDim2.new(0, 540, 0, 250)
            local ResultButtons = {}
            local SearchResults = {}
            local SearchTrackResults = {}
            local SearchAlbumBrowse = nil
            local CurrentTrack
            local IsExpanded = false
            local Seeking = false
            local SearchRequestId = 0
            local SearchDelay = 0.25
            local UpdateQueueCanvas

            local Items = {}
            do
                local function CreateControlButton(Key, Parent, Image, FrameSize, IconSize, IconOffsetY)
                    Items[Key] = Library:Create("TextButton", {
                        Name = "\0",
                        Parent = Parent,
                        Size = UDim2.new(0, FrameSize, 0, 20),
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Text = ""
                    })

                    Items[Key].Icon = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items[Key].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, IconOffsetY or 0),
                        Size = UDim2.new(0, IconSize, 0, IconSize),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Image = Image,
                        ImageColor3 = Library.Theme["Text"]
                    }):AddToTheme({ ImageColor3 = "Text" })
                end

                Items["SpotifyPlayer"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Position = UDim2.new(0, 30, 0, 240),
                    Size = CollapsedSize,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"],
                    ClipsDescendants = true
                }):AddToTheme({ BackgroundColor3 = "Background" })

                Items["SpotifyPlayer"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Items["SearchBackground"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Position = UDim2.new(0, 10, 0, -40),
                    Size = UDim2.new(0, 250, 0, 24),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = "Element" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["SearchInput"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["SearchBackground"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Search songs, artists, albums",
                    Size = UDim2.new(1, -12, 0, 15),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 6, 0.5, -1),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Text" })

                Items["SearchResults"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Position = UDim2.new(0, 10, 0, -170),
                    Size = UDim2.new(0, 250, 0, 114),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(),
                    ScrollBarThickness = 0,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchResults"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchResults"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SearchResults"].Instance,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4)
                })

                for Index = 1, 8 do
                    local Row = {}

                    Row.Frame = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["SearchResults"].Instance,
                        Size = UDim2.new(1, -8, 0, 36),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = Library.Theme["Element"],
                        Visible = false
                    })

                    Row.Divider = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Row.Frame.Instance,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -1),
                        Size = UDim2.new(1, -22, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline"]
                    }):AddToTheme({ BackgroundColor3 = "Outline" })

                    Row.Cover = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Row.Frame.Instance,
                        Image = PlaceholderImage,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 30, 0, 30),
                        Position = UDim2.new(0, 3, 0, 3),
                        BorderSizePixel = 0
                    })

                    Row.Title = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Row.Frame.Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = "",
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.new(0, 40, 0, 2),
                        Size = UDim2.new(1, -44, 0, 15),
                        BorderSizePixel = 0,
                        TextTruncate = Enum.TextTruncate.AtEnd
                    }):AddToTheme({ TextColor3 = "Text" })

                    Row.Album = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Row.Frame.Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "",
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.new(0, 40, 0, 17),
                        Size = UDim2.new(1, -44, 0, 14),
                        BorderSizePixel = 0,
                        TextTruncate = Enum.TextTruncate.AtEnd
                    }):AddToTheme({ TextColor3 = "Inactive Text" })

                    Row.Button = Library:Create("TextButton", {
                        Name = "\0",
                        Parent = Row.Frame.Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Text = ""
                    })

                    ResultButtons[Index] = Row
                end

                Items["LyricsFrame"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Position = UDim2.new(1, 10, 0, 10),
                    Size = UDim2.new(0, 260, 0, 146),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["LyricsFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["LyricsFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["QueueLabel"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["LyricsFrame"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = "Queue",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 8, 0, 6),
                    Size = UDim2.new(1, -16, 0, 14),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                Items["QueueScroll"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["LyricsFrame"].Instance,
                    Position = UDim2.new(0, 8, 0, 24),
                    Size = UDim2.new(1, -16, 1, -32),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    ScrollBarThickness = 1,
                    ScrollBarImageColor3 = Library.Theme["Border"],
                    MidImage = "rbxassetid://129030709932941",
                    BottomImage = "rbxassetid://129030709932941",
                    TopImage = "rbxassetid://129030709932941"
                }):AddToTheme({ ScrollBarImageColor3 = "Border" })

                Items["QueueText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["QueueScroll"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Nothing is currently playing.",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, -8, 0, 0),
                    BorderSizePixel = 0,
                    TextWrapped = true,
                    RichText = true
                }):AddToTheme({ TextColor3 = "Inactive Text" })

                Library:Connect(Items["QueueScroll"].Instance:GetPropertyChangedSignal("AbsoluteSize"), function()
                    UpdateQueueCanvas()
                end)

                Items["PlayerArea"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(1, -20, 0, 68),
                    BorderSizePixel = 0
                })

                Items["CoverFrame"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["PlayerArea"].Instance,
                    Position = UDim2.new(0, 0, 0, 2),
                    Size = UDim2.new(0, 50, 0, 50),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CoverFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CoverFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Items["Cover"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["CoverFrame"].Instance,
                    Image = PlaceholderImage,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })

                Items["Info"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["PlayerArea"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 60, 0, 2),
                    Size = UDim2.new(1, -176, 0, 38),
                    BorderSizePixel = 0
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Info"].Instance,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 1)
                })

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Info"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "Spotify",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 14),
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd
                }):AddToTheme({ TextColor3 = "Text" })

                Items["Artist"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Info"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "No track detected",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 13),
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd
                }):AddToTheme({ TextColor3 = "Inactive Text" })

                Items["Album"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Info"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Waiting for Spotify",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 13),
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd
                }):AddToTheme({ TextColor3 = "Inactive Text" })

                Items["ProgressFrame"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Position = UDim2.new(0, 0, 1, -3),
                    Size = UDim2.new(1, 0, 0, 3),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ProgressFrame"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["ProgressFill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ProgressFrame"].Instance,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ProgressFill"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["ProgressHitbox"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    Position = UDim2.new(0, 0, 1, -14),
                    Size = UDim2.new(1, 0, 0, 14),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = ""
                })

                Items["Time"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["PlayerArea"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "0:00 / 0:00",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 60, 0, 40),
                    Size = UDim2.new(0, 90, 0, 15),
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Inactive Text" })

                Items["Controls"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["PlayerArea"].Instance,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -18, 0.5, 12),
                    Size = UDim2.new(0, 96, 0, 24),
                    BorderSizePixel = 0
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Controls"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4)
                })

                CreateControlButton("Shuffle", Items["Controls"].Instance, "rbxassetid://9607545176", 12, 12, 0)
                CreateControlButton("PlayPause", Items["Controls"].Instance, "rbxassetid://9622475855", 20, 20, 0)
                CreateControlButton("Repeat", Items["Controls"].Instance, "rbxassetid://9607545605", 12, 12, 0)

                Items["ExpandButton"] = Library:Create("ImageButton", {
                    Name = "\0",
                    Parent = Items["SpotifyPlayer"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -8, 0, 8),
                    Size = UDim2.new(0, 14, 0, 14),
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Image = "rbxassetid://9607545497",
                    Rotation = 0,
                    ImageColor3 = Library.Theme["Text"],
                    BackgroundTransparency = 1
                }):AddToTheme({ ImageColor3 = "Text" })
            end

            local function FormatTime(Milliseconds)
                local TotalSeconds = math.max(math.floor((Milliseconds or 0) / 1000), 0)
                local Minutes = math.floor(TotalSeconds / 60)
                local Seconds = TotalSeconds % 60

                return string.format("%d:%02d", Minutes, Seconds)
            end

            local function SetProgress(Current, Total, Instant)
                local SafeTotal = math.max(Total or 0, 1)
                local Alpha = math.clamp((Current or 0) / SafeTotal, 0, 1)
                if Instant then
                    Items["ProgressFill"].Instance.Size = UDim2.new(Alpha, 0, 1, 0)
                else
                    Items["ProgressFill"]:Tween({ Size = UDim2.new(Alpha, 0, 1, 0) })
                end

                Items["Time"].Instance.Text = FormatTime(Current) .. " / " .. FormatTime(Total)
            end

            local function SetControlState(Data)
                local ShuffleEnabled = Data and Data.Shuffle
                local RepeatEnabled = Data and Data.RepeatState and Data.RepeatState ~= "off"

                Items["Shuffle"].Icon.Instance.ImageColor3 = ShuffleEnabled and Library.Theme["Accent"] or
                    Library.Theme["Text"]
                Items["Repeat"].Icon.Instance.ImageColor3 = RepeatEnabled and Library.Theme["Accent"] or
                    Library.Theme["Text"]
                Items["PlayPause"].Icon.Instance.Image = Data and Data.IsPlaying and "rbxassetid://9607545382" or
                    "rbxassetid://9622475855"
            end

            UpdateQueueCanvas = function()
                local QueueLabel = Items["QueueText"].Instance
                local QueueScroll = Items["QueueScroll"].Instance
                local Width = math.max(QueueScroll.AbsoluteSize.X - 8, 1)
                local Height = math.max(QueueLabel.TextBounds.Y + 4, QueueScroll.AbsoluteSize.Y)

                QueueLabel.Size = UDim2.new(0, Width, 0, Height)
                QueueScroll.CanvasSize = UDim2.new(0, 0, 0, Height)
            end

            local function SetQueueDisplay(Current, Tracks, EmptyText)
                if not Current and (type(Tracks) ~= "table" or #Tracks == 0) then
                    Items["QueueText"].Instance.Text = EmptyText or "No upcoming tracks."
                    UpdateQueueCanvas()
                    Items["QueueScroll"].Instance.CanvasPosition = Vector2.new()
                    return
                end

                local Buffer = {}
                if Current then
                    Buffer[#Buffer + 1] = string.format("<font color=\"#%02X%02X%02X\">Now playing</font>\n%s\n%s",
                        math.floor(Library.Theme["Accent"].R * 255),
                        math.floor(Library.Theme["Accent"].G * 255),
                        math.floor(Library.Theme["Accent"].B * 255),
                        Current.Title or "Unknown track",
                        Current.Artist or "Unknown artist")
                end

                if type(Tracks) == "table" and #Tracks > 0 then
                    if #Buffer > 0 then
                        Buffer[#Buffer + 1] = ""
                    end

                    Buffer[#Buffer + 1] = "Next up"
                end

                for Index, Track in Tracks do
                    if Index > 6 then
                        break
                    end

                    Buffer[#Buffer + 1] = string.format("%d. %s\n%s", Index, Track.Title or "Unknown track",
                        Track.Artist or "Unknown artist")
                end

                Items["QueueText"].Instance.Text = table.concat(Buffer, "\n\n")
                UpdateQueueCanvas()
                Items["QueueScroll"].Instance.CanvasPosition = Vector2.new()
            end

            local function SetDisplay(Data, EmptyText)
                if not Data then
                    CurrentTrack = nil
                    Items["Title"].Instance.Text = "Spotify"
                    Items["Artist"].Instance.Text = "No track detected"
                    Items["Album"].Instance.Text = EmptyText or "Nothing is currently playing"
                    Items["Cover"].Instance.Image = PlaceholderImage
                    SetControlState(nil)
                    SetQueueDisplay(nil, nil, "Nothing is currently playing.")
                    SetProgress(0, 0, true)
                    return
                end

                CurrentTrack = Data
                Items["Title"].Instance.Text = Data.Title
                Items["Artist"].Instance.Text = Data.Artist
                Items["Album"].Instance.Text = Data.Album
                Items["Cover"].Instance.Image = Data.Cover or PlaceholderImage
                SetControlState(Data)

                if not Seeking then
                    SetProgress(Data.Progress, Data.Duration, true)
                end
            end

            local function RefreshAccessToken()
                if not Request or TokenConfig.RefreshToken == "" then
                    return false
                end

                if TokenConfig.ClientId == "" or TokenConfig.ClientSecret == "" then
                    return false
                end

                local Body = table.concat({
                    "grant_type=refresh_token",
                    "refresh_token=" .. HttpService:UrlEncode(TokenConfig.RefreshToken),
                    "client_id=" .. HttpService:UrlEncode(TokenConfig.ClientId),
                    "client_secret=" .. HttpService:UrlEncode(TokenConfig.ClientSecret)
                }, "&")

                local Success, Response = pcall(Request, {
                    Url = "https://accounts.spotify.com/api/token",
                    Method = "POST",
                    Headers = {
                        ["Content-Type"] = "application/x-www-form-urlencoded"
                    },
                    Body = Body
                })

                if not Success or not Response or Response.StatusCode ~= 200 or not Response.Body or Response.Body == "" then
                    return false
                end

                local DecodeSuccess, Payload = pcall(HttpService.JSONDecode, HttpService, Response.Body)
                if not DecodeSuccess or type(Payload) ~= "table" or not Payload.access_token then
                    return false
                end

                TokenConfig.AccessToken = tostring(Payload.access_token)
                TokenConfig.ExpiresAt = tick() + math.max((tonumber(Payload.expires_in) or 3600) - 30, 0)

                if Payload.refresh_token and Payload.refresh_token ~= "" then
                    TokenConfig.RefreshToken = tostring(Payload.refresh_token)
                end

                Token = TokenConfig.AccessToken
                WriteToken(TokenConfig)
                return true
            end

            local function EnsureAccessToken()
                if TokenConfig.RefreshToken == "" then
                    Token = TokenConfig.AccessToken
                    return Token ~= ""
                end

                if TokenConfig.AccessToken ~= "" and tick() < (TokenConfig.ExpiresAt or 0) then
                    Token = TokenConfig.AccessToken
                    return true
                end

                return RefreshAccessToken()
            end

            local function MakeRequest(Url, Method, RetryOnAuthFailure, Body)
                if not Request or not EnsureAccessToken() or Token == "" then
                    return nil
                end

                local RequestBody = Body
                if type(Body) == "table" then
                    local EncodeSuccess, EncodedBody = pcall(HttpService.JSONEncode, HttpService, Body)
                    if not EncodeSuccess then
                        return nil
                    end

                    RequestBody = EncodedBody
                end

                local Success, Response = pcall(Request, {
                    Url = "https://api.spotify.com/v1/" .. Url,
                    Method = Method or "GET",
                    Headers = {
                        ["Authorization"] = "Bearer " .. Token,
                        ["Content-Type"] = "application/json"
                    },
                    Body = RequestBody
                })

                if not Success or not Response then
                    return nil
                end

                if Response.StatusCode == 401 and RetryOnAuthFailure ~= false and TokenConfig.RefreshToken ~= "" and RefreshAccessToken() then
                    return MakeRequest(Url, Method, false, Body)
                end

                if Response.StatusCode < 200 or Response.StatusCode >= 300 then
                    return nil
                end

                if not Response.Body or Response.Body == "" then
                    return true
                end

                local DecodedSuccess, Body = pcall(HttpService.JSONDecode, HttpService, Response.Body)
                return DecodedSuccess and Body or nil
            end

            local function CacheImage(Id, Url)
                if not GetCustomAsset or not Id or not Url or Url == "" then
                    return PlaceholderImage
                end

                local SafeId = tostring(Id):gsub("[^%w_%-]", "_")
                local Path = CacheFolder .. "/" .. SafeId .. ".png"

                if not isfile(Path) then
                    pcall(function()
                        writefile(Path, game:HttpGet(Url))
                    end)
                end

                if isfile(Path) then
                    local AssetSuccess, Asset = pcall(GetCustomAsset, Path)
                    if AssetSuccess then
                        return Asset
                    end
                end

                return PlaceholderImage
            end

            local function ValidateToken()
                local Data = MakeRequest("me")
                return Data and Data.display_name
            end

            local function GetCurrentTrack()
                local Data = MakeRequest("me/player")
                if not Data or not Data.item then
                    return nil
                end

                local Artists = {}
                local ArtistList = Data.item.artists or {}
                for _, Artist in ArtistList do
                    table.insert(Artists, Artist.name)
                end

                local CoverUrl = Data.item.album and Data.item.album.images and Data.item.album.images[2] and
                    Data.item.album.images[2].url

                return {
                    Title = Data.item.name or "Unknown track",
                    Artist = #Artists > 0 and table.concat(Artists, ", ") or "Unknown artist",
                    Album = Data.item.album and Data.item.album.name or "Unknown album",
                    TrackId = Data.item.id or "",
                    Progress = Data.progress_ms or 0,
                    Duration = Data.item.duration_ms or 0,
                    Cover = CacheImage(Data.item.album and Data.item.album.id or Data.item.id, CoverUrl),
                    Device = Data.device and Data.device.name or "none",
                    IsPlaying = Data.is_playing == true,
                    Shuffle = Data.shuffle_state == true,
                    RepeatState = tostring(Data.repeat_state or "off"),
                    Uri = Data.item.uri or "",
                    UpdatedAt = tick()
                }
            end

            local function GetQueue()
                local Data = MakeRequest("me/player/queue")
                local Results = {}

                if not Data or type(Data.queue) ~= "table" then
                    return Results
                end

                for _, Track in Data.queue do
                    local Artists = {}

                    for _, Artist in Track.artists or {} do
                        table.insert(Artists, Artist.name)
                    end

                    table.insert(Results, {
                        Title = Track.name or "Unknown track",
                        Artist = #Artists > 0 and table.concat(Artists, ", ") or "Unknown artist"
                    })
                end

                return Results
            end

            local function SearchTracks(Query)
                local Data = MakeRequest("search?type=track&limit=8&q=" .. HttpService:UrlEncode(Query))
                local Results = {}

                if not Data or not Data.tracks or not Data.tracks.items then
                    return Results
                end

                for _, Track in Data.tracks.items do
                    local Artists = {}
                    local CoverUrl = Track.album and Track.album.images and Track.album.images[3] and
                        Track.album.images[3].url or
                        Track.album and Track.album.images and Track.album.images[2] and Track.album.images[2].url

                    for _, Artist in Track.artists or {} do
                        table.insert(Artists, Artist.name)
                    end

                    table.insert(Results, {
                        Title = Track.name or "Unknown track",
                        Artist = #Artists > 0 and table.concat(Artists, ", ") or "Unknown artist",
                        Album = Track.album and Track.album.name or "Unknown album",
                        AlbumId = Track.album and Track.album.id or "",
                        Uri = Track.uri or "",
                        Cover = CacheImage(Track.album and Track.album.id or Track.id, CoverUrl)
                    })
                end

                return Results
            end

            local function GetAlbumTracks(AlbumId)
                local Results = {}
                if not AlbumId or AlbumId == "" then
                    return Results
                end

                local Data = MakeRequest("albums/" .. AlbumId)
                if not Data or type(Data) ~= "table" or type(Data.tracks) ~= "table" or type(Data.tracks.items) ~= "table" then
                    return Results
                end

                local CoverUrl = Data.images and Data.images[3] and Data.images[3].url or
                    Data.images and Data.images[2] and Data.images[2].url or
                    Data.images and Data.images[1] and Data.images[1].url

                for _, Track in Data.tracks.items do
                    local Artists = {}

                    for _, Artist in Track.artists or {} do
                        table.insert(Artists, Artist.name)
                    end

                    table.insert(Results, {
                        Title = Track.name or "Unknown track",
                        Artist = #Artists > 0 and table.concat(Artists, ", ") or "Unknown artist",
                        Album = Data.name or "Unknown album",
                        AlbumId = AlbumId,
                        Uri = Track.uri or "",
                        Cover = CacheImage(AlbumId, CoverUrl),
                        IsAlbumTrack = true
                    })
                end

                return Results
            end

            local function Previous()
                return MakeRequest("me/player/previous", "POST")
            end

            local function Next()
                return MakeRequest("me/player/next", "POST")
            end

            local function Resume()
                return MakeRequest("me/player/play", "PUT")
            end

            local function Pause()
                return MakeRequest("me/player/pause", "PUT")
            end

            local function Shuffle(Enabled)
                return MakeRequest("me/player/shuffle?state=" .. tostring(Enabled), "PUT")
            end

            local function Repeat(Enabled)
                return MakeRequest("me/player/repeat?state=" .. (Enabled and "context" or "off"), "PUT")
            end

            local function Seek(Milliseconds)
                return MakeRequest("me/player/seek?position_ms=" .. math.max(math.floor(Milliseconds or 0), 0), "PUT")
            end

            local function PlayUri(Uri)
                if not Uri or Uri == "" then
                    return nil
                end

                return MakeRequest("me/player/play", "PUT", true, {
                    uris = { Uri }
                })
            end

            local function UpdateResults()
                for Index, Button in ResultButtons do
                    local Result = SearchResults[Index]

                    if Result then
                        Button.Frame.Instance.Visible = true
                        Button.Cover.Instance.Image = Result.Cover or PlaceholderImage
                        Button.Title.Instance.Text = Result.Title
                        if Result.IsBack then
                            Button.Album.Instance.Text = Result.Album or "Return to search results"
                        elseif Result.IsAlbumTrack then
                            Button.Album.Instance.Text = Result.Artist
                        else
                            Button.Album.Instance.Text = Result.Album
                        end
                    else
                        Button.Frame.Instance.Visible = false
                        Button.Cover.Instance.Image = PlaceholderImage
                        Button.Title.Instance.Text = ""
                        Button.Album.Instance.Text = ""
                    end
                end
            end

            local IsVisible = true
            local LastEmptyTokenNotification = 0
            local CustomPosition = nil

            local function NotifyEmptyToken()
                if Token ~= "" or TokenConfig.RefreshToken ~= "" then
                    return
                end

                local Now = tick()
                if Now - LastEmptyTokenNotification < 1 then
                    return
                end

                LastEmptyTokenNotification = Now
                Library:Notification("Empty Spotify Token", 3, Library.Theme["Risky"])
            end

            local function ApplyVisibility()
                Items["SpotifyPlayer"].Instance.Visible = IsVisible
                if Items["SpotifyPlayer"].Instance.Visible then
                    NotifyEmptyToken()
                end
            end

            local function AlignAboveKeybindList()
                local KeyList = Library.KeyList
                local KeyListFrame = KeyList and KeyList.Items and KeyList.Items["KeybindList"] and
                    KeyList.Items["KeybindList"].Instance
                if not KeyListFrame then
                    return
                end

                local KeybindPosition = KeyListFrame.AbsolutePosition
                local SpotifyHeight = Items["SpotifyPlayer"].Instance.AbsoluteSize.Y
                Items["SpotifyPlayer"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["SpotifyPlayer"].Instance.Position = UDim2.new(0, KeybindPosition.X, 0,
                    KeybindPosition.Y - SpotifyHeight - 5)
            end

            local function SetExpanded(Bool, Instant)
                IsExpanded = Bool

                local Player = Items["SpotifyPlayer"]
                local TweenInfoValue = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                local PlayerAreaPosition = Bool and UDim2.new(0, 10, 1, -78) or UDim2.new(0, 10, 0, 10)
                local PlayerAreaSize = Bool and UDim2.new(1, -20, 0, 68) or UDim2.new(1, -20, 0, 68)
                local SearchPosition = Bool and UDim2.new(0, 10, 0, 10) or UDim2.new(0, 10, 0, -40)
                local ResultsPosition = Bool and UDim2.new(0, 10, 0, 42) or UDim2.new(0, 10, 0, -170)
                local LyricsPosition = Bool and UDim2.new(0, 270, 0, 10) or UDim2.new(1, 10, 0, 10)
                local ExpandRotation = Bool and 90 or 0

                if Instant then
                    Player.Instance.Size = Bool and ExpandedSize or CollapsedSize
                    Items["PlayerArea"].Instance.Position = PlayerAreaPosition
                    Items["PlayerArea"].Instance.Size = PlayerAreaSize
                    Items["SearchBackground"].Instance.Position = SearchPosition
                    Items["SearchResults"].Instance.Position = ResultsPosition
                    Items["LyricsFrame"].Instance.Position = LyricsPosition
                    Items["ExpandButton"].Instance.Rotation = ExpandRotation
                else
                    Player:Tween({
                        Size = Bool and ExpandedSize or CollapsedSize
                    }, TweenInfoValue)

                    Items["PlayerArea"]:Tween({ Position = PlayerAreaPosition }, TweenInfoValue)
                    Items["PlayerArea"]:Tween({ Size = PlayerAreaSize }, TweenInfoValue)
                    Items["SearchBackground"]:Tween({ Position = SearchPosition }, TweenInfoValue)
                    Items["SearchResults"]:Tween({ Position = ResultsPosition }, TweenInfoValue)
                    Items["LyricsFrame"]:Tween({ Position = LyricsPosition }, TweenInfoValue)
                    Items["ExpandButton"]:Tween({ Rotation = ExpandRotation }, TweenInfoValue)
                end

                Spotify:Center()
            end

            local function RunSearch(Query)
                local Trimmed = (Query or ""):gsub("^%s*(.-)%s*$", "%1")
                SearchAlbumBrowse = nil

                if Trimmed == "" then
                    SearchTrackResults = {}
                    SearchResults = {}
                    UpdateResults()
                    return
                end

                SearchTrackResults = SearchTracks(Trimmed)
                SearchResults = SearchTrackResults
                UpdateResults()
            end

            local function QueueSearch(Query)
                SearchRequestId += 1
                local RequestId = SearchRequestId

                task.delay(SearchDelay, function()
                    if RequestId ~= SearchRequestId then
                        return
                    end

                    RunSearch(Query)
                end)
            end

            local function RefreshSoon()
                task.delay(0.2, function()
                    if Library and Items["SpotifyPlayer"] and Items["SpotifyPlayer"].Instance.Parent then
                        Spotify:Refresh()
                    end
                end)
            end

            local function SetSeekingFromInput(Input)
                if not CurrentTrack or not CurrentTrack.Duration or CurrentTrack.Duration <= 0 then
                    return
                end

                local Bar = Items["ProgressFrame"].Instance
                local PositionX = Input.Position and Input.Position.X or UserInputService:GetMouseLocation().X
                local Alpha = math.clamp((PositionX - Bar.AbsolutePosition.X) / math.max(Bar.AbsoluteSize.X, 1), 0,
                    1)
                local Position = math.floor(CurrentTrack.Duration * Alpha)

                CurrentTrack.Progress = Position
                CurrentTrack.UpdatedAt = tick()
                SetProgress(Position, CurrentTrack.Duration, true)
            end

            Library:BindToWindowVisibility(ApplyVisibility)

            Items["SpotifyPlayer"]:Connect("InputEnded", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    CustomPosition = Items["SpotifyPlayer"].Instance.Position
                end
            end)

            function Spotify:SetVisibility(Bool)
                IsVisible = Bool
                ApplyVisibility()
            end

            function Spotify:Center()
                task.wait()
                if CustomPosition then
                    Items["SpotifyPlayer"].Instance.AnchorPoint = Vector2.new(0, 0)
                    Items["SpotifyPlayer"].Instance.Position = CustomPosition
                    return
                end
                AlignAboveKeybindList()
            end

            function Spotify:SetPosition(Position)
                CustomPosition = Position
                Items["SpotifyPlayer"].Instance.AnchorPoint = Vector2.new(0, 0)
                Items["SpotifyPlayer"].Instance.Position = Position
            end

            function Spotify:GetBounds()
                local Instance = Items["SpotifyPlayer"].Instance
                return Instance.AbsolutePosition, Instance.AbsoluteSize
            end

            function Spotify:SetToken(NewToken)
                TokenConfig = DecodeTokenConfig(NewToken)
                Token = TokenConfig.AccessToken
                WriteToken(TokenConfig)
                Spotify:Refresh()
            end

            function Spotify:Refresh()
                if not Request then
                    SetDisplay(nil, "Executor request API unavailable")
                    return false
                end

                if Token == "" and TokenConfig.RefreshToken == "" then
                    SetDisplay(nil, "Add a token or refresh config to universal/token.txt")
                    return false
                end

                if TokenConfig.RefreshToken ~= "" and (TokenConfig.ClientId == "" or TokenConfig.ClientSecret == "") then
                    SetDisplay(nil, "token.txt needs client_id and client_secret")
                    return false
                end

                if not EnsureAccessToken() then
                    SetDisplay(nil, "Could not refresh Spotify token")
                    return false
                end

                if not ValidateToken() then
                    SetDisplay(nil, "Invalid token in universal/token.txt")
                    return false
                end

                local Track = GetCurrentTrack()
                SetDisplay(Track, "Nothing is currently playing")
                SetQueueDisplay(Track, GetQueue(), "No upcoming tracks.")
                return Track ~= nil
            end

            for Index, Button in ResultButtons do
                Button.Button:Connect("MouseButton1Click", function()
                    local Result = SearchResults[Index]
                    if not Result then
                        return
                    end

                    if Result.IsBack then
                        SearchAlbumBrowse = nil
                        SearchResults = SearchTrackResults
                        UpdateResults()
                        return
                    end

                    if Result.IsAlbumTrack then
                        PlayUri(Result.Uri)
                        RefreshSoon()
                        return
                    end

                    SearchAlbumBrowse = Result.AlbumId
                    SearchResults = GetAlbumTracks(Result.AlbumId)

                    if #SearchResults > 0 then
                        table.insert(SearchResults, 1, {
                            Title = "< Back",
                            Album = Result.Album or "Back to results",
                            Cover = Result.Cover,
                            IsBack = true
                        })
                    end

                    UpdateResults()
                end)
            end

            Items["SearchInput"]:Connect("FocusLost", function(PressedEnter)
                if PressedEnter then
                    SearchRequestId += 1
                    RunSearch(Items["SearchInput"].Instance.Text)
                end
            end)

            Library:Connect(Items["SearchInput"].Instance:GetPropertyChangedSignal("Text"), function()
                QueueSearch(Items["SearchInput"].Instance.Text)
            end)

            Items["ExpandButton"]:Connect("MouseButton1Click", function()
                SetExpanded(not IsExpanded)
            end)

            Items["PlayPause"]:Connect("MouseButton1Click", function()
                if CurrentTrack and CurrentTrack.IsPlaying then
                    Pause()
                else
                    Resume()
                end

                RefreshSoon()
            end)

            Items["Shuffle"]:Connect("MouseButton1Click", function()
                Shuffle(not (CurrentTrack and CurrentTrack.Shuffle))
                RefreshSoon()
            end)

            Items["Repeat"]:Connect("MouseButton1Click", function()
                local RepeatEnabled = CurrentTrack and CurrentTrack.RepeatState and CurrentTrack.RepeatState ~= "off"
                Repeat(not RepeatEnabled)
                RefreshSoon()
            end)

            Items["ProgressHitbox"]:Connect("InputBegan", function(Input)
                if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                Seeking = true
                SetSeekingFromInput(Input)
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if not Seeking then
                    return
                end

                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    SetSeekingFromInput(Input)
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if not Seeking then
                    return
                end

                if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                Seeking = false

                if CurrentTrack then
                    Seek(CurrentTrack.Progress)
                    RefreshSoon()
                end
            end)

            Library:Thread(function()
                while Library and Items["SpotifyPlayer"] and Items["SpotifyPlayer"].Instance.Parent do
                    Spotify:Refresh()
                    task.wait(PollInterval)
                end
            end)

            Library:Thread(function()
                while Library and Items["SpotifyPlayer"] and Items["SpotifyPlayer"].Instance.Parent do
                    if Seeking and CurrentTrack then
                        SetSeekingFromInput({
                            Position = UserInputService:GetMouseLocation()
                        })
                    end

                    if CurrentTrack and CurrentTrack.IsPlaying and not Seeking then
                        local Progress = math.min(CurrentTrack.Progress + ((tick() - CurrentTrack.UpdatedAt) * 1000),
                            CurrentTrack.Duration)
                        SetProgress(Progress, CurrentTrack.Duration, true)
                    end

                    task.wait(0.1)
                end
            end)

            Library:RegisterLayout("SpotifyPlayer", {
                Instance = Items["SpotifyPlayer"].Instance
            })

            UpdateResults()
            SetExpanded(false, true)
            Spotify:Center()
            return Spotify
        end

        Library.Playerlist = function(Self, Params)
            local Playerlist = {
                Items = {},
                IsSettings = true,
                Players = {},
                Selected = nil,
            }

            local Items = {}
            do
                Items["Playerlist"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Size = UDim2.new(0, 461, 0, 403),
                    Position = UDim2.new(0, 828, 0, 99),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["Playerlist"]:MakeDraggable()

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    Position = UDim2.new(0, 10, 0, 30),
                    Size = UDim2.new(1, -20, 1, -90),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://129030709932941",
                    ScrollBarThickness = 1,
                    Size = UDim2.new(1, -16, 1, -16),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 8),
                    BottomImage = "rbxassetid://129030709932941",
                    TopImage = "rbxassetid://129030709932941"
                }):AddToTheme({ ScrollBarImageColor3 = 'Accent' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingTop = UDim.new(0, -4),
                    PaddingRight = UDim.new(0, 8)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 1, 0),
                    Size = UDim2.new(1, -20, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    PaddingBottom = UDim.new(0, 10)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Playerlist"].Instance
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Playerlist"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Params.Name,
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = UDim2.new(0, 10, 0, 6),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Accent' })

                Playerlist.Items = Items
            end

            function Playerlist:Add(Player)
                local PlayerName = Player.Name
                local PlayerDisplay = Player.DisplayName or PlayerName
                local PlayerUserID = Player.UserId

                local PlayerItems = {}
                do
                    PlayerItems["NewPlayer"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Holder"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 20),
                        BorderSizePixel = 0
                    })

                    PlayerItems["Username"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = PlayerItems["NewPlayer"].Instance,
                        TextWrapped = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = PlayerDisplay .. " (" .. PlayerName .. ")",
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({ TextColor3 = 'Text' })

                    PlayerItems["UserID"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = PlayerItems["NewPlayer"].Instance,
                        TextWrapped = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = tostring(PlayerUserID),
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({ TextColor3 = 'Text' })

                    PlayerItems["Status"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = PlayerItems["NewPlayer"].Instance,
                        TextWrapped = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = "Neutral",
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(1, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(1, 0, 0.5, 0),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({ TextColor3 = 'Text' })
                end


                local PlayerData = {
                    Name = PlayerName,
                    Display = PlayerDisplay,
                    Player = Player,
                    Items = PlayerItems,
                    Status = "Neutral",
                    IsSelected = false,
                }

                function PlayerData:ToggleState(Status)
                    if Status == "Active" then
                        PlayerItems["Username"]:ChangeItemTheme({ TextColor3 = "Accent" })
                        PlayerItems["Username"]:Tween({ TextColor3 = Library.Theme.Accent })
                    else
                        PlayerItems["Username"]:ChangeItemTheme({ TextColor3 = "Text" })
                        PlayerItems["Username"]:Tween({ TextColor3 = Library.Theme.Text })
                    end
                end

                function PlayerData:Set()
                    PlayerData.IsSelected = not PlayerData.IsSelected

                    if PlayerData.IsSelected then
                        Playerlist.Selected = PlayerData

                        PlayerData.IsSelected = true
                        PlayerData:ToggleState("Active")

                        for Index, Value in Playerlist.Players do
                            if Value ~= PlayerData then
                                Value.IsSelected = false
                                Value:ToggleState("Inactive")
                            end
                        end
                    else
                        Playerlist.Selected = nil

                        PlayerData.IsSelected = false
                        PlayerData:ToggleState("Inactive")
                    end

                    Library:SafeCall(Playerlist.Callback, Playerlist.Selected)
                end

                PlayerData.Items.NewPlayer:Connect("MouseButton1Down", function()
                    PlayerData:Set()
                end)

                Playerlist.Players[PlayerData.Name] = PlayerData
                return PlayerData
            end

            function Playerlist:Remove(Player)
                if Playerlist.Players[Player.Name] then
                    Playerlist.Players[Player.Name].Items.NewPlayer.Instance:Destroy()
                end
            end

            function Playerlist:SetVisibility(Bool)
                Playerlist.Visible = Bool
                Items["Playerlist"].Instance.Visible = Bool and Library.WindowOpenState
            end

            function Playerlist:Center()
                local AbsPos = Items["Playerlist"].Instance.AbsolutePosition
                Items["Playerlist"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["Playerlist"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            function Playerlist:SetText(Text)
                Items["Text"].Instance.Text = Text
            end

            local StatusDropdown = Library:Dropdown({
                Name = "Status",
                Flag = "PlayerlistStatus",
                Items = { "Neutral", "Enemy", "Friendly" },
                Parent = Items["Playerlist"],
                Callback = function(Value)
                    if Playerlist.Selected then
                        local PlayerItems = Playerlist.Selected.Items

                        if PlayerItems then
                            local NeutralColor = Library.Theme.Text
                            local EnemyColor = Color3.fromRGB(255, 0, 0)
                            local FriendlyColor = Color3.fromRGB(0, 255, 0)

                            PlayerItems["Status"]:Tween({
                                TextColor3 = Value == "Enemy" and EnemyColor or Value == "Friendly" and FriendlyColor or
                                    NeutralColor
                            })

                            PlayerItems["Status"].Instance.Text = Value
                            Playerlist.Selected.Status = Value
                        end
                    end
                end
            })

            StatusDropdown.Items.Dropdown.Instance.Position = UDim2.new(0, 10, 1, -10)
            StatusDropdown.Items.Dropdown.Instance.AnchorPoint = Vector2.new(0, 1)
            StatusDropdown.Items.Dropdown.Instance.Size = UDim2.new(1, -20, 0, 40)

            for Index, Value in Players:GetPlayers() do
                Playerlist:Add(Value)
            end

            Playerlist.Visible = true
            Library:BindToWindowVisibility(function(IsWindowOpen)
                Items["Playerlist"].Instance.Visible = Playerlist.Visible and IsWindowOpen
            end)

            Library:Connect(Items["Content"].Instance.ChildAdded, function()
                task.wait()
                Items["Content"].Instance.Position = UDim2.new(0, 10, 1, Items["Content"].Instance.AbsoluteSize.Y)
            end)

            Library:Connect(Players.PlayerAdded, function(Player)
                Playerlist:Add(Player)
            end)

            Library:Connect(Players.PlayerRemoving, function(Player)
                Playerlist:Remove(Player)
            end)

            Library:RegisterLayout("Playerlist", {
                Instance = Items["Playerlist"].Instance
            })

            Playerlist:Center()

            return setmetatable(Playerlist, Library)
        end

        Library.Tooltip = function(Self, Text)
            local Object = Self.Instance

            if not Object or Text == nil then
                return
            end

            if type(Text) == "string" then
                Text = {
                    Title = "",
                    Description = Text
                }
            end

            local TitleThemeKey = Text.ColorThemeKey or Text.colorThemeKey or (Text.Risky and "Risky") or "Accent"
            local TitleText = tostring(Text.Title or "")
            local DescriptionText = tostring(Text.Description or "")
            local ShowTitle = TitleText ~= ""
            local TooltipFrame = nil
            local RenderStepped = nil

            local function DestroyTooltip()
                if RenderStepped then
                    RenderStepped:Disconnect()
                    RenderStepped = nil
                end

                if TooltipFrame then
                    TooltipFrame:Destroy()
                    TooltipFrame = nil
                end
            end

            local function CreateTooltip()
                DestroyTooltip()

                local Items = {}
                Items["Tooltip"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    Position = UDim2.new(0, 873, 0, 10),
                    BorderSizePixel = 0,
                    ZIndex = 50,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = "Element" })
                TooltipFrame = Items["Tooltip"].Instance

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = TooltipFrame,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = TooltipFrame,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                local TitleLabel = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = TooltipFrame,
                    ZIndex = 51,
                    TextColor3 = Library.Theme[TitleThemeKey] or Library.Theme["Accent"],
                    Text = TitleText,
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Visible = ShowTitle
                }):AddToTheme({ TextColor3 = TitleThemeKey })
                TitleLabel.Instance.Text = TitleText
                TitleLabel.Instance.Visible = ShowTitle

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = TooltipFrame,
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })

                local DescriptionLabel = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = TooltipFrame,
                    ZIndex = 51,
                    TextColor3 = Library.Theme["Text"],
                    Text = DescriptionText,
                    Size = UDim2.new(0, 0, 0, 15),
                    Position = ShowTitle and UDim2.new(0, 0, 0, 18) or UDim2.new(0, 0, 0, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = "Text" })
                DescriptionLabel.Instance.Text = DescriptionText

                local MouseLocation = UserInputService:GetMouseLocation()
                TooltipFrame.Position = UDim2.new(0, MouseLocation.X + 20, 0, MouseLocation.Y + 20)

                RenderStepped = RunService.RenderStepped:Connect(function()
                    if not TooltipFrame then
                        return
                    end

                    local UpdatedLocation = UserInputService:GetMouseLocation()
                    TooltipFrame.Position = UDim2.new(0, UpdatedLocation.X + 20, 0, UpdatedLocation.Y + 20)
                end)
            end

            Self:OnHover(CreateTooltip, DestroyTooltip)
            Library:Connect(Object.AncestryChanged, function(_, Parent)
                if Parent == nil then
                    DestroyTooltip()
                end
            end)
        end

        Library.Window = function(Self, Params)
            Params = Params or {}

            local Window = {
                IsOpen = true,
                Title = tostring(Params.Title or Params.title or Params.Name or Params.name or "Panel"),
                DockButtonText = tostring(Params.ButtonName or Params.buttonName or "Main UI"),
                Pages = {},
                Items = {}
            }

            local Items = {}
            do
                Items["MainFrame"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 552, 0, 451),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Items["MainFrame"]:MakeDraggable()
                Items["MainFrame"]:MakeResizeable(Vector2.new(Items["MainFrame"].Instance.AbsoluteSize.X,
                    Items["MainFrame"].Instance.AbsoluteSize.Y))

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Items["AccentLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["DarkLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Light Border"]
                }):AddToTheme({ BackgroundColor3 = 'Light Border' })


                Items["Shadow"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    ImageColor3 = Color3.fromRGB(103, 164, 255),
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = 0.699999988079071,
                    Size = UDim2.new(1, 25, 1, 25),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = "http://www.roblox.com/asset/?id=18245826428",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    ZIndex = -1,
                    BorderSizePixel = 0,
                    SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79))
                }):AddToTheme({ ImageColor3 = 'Accent' })

                Items["Header"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Visible = true,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                })

                Items["HeaderFirstInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Header"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 26),
                    Size = UDim2.new(1, -12, 1, -36),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HeaderFirstInline"].Instance,
                    Color = Color3.fromRGB(40, 40, 45),
                    LineJoinMode = Enum.LineJoinMode.Miter
                }):AddToTheme({ Color = function() return Library.Theme["Border"] end })

                Items["HeaderSecondInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["HeaderFirstInline"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HeaderSecondInline"].Instance,
                    Color = Color3.fromRGB(10, 10, 15),
                    LineJoinMode = Enum.LineJoinMode.Miter
                }):AddToTheme({ Color = function() return Library.Theme["Outline"] end })

                Items["HeaderAccent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["HeaderSecondInline"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(19, 128, 225)
                }):AddToTheme({ BackgroundColor3 = "Accent" })

                Items["HeaderThirdInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["HeaderSecondInline"].Instance,
                    Position = UDim2.new(0, 0, 0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(46, 46, 46)
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Outline"] end })

                Items["HeaderOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["HeaderSecondInline"].Instance,
                    Position = UDim2.new(0, 0, 0, 2),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(10, 10, 15)
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Border"] end })

                Items["HeaderInnerOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Header"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 26),
                    Size = UDim2.new(1, -12, 1, -36),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HeaderInnerOutline"].Instance,
                    Color = Color3.fromRGB(15, 15, 20),
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Thickness = 10000
                }):AddToTheme({ Color = function() return Library.Theme["Background"] end })

                Items["HeaderTitle"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = Items["HeaderInnerOutline"].Instance,
                    FontFace = Library.Font,
                    TextColor3 = Color3.fromRGB(235, 235, 235),
                    TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
                    Text = Window.Title,
                    AnchorPoint = Vector2.new(0, 1),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -1, 0, -8),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextSize = 9,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                }):AddToTheme({ TextColor3 = "Text" })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HeaderTitle"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Items["HeaderButtonHolder"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["HeaderInnerOutline"].Instance,
                    AnchorPoint = Vector2.new(1, 1),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 1, 0, -6),
                    Size = UDim2.new(0, 0, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["HeaderButtonHolder"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0, 7),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["DockOutline"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["HeaderButtonHolder"].Instance,
                    AutoButtonColor = false,
                    Active = false,
                    Selectable = false,
                    Text = "",
                    Size = UDim2.new(0, 0, 0, 16),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(46, 46, 46)
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Outline"] end })

                Items["DockInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["DockOutline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(10, 10, 15)
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Border"] end })

                Items["Dock"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["DockInline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(30, 30, 35)
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Section"] end })

                Items["DockText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = Items["DockOutline"].Instance,
                    FontFace = Library.Font,
                    TextSize = 9,
                    Text = Window.DockButtonText,
                    TextColor3 = Color3.fromRGB(145, 145, 145),
                    TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    ZIndex = 2,
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                }):AddToTheme({
                    TextColor3 = function()
                        return Window.IsOpen and Library.Theme["Text"] or Library.Theme["Inactive Text"]
                    end
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["DockText"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["DockText"].Instance,
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 5)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["DockInline"].Instance,
                    PaddingRight = UDim.new(0, 2)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["DockOutline"].Instance,
                    PaddingRight = UDim.new(0, 2)
                })

                Items["Header"].Instance.Visible = Window.IsOpen

                Items["PagesOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Position = UDim2.new(0, 10, 0, 11),
                    Size = UDim2.new(1, -20, 0, 30),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Border 2"]
                }):AddToTheme({ BackgroundColor3 = 'Border 2' })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["PagesOutline"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDim.new(0, 1),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["PagesOutline"].Instance,
                    PaddingTop = UDim.new(0, 1),
                    PaddingBottom = UDim.new(0, 1),
                    PaddingRight = UDim.new(0, 1),
                    PaddingLeft = UDim.new(0, 1)
                })

                Items["ContentOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Position = UDim2.new(0, 10, 0, 42),
                    Size = UDim2.new(1, -20, 1, -52),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Border 2"]
                }):AddToTheme({ BackgroundColor3 = 'Border 2' })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ContentOutline"].Instance,
                    Position = UDim2.new(0, 2, 0, 2),
                    Size = UDim2.new(1, -4, 1, -4),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Window.Items = Items
                Library.MainWindowFrame = Items["MainFrame"].Instance
            end

            local Debounce = false

            local function CreateHeaderButton(Text, DefaultActive)
                local ButtonData = {
                    Active = DefaultActive == true
                }

                local ButtonItems = {}

                ButtonItems["Outline"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["HeaderButtonHolder"].Instance,
                    AutoButtonColor = false,
                    Active = false,
                    Selectable = false,
                    Text = "",
                    Size = UDim2.new(0, 0, 0, 16),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Outline"] end })

                ButtonItems["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = ButtonItems["Outline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Border"]
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Border"] end })

                ButtonItems["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = ButtonItems["Inline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = function() return Library.Theme["Section"] end })

                ButtonItems["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = ButtonItems["Outline"].Instance,
                    FontFace = Library.Font,
                    TextSize = 9,
                    Text = tostring(Text or ""),
                    TextColor3 = ButtonData.Active and Library.Theme["Text"] or Library.Theme["Inactive Text"],
                    TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    ZIndex = 2,
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                }):AddToTheme({
                    TextColor3 = function()
                        return ButtonData.Active and Library.Theme["Text"] or Library.Theme["Inactive Text"]
                    end
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = ButtonItems["Text"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = ButtonItems["Text"].Instance,
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 5)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = ButtonItems["Inline"].Instance,
                    PaddingRight = UDim.new(0, 2)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = ButtonItems["Outline"].Instance,
                    PaddingRight = UDim.new(0, 2)
                })

                function ButtonData:SetText(Value)
                    ButtonItems["Text"].Instance.Text = tostring(Value or "")
                end

                function ButtonData:SetActive(Value)
                    ButtonData.Active = Value == true
                    ButtonItems["Text"]:Tween({
                        TextColor3 = ButtonData.Active and Library.Theme["Text"] or Library.Theme["Inactive Text"]
                    })
                end

                function ButtonData:SetVisible(Value)
                    ButtonItems["Outline"].Instance.Visible = Value == true
                end

                function ButtonData:SetCallback(Callback)
                    ButtonData.Callback = Callback
                end

                ButtonItems["Outline"]:Connect("MouseButton1Down", function()
                    if type(ButtonData.Callback) == "function" then
                        ButtonData.Callback(ButtonData)
                    end
                end)

                ButtonData.Items = ButtonItems
                return ButtonData
            end

            local function UpdateDockState()
                Items["DockText"]:Tween({
                    TextColor3 = Window.IsOpen and Library.Theme["Text"] or Library.Theme["Inactive Text"]
                })
            end

            function Window:SetOpen(Bool)
                if Debounce then
                    return
                end

                Debounce = true

                Window.IsOpen = Bool
                Items["Header"].Instance.Visible = Bool
                Library:SetWindowVisibilityState(Bool)
                Library:SetBackgroundEffectsVisible(Bool)
                UpdateDockState()

                Items["MainFrame"]:FadeDescendants(Bool, function()
                    Debounce = false
                end)
            end

            function Window:Center()
                local AbsPos = Items["MainFrame"].Instance.AbsolutePosition
                Items["MainFrame"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["MainFrame"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y)
            end

            function Window:SetTitle(Text)
                Window.Title = tostring(Text or "Panel")
                Items["HeaderTitle"].Instance.Text = Window.Title
            end

            function Window:SetDockText(Text)
                Window.DockButtonText = tostring(Text or "Main UI")
                Items["DockText"].Instance.Text = Window.DockButtonText
            end

            function Window:AddHeaderButton(Params)
                Params = Params or {}

                local Button = CreateHeaderButton(Params.Text or Params.Name or "Button", Params.Active)
                if type(Params.Callback) == "function" then
                    Button:SetCallback(Params.Callback)
                end

                return Button
            end

            Items["DockOutline"]:Connect("MouseButton1Down", function()
                Window:SetOpen(not Window.IsOpen)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    Window:SetOpen(not Window.IsOpen)
                end
            end)

            Library:Connect(RunService.RenderStepped, function()
                if Window.IsOpen then
                    Library:GlobalUpdateOpenFrames()
                end
            end)

            Library:RegisterLayout("MainWindow", {
                Instance = Items["MainFrame"].Instance,
                SaveSize = true,
                MinimumSize = Vector2.new(552, 451)
            })

            Library:RegisterLayout("MainWindowDock", {
                Instance = Items["DockOutline"].Instance
            })

            UpdateDockState()
            Window:Center()
            return setmetatable(Window, Library)
        end

        Library.Page = function(Self, Params)
            Params = Params or {}

            local Page = {
                Name = Params.Name or Params.name or "Page",

                Window = Self,
                Items = {},
                Pages = {},
                Active = false
            }

            local Items = {}
            do
                Items["Inactive"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Page.Window.Items["PagesOutline"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({ BackgroundColor3 = 'Outline' })

                Items["InactiveInline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Inactive"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({ BackgroundColor3 = 'Outline' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["InactiveInline"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["InactiveInline"].Instance,
                    TextWrapped = true,
                    TextColor3 = Library.Theme["Text"],
                    Text = Page.Name,
                    Size = UDim2.new(0, 0, 0, 15),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border 2"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border 2' })

                Items["Page"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.UnusedHolder.Instance,
                    BackgroundTransparency = 1,
                    Visible = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })

                Items["Columns"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 10),
                    Size = UDim2.new(1, 0, 1, -10),
                    BorderSizePixel = 0
                })

                Items["SubPages"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 14, 0, 0),
                    Size = UDim2.new(1, 0, 0, 20),
                    BorderSizePixel = 0
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubPages"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 15),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["SubPages"].Instance,
                    PaddingTop = UDim.new(0, 3)
                })

                Page.Items = Items
            end

            local Debounce = false

            function Page:Turn(Bool)
                if Debounce then
                    return
                end

                Debounce = true

                Page.Active = Bool

                if Bool then
                    Items["Text"]:ChangeItemTheme({ TextColor3 = "Accent" })
                    Items["Text"]:Tween({ TextColor3 = Library.Theme.Accent })
                else
                    Items["Text"]:ChangeItemTheme({ TextColor3 = "Text" })
                    Items["Text"]:Tween({ TextColor3 = Library.Theme.Text })
                end

                Items["Page"]:FadeDescendants(Bool, function()
                    Debounce = false

                    if Items["Page"].Instance.Visible then
                        Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                    else
                        Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                    end
                end)
            end

            Items["InactiveInline"]:Connect("MouseButton1Down", function()
                for Index, Value in Page.Window.Pages do
                    Value:Turn(Value == Page)
                end
            end)

            if #Page.Window.Pages == 0 then
                Page:Turn(true)
            end

            table.insert(Page.Window.Pages, Page)
            return setmetatable(Page, Library)
        end

        Library.SubPage = function(Self, Params)
            Params = Params or {}

            local Page = {
                Name = Params.Name or Params.name or "Page",

                Window = Self.Window,
                Page = Self,
                ColumnsData = {},
                Items = {},
                Active = false
            }

            local Items = {}
            do
                Items["Inactive"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Page.Page.Items["SubPages"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Page.Name,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["Page"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.UnusedHolder.Instance,
                    BackgroundTransparency = 1,
                    Visible = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalFlex = Enum.UIFlexAlignment.Fill
                })

                Items["LeftColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 100, 0, 100),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    PaddingTop = UDim.new(0, 14),
                    PaddingLeft = UDim.new(0, 14),
                    PaddingBottom = UDim.new(0, 14)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    Padding = UDim.new(0, 14),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["RightColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 100, 0, 100),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    PaddingTop = UDim.new(0, 14),
                    PaddingRight = UDim.new(0, 14),
                    PaddingBottom = UDim.new(0, 14)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    Padding = UDim.new(0, 14),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Page.ColumnsData[1] = Items["LeftColumn"]
                Page.ColumnsData[2] = Items["RightColumn"]

                Page.Items = Items
            end

            local Debounce = false

            function Page:Turn(Bool)
                if Debounce then
                    return
                end

                Page.Active = Bool

                Debounce = true

                if Bool then
                    Items["Inactive"]:ChangeItemTheme({ TextColor3 = "Accent" })
                    Items["Inactive"]:Tween({ TextColor3 = Library.Theme.Accent })
                else
                    Items["Inactive"]:ChangeItemTheme({ TextColor3 = "Text" })
                    Items["Inactive"]:Tween({ TextColor3 = Library.Theme.Text })
                end

                Items["Page"]:FadeDescendants(Bool, function()
                    Debounce = false

                    if Items["Page"].Instance.Visible then
                        Items["Page"].Instance.Parent = Page.Page.Items["Columns"].Instance
                    else
                        Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                    end
                end)
            end

            Items["Inactive"]:Connect("MouseButton1Down", function()
                for Index, Value in Page.Page.Pages do
                    Value:Turn(Value == Page)
                end
            end)

            if #Page.Page.Pages == 0 then
                Page:Turn(true)
            end

            table.insert(Page.Page.Pages, Page)
            return setmetatable(Page, Library)
        end

        Library.Section = function(Self, Params)
            Params = Params or {}

            local Section = {
                Name = Params.Name or Params.name or "Section",
                Side = Params.Side or Params.side or 1,

                Window = Self.Window,
                Page = Self,
                Items = {},
            }

            local Items = {}
            do
                Items["SectionOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Section.Page.ColumnsData[Section.Side].Instance,
                    Size = UDim2.new(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({ BackgroundColor3 = 'Outline' })

                Items["Section"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SectionOutline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Section"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 36, 0, 15),
                    Size = UDim2.new(1, -72, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, 7),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    PaddingBottom = UDim.new(0, 20)
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["SectionOutline"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Section.Name,
                    Size = UDim2.new(0, 0, 0, 4),
                    Position = UDim2.new(0, 6, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Section"]
                }):AddToTheme({ BackgroundColor3 = 'Section' })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Text"].Instance,
                    PaddingRight = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 4)
                })

                Section.Items = Items
            end

            return setmetatable(Section, Library)
        end

        Library.Toggle = function(Self, Params)
            Params = Params or {}

            local Toggle = {
                Name = Params.Name or Params.name or "Toggle",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or false,
                Risky = Params.Risky or Params.risky or false,
                Tooltip = Params.Tooltip or Params.tooltip or nil,
                Callback = Params.Callback or Params.callback or function() end,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = false,
                Items = {}
            }

            local Parent

            if Params.Parent then
                Parent = Params.Parent
            else
                Parent = Toggle.Section.Items["Content"]
            end

            local Items = {}
            local ToggleButtonOffset = Toggle.Section.IsSettings and 0 or 20
            local ToggleTextOffset = Toggle.Section.IsSettings and 14 or 20
            do
                Items["Toggle"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -ToggleButtonOffset, 0, 0),
                    Size = UDim2.new(1, ToggleButtonOffset, 0, 12),
                    BorderSizePixel = 0
                })

                local TooltipData = Toggle.Tooltip
                if Toggle.Risky and typeof(Toggle.Tooltip) == "table" then
                    TooltipData = table.clone(Toggle.Tooltip)
                    TooltipData.Risky = true
                end
                Items["Toggle"]:Tooltip(TooltipData)

                Items["Indicator"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(0, 8, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Indicator"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Indicator"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Toggle"].Instance,
                    TextColor3 = Color3.fromRGB(100, 100, 100),
                    Text = Toggle.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 0, 0, 12),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, ToggleTextOffset, 0.5, -2),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Inactive Text' })

                if Toggle.Risky then
                    Items["Text"]:ChangeItemTheme({ TextColor3 = "Risky" })
                    Items["Text"].Instance.TextColor3 = Library.Theme["Risky"]
                end

                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Toggle"]:OnHover(function()
                    Items["Indicator"]:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
                end, function()
                    Items["Indicator"]:Tween({ BackgroundColor3 = Library.Theme["Element"] })
                end)

                Toggle.Items = Items
            end

            function Toggle:Set(Bool)
                Toggle.Value = Bool

                if Bool then
                    Items["Inline"]:Tween({ BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0) })
                    if not Toggle.Risky then
                        Items["Text"]:ChangeItemTheme({ TextColor3 = "Text" })
                        Items["Text"]:Tween({ TextColor3 = Library.Theme.Text })
                    end
                else
                    Items["Inline"]:Tween({ BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0) })
                    if not Toggle.Risky then
                        Items["Text"]:ChangeItemTheme({ TextColor3 = "Inactive Text" })
                        Items["Text"]:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
                    end
                end

                Flags[Toggle.Flag] = Bool
                Library:SafeCall(Toggle.Callback, Bool)
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool
            end

            function Toggle:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Toggle:Settings()
                local Settingss = {
                    IsSettings = true
                }

                Items["SettingsButton"] = Library:Create("ImageButton", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    ImageColor3 = Library.Theme["Text"],
                    AutoButtonColor = false,
                    Image = "rbxassetid://124244905334583",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 12, 0, 12),
                    BorderSizePixel = 0
                }):AddToTheme({ ImageColor3 = 'Text' })

                local SettingsItems = {
                    IsOpen = false,
                    Items = {},
                }
                do
                    SettingsItems["ToggleSettings"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.UnusedHolder.Instance,
                        Position = UDim2.new(0.5156353712081909, 0, 0.08411215990781784, 0),
                        Visible = false,
                        Size = UDim2.new(0, 254, 0, 242),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({ BackgroundColor3 = 'Background' })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = SettingsItems["ToggleSettings"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline"]
                    }):AddToTheme({ Color = 'Outline' })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = SettingsItems["ToggleSettings"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Border"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({ Color = 'Border' })

                    SettingsItems["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = SettingsItems["ToggleSettings"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Toggle.Name,
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 28, 0, 9),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({ TextColor3 = 'Text' })

                    SettingsItems["Content"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = SettingsItems["ToggleSettings"].Instance,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        MidImage = "rbxassetid://86870199131153",
                        ClipsDescendants = true,
                        ScrollBarThickness = 2,
                        Size = UDim2.new(1, 0, 1, -30),
                        Selectable = false,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0, 30),
                        BottomImage = "rbxassetid://86870199131153",
                        TopImage = "rbxassetid://86870199131153"
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = SettingsItems["Content"].Instance,
                        PaddingTop = UDim.new(0, 5),
                        PaddingBottom = UDim.new(0, 5),
                        PaddingRight = UDim.new(0, 10),
                        PaddingLeft = UDim.new(0, 10)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = SettingsItems["Content"].Instance,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    SettingsItems["SettingsButton"] = Library:Create("ImageButton", {
                        Name = "\0",
                        Parent = SettingsItems["ToggleSettings"].Instance,
                        ImageColor3 = Library.Theme["Text"],
                        AutoButtonColor = false,
                        Image = "rbxassetid://124244905334583",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 10, 0, 10),
                        Size = UDim2.new(0, 12, 0, 12),
                        BorderSizePixel = 0
                    }):AddToTheme({ ImageColor3 = 'Text' })

                    Settingss.Items = SettingsItems
                end

                local Debounce = false
                local RenderStepped
                local SettingsHolder = SettingsItems["ToggleSettings"].Instance
                local SettingsButton = Items["SettingsButton"].Instance

                Settingss.AttachedButton = SettingsButton
                Settingss.CanUpdateNow = false
                Settingss.Frame = SettingsHolder

                function Settingss:SetOpen(Bool)
                    if Debounce then
                        return
                    end

                    Settingss.IsOpen = Bool

                    Debounce = true

                    if Settingss.IsOpen then
                        SettingsHolder.Position = UDim2.new(0, SettingsButton.AbsolutePosition.X, 0,
                            SettingsButton.AbsolutePosition.Y + SettingsButton.AbsoluteSize.Y + GuiInset)

                        SettingsHolder.Parent = Library.Holder.Instance
                        SettingsHolder.Visible = true
                        SettingsItems["ToggleSettings"]:Tween({
                            Position = UDim2.new(0, SettingsButton.AbsolutePosition
                                .X, 0, SettingsButton.AbsolutePosition.Y + SettingsButton.AbsoluteSize.Y + 10 + GuiInset)
                        })

                        SettingsItems["ToggleSettings"]:FadeDescendants(true, function()
                            Debounce = false
                            Settingss.CanUpdateNow = true
                        end)

                        for Index, Value in Library.OpenFrames do
                            Value:SetOpen(false)
                        end

                        Library.OpenFrames[Settingss] = Settingss
                    else
                        for _, OpenFrame in Library.OpenFrames do
                            if OpenFrame
                                and OpenFrame ~= Settingss
                                and OpenFrame.IsOpen
                                and OpenFrame.SetOpen
                                and OpenFrame.AttachedButton
                                and OpenFrame.AttachedButton:IsDescendantOf(SettingsHolder)
                            then
                                OpenFrame:SetOpen(false)
                            end
                        end

                        for _, OpenFrame in Library.OpenFrames do
                            if OpenFrame and OpenFrame ~= Settingss and OpenFrame.IsOpen and OpenFrame.SetOpen then
                                OpenFrame:SetOpen(false)
                            end
                        end

                        SettingsItems["ToggleSettings"]:Tween({
                            Position = UDim2.new(0, SettingsButton.AbsolutePosition
                                .X, 0, SettingsButton.AbsolutePosition.Y + SettingsButton.AbsoluteSize.Y - 10 + GuiInset)
                        })
                        SettingsItems["ToggleSettings"]:FadeDescendants(false, function()
                            SettingsHolder.Parent = Library.UnusedHolder.Instance
                            Debounce = false
                            Settingss.CanUpdateNow = false
                        end)

                        if Library.OpenFrames[Settingss] then
                            Library.OpenFrames[Settingss] = nil
                        end

                        if RenderStepped then
                            RenderStepped:Disconnect()
                            RenderStepped = nil
                        end
                    end

                    local Descendants = SettingsHolder:GetDescendants()
                    table.insert(Descendants, SettingsHolder)

                    for Index, Value in Descendants do
                        if Value.ClassName:find("UI") then
                            continue
                        end

                        Value.ZIndex = Settingss.IsOpen and 2 or 1
                    end
                end

                Items["SettingsButton"]:Connect("MouseButton1Down", function()
                    Settingss:SetOpen(not Settingss.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        if Settingss.IsOpen then
                            if SettingsItems["ToggleSettings"]:IsMouseOverFrame() then
                                return
                            end

                            for _, OpenFrame in Library.OpenFrames do
                                if OpenFrame
                                    and OpenFrame ~= Settingss
                                    and OpenFrame.IsOpen
                                    and OpenFrame.Frame
                                    and OpenFrame.Frame:IsMouseOverFrame()
                                then
                                    return
                                end
                            end

                            Settingss:SetOpen(false)
                        end
                    end
                end)

                return setmetatable(Settingss, Library)
            end

            function Toggle:Colorpicker(Data)
                Data = Data or {}

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Toggle:Keybind(Data)
                Data = Data or {}

                local Keybind = {
                    Name = Data.Name or Data.name or Toggle.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                    Default = Data.Default or Data.default,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            Items["Toggle"]:Connect("MouseButton1Down", function()
                Toggle:Set(not Toggle.Value)
            end)

            Toggle:Set(Toggle.Default)

            SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            return setmetatable(Toggle, Library)
        end

        Library.Button = function(Self, Params)
            Params = Params or {}

            local Button = {
                Name = Params.Name or Params.name or "Button",
                Callback = Params.Callback or Params.callback or function() end,
                Tooltip = Params.Tooltip or Params.tooltip or nil,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Items = {}
            }

            local Items = {}
            do
                Items["Button"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Button.Section.Items["Content"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Items["Button"]:Tooltip(Button.Tooltip)

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Button"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Button.Name,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, -1),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["Button"]:OnHover(function()
                    Items["Button"]:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
                end, function()
                    Items["Button"]:Tween({ BackgroundColor3 = Library.Theme["Element"] })
                end)

                Button.Items = Items
            end

            function Button:Press()
                Items["Button"]:ChangeItemTheme({ BackgroundColor3 = "Accent" })
                Items["Button"]:Tween({ BackgroundColor3 = Library.Theme.Accent })
                task.wait(0.1)
                Items["Button"]:ChangeItemTheme({ BackgroundColor3 = "Element" })
                Items["Button"]:Tween({ BackgroundColor3 = Library.Theme.Element })

                Library:SafeCall(Button.Callback)
            end

            function Button:SetVisibility(Bool)
                Items["Button"].Instance.Visible = Bool
            end

            function Button:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            Items["Button"]:Connect("MouseButton1Down", function()
                Button:Press()
            end)

            return setmetatable(Button, Library)
        end

        Library.Slider = function(Self, Params)
            Params = Params or {}

            local Slider = {
                Name = Params.Name or Params.name or "Slider",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or 0,
                Min = Params.Min or Params.min or 0,
                Tooltip = Params.Tooltip or Params.tooltip or nil,
                Max = Params.Max or Params.max or 100,
                Callback = Params.Callback or Params.callback or function() end,
                Decimals = Params.Decimals or Params.decimals or 0,
                Suffix = Params.Suffix or Params.suffix or "",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = 0,
                Sliding = false,
                Items = {}
            }

            local Items = {}
            do
                Items["Slider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Slider.Section.Items["Content"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 25),
                    BorderSizePixel = 0
                })

                Items["Slider"]:Tooltip(Slider.Tooltip)

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Slider.Name,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 12),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["RealSlider"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({ Color = 'Border' })

                Items["Accent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = 'Accent' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Accent"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Accent"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "100%",
                    AnchorPoint = Vector2.new(1, 0),
                    Size = UDim2.new(0, 0, 0, 12),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Value"].Instance,
                    LineJoinMode = Enum.LineJoinMode.Miter
                })

                Items["RealSlider"]:OnHover(function()
                    Items["RealSlider"]:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
                end, function()
                    Items["RealSlider"]:Tween({ BackgroundColor3 = Library.Theme["Element"] })
                end)

                Slider.Items = Items
            end

            function Slider:Set(Value)
                Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)

                Items["Accent"]:Tween(
                    { Size = UDim2.new((Slider.Value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1, 0) },
                    TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Items["Value"].Instance.Text = string.format("%s%s", Slider.Value, Slider.Suffix)

                Flags[Slider.Flag] = Slider.Value
                Library:SafeCall(Slider.Callback, Slider.Value)
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            function Slider:GetSize(Input)
                local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) /
                    Items["RealSlider"].Instance.AbsoluteSize.X
                local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                return Value
            end

            function Slider:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            local InputChanged

            Items["RealSlider"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Slider.Sliding = true

                    local Value = Slider:GetSize(Input)

                    Slider:Set(Value)

                    if InputChanged then
                        return
                    end

                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Slider.Sliding = false

                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Slider.Sliding then
                        local Value = Slider:GetSize(Input)

                        Slider:Set(Value)
                    end
                end
            end)

            Slider:Set(Slider.Default)

            SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            return setmetatable(Slider, Library)
        end

        Library.Dropdown = function(Self, Params)
            Params = Params or {}

            local Dropdown = {
                Name = Params.Name or Params.name or "Dropdown",
                OptionItems = Params.Items or Params.items or {},
                Tooltip = Params.Tooltip or Params.tooltip or nil,
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = {},
                Options = {},
                IsOpen = false,
                Items = {}
            }

            local Parent

            if Params.Parent then
                Parent = Params.Parent
            else
                Parent = Dropdown.Section.Items["Content"]
            end

            local Items = {}
            do
                Items["Dropdown"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 40),
                    BorderSizePixel = 0
                })

                Items["Dropdown"]:Tooltip(Dropdown.Tooltip)

                Items["RealDropdown"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 20),
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["RealDropdown"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "...",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(1, -24, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0.5, -1),
                    BorderSizePixel = 0,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["Icon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    ImageColor3 = Library.Theme["Text"],
                    AnchorPoint = Vector2.new(1, 0.5),
                    Image = "rbxassetid://88550711858254",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -4, 0.5, 0),
                    Size = UDim2.new(0, 14, 0, 14),
                    BorderSizePixel = 0
                }):AddToTheme({ ImageColor3 = 'Text' })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Dropdown.Name,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 12),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["OptionHolder"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.UnusedHolder.Instance,
                    Visible = false,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 210, 0, 50),
                    Position = UDim2.new(0, 1056, 0, 521),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = 'Background' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Padding = UDim.new(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    PaddingTop = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 6)
                })

                Items["RealDropdown"]:OnHover(function()
                    Items["RealDropdown"]:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
                end, function()
                    Items["RealDropdown"]:Tween({ BackgroundColor3 = Library.Theme["Element"] })
                end)

                Dropdown.Items = Items
            end

            function Dropdown:Set(Value)
                if Dropdown.Multi then
                    if type(Value) ~= "table" then
                        return
                    end

                    Dropdown.Value = Value

                    for Index, Value in Value do
                        local OptionData = Dropdown.Options[Value]

                        if not OptionData then
                            continue
                        end

                        OptionData.IsSelected = true
                        OptionData:ToggleState("Active")
                    end

                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = table.concat(Value, ", ")
                else
                    if not Dropdown.Options[Value] then
                        return
                    end

                    local OptionData = Dropdown.Options[Value]

                    Dropdown.Value = Value

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.IsSelected = false
                            Value:ToggleState("Inactive")
                        else
                            Value.Selected = true
                            Value:ToggleState("Active")
                        end
                    end

                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = Value
                end

                Library:SafeCall(Dropdown.Callback, Dropdown.Value)
            end

            function Dropdown:Add(Value)
                local OptionButton = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["OptionHolder"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Value,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                local OptionData = {
                    Button = OptionButton,
                    Name = Value,
                    IsSelected = false
                }

                function OptionData:ToggleState(Value)
                    if Value == "Active" then
                        OptionData.Button:ChangeItemTheme({ TextColor3 = "Accent" })
                        OptionData.Button:Tween({ TextColor3 = Library.Theme.Accent })
                    else
                        OptionData.Button:ChangeItemTheme({ TextColor3 = "Text" })
                        OptionData.Button:Tween({ TextColor3 = Library.Theme.Text })
                    end
                end

                function OptionData:Set()
                    OptionData.IsSelected = not OptionData.IsSelected

                    if Dropdown.Multi then
                        local Index = table.find(Dropdown.Value, OptionData.Name)

                        if Index then
                            table.remove(Dropdown.Value, Index)
                        else
                            table.insert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:ToggleState(Index and "Inactive" or "Active")

                        Flags[Dropdown.Flag] = Dropdown.Value

                        local TextFormat = #Dropdown.Value > 0 and table.concat(Dropdown.Value, ", ") or ""
                        Items["Value"].Instance.Text = TextFormat
                    else
                        if OptionData.IsSelected then
                            Dropdown.Value = OptionData.Name
                            Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")

                            for Index, Value in Dropdown.Options do
                                if Value ~= OptionData then
                                    Value.IsSelected = false
                                    Value:ToggleState("Inactive")
                                end
                            end

                            Items["Value"].Instance.Text = OptionData.Name
                        else
                            Dropdown.Value = nil
                            Flags[Dropdown.Flag] = nil

                            OptionData.IsSelected = false
                            OptionData:ToggleState("Inactive")

                            Items["Value"].Instance.Text = "..."
                        end
                    end

                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button.Instance:Destroy()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                for Index, Value in Dropdown.Options do
                    Dropdown:Remove(Value.Name)
                end

                for Index, Value in List do
                    Dropdown:Add(Value)
                end
            end

            function Dropdown:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool
            end

            local Debounce = false
            local RenderStepped
            local OptionHolder = Items["OptionHolder"].Instance
            local RealDropdown = Items["RealDropdown"].Instance

            Dropdown.AttachedButton = RealDropdown
            Dropdown.CanUpdateNow = false
            Dropdown.Frame = OptionHolder

            function Dropdown:SetOpen(Bool)
                if Debounce then
                    return
                end

                Dropdown.IsOpen = Bool

                Debounce = true

                if Dropdown.IsOpen then
                    Items["Icon"]:Tween({ Rotation = -90 })
                    OptionHolder.Position = UDim2.new(0, RealDropdown.AbsolutePosition.X, 0,
                        RealDropdown.AbsolutePosition.Y + RealDropdown.AbsoluteSize.Y + GuiInset)
                    OptionHolder.Size = UDim2.new(0, RealDropdown.AbsoluteSize.X, 0, Dropdown.MaxSize)

                    OptionHolder.Parent = Library.Holder.Instance
                    OptionHolder.Visible = true
                    Items["OptionHolder"]:Tween({
                        Position = UDim2.new(0, RealDropdown.AbsolutePosition.X, 0,
                            RealDropdown.AbsolutePosition.Y + RealDropdown.AbsoluteSize.Y + 10 + GuiInset)
                    })

                    Items["OptionHolder"]:FadeDescendants(true, function()
                        Debounce = false
                        Dropdown.CanUpdateNow = true
                    end)

                    for Index, Value in Library.OpenFrames do
                        if not Params.Parent and not Dropdown.Section.IsSettings then
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[Dropdown] = Dropdown
                else
                    Items["Icon"]:Tween({ Rotation = 0 })
                    Items["OptionHolder"]:Tween({
                        Position = UDim2.new(0, RealDropdown.AbsolutePosition.X, 0,
                            RealDropdown.AbsolutePosition.Y + RealDropdown.AbsoluteSize.Y - 10 + GuiInset)
                    })
                    Items["OptionHolder"]:FadeDescendants(false, function()
                        OptionHolder.Parent = Library.UnusedHolder.Instance
                        Debounce = false
                        Dropdown.CanUpdateNow = false
                    end)

                    if Library.OpenFrames[Dropdown] then
                        Library.OpenFrames[Dropdown] = nil
                    end

                    if RenderStepped then
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end
                end

                local Descendants = OptionHolder:GetDescendants()
                table.insert(Descendants, OptionHolder)

                for Index, Value in Descendants do
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    if not Params.Parent then
                        Value.ZIndex = Dropdown.IsOpen and 3 or 1
                    else
                        Value.ZIndex = Dropdown.IsOpen and 6 or 1
                    end
                end
            end

            Items["RealDropdown"]:Connect("MouseButton1Down", function()
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dropdown.IsOpen then
                        if Items["OptionHolder"]:IsMouseOverFrame() then
                            return
                        end

                        Dropdown:SetOpen(false)
                    end
                end
            end)

            Items["RealDropdown"]:Connect("Changed", function(Property)
                if Property == "AbsolutePosition" and Dropdown.IsOpen then
                    local Section = Dropdown.Section
                    local SectionItem = Section and Section.Items and Section.Items["Section"]
                    local SectionInstance = SectionItem and SectionItem.Instance
                    local SectionParent = SectionInstance and SectionInstance.Parent

                    if SectionParent then
                        Dropdown.IsOpen = not Items["OptionHolder"]:IsClipped(SectionParent)
                    else
                        Dropdown.IsOpen = false
                    end
                    Items["OptionHolder"].Instance.Visible = Dropdown.IsOpen
                end
            end)

            for Index, Value in Dropdown.OptionItems do
                Dropdown:Add(Value)
            end

            Dropdown:Set(Dropdown.Default)

            SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return setmetatable(Dropdown, Library)
        end

        Library.Label = function(Self, Params)
            Params = Params or {}

            local Label = {
                Name = Params.Name or Params.name or "Label",
                Tooltip = Params.Tooltip or Params.tooltip or nil,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Items = {}
            }

            local Items = {}
            do
                Items["Label"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Label.Section.Items["Content"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 12),
                    BorderSizePixel = 0
                })

                Items["Label"]:Tooltip(Label.Tooltip)

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Label"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Label.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 0, 0, 12),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Label"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Label.Items = Items
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool
            end

            function Label:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Label:Colorpicker(Data)
                Data = Data or {}

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Label:Keybind(Data)
                Data = Data or {}

                local Keybind = {
                    Name = Data.Name or Data.name or Label.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            Label:SetText(Label.Name)

            return setmetatable(Label, Library)
        end

        Library.Textbox = function(Self, Params)
            Params = Params or {}

            local Textbox = {
                Name = Params.Name or Params.name or "Textbox",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Tooltip = Params.Tooltip or Params.tooltip or nil,
                Finished = Params.Finished or Params.finished or false,
                Numeric = Params.Numeric or Params.numeric or false,
                Placeholder = Params.Placeholder or Params.placeholder or "...",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Value = "",

                Items = {},
            }

            local Items = {}
            do
                Items["Textbox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Textbox.Section.Items["Content"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 20),
                    BorderSizePixel = 0
                })

                Items["Textbox"]:Tooltip(Textbox.Tooltip)

                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Textbox"].Instance,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, -1)
                }):AddToTheme({ Color = 'Border' })

                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = Textbox.Placeholder,
                    Size = UDim2.new(1, -16, 0, 15),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 8, 0.5, -1),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text' })

                Textbox.Items = Items
            end

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Textbox:Set(Value)
                if Textbox.Numeric then
                    if (not tonumber(Value)) and string.len(tostring(Value)) > 0 then
                        Value = Textbox.Value
                    end
                end

                Textbox.Value = Value
                Items["Input"].Instance.Text = Value
                Flags[Textbox.Flag] = Value

                Library:SafeCall(Textbox.Callback, Value)
            end

            if Textbox.Finished then
                Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                    if PressedEnterQuestionMark then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            else
                Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                    Textbox:Set(Items["Input"].Instance.Text)
                end)
            end

            Textbox:Set(Textbox.Default)

            SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end

            return setmetatable(Textbox, Library)
        end

        Library.Searchbox = function(Self, Params) -- just the dropdown func with diff items
            Params = Params or {}

            local Dropdown = {
                OptionItems = Params.Items or Params.items or {},
                Tooltip = Params.Tooltip or Params.tooltip or nil,
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = {},
                Options = {},
                Items = {}
            }

            local Items = {}
            do
                Items["Searchbox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Dropdown.Section.Items["Content"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 173),
                    BorderSizePixel = 0
                })

                Items["Search"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Searchbox"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 20),
                    BorderSizePixel = 0
                })

                Items["SearchBackground"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Search"].Instance,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, -1)
                }):AddToTheme({ Color = 'Border' })

                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["SearchBackground"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Search",
                    Size = UDim2.new(1, -16, 0, 15),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 8, 0.5, 0),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text' })

                Items["RealSearchbox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Searchbox"].Instance,
                    Position = UDim2.new(0, 0, 0, 25),
                    Size = UDim2.new(1, 0, 1, -25),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({ BackgroundColor3 = 'Element' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealSearchbox"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = 'Border' })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealSearchbox"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = 'Outline' })

                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["RealSearchbox"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://129030709932941",
                    ScrollBarThickness = 1,
                    Size = UDim2.new(1, -8, 1, -8),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 4, 0, 4),
                    BottomImage = "rbxassetid://129030709932941",
                    TopImage = "rbxassetid://129030709932941"
                }):AddToTheme({ ScrollBarImageColor3 = 'Accent' })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6)
                })

                Dropdown.Items = Items
            end

            function Dropdown:Set(Value)
                if Dropdown.Multi then
                    if type(Value) ~= "table" then
                        return
                    end

                    Dropdown.Value = Value

                    for Index, Value in Value do
                        local OptionData = Dropdown.Options[Value]

                        if not OptionData then
                            continue
                        end

                        OptionData.IsSelected = true
                        OptionData:ToggleState("Active")
                    end

                    Flags[Dropdown.Flag] = Value
                else
                    if not Dropdown.Options[Value] then
                        return
                    end

                    local OptionData = Dropdown.Options[Value]

                    Dropdown.Value = Value

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.IsSelected = false
                            Value:ToggleState("Inactive")
                        else
                            Value.Selected = true
                            Value:ToggleState("Active")
                        end
                    end

                    Flags[Dropdown.Flag] = Value
                end

                Library:SafeCall(Dropdown.Callback, Dropdown.Value)
            end

            function Dropdown:Add(Value)
                local OptionButton = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Value,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({ TextColor3 = 'Text' })

                local OptionData = {
                    Button = OptionButton,
                    Name = Value,
                    IsSelected = false
                }

                function OptionData:ToggleState(Value)
                    if Value == "Active" then
                        OptionData.Button:ChangeItemTheme({ TextColor3 = "Accent" })
                        OptionData.Button:Tween({ TextColor3 = Library.Theme.Accent })
                    else
                        OptionData.Button:ChangeItemTheme({ TextColor3 = "Text" })
                        OptionData.Button:Tween({ TextColor3 = Library.Theme.Text })
                    end
                end

                function OptionData:Set()
                    OptionData.IsSelected = not OptionData.IsSelected

                    if Dropdown.Multi then
                        local Index = table.find(Dropdown.Value, OptionData.Name)

                        if Index then
                            table.remove(Dropdown.Value, Index)
                        else
                            table.insert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:ToggleState(Index and "Inactive" or "Active")

                        Flags[Dropdown.Flag] = Dropdown.Value
                    else
                        if OptionData.IsSelected then
                            Dropdown.Value = OptionData.Name
                            Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")

                            for Index, Value in Dropdown.Options do
                                if Value ~= OptionData then
                                    Value.IsSelected = false
                                    Value:ToggleState("Inactive")
                                end
                            end
                        else
                            Dropdown.Value = nil
                            Flags[Dropdown.Flag] = nil

                            OptionData.IsSelected = false
                            OptionData:ToggleState("Inactive")
                        end
                    end

                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button.Instance:Destroy()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                for Index, Value in Dropdown.Options do
                    Dropdown:Remove(Value.Name)
                end

                for Index, Value in List do
                    Dropdown:Add(Value)
                end
            end

            function Dropdown:SetVisibility(Bool)
                Items["Searchbox"].Instance.Visible = Bool
            end

            Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                for Index, Value in Dropdown.Options do
                    if string.lower(Value.Name):find(string.lower(Items["Input"].Instance.Text)) then
                        Value.Button.Instance.Visible = true
                    else
                        Value.Button.Instance.Visible = false
                    end
                end
            end)

            for Index, Value in Dropdown.OptionItems do
                Dropdown:Add(Value)
            end

            Dropdown:Set(Dropdown.Default)

            SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return setmetatable(Dropdown, Library)
        end

        Library.OpenConfirmDialog = function(Self, Config)
            Config = Config or {}

            local Title = tostring(Config.Title or "Confirm")
            local Message = tostring(Config.Message or "Are you sure you want to continue?")
            local ConfirmText = tostring(Config.ConfirmText or "Confirm")
            local CancelText = tostring(Config.CancelText or "Cancel")
            local AccentColor = Config.AccentColor or Color3.fromRGB(255, 95, 95)
            local Callback = Config.Callback or function() end

            if Self.ActiveConfirmDialog and Self.ActiveConfirmDialog.Close then
                Self.ActiveConfirmDialog:Close(false, true)
            end

            local Items = {}
            local Connections = {}
            local IsClosed = false

            local function AddConnection(Connection)
                table.insert(Connections, Connection)
                return Connection
            end

            local function DisconnectConnections()
                for _, Connection in Connections do
                    if Connection and Connection.Connected then
                        Connection:Disconnect()
                    end
                end
            end

            local function CreateModalButton(Name, Position, Width, TextColor, BackgroundTheme)
                local ButtonItems = {}

                ButtonItems["Button"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["Panel"].Instance,
                    Position = Position,
                    Size = UDim2.new(Width, 0, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme[BackgroundTheme]
                }):AddToTheme({ BackgroundColor3 = BackgroundTheme })

                ButtonItems["OuterStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = ButtonItems["Button"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({ Color = "Border" })

                ButtonItems["InnerStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = ButtonItems["Button"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({ Color = "Outline" })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = ButtonItems["Button"].Instance,
                    Rotation = -90,
                    Color = ColorSequence.new {
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 172, 172))
                    }
                })

                ButtonItems["Label"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = ButtonItems["Button"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, -1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(0, 0, 0, 15),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    Text = Name,
                    TextColor3 = TextColor,
                    FontFace = Library.Font,
                    TextSize = Library.FontSize
                })

                ButtonItems["Button"]:OnHover(function()
                    ButtonItems["Button"]:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
                end, function()
                    ButtonItems["Button"]:Tween({ BackgroundColor3 = Library.Theme[BackgroundTheme] })
                end)

                return ButtonItems
            end

            do
                Items["Overlay"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Self.Holder.Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    ZIndex = 9000
                })

                Items["PanelOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Overlay"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 10),
                    Size = UDim2.new(0, 264, 0, 124),
                    BackgroundColor3 = Library.Theme["Outline"],
                    BorderSizePixel = 0,
                    ZIndex = 9001
                }):AddToTheme({ BackgroundColor3 = "Outline" })

                Items["PanelScale"] = Library:Create("UIScale", {
                    Name = "\0",
                    Parent = Items["PanelOutline"].Instance,
                    Scale = 0.94
                })

                Items["Panel"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["PanelOutline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BackgroundColor3 = Library.Theme["Section"],
                    BorderSizePixel = 0,
                    ZIndex = 9002
                }):AddToTheme({ BackgroundColor3 = "Section" })

                Items["AccentLine"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Panel"].Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = AccentColor,
                    ZIndex = 9003
                })

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = Items["Panel"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 10),
                    Size = UDim2.new(1, -24, 0, 12),
                    BorderSizePixel = 0,
                    Text = Title,
                    TextColor3 = Library.Theme["Text"],
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 9003
                }):AddToTheme({ TextColor3 = "Text" })

                Items["Message"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = Items["Panel"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 29),
                    Size = UDim2.new(1, -24, 0, 50),
                    BorderSizePixel = 0,
                    Text = Message,
                    TextColor3 = Library.Theme["Text"],
                    TextTransparency = 0.25,
                    TextWrapped = true,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    ZIndex = 9003
                }):AddToTheme({
                    TextColor3 = function()
                        return Library.Theme["Text"]:Lerp(Color3.new(0, 0, 0), 0.25)
                    end
                })

                Items["Hint"] = Library:Create("TextLabel", {
                    Name = "\0",
                    Parent = Items["Panel"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 1, -49),
                    Size = UDim2.new(1, -24, 0, 10),
                    BorderSizePixel = 0,
                    Text = "Click off this window to cancel\nHit enter to confirm",
                    TextColor3 = Library.Theme["Text"],
                    TextTransparency = 0.45,
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 9003
                }):AddToTheme({
                    TextColor3 = function()
                        return Library.Theme["Text"]:Lerp(Color3.new(0, 0, 0), 0.45)
                    end
                })

                Items["CancelButton"] = CreateModalButton(CancelText, UDim2.new(0, 12, 1, -30), 0.45,
                    Library.Theme["Text"], "Element")
                Items["ConfirmButton"] = CreateModalButton(ConfirmText, UDim2.new(0.55, 0, 1, -30), 0.45,
                    AccentColor, "Element")
            end

            local FadeItems = {
                Items["Overlay"],
                Items["PanelOutline"],
                Items["Panel"],
                Items["AccentLine"],
                Items["Title"],
                Items["Message"],
                Items["Hint"],
                Items["CancelButton"]["OuterStroke"],
                Items["CancelButton"]["InnerStroke"],
                Items["CancelButton"]["Label"],
                Items["CancelButton"]["Button"],
                Items["ConfirmButton"]["OuterStroke"],
                Items["ConfirmButton"]["InnerStroke"],
                Items["ConfirmButton"]["Label"],
                Items["ConfirmButton"]["Button"]
            }

            for _, Item in FadeItems do
                if Item.Instance:IsA("Frame") then
                    Item.Instance.BackgroundTransparency = 1
                elseif Item.Instance:IsA("TextLabel") then
                    Item.Instance.TextTransparency = 1
                elseif Item.Instance:IsA("UIStroke") then
                    Item.Instance.Transparency = 1
                elseif Item.Instance:IsA("TextButton") then
                    Item.Instance.BackgroundTransparency = 1
                end
            end

            local OpenInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            local CloseInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

            local Dialog = {}

            function Dialog:Close(Confirmed, SkipCallback)
                if IsClosed then
                    return
                end

                IsClosed = true
                Self.ActiveConfirmDialog = nil

                Items["Overlay"]:Tween({ BackgroundTransparency = 1 }, CloseInfo)
                Items["PanelOutline"]:Tween({ BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 6) },
                    CloseInfo)
                Items["Panel"]:Tween({ BackgroundTransparency = 1 }, CloseInfo)
                Items["AccentLine"]:Tween({ BackgroundTransparency = 1 }, CloseInfo)
                Items["Title"]:Tween({ TextTransparency = 1 }, CloseInfo)
                Items["Message"]:Tween({ TextTransparency = 1 }, CloseInfo)
                Items["Hint"]:Tween({ TextTransparency = 1 }, CloseInfo)
                Items["CancelButton"]["Button"]:Tween({ BackgroundTransparency = 1 }, CloseInfo)
                Items["CancelButton"]["OuterStroke"]:Tween({ Transparency = 1 }, CloseInfo)
                Items["CancelButton"]["InnerStroke"]:Tween({ Transparency = 1 }, CloseInfo)
                Items["CancelButton"]["Label"]:Tween({ TextTransparency = 1 }, CloseInfo)
                Items["ConfirmButton"]["Button"]:Tween({ BackgroundTransparency = 1 }, CloseInfo)
                Items["ConfirmButton"]["OuterStroke"]:Tween({ Transparency = 1 }, CloseInfo)
                Items["ConfirmButton"]["InnerStroke"]:Tween({ Transparency = 1 }, CloseInfo)
                Items["ConfirmButton"]["Label"]:Tween({ TextTransparency = 1 }, CloseInfo)
                Items["PanelScale"]:Tween({ Scale = 0.97 }, CloseInfo)

                task.delay(CloseInfo.Time + 0.03, function()
                    DisconnectConnections()

                    if Items["Overlay"] and Items["Overlay"].Instance.Parent then
                        Items["Overlay"].Instance:Destroy()
                    end
                end)

                if not SkipCallback then
                    task.defer(function()
                        Library:SafeCall(Callback, Confirmed)
                    end)
                end
            end

            Self.ActiveConfirmDialog = Dialog

            Items["Overlay"]:Tween({ BackgroundTransparency = 0.35 }, OpenInfo)
            Items["PanelOutline"]:Tween({ BackgroundTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0) }, OpenInfo)
            Items["Panel"]:Tween({ BackgroundTransparency = 0 }, OpenInfo)
            Items["AccentLine"]:Tween({ BackgroundTransparency = 0 }, OpenInfo)
            Items["Title"]:Tween({ TextTransparency = 0 }, OpenInfo)
            Items["Message"]:Tween({ TextTransparency = 0.25 }, OpenInfo)
            Items["Hint"]:Tween({ TextTransparency = 0.45 }, OpenInfo)
            Items["CancelButton"]["Button"]:Tween({ BackgroundTransparency = 0 }, OpenInfo)
            Items["CancelButton"]["OuterStroke"]:Tween({ Transparency = 0 }, OpenInfo)
            Items["CancelButton"]["InnerStroke"]:Tween({ Transparency = 0 }, OpenInfo)
            Items["CancelButton"]["Label"]:Tween({ TextTransparency = 0 }, OpenInfo)
            Items["ConfirmButton"]["Button"]:Tween({ BackgroundTransparency = 0 }, OpenInfo)
            Items["ConfirmButton"]["OuterStroke"]:Tween({ Transparency = 0 }, OpenInfo)
            Items["ConfirmButton"]["InnerStroke"]:Tween({ Transparency = 0 }, OpenInfo)
            Items["ConfirmButton"]["Label"]:Tween({ TextTransparency = 0 }, OpenInfo)
            Items["PanelScale"]:Tween({ Scale = 1 }, OpenInfo)

            AddConnection(Items["Overlay"].Instance.MouseButton1Click:Connect(function()
                Dialog:Close(false)
            end))

            AddConnection(Items["CancelButton"]["Button"].Instance.MouseButton1Click:Connect(function()
                Dialog:Close(false)
            end))

            AddConnection(Items["ConfirmButton"]["Button"].Instance.MouseButton1Click:Connect(function()
                Dialog:Close(true)
            end))

            AddConnection(UserInputService.InputBegan:Connect(function(Input, Processed)
                if Processed or IsClosed then
                    return
                end

                if Input.KeyCode == Enum.KeyCode.Escape then
                    Dialog:Close(false)
                elseif Input.KeyCode == Enum.KeyCode.Return or Input.KeyCode == Enum.KeyCode.KeypadEnter then
                    Dialog:Close(true)
                end
            end))

            return Dialog
        end

        Library.CreateSettingsPage = function(Self)
            local Page = Self:Page({ Name = "Settings", Icon = "rbxassetid://0" })

            local ConfigsSubPage = Page:SubPage({ Name = "Configs" })
            local OtherSubPage = Page:SubPage({ Name = "Other" })

            do
                local ConfigName
                local ConfigSelected
                local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"

                local ConfigsSection = ConfigsSubPage:Section({ Name = "Configs", Side = 1 })
                do
                    local ConfigName
                    local ConfigSelected
                    local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"

                    local ConfigsDropdown = ConfigsSection:Dropdown({
                        Name = "Configs",
                        Flag = "ConfigsDropdown",
                        Items = {},
                        Multi = false,
                        Callback = function(Value)
                            ConfigSelected = Value
                        end
                    })

                    ConfigsSection:Textbox({
                        Name = "Config name",
                        Flag = "ConfigName",
                        Placeholder = "Config name",
                        Callback = function(Value)
                            ConfigName = Value
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Create",
                        Callback = function()
                            if ConfigName then
                                if ConfigName == "" then
                                    return
                                end

                                writefile(ConfigsFolder .. ConfigName .. ".json", Library:GetConfig())
                                Library:GetConfigsList(ConfigsDropdown)
                                Library:Notification("Succesfully created config", 3, Color3.fromRGB(0, 255, 0))
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Delete",
                        Callback = function()
                            if ConfigSelected then
                                if isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                                    local SelectedConfig = ConfigSelected

                                    Library:OpenConfirmDialog({
                                        Title = "Delete config",
                                        Message = string.format(
                                            'Delete "%s"? This permanently removes the file from your config folder.',
                                            SelectedConfig),
                                        ConfirmText = "Delete",
                                        CancelText = "Keep",
                                        AccentColor = Color3.fromRGB(255, 95, 95),
                                        Callback = function(Confirmed)
                                            if not Confirmed then
                                                return
                                            end

                                            if not isfile(ConfigsFolder .. SelectedConfig .. ".json") then
                                                Library:Notification("Config no longer exists", 3,
                                                    Color3.fromRGB(255, 0, 0))
                                                return
                                            end

                                            delfile(ConfigsFolder .. SelectedConfig .. ".json")
                                            ConfigSelected = nil
                                            Library:GetConfigsList(ConfigsDropdown)
                                            Library:Notification("Succesfully deleted config", 3,
                                                Color3.fromRGB(0, 255, 0))
                                        end
                                    })
                                end
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Load",
                        Callback = function()
                            if ConfigSelected then
                                if isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                                    local ConfigContent = readfile(ConfigsFolder .. ConfigSelected .. ".json")
                                    local Success, Error = Library:LoadConfig(ConfigContent)

                                    if Success then
                                        Library:Notification("Succesfully loaded config", 3, Color3.fromRGB(0, 255, 0))
                                    else
                                        Library:Notification("Failed to load config: \n" .. Error, 3,
                                            Color3.fromRGB(255, 0, 0))
                                    end
                                end
                            else
                                Library:Notification("No config selected", 3, Color3.fromRGB(255, 0, 0))
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Save",
                        Callback = function()
                            if ConfigSelected then
                                if isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                                    local Success, Error = pcall(function()
                                        writefile(ConfigsFolder .. ConfigSelected .. ".json", Library:GetConfig())
                                    end)

                                    if Success then
                                        Library:Notification("Succesfully saved config", 3, Color3.fromRGB(0, 255, 0))
                                    else
                                        Library:Notification("Failed to save config: \n" .. Error, 3,
                                            Color3.fromRGB(255, 0, 0))
                                    end
                                end
                            end
                        end
                    })

                    Library:GetConfigsList(ConfigsDropdown)
                end
            end

            do
                local ThemingSection = OtherSubPage:Section({ Name = "Theming", Side = 1 })
                do
                    for Index, Value in Library.Theme do
                        ThemingSection:Label({ Name = Index }):Colorpicker({
                            Flag = Index .. "Theme",
                            Default = Value,
                            Callback = function(Value)
                                Library.Theme[Index] = Value
                                Library:ChangeTheme(Index, Value)
                            end
                        })
                    end
                end

                local SettingsSection = OtherSubPage:Section({ Name = "Settings", Side = 2 })
                do
                    SettingsSection:Label({ Name = "UI Bind" }):Keybind({
                        Flag = "UIBind",
                        Mode = "Toggle",
                        Default = Enum.KeyCode.RightShift,
                        Callback = function(Value)
                            Library.MenuKeybind = Flags["UIBind"].Key
                        end
                    })

                    SettingsSection:Toggle({
                        Name = "Background Blur",
                        Flag = "UIBackgroundBlur",
                        Default = Library.BackgroundBlurEnabled,
                        Callback = function(Value)
                            Library:SetBackgroundBlurEnabled(Value)
                        end
                    })

                    SettingsSection:Toggle({
                        Name = "Background Snow",
                        Flag = "UIBackgroundSnow",
                        Default = Library.BackgroundSnowEnabled,
                        Callback = function(Value)
                            Library:SetBackgroundSnowEnabled(Value)
                        end
                    })

                    SettingsSection:Button({
                        Name = "Unload",
                        Callback = function()
                            Library:Exit()
                        end
                    })

                    SettingsSection:Slider({
                        Name = "Animation Speed",
                        Flag = "AnimationSpeed",
                        Default = Library.Animation.Time,
                        Min = 0,
                        Max = 1.5,
                        Decimals = .01,
                        Callback = function(Value)
                            Library.Animation.Time = Value
                        end
                    })
                end

                local WidgetsSection = OtherSubPage:Section({ Name = "Widgets", Side = 2 })
                do
                    for _, WidgetData in Library.SettingsWidgets do
                        local WidgetToggle = WidgetsSection:Toggle({
                            Name = WidgetData.Name,
                            Flag = WidgetData.Flag,
                            Default = WidgetData.Default,
                            Callback = WidgetData.Callback
                        })

                        if type(WidgetData.Settings) == "function" then
                            local WidgetSettings = WidgetToggle:Settings()
                            WidgetData.Settings(WidgetSettings, WidgetToggle)
                        end
                    end
                end
            end
        end
    end
end

_G.Library = Library
getgenv().Library = Library

local ESP = (function()
if not LPH_OBFUSCATED then
    LPH_JIT = LPH_JIT or function(...)
        return ...
    end
    LPH_JIT_MAX = LPH_JIT_MAX or function(...)
        return ...
    end
    LPH_NO_VIRTUALIZE = LPH_NO_VIRTUALIZE or function(...)
        return ...
    end
    LPH_NO_UPVALUES = LPH_NO_UPVALUES or function(f)
        return function(...)
            return f(...)
        end
    end
    LPH_ENCSTR = LPH_ENCSTR or function(...)
        return ...
    end
    LPH_ENCNUM = LPH_ENCNUM or function(...)
        return ...
    end
    LPH_ENCFUNC = LPH_ENCFUNC or function(func, key1, key2)
        if key1 ~= key2 then
            return print("LPH_ENCFUNC mismatch")
        end
        return func
    end
    LPH_CRASH = LPH_CRASH or function()
        return print(debug.traceback())
    end
end

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local WtS = Camera.WorldToViewportPoint
local UIContainer = gethui and gethui() or CoreGui
local BootstrapPlayers = Players
local LPHNoVirtualize = LPH_NO_VIRTUALIZE
local ESP = {}
local ChamsContainer
local MeshChamsFolder
local ScreenGui
local PlayerRemovingConnection
local InputBeganConnection
local CurrentRunId = HttpService:GenerateGUID(false)

if getgenv().UniversalESP_Unload then
    pcall(getgenv().UniversalESP_Unload)
end

local oldChams = UIContainer:FindFirstChild("UniversalESP_Chams")
if oldChams then
    pcall(function() oldChams:Destroy() end)
end

local oldMeshFolder = Workspace:FindFirstChild("UniversalESP_MeshChams")
if oldMeshFolder then
    pcall(function() oldMeshFolder:Destroy() end)
end

local function IsMeshChamArtifact(obj)
    if not obj then
        return false
    end

    if obj:GetAttribute("UniversalESP_MeshCham") == true then
        return true
    end

    if obj:IsA("Model") and obj.Name == "ChamShells" then
        return true
    end

    if obj:IsA("BasePart") and obj.Name:match("^ChamShell_") then
        return true
    end

    if obj:IsA("Highlight") and obj.Name == "ChamShellHighlight" then
        return true
    end

    return false
end

local function CleanupMeshChams(root)
    if not root then
        return
    end

    for _, obj in ipairs(root:GetDescendants()) do
        if IsMeshChamArtifact(obj) then
            pcall(function() obj:Destroy() end)
        end
    end
end

local function CleanupCharacterMeshChams(character)
    if not character then
        return
    end

    for _, child in ipairs(character:GetChildren()) do
        if IsMeshChamArtifact(child) then
            pcall(function() child:Destroy() end)
        end
    end
end

CleanupMeshChams(Workspace)

for _, player in ipairs(BootstrapPlayers:GetPlayers()) do
    CleanupCharacterMeshChams(player.Character)
end

local function EnsureRootInstances()
    if not ChamsContainer or not ChamsContainer.Parent then
        ChamsContainer = Instance.new("Folder")
        ChamsContainer.Name = HttpService:GenerateGUID(false)
        ChamsContainer.Parent = UIContainer
    end

    if not ScreenGui or not ScreenGui.Parent then
        ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = HttpService:GenerateGUID(false)
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        ScreenGui.DisplayOrder = 0
        getgenv().UniversalESP_UI = ScreenGui

        local success = pcall(function()
            ScreenGui.Parent = UIContainer
        end)
        if not success then
            ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
        end
    end
end

local labelStrokeMap = setmetatable({}, { __mode = "k" })
local DrawLine = LPHNoVirtualize(function(line, p1, p2, thickness, color)
    local diff = p2 - p1
    local dist = diff.Magnitude
    local angle = math.deg(math.atan2(diff.Y, diff.X))

    line.Size = UDim2.new(0, math.floor(dist + 0.5), 0, thickness)
    line.Position = UDim2.new(0, math.floor(p1.X + diff.X / 2 - dist / 2 + 0.5), 0,
        math.floor(p1.Y + diff.Y / 2 - thickness / 2 + 0.5))
    line.Rotation = angle
    line.BackgroundColor3 = color
    line.Visible = true
end)

local ESPConfig = {
    Enabled = true,
    Keybind = {
        Enabled = true,
        Key = Enum.KeyCode.Insert,
    },
    Players = true,
    LocalPlayer = true,
    LimitFPS = 70,
    DynamicBoxes = true,
    DynamicBoxesCheap = true,
    DynamicBoxesIncludeAll = true,
    VisibilityCheckRate = 0.3,

    Boxes = true,
    BoxType = "Normal",
    BoxColor = Color3.fromRGB(255, 255, 255),
    BoxThickness = 1,
    Outlines = {
        Style = "Full",
        Color = Color3.fromRGB(0, 0, 0),
        Thickness = 1,
    },

    BoxFill = {
        Enabled = true,
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.9,
        Gradient = {
            Enabled = true,
            Color1 = Color3.fromRGB(180, 255, 255),
            Color2 = Color3.fromRGB(0, 255, 255),
            Color3 = Color3.fromRGB(0, 120, 255),
            Rotation = 0,
            Animated = true,
            Speed = 64,
            Direction = "Right",
        }
    },

    HealthBar = {
        Enabled = true,
        Position = "Left",
        SideGap = 2,
        Width = 2,
        ShowText = true,
        TextFollowBar = true,
        HideWhenFullHP = false,
        FollowGradientColorText = true,
        Font = "Smallest Pixel-7",
        TextSize = 9,
        Outline = {
            Style = "Full",
            Color = Color3.fromRGB(0, 0, 0),
        },
        Gradient = {
            Enabled = true,
            Color1 = Color3.fromRGB(0, 255, 0),
            Color2 = Color3.fromRGB(255, 255, 0),
            Color3 = Color3.fromRGB(255, 0, 0),
        }
    },

    Names = true,
    TextSize = 12,
    TextColor = Color3.fromRGB(255, 255, 255),
    TextOutline = true,
    TextOutlineStyle = "Full",
    TextGap = 3,
    Font = "Proggy Clean",
    TeamIndicator = {
        Enabled = true,
        Position = "Right",
        UseTeamColor = true,
        Color = Color3.fromRGB(255, 255, 255),
        Compact = true,
        TextSize = 10,
    },
    FriendlyIndicator = {
        Enabled = true,
        Position = "Right",
        CheckTeam = true,
        CheckFriends = true,
        Text = "[F]",
        Color = Color3.fromRGB(0, 255, 0),
    },
    Weapon = {
        Enabled = true,
        Gap = 1,
        OutlineStyle = "Full",
        Font = "Proggy Clean",
        TextSize = 12,
        Color = Color3.fromRGB(255, 255, 255),
        InventoryPath = "ReplicatedStorage.Players.%NAME%.Inventory",
        UseToolFallback = true,
    },

    Flags = {
        Enabled = true,
        Position = "Right",
        Gap = 2,
        SideGap = 4,
        TextGap = 2,
        OutlineStyle = "Full",
        Font = "Smallest Pixel-7",
        TextSize = 9,
        Options = {
            Idle = true,
            Moving = true,
            Jumping = true,
            Swimming = true,
        },
        Colors = {
            Idle = Color3.fromRGB(255, 255, 255),
            Moving = Color3.fromRGB(255, 255, 255),
            Jumping = Color3.fromRGB(255, 255, 255),
            Swimming = Color3.fromRGB(65, 65, 255),
        }
    },

    Skeleton = {
        Enabled = true,
        Color = Color3.fromRGB(255, 255, 255),
        Outline = true,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Gradient = {
            Enabled = true,
            Color1 = Color3.fromRGB(255, 255, 255),
            Color2 = Color3.fromRGB(100, 200, 255),
        },
    },

    OffScreenArrows = {
        Enabled = true,
        Size = 14,
        Color = Color3.fromRGB(255, 255, 255),
        OrbitRadius = 100,
        ArrowMode = "Camera",
        Outline = true,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Names = {
            Enabled = true,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = true,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 4,
        },
        Distance = {
            Enabled = true,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = true,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 2,
        },
    },

    Distance = {
        Enabled = true,
        Unit = "Meters",
        StudsPerMeter = 3,
        Ending = "m",
        Gap = 3,
        OutlineStyle = "Full",
        Font = "Proggy Clean",
        TextSize = 12,
        Color = Color3.fromRGB(255, 255, 255),
    },

    Chams = {
        Enabled = true,
        Type = "MeshChams",

        Highlight = {
            FillColor = Color3.fromRGB(255, 255, 255),
            FillTransparency = 1,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = true,
        },

        Adornment = {
            Color = Color3.fromRGB(59, 144, 204),
            VisibleColor = Color3.fromRGB(59, 204, 90),
            Transparency = 0.7,
            AlwaysOnTop = true,
            VisibleCheck = true,
        },

        MeshChams = {
            FillColor = Color3.fromRGB(59, 144, 204),
            FillTransparency = 0.6,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = true,
        },
    },

    Directories = {

    }
}

local function DeepCopy(tbl)
    if type(tbl) ~= "table" then
        return tbl
    end

    local copy = {}
    for key, value in pairs(tbl) do
        copy[key] = DeepCopy(value)
    end
    return copy
end

local function DeepMerge(base, override)
    if type(override) ~= "table" then
        return base
    end

    for key, value in pairs(override) do
        if type(value) == "table" and type(base[key]) == "table" then
            DeepMerge(base[key], value)
        else
            base[key] = value
        end
    end

    return base
end

local DefaultESPConfig = DeepCopy(ESPConfig)

local function CompactTeamName(teamName)
    if type(teamName) ~= "string" or teamName == "" then
        return ""
    end

    local parts = {}
    for part in teamName:gmatch("[^%s%-_]+") do
        if part ~= "" then
            table.insert(parts, part)
        end
    end

    if #parts == 0 then
        return teamName
    end

    if #parts == 1 then
        local single = parts[1]
        if #single <= 4 then
            return single:upper()
        end
        return single:sub(1, 1):upper()
    end

    local compact = {}
    for _, part in ipairs(parts) do
        table.insert(compact, part:sub(1, 1):upper())
    end
    return table.concat(compact)
end

local function ColorToHex(color)
    local r = math.clamp(math.floor(color.R * 255 + 0.5), 0, 255)
    local g = math.clamp(math.floor(color.G * 255 + 0.5), 0, 255)
    local b = math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
    return string.format("#%02X%02X%02X", r, g, b)
end

local _fontMap = {
    ["Proggy Clean"] = Enum.Font.SourceSans,
    ["Smallest Pixel-7"] = Enum.Font.SourceSans,
    ["Tahoma"] = Enum.Font.SourceSans,
    ["Minecraftia"] = Enum.Font.SourceSans,
    ["Tahoma Modern Bold"] = Enum.Font.SourceSansBold,
    ["Gotham"] = Enum.Font.GothamMedium,
    ["Code"] = Enum.Font.Code,
    ["Arcade"] = Enum.Font.Arcade,
}

local FontsToDownload = {
    ["Tahoma"] = { TTF = "https://github.com/LuckyHub1/LuckyHub/raw/main/zekton_rg.ttf" },
    ["Minecraftia"] = { TTF = "https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Minecraftia.ttf" },
    ["Smallest Pixel-7"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/smallest_pixel-7.ttf" },
    ["Proggy Clean"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/ProggyClean.ttf" },
    ["Tahoma Modern Bold"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf" },
}

local ESPFonts = { Loaded = {} }
local FontsStillLoading = true

local SKELETON_BONE_DEFS = {
    { "UpperTorso", "LowerTorso" },
    { "Head", "UpperTorso" },
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
}

local function GetBonePosition(character, boneName)
    local part = character:FindFirstChild(boneName)
    if part then return part.Position end

    if boneName == "Head" then
        part = character:FindFirstChild("Head")
    elseif boneName == "UpperTorso" then
        part = character:FindFirstChild("Torso")
    elseif boneName == "LowerTorso" then
        part = character:FindFirstChild("Torso")
        if part then return (part.CFrame * CFrame.new(0, -1.2, 0)).Position end
    elseif boneName == "LeftUpperArm" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
    elseif boneName == "LeftLowerArm" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "LeftHand" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "RightUpperArm" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
    elseif boneName == "RightLowerArm" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "RightHand" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "LeftUpperLeg" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
    elseif boneName == "LeftLowerLeg" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "LeftFoot" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "RightUpperLeg" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
    elseif boneName == "RightLowerLeg" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "RightFoot" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    end

    return part and part.Position
end
local FontLoadingCapable = writefile and isfile and getcustomasset
local function LoadCustomFont(Name, Link)
    if not FontLoadingCapable then return end
    local fn = Name:gsub("%s+", "")
    local okDL, data = pcall(function() return game:HttpGet(Link) end)
    if not okDL or not data or data == "" then return end
    local okWrite = pcall(writefile, fn .. ".ttf", data)
    if not okWrite then return end
    local okConfig = pcall(function()
        local config = {
            name = fn,
            faces = { { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(fn .. ".ttf") } }
        }
        writefile(fn .. ".ttf.json", HttpService:JSONEncode(config))
    end)
    if not okConfig then return end
    local okLoad, font = pcall(Font.new, getcustomasset(fn .. ".ttf.json"), Enum.FontWeight.Regular)
    if okLoad and font then
        ESPFonts.Loaded[Name] = font
    end
end

local function AttemptLoadFonts()
    if not FontLoadingCapable then FontsStillLoading = false; return end
    for Name, Table in pairs(FontsToDownload) do
        if ESPFonts.Loaded[Name] then continue end
        LoadCustomFont(Name, Table.TTF)
    end
    FontsStillLoading = false
    for Name in pairs(FontsToDownload) do
        if not ESPFonts.Loaded[Name] then FontsStillLoading = true; break end
    end
end

task.spawn(function()
    task.wait(1)
    AttemptLoadFonts()
end)

local TrackedInstances = {}

local function GetInstanceFromPath(path)
    local parts = string.split(path, ".")
    local current = game
    for _, partName in ipairs(parts) do
        if current == game and (partName == "Workspace" or partName == "workspace") then
            current = Workspace
        elseif current == game and partName == "Players" then
            current = Players
        else
            local found = current:FindFirstChild(partName)
            if found then
                current = found
            else
                return nil
            end
        end
    end
    return current ~= game and current or nil
end

local function CreateLine(parent)
    local line = Instance.new("Frame")
    line.BorderSizePixel = 0
    line.BackgroundColor3 = ESPConfig.BoxColor
    line.Parent = parent

    local outline = Instance.new("Frame")
    outline.BorderSizePixel = 0
    outline.BackgroundColor3 = ESPConfig.Outlines.Color
    outline.ZIndex = 0
    outline.Parent = line

    return line, outline
end

local CreateESPObj = LPHNoVirtualize(function(name)
    local espObj = {
        Visible = false,
        Lines = {},
        Outlines = {},
        CornerLines = {},
        CornerOutlines = {},

        FlagLabels = {},
        LastVisCheck = 0,
        CachedModelVisible = true
    }

    local container = Instance.new("Frame")
    container.BackgroundTransparency = 1
    container.Name = "ESPObj"
    container.Parent = ScreenGui
    espObj.Container = container

    local boxFill = Instance.new("Frame")
    boxFill.BorderSizePixel = 0
    boxFill.ZIndex = 0
    boxFill.Visible = false
    boxFill.Parent = container
    espObj.BoxFill = boxFill

    local fillGradient = Instance.new("UIGradient")
    fillGradient.Parent = boxFill
    espObj.BoxFillGradient = fillGradient

    for i = 1, 4 do
        local line, outline = CreateLine(container)
        espObj.Lines[i] = line
        espObj.Outlines[i] = outline
    end

    for i = 1, 8 do
        local line, outline = CreateLine(container)
        line.Visible = false
        outline.Visible = false
        espObj.CornerLines[i] = line
        espObj.CornerOutlines[i] = outline
    end

    local function SetupLabel(label)
        label.BackgroundTransparency = 1
        label.Size = UDim2.new(0, 100, 0, ESPConfig.TextSize)
        label.Font = _fontMap[ESPConfig.Font] or Enum.Font.Code
        if ESPFonts.Loaded[ESPConfig.Font] then
            label.FontFace = ESPFonts.Loaded[ESPConfig.Font]
        end
        label.TextSize = ESPConfig.TextSize
        label.TextColor3 = ESPConfig.TextColor
        label.TextStrokeTransparency = 1
        label.ZIndex = 2
        label.Parent = container

        local stroke = Instance.new("UIStroke")
        stroke.Thickness = 1
        stroke.Color = ESPConfig.TextOutlineColor or ESPConfig.Outlines.Color
        stroke.LineJoinMode = Enum.LineJoinMode.Miter
        stroke.Enabled = ESPConfig.TextOutline
        stroke.Parent = label
        labelStrokeMap[label] = stroke
    end

    local nameText = Instance.new("TextLabel")
    SetupLabel(nameText)
    nameText.TextYAlignment = Enum.TextYAlignment.Bottom
    nameText.RichText = true
    nameText.Text = name
    nameText.Visible = ESPConfig.Names
    espObj.Text = nameText

    espObj.TeamText = nil
    espObj.TeamTextStroke = nil
    espObj.FriendlyText = nil
    espObj.FriendlyTextStroke = nil

    local distText = Instance.new("TextLabel")
    SetupLabel(distText)
    distText.TextYAlignment = Enum.TextYAlignment.Top
    distText.Visible = false
    espObj.DistanceText = distText

    local weaponText = Instance.new("TextLabel")
    SetupLabel(weaponText)
    weaponText.TextYAlignment = Enum.TextYAlignment.Top
    weaponText.Visible = false
    espObj.WeaponText = weaponText

    local healthBarOutline = Instance.new("Frame")
    healthBarOutline.BackgroundColor3 = ESPConfig.Outlines.Color
    healthBarOutline.BorderSizePixel = 0
    healthBarOutline.Visible = false
    healthBarOutline.ZIndex = 1
    healthBarOutline.Parent = container
    espObj.HealthBarOutline = healthBarOutline

    local healthBarContainer = Instance.new("Frame")
    healthBarContainer.BackgroundTransparency = 1
    healthBarContainer.ClipsDescendants = true
    healthBarContainer.BorderSizePixel = 0
    healthBarContainer.ZIndex = 2
    healthBarContainer.Parent = healthBarOutline
    espObj.HealthBarContainer = healthBarContainer

    local healthBar = Instance.new("Frame")
    healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    healthBar.BorderSizePixel = 0
    healthBar.ZIndex = 2
    healthBar.Parent = healthBarContainer
    espObj.HealthBar = healthBar

    local healthGradient = Instance.new("UIGradient")
    healthGradient.Enabled = ESPConfig.HealthBar.Gradient.Enabled
    healthGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ESPConfig.HealthBar.Gradient.Color1),
        ColorSequenceKeypoint.new(0.5, ESPConfig.HealthBar.Gradient.Color2),
        ColorSequenceKeypoint.new(1, ESPConfig.HealthBar.Gradient.Color3)
    })
    healthGradient.Parent = healthBar
    espObj.HealthGradient = healthGradient

    local healthText = Instance.new("TextLabel")
    SetupLabel(healthText)
    healthText.TextYAlignment = Enum.TextYAlignment.Center
    healthText.ZIndex = 3
    healthText.Visible = false
    espObj.HealthText = healthText

    for i = 1, 5 do
        local flag = Instance.new("TextLabel")
        SetupLabel(flag)
        flag.TextSize = ESPConfig.Flags.TextSize
        flag.Font = _fontMap[ESPConfig.Flags.Font] or Enum.Font.Code
        if ESPFonts.Loaded[ESPConfig.Flags.Font] then
            flag.FontFace = ESPFonts.Loaded[ESPConfig.Flags.Font]
        end
        flag.Visible = false
        espObj.FlagLabels[i] = flag
    end

    espObj.Bones = {}
    espObj.BoneOutlines = {}
    for i = 1, #SKELETON_BONE_DEFS do
        local outline = Instance.new("Frame")
        outline.BorderSizePixel = 0
        outline.Visible = false
        outline.ZIndex = 1
        outline.Parent = container
        espObj.BoneOutlines[i] = outline

        local bone = Instance.new("Frame")
        bone.BorderSizePixel = 0
        bone.Visible = false
        bone.ZIndex = 2
        bone.Parent = container
        espObj.Bones[i] = bone
    end

    local arrowInner = Instance.new("TextLabel")
    arrowInner.BackgroundTransparency = 1
    arrowInner.Text = "▲"
    arrowInner.TextColor3 = ESPConfig.OffScreenArrows.Color
    arrowInner.TextSize = ESPConfig.OffScreenArrows.Size
    arrowInner.Font = Enum.Font.SourceSans
    arrowInner.Size = UDim2.new(0, ESPConfig.OffScreenArrows.Size * 2, 0, ESPConfig.OffScreenArrows.Size * 2)
    arrowInner.ZIndex = 100
    arrowInner.Visible = false
    arrowInner.Parent = ScreenGui
    espObj.ArrowInner = arrowInner

    local arrowOutline = Instance.new("TextLabel")
    arrowOutline.BackgroundTransparency = 1
    arrowOutline.Text = "▲"
    arrowOutline.TextColor3 = ESPConfig.OffScreenArrows.OutlineColor
    arrowOutline.TextSize = ESPConfig.OffScreenArrows.Size + 2
    arrowOutline.Font = Enum.Font.SourceSans
    arrowOutline.Size = UDim2.new(0, (ESPConfig.OffScreenArrows.Size + 2) * 2, 0, (ESPConfig.OffScreenArrows.Size + 2) * 2)
    arrowOutline.ZIndex = 99
    arrowOutline.Visible = false
    arrowOutline.Parent = ScreenGui
    espObj.ArrowOutline = arrowOutline

    local function makeArrowLabel()
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Size = UDim2.new(0, 150, 0, 12)
        l.TextStrokeTransparency = 1
        l.ZIndex = 110
        l.TextColor3 = Color3.fromRGB(255, 255, 255)
        l.Visible = false
        l.Parent = ScreenGui
        local stroke = Instance.new("UIStroke")
        stroke.Parent = l
        labelStrokeMap[l] = stroke
        return l
    end
    espObj.ArrowName = makeArrowLabel()
    espObj.ArrowDist = makeArrowLabel()

    espObj.Adornments = {}
    espObj.Highlight = nil

    espObj.Destroy = function()
        container:Destroy()
        if espObj.Highlight then espObj.Highlight:Destroy() end
        if espObj.MeshShell then espObj.MeshShell:Destroy() end
        for _, a in pairs(espObj.Adornments) do a:Destroy() end
        if espObj.ArrowInner then espObj.ArrowInner:Destroy() end
        if espObj.ArrowOutline then espObj.ArrowOutline:Destroy() end
        if espObj.ArrowName then espObj.ArrowName:Destroy() end
        if espObj.ArrowDist then espObj.ArrowDist:Destroy() end
    end

    return espObj
end)

local function ChamVisible(espObj, instance, now)
    local rate = ESPConfig.VisibilityCheckRate or 0.1
    if now - (espObj.LastChamVis or 0) > rate then
        espObj.LastChamVis = now
        local ignore = { UIContainer, Camera }
        if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
        table.insert(ignore, instance)
        if MeshChamsFolder then table.insert(ignore, MeshChamsFolder) end
        local visible = false
        if instance:IsA("Model") then
            for _, name in ipairs({ "Head", "HumanoidRootPart", "Torso", "UpperTorso" }) do
                local part = instance:FindFirstChild(name)
                if part and part:IsA("BasePart") and #Camera:GetPartsObscuringTarget({ part.Position }, ignore) == 0 then
                    visible = true
                    break
                end
            end
        elseif instance:IsA("BasePart") then
            visible = #Camera:GetPartsObscuringTarget({ instance.Position }, ignore) == 0
        end
        espObj.ChamVisibleCached = visible
    end
    return espObj.ChamVisibleCached == true
end

-- where each slot sits around the box: side texts hang down from the top corner, the rest stack away from the box
local TEXT_SLOTS = {
    ["Top left"] = { row = "Top", at = 0, align = Enum.TextXAlignment.Left },
    ["Top"] = { row = "Top", at = 0.5, align = Enum.TextXAlignment.Center },
    ["Top right"] = { row = "Top", at = 1, align = Enum.TextXAlignment.Right },
    ["Left"] = { row = "Side", at = 0, align = Enum.TextXAlignment.Right },
    ["Right"] = { row = "Side", at = 1, align = Enum.TextXAlignment.Left },
    ["Bottom left"] = { row = "Bottom", at = 0, align = Enum.TextXAlignment.Left },
    ["Bottom"] = { row = "Bottom", at = 0.5, align = Enum.TextXAlignment.Center },
    ["Bottom right"] = { row = "Bottom", at = 1, align = Enum.TextXAlignment.Right },
}

function ESP.FontFor(name)
    return ESPFonts.Loaded[name] or Font.fromEnum(_fontMap[name] or Enum.Font.Code)
end

-- items: { label, text, style = { Slot, Size, Font, Color } } in stacking order; gaps: room the health bar takes per side.
-- Each item also gets x, y and align back, for the menu preview's drag handles.
function ESP.PlaceTexts(items, x, y, sx, sy, gaps, keys)
    local used = {}
    for _, item in ipairs(items) do
        local style, label = item.style, item.label
        local slot = TEXT_SLOTS[style.Slot] or TEXT_SLOTS.Top
        local size = style.Size
        local run = used[slot] or 0
        used[slot] = run + size + 1
        local tx, ty
        if slot.row == "Side" then
            tx = slot.at == 0 and x - 4 - gaps.Left or x + sx + 4 + gaps.Right
            ty = y + run
        else
            tx = x + sx * slot.at
            ty = slot.row == "Top" and y - 3 - gaps.Top - run - size or y + sy + 3 + gaps.Bottom + run
        end
        tx, ty = math.floor(tx + 0.5), math.floor(ty + 0.5)
        item.x, item.y, item.align = tx, ty, slot.align
        -- fonts, sizes and alignment only when they change: each write re-lays the text out
        local font = ESP.FontFor(style.Font)
        local key = keys[label]
        if not key or key.slot ~= slot or key.size ~= size or key.font ~= font then
            keys[label] = { slot = slot, size = size, font = font }
            label.RichText = false
            label.Size = UDim2.new(0, 0, 0, 0)
            label.TextYAlignment = Enum.TextYAlignment.Top
            label.TextXAlignment = slot.align
            label.TextSize = size
            label.FontFace = font
        end
        if label.Text ~= item.text then
            label.Text = item.text
        end
        label.TextColor3 = style.Color
        label.Position = UDim2.new(0, tx, 0, ty)
        label.Visible = true
    end
end

local PathKeys = {}
local SharedCfgCache = {}

-- IsFriendsWith yields on a web request, so it runs once per player in its own thread
local FriendCache = {}
local function FriendStatus(userId)
    local cached = FriendCache[userId]
    if cached == nil then
        FriendCache[userId] = false
        task.spawn(function()
            local ok, result = pcall(LocalPlayer.IsFriendsWith, LocalPlayer, userId)
            FriendCache[userId] = ok and result == true
        end)
        return false
    end
    return cached
end

local UpdateESPObj = LPHNoVirtualize(function(espObj, position, size, name, distanceStuds, instance, isCheap, nonHuman,
                                              noStatus,
                                              configOverride, onScreen)
    if type(configOverride) == "table" and next(configOverride) == nil then
        configOverride = nil
    end
    local cfgCache = if configOverride == nil then SharedCfgCache else {}
    local function GetCfg(path)
        local cached = cfgCache[path]
        if cached ~= nil then return cached end
        local keys = PathKeys[path]
        if not keys then
            keys = path:split(".")
            PathKeys[path] = keys
        end
        local current = configOverride
        local default = ESPConfig

        local foundOverride = true
        for _, key in ipairs(keys) do
            if type(current) == "table" and current[key] ~= nil then
                current = current[key]
            else
                foundOverride = false
                break
            end
        end

        if foundOverride then
            cfgCache[path] = current
            return current
        end

        local currentDefault = default
        for _, key in ipairs(keys) do
            if type(currentDefault) == "table" then
                currentDefault = currentDefault[key]
            else
                currentDefault = nil
                break
            end
        end
        cfgCache[path] = currentDefault
        return currentDefault
    end

    local _now = tick()
    local humanoid = not nonHuman and instance:FindFirstChildOfClass("Humanoid") or nil

    local isDead = (humanoid and humanoid.Health <= 0)
    local chamsEnabled = GetCfg("Chams.Enabled")
    if chamsEnabled and not isDead then
        local chamType = GetCfg("Chams.Type")
        if chamType == "Highlight" and (instance:IsA("Model") or instance:IsA("BasePart")) then
            if espObj.MeshShell then
                espObj.MeshShell:Destroy()
                espObj.MeshShell = nil
                espObj.MeshHighlight = nil
            end
            if not espObj.Highlight then
                espObj.Highlight = Instance.new("Highlight")
            end
            local h = espObj.Highlight
            h.Parent = ChamsContainer
            h.Adornee = instance
            local hlVisible = GetCfg("Chams.VisibleColorEnabled") and ChamVisible(espObj, instance, _now)
            h.FillColor = hlVisible and GetCfg("Chams.VisibleColor") or GetCfg("Chams.Highlight.FillColor")
            h.FillTransparency = GetCfg("Chams.Highlight.FillTransparency")
            h.OutlineColor = hlVisible and GetCfg("Chams.VisibleColor") or GetCfg("Chams.Highlight.OutlineColor")
            h.OutlineTransparency = GetCfg("Chams.Highlight.OutlineTransparency")
            h.DepthMode = GetCfg("Chams.Highlight.VisibleCheck") and Enum.HighlightDepthMode.Occluded or
                Enum.HighlightDepthMode.AlwaysOnTop
            h.Enabled = true

            if espObj.Adornments then
                for _, a in pairs(espObj.Adornments) do a.Visible = false end
            end
        elseif chamType == "Adornment" then
            if espObj.Highlight then
                espObj.Highlight:Destroy()
                espObj.Highlight = nil
            end
            if espObj.MeshShell then
                espObj.MeshShell:Destroy()
                espObj.MeshShell = nil
                espObj.MeshHighlight = nil
            end

            local parts = instance:IsA("Model") and instance:GetChildren() or { instance }
            local idx = 0

            local visCheck = GetCfg("Chams.Adornment.VisibleCheck")
            local visRate = GetCfg("VisibilityCheckRate") or 0.1
            local now = _now
            local last = espObj.LastVisCheck or 0
            local shouldUpdate = (now - last) > visRate

            if visCheck and shouldUpdate then
                espObj.LastVisCheck = now
                local ignore = { UIContainer }
                if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
                if instance:IsA("Model") then
                    for _, v in ipairs(instance:GetDescendants()) do table.insert(ignore, v) end
                else
                    table.insert(ignore, instance)
                end

                local root = instance:IsA("Model") and
                    (instance.PrimaryPart or instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChildWhichIsA("BasePart")) or
                    instance
                if root and root:IsA("BasePart") then
                    local obscuring = Camera:GetPartsObscuringTarget({ root.Position }, ignore)
                    espObj.CachedModelVisible = (#obscuring == 0)
                end
            end

            local occludedColor = GetCfg("Chams.Adornment.Color")
            local visibleColor = GetCfg("Chams.Adornment.VisibleColor")
            local finalColor = (visCheck and espObj.CachedModelVisible) and visibleColor or occludedColor

            for _, p in ipairs(parts) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    idx = idx + 1
                    local a = espObj.Adornments[idx]
                    if not a then
                        a = Instance.new("BoxHandleAdornment")
                        a.Name = "Cham"
                        a.Parent = ChamsContainer
                        espObj.Adornments[idx] = a
                    end

                    a.Adornee = p
                    a.Size = p.Size
                    a.Color3 = finalColor
                    a.Transparency = GetCfg("Chams.Adornment.Transparency")
                    a.AlwaysOnTop = GetCfg("Chams.Adornment.AlwaysOnTop")
                    a.ZIndex = 10
                    a.Visible = true
                end
            end
            for i = idx + 1, #espObj.Adornments do
                espObj.Adornments[i].Visible = false
            end
        elseif chamType == "MeshChams" then
            local playerOwner = Players:GetPlayerFromCharacter(instance)
            if not playerOwner then
                if espObj.MeshShell then
                    espObj.MeshShell:Destroy()
                    espObj.MeshShell = nil
                    espObj.MeshHighlight = nil
                end
            else
                if espObj.Highlight then
                    espObj.Highlight:Destroy()
                    espObj.Highlight = nil
                end
                if espObj.Adornments then
                    for _, a in pairs(espObj.Adornments) do a.Visible = false end
                end

                if not espObj.MeshShell or not espObj.MeshShell.Parent then
                    if espObj.MeshShell then
                        espObj.MeshShell:Destroy()
                        espObj.MeshShell = nil
                        espObj.MeshHighlight = nil
                    end

                    CleanupCharacterMeshChams(instance)

                    local r6Parts      = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
                    local r15Parts     = {
                        "Head", "UpperTorso", "LowerTorso",
                        "LeftUpperArm", "LeftLowerArm", "LeftHand",
                        "RightUpperArm", "RightLowerArm", "RightHand",
                        "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
                        "RightUpperLeg", "RightLowerLeg", "RightFoot",
                    }
                    local humanoidInst = instance:FindFirstChildOfClass("Humanoid")
                    local isR15        = humanoidInst and (humanoidInst.RigType == Enum.HumanoidRigType.R15)
                    local bodyParts    = isR15 and r15Parts or r6Parts

                    local shellModel   = Instance.new("Model")
                    shellModel.Parent = Workspace.CurrentCamera

                    for _, partName in ipairs(bodyParts) do
                        local realPart = instance:FindFirstChild(partName)
                        if realPart and realPart:IsA("BasePart") then
                            local shell = Instance.new("Part")
                            shell.Size         = realPart.Size * 1.015
                            shell.Transparency = 0.9999999
                            shell.CastShadow   = false
                            shell.CanCollide   = false
                            shell.CanQuery     = false
                            shell.CanTouch     = false
                            shell.Anchored     = false
                            shell.Massless     = true
                            shell.CFrame       = realPart.CFrame
                            shell.Parent       = shellModel

                            local weld         = Instance.new("Weld")
                            weld.Part0         = shell
                            weld.Part1         = realPart
                            weld.C0            = CFrame.new()
                            weld.C1            = CFrame.new()
                            weld.Parent        = shell
                        end
                    end

                    local hl = Instance.new("Highlight")
                    hl.Adornee           = shellModel
                    hl.Parent            = ChamsContainer
                    shellModel.Destroying:Connect(function()
                        hl:Destroy()
                    end)
                    espObj.MeshShell     = shellModel
                    espObj.MeshHighlight = hl
                end

                if espObj.MeshHighlight then
                    local hl               = espObj.MeshHighlight
                    local meshVisible      = GetCfg("Chams.VisibleColorEnabled") and ChamVisible(espObj, instance, _now)
                    hl.FillColor           = meshVisible and GetCfg("Chams.VisibleColor") or GetCfg("Chams.MeshChams.FillColor")
                    hl.FillTransparency    = GetCfg("Chams.MeshChams.FillTransparency")
                    hl.OutlineColor        = meshVisible and GetCfg("Chams.VisibleColor") or GetCfg("Chams.MeshChams.OutlineColor")
                    hl.OutlineTransparency = GetCfg("Chams.MeshChams.OutlineTransparency")
                    hl.DepthMode           = GetCfg("Chams.MeshChams.VisibleCheck")
                        and Enum.HighlightDepthMode.Occluded
                        or Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Enabled             = true
                end
            end
        end
    else
        if espObj.Highlight then
            espObj.Highlight:Destroy()
            espObj.Highlight = nil
        end
        if espObj.Adornments then
            for _, a in pairs(espObj.Adornments) do a.Visible = false end
        end
        if espObj.MeshShell then
            espObj.MeshShell:Destroy()
            espObj.MeshShell = nil
            espObj.MeshHighlight = nil
        end
    end

    local function ApplyTextOutline(label, style, color)
        local stroke = labelStrokeMap[label] or label:FindFirstChildOfClass("UIStroke")
        if not stroke then return end
        if style == "None" then
            stroke.Enabled = false
        elseif style == "Shadow" then
            stroke.Enabled = true
            stroke.Thickness = 1
            stroke.Color = color or Color3.fromRGB(0, 0, 0)
        else
            stroke.Enabled = true
            stroke.Thickness = 1
            stroke.Color = color or Color3.fromRGB(0, 0, 0)
        end
    end

    if espObj.ArrowInner and GetCfg("OffScreenArrows.Enabled") and instance:IsA("Model") then
        local rp = instance.PrimaryPart or instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChildWhichIsA("BasePart")
        if rp then
            local sp = Camera:WorldToViewportPoint(rp.Position)
            local vp = Camera.ViewportSize
            local cx, cy = vp.X / 2, vp.Y / 2
            local onVp = sp.Z > 0 and sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y
            if not onVp then
                local orbit = GetCfg("OffScreenArrows.OrbitRadius")
                local nx, ny, rot
                if GetCfg("OffScreenArrows.ArrowMode") == "Compass" then
                    local playerRoot = LocalPlayer.Character and (
                        LocalPlayer.Character:FindFirstChild("HumanoidRootPart") or
                        LocalPlayer.Character:FindFirstChild("Torso") or
                        LocalPlayer.Character:FindFirstChildWhichIsA("BasePart")
                    )
                    local fromPos = playerRoot and playerRoot.Position or Camera.CFrame.Position
                    local toTarget = (Vector3.new(rp.Position.X, 0, rp.Position.Z) - Vector3.new(fromPos.X, 0, fromPos.Z)).Unit
                    local rel = playerRoot and playerRoot.CFrame:VectorToObjectSpace(toTarget) or toTarget
                    nx, ny = rel.X, rel.Z
                    rot = math.deg(math.atan2(rel.Z, rel.X)) + 90
                else
                    local dir = (rp.Position - Camera.CFrame.Position).Unit
                    local viewDir = Camera.CFrame:VectorToObjectSpace(dir)
                    nx, ny = viewDir.X, -viewDir.Y
                    rot = math.deg(math.atan2(-viewDir.Y, viewDir.X)) + 90
                end
                local d = math.sqrt(nx * nx + ny * ny)
                if d > 0.001 then
                    nx, ny = nx / d, ny / d
                else
                    nx, ny = 0, -1
                end
                local ax, ay = cx + nx * orbit, cy + ny * orbit
                local sz = GetCfg("OffScreenArrows.Size")
                local col = GetCfg("OffScreenArrows.Color")

                if GetCfg("OffScreenArrows.Outline") then
                    espObj.ArrowOutline.TextSize = sz + 2
                    espObj.ArrowOutline.TextColor3 = GetCfg("OffScreenArrows.OutlineColor")
                    espObj.ArrowOutline.Position = UDim2.new(0, ax - sz - 2, 0, ay - sz - 2)
                    espObj.ArrowOutline.Size = UDim2.new(0, sz * 2 + 4, 0, sz * 2 + 4)
                    espObj.ArrowOutline.Rotation = rot
                    espObj.ArrowOutline.Visible = true
                else
                    espObj.ArrowOutline.Visible = false
                end

                local arrowFontObj = _fontMap[GetCfg("OffScreenArrows.Font")] or Enum.Font.SourceSans
                espObj.ArrowInner.Text = "▲"
                espObj.ArrowInner.Font = arrowFontObj
                espObj.ArrowInner.TextSize = sz
                espObj.ArrowInner.TextColor3 = col
                espObj.ArrowInner.Position = UDim2.new(0, ax - sz, 0, ay - sz)
                espObj.ArrowInner.Size = UDim2.new(0, sz * 2, 0, sz * 2)
                espObj.ArrowInner.Rotation = rot
                espObj.ArrowInner.Visible = true

                local textY = ay + sz + 4

                if GetCfg("OffScreenArrows.Names.Enabled") and name and name ~= "" then
                    local nFont = GetCfg("OffScreenArrows.Names.Font")
                    local nTxtSz = GetCfg("OffScreenArrows.Names.TextSize")
                    local nFontObj = _fontMap[nFont] or Enum.Font.Code
                    local nFontLoaded = ESPFonts.Loaded[nFont]
                    local nSide = GetCfg("OffScreenArrows.Names.Side")
                    local nGap = GetCfg("OffScreenArrows.Names.Gap") or 4
                    local nCol = GetCfg("OffScreenArrows.Names.Color")
                    local nOut = GetCfg("OffScreenArrows.Names.Outline")
                    local nOutCol = GetCfg("OffScreenArrows.Names.OutlineColor")
                    if not nFontLoaded then espObj.ArrowName.Font = nFontObj end
                    if nFontLoaded then espObj.ArrowName.FontFace = nFontLoaded end
                    espObj.ArrowName.TextSize = nTxtSz
                    espObj.ArrowName.TextColor3 = nCol
                    espObj.ArrowName.Text = name
                    if nSide == "Top" then
                        espObj.ArrowName.Position = UDim2.new(0, ax - 75, 0, ay - sz - nGap - nTxtSz)
                    elseif nSide == "Left" then
                        espObj.ArrowName.Position = UDim2.new(0, ax - sz - nGap - 150, 0, ay - 6)
                    elseif nSide == "Right" then
                        espObj.ArrowName.Position = UDim2.new(0, ax + sz + nGap, 0, ay - 6)
                    else
                        espObj.ArrowName.Position = UDim2.new(0, ax - 75, 0, textY)
                        textY = textY + nTxtSz + 1
                    end
                    ApplyTextOutline(espObj.ArrowName, nOut and "Full" or "None", nOutCol or Color3.fromRGB(0, 0, 0))
                    espObj.ArrowName.Visible = true
                else
                    espObj.ArrowName.Visible = false
                end

                if GetCfg("OffScreenArrows.Distance.Enabled") then
                    local dFont = GetCfg("OffScreenArrows.Distance.Font")
                    local dTxtSz = GetCfg("OffScreenArrows.Distance.TextSize")
                    local dFontObj = _fontMap[dFont] or Enum.Font.Code
                    local dFontLoaded = ESPFonts.Loaded[dFont]
                    local dSide = GetCfg("OffScreenArrows.Distance.Side")
                    local dGap = GetCfg("OffScreenArrows.Distance.Gap") or 2
                    local dCol = GetCfg("OffScreenArrows.Distance.Color")
                    local dOut = GetCfg("OffScreenArrows.Distance.Outline")
                    local dOutCol = GetCfg("OffScreenArrows.Distance.OutlineColor")
                    local dUnit = GetCfg("Distance.Unit")
                    local dVal
                    if dUnit == "Meters" then
                        dVal = math.floor(distanceStuds / GetCfg("Distance.StudsPerMeter"))
                    else
                        dVal = math.floor(distanceStuds)
                    end
                    if not dFontLoaded then espObj.ArrowDist.Font = dFontObj end
                    if dFontLoaded then espObj.ArrowDist.FontFace = dFontLoaded end
                    espObj.ArrowDist.TextSize = dTxtSz
                    espObj.ArrowDist.TextColor3 = dCol
                    espObj.ArrowDist.Text = dVal .. GetCfg("Distance.Ending")
                    if dSide == "Top" then
                        espObj.ArrowDist.Position = UDim2.new(0, ax - 75, 0, ay - sz - dGap - dTxtSz)
                    elseif dSide == "Left" then
                        espObj.ArrowDist.Position = UDim2.new(0, ax - sz - dGap - 150, 0, ay - 6)
                    elseif dSide == "Right" then
                        espObj.ArrowDist.Position = UDim2.new(0, ax + sz + dGap, 0, ay - 6)
                    else
                        espObj.ArrowDist.Position = UDim2.new(0, ax - 75, 0, textY)
                    end
                    ApplyTextOutline(espObj.ArrowDist, dOut and "Full" or "None", dOutCol or Color3.fromRGB(0, 0, 0))
                    espObj.ArrowDist.Visible = true
                else
                    espObj.ArrowDist.Visible = false
                end
            else
                espObj.ArrowInner.Visible = false
                espObj.ArrowOutline.Visible = false
                espObj.ArrowName.Visible = false
                espObj.ArrowDist.Visible = false
            end
        else
            espObj.ArrowInner.Visible = false
            espObj.ArrowOutline.Visible = false
            espObj.ArrowName.Visible = false
            espObj.ArrowDist.Visible = false
        end
    else
        if espObj.ArrowInner then
            espObj.ArrowInner.Visible = false
            espObj.ArrowOutline.Visible = false
            espObj.ArrowName.Visible = false
            espObj.ArrowDist.Visible = false
        end
    end

    if not onScreen or not position or not size then
        espObj.Container.Visible = false
        return
    end

    espObj.Container.Visible = true
    espObj.Container.ZIndex = nonHuman and 1 or 10
    if GetCfg("Names") then
        espObj.Text.Text = name
    end

    local textOutlineStyle = GetCfg("TextOutlineStyle")
    if GetCfg("TextOutline") == false then textOutlineStyle = "None" end
    local textOutlineColor = GetCfg("TextOutlineColor") or GetCfg("Outlines.Color")

    local t = GetCfg("BoxThickness")
    local o = GetCfg("Outlines.Thickness")
    local textSize = GetCfg("TextSize")
    local textColor = GetCfg("TextColor")
    local fontName = GetCfg("Font")
    local fontObj = _fontMap[fontName] or Enum.Font.Code
    local fontLoaded = ESPFonts.Loaded[fontName]
    local boxColor = GetCfg("BoxColor")
    -- writing Font then FontFace every frame re-lays the text out twice a frame, so style on a 0.25s tick
    local restyle = _now - (espObj.StyledAt or 0) > 0.25
    if restyle then
        espObj.StyledAt = _now
    end

    local px, py = math.floor(position.X), math.floor(position.Y)
    local sx, sy = math.floor(size.X), math.floor(size.Y)
    local x, y = math.floor(px - sx / 2), math.floor(py - sy / 2)

    local health, maxHealth, healthPercent = 100, 100, 1
    if humanoid then
        health = humanoid.Health
        maxHealth = humanoid.MaxHealth
        healthPercent = maxHealth > 0 and math.clamp(health / maxHealth, 0, 1) or 0
    end

    local topOffset = 0
    local bottomOffset = 0
    local leftOffset = 0
    local rightOffset = 0
    if GetCfg("HealthBar.Enabled") and instance:IsA("Model") and humanoid then
        local hpPos = GetCfg("HealthBar.Position")
        local thickness = GetCfg("HealthBar.Width") + 2 + GetCfg("HealthBar.SideGap")
        local isRight = GetCfg("Flags.Position") == "Right"
        local textExtra = (GetCfg("HealthBar.ShowText") and health < maxHealth) and 20 or 0

        if hpPos == "Top" then
            topOffset = thickness
        elseif hpPos == "Bottom" then
            bottomOffset = thickness
        elseif hpPos == "Left" then
            leftOffset = thickness + textExtra
        elseif hpPos == "Right" then
            rightOffset = thickness + textExtra
        end
    end

    if isCheap then
        for i = 1, 4 do
            espObj.Lines[i].Visible = false
            espObj.Outlines[i].Visible = false
        end
        espObj.HealthBarOutline.Visible = false
        espObj.HealthText.Visible = false
        espObj.WeaponText.Visible = false
        for _, l in ipairs(espObj.FlagLabels) do l.Visible = false end

        local distUnit = GetCfg("Distance.Unit")
        local distVal = distanceStuds
        if distUnit == "Meters" then
            distVal = math.floor(distanceStuds / GetCfg("Distance.StudsPerMeter"))
        else
            distVal = math.floor(distanceStuds)
        end

        espObj.Text.Text = name .. " " .. distVal .. GetCfg("Distance.Ending")
        espObj.Text.Position = UDim2.new(0, px - 50, 0, py - (textSize / 2))
        espObj.Text.Visible = GetCfg("Names")
        espObj.DistanceText.Visible = false
        return
    end

    local boxesEnabled = GetCfg("Boxes")
    if boxesEnabled then
    espObj.BoxesShown = true
    espObj.Lines[1].Position = UDim2.new(0, x, 0, y)
    espObj.Lines[1].Size = UDim2.new(0, sx, 0, t)
    espObj.Lines[2].Position = UDim2.new(0, x, 0, y + sy)
    espObj.Lines[2].Size = UDim2.new(0, sx + t, 0, t)
    espObj.Lines[3].Position = UDim2.new(0, x, 0, y)
    espObj.Lines[3].Size = UDim2.new(0, t, 0, sy)
    espObj.Lines[4].Position = UDim2.new(0, x + sx, 0, y)
    espObj.Lines[4].Size = UDim2.new(0, t, 0, sy + t)

    local boxType = GetCfg("BoxType") or "Normal"
    local useCornerBoxes = boxType == "Corner"

    local outlineStyle = GetCfg("Outlines.Style")
    local outlineColor = GetCfg("Outlines.Color")
    local outlineThickness = GetCfg("Outlines.Thickness")
    if GetCfg("Outlines.Enabled") == false then outlineStyle = "None" end
    local outlineTransparency = 0
    local hasOutline = outlineStyle ~= "None"

    if useCornerBoxes then
        local cornerWidth = math.max(math.floor(sx * 0.25), t * 3)
        local cornerHeight = math.max(math.floor(sy * 0.25), t * 3)

        local cornerData = {
            { x,                        y,                         cornerWidth, t },
            { x,                        y,                         t,           cornerHeight },
            { x + sx - cornerWidth + t, y,                         cornerWidth, t },
            { x + sx,                   y,                         t,           cornerHeight },
            { x,                        y + sy,                    cornerWidth, t },
            { x,                        y + sy - cornerHeight + t, t,           cornerHeight },
            { x + sx - cornerWidth + t, y + sy,                    cornerWidth, t },
            { x + sx,                   y + sy - cornerHeight + t, t,           cornerHeight },
        }

        for i = 1, 8 do
            local data = cornerData[i]
            espObj.CornerLines[i].Position = UDim2.new(0, data[1], 0, data[2])
            espObj.CornerLines[i].Size = UDim2.new(0, data[3], 0, data[4])
        end
    end

    for i = 1, 4 do
        espObj.Lines[i].Visible = boxesEnabled and not useCornerBoxes
        espObj.Outlines[i].Visible = boxesEnabled and hasOutline and not useCornerBoxes

        espObj.Outlines[i].Position = UDim2.new(0, -outlineThickness, 0, -outlineThickness)
        espObj.Outlines[i].Size = UDim2.new(1, outlineThickness * 2, 1, outlineThickness * 2)
        espObj.Outlines[i].BackgroundTransparency = outlineTransparency
        espObj.Lines[i].BackgroundColor3 = boxColor
        espObj.Outlines[i].BackgroundColor3 = outlineColor
    end

    for i = 1, 8 do
        espObj.CornerLines[i].Visible = boxesEnabled and useCornerBoxes
        espObj.CornerOutlines[i].Visible = boxesEnabled and hasOutline and useCornerBoxes

        espObj.CornerOutlines[i].Position = UDim2.new(0, -outlineThickness, 0, -outlineThickness)
        espObj.CornerOutlines[i].Size = UDim2.new(1, outlineThickness * 2, 1, outlineThickness * 2)
        espObj.CornerOutlines[i].BackgroundTransparency = outlineTransparency
        espObj.CornerLines[i].BackgroundColor3 = boxColor
        espObj.CornerOutlines[i].BackgroundColor3 = outlineColor
    end

    elseif espObj.BoxesShown ~= false then
        espObj.BoxesShown = false
        for i = 1, 4 do
            espObj.Lines[i].Visible = false
            espObj.Outlines[i].Visible = false
        end
        for i = 1, 8 do
            espObj.CornerLines[i].Visible = false
            espObj.CornerOutlines[i].Visible = false
        end
    end

    local fill = espObj.BoxFill
    local grad = espObj.BoxFillGradient
    if GetCfg("BoxFill.Enabled") and boxesEnabled then
        fill.Visible = true
        fill.Position = UDim2.new(0, x, 0, y)
        fill.Size = UDim2.new(0, sx, 0, sy)
        fill.BackgroundTransparency = GetCfg("BoxFill.Transparency")

        if GetCfg("BoxFill.Gradient.Enabled") then
            grad.Enabled = true
            local bgC1 = GetCfg("BoxFill.Gradient.Color1")
            local bgC2 = GetCfg("BoxFill.Gradient.Color2")
            local bgC3 = GetCfg("BoxFill.Gradient.Color3")
            if restyle then
                grad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, bgC1),
                    ColorSequenceKeypoint.new(0.5, bgC2),
                    ColorSequenceKeypoint.new(1, bgC3)
                })
            end

            local rot = GetCfg("BoxFill.Gradient.Rotation")
            if GetCfg("BoxFill.Gradient.Animated") then
                local speed = GetCfg("BoxFill.Gradient.Speed")
                local dir = GetCfg("BoxFill.Gradient.Direction") == "Left" and -1 or 1
                rot = (rot + (_now * speed * dir)) % 360
            end
            grad.Rotation = rot
            fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        else
            grad.Enabled = false
            fill.BackgroundColor3 = GetCfg("BoxFill.Color")
        end
    else
        fill.Visible = false
    end

    if GetCfg("HealthBar.Enabled") and instance:IsA("Model") and humanoid then
        local hpPos = GetCfg("HealthBar.Position")
        local isHorizontal = (hpPos == "Top" or hpPos == "Bottom")
        local hpWidth = GetCfg("HealthBar.Width")
        local hpSideGap = GetCfg("HealthBar.SideGap")
        local hpTextFollowBar = GetCfg("HealthBar.TextFollowBar")

        local hpOutlineStyle = GetCfg("HealthBar.Outline.Style")
        if GetCfg("HealthBar.Outline.Enabled") == false then hpOutlineStyle = "None" end
        espObj.HealthBarOutline.Visible = hpOutlineStyle ~= "None"
        espObj.HealthBarOutline.BackgroundTransparency = 0
        espObj.HealthBarOutline.BackgroundColor3 = GetCfg("HealthBar.Outline.Color")
        local barWidth

        if isHorizontal then
            barWidth = math.floor((sx + 1) * healthPercent)
            espObj.HealthBarOutline.Size = UDim2.new(0, sx + 3, 0, hpWidth + 2)

            if hpPos == "Top" then
                espObj.HealthBarOutline.Position = UDim2.new(0, x - 1, 0,
                    y - o - hpSideGap - hpWidth - 1)
            else
                espObj.HealthBarOutline.Position = UDim2.new(0, x - 1, 0, y + sy + o + hpSideGap)
            end

            espObj.HealthBarContainer.Size = UDim2.new(0, barWidth, 0, hpWidth)
            espObj.HealthBarContainer.Position = UDim2.new(0, 1, 0, 1)

            espObj.HealthBar.Size = UDim2.new(0, sx + 1, 0, hpWidth)
            espObj.HealthBar.Position = UDim2.new(0, 0, 0, 0)
        else
            local barHeight = math.floor((sy + 1) * healthPercent)
            espObj.HealthBarOutline.Size = UDim2.new(0, hpWidth + 2, 0, sy + 3)

            if hpPos == "Left" then
                espObj.HealthBarOutline.Position = UDim2.new(0,
                    x - o - hpSideGap - hpWidth - 1, 0, y - 1)
            else
                espObj.HealthBarOutline.Position = UDim2.new(0, x + sx + o + hpSideGap, 0, y - 1)
            end

            espObj.HealthBarContainer.Size = UDim2.new(0, hpWidth, 0, barHeight)
            espObj.HealthBarContainer.Position = UDim2.new(0, 1, 0, (sy + 1) - barHeight + 1)

            espObj.HealthBar.Size = UDim2.new(0, hpWidth, 0, sy + 1)
            espObj.HealthBar.Position = UDim2.new(0, 0, 0, -(sy + 1 - barHeight))
        end

        local gradientEnabled = GetCfg("HealthBar.Gradient.Enabled")
        local showText = GetCfg("HealthBar.ShowText")
        if GetCfg("HealthBar.HideWhenFullHP") and health >= maxHealth then
            showText = false
        end
        local followColorText = showText and GetCfg("HealthBar.FollowGradientColorText")
        local healthColor = Color3.fromHSV(healthPercent * 0.3, 1, 1)

        if gradientEnabled then
            espObj.HealthGradient.Rotation = isHorizontal and 180 or 90
            if restyle then
                espObj.HealthGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, GetCfg("HealthBar.Gradient.Color1")),
                    ColorSequenceKeypoint.new(0.5, GetCfg("HealthBar.Gradient.Color2")),
                    ColorSequenceKeypoint.new(1, GetCfg("HealthBar.Gradient.Color3"))
                })
            end
            espObj.HealthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

            if followColorText then
                if healthPercent > 0.5 then
                    local ratio = (1 - healthPercent) * 2
                    healthColor = GetCfg("HealthBar.Gradient.Color1"):Lerp(GetCfg("HealthBar.Gradient.Color2"), ratio)
                else
                    local ratio = (0.5 - healthPercent) * 2
                    healthColor = GetCfg("HealthBar.Gradient.Color2"):Lerp(GetCfg("HealthBar.Gradient.Color3"), ratio)
                end
            end
        else
            espObj.HealthBar.BackgroundColor3 = healthColor
        end

        if showText then
            espObj.HealthText.Visible = true
            espObj.HealthText.Text = math.floor(health)
            espObj.HealthText.TextSize = GetCfg("HealthBar.TextSize")
            local hpFont = GetCfg("HealthBar.Font")
            local hpFontObj = _fontMap[hpFont] or Enum.Font.Code
            if not ESPFonts.Loaded[hpFont] then espObj.HealthText.Font = hpFontObj end
            if ESPFonts.Loaded[hpFont] then
                espObj.HealthText.FontFace = ESPFonts.Loaded[hpFont]
            end
            espObj.HealthText.TextColor3 = followColorText and healthColor or GetCfg("TextColor")
            ApplyTextOutline(espObj.HealthText, hpOutlineStyle, textOutlineColor)

            if isHorizontal then
                barWidth = math.floor((sx + 1) * healthPercent)
                local barLeftX = x + barWidth - 1
                local textY = espObj.HealthBarOutline.Position.Y.Offset

                espObj.HealthText.TextXAlignment = Enum.TextXAlignment.Center
                espObj.HealthText.Size = UDim2.new(0, 0, 0, 0)

                if hpTextFollowBar then
                    espObj.HealthText.Position = UDim2.new(0, barLeftX, 0, textY + (hpWidth / 2) + 1)
                else
                    espObj.HealthText.Position = UDim2.new(0, x + sx, 0, textY + (hpWidth / 2) + 1)
                end
            else
                local barHeight = math.floor((sy + 1) * healthPercent)
                local barOutlineX = espObj.HealthBarOutline.Position.X.Offset
                local barTopY = y + (sy + 1) - barHeight

                espObj.HealthText.TextXAlignment = hpPos == "Left" and Enum.TextXAlignment.Right or
                    Enum.TextXAlignment.Left
                espObj.HealthText.Size = UDim2.new(0, 0, 0, 0)

                local textX = hpPos == "Left" and (barOutlineX - 2) or (barOutlineX + hpWidth + 4)
                local textY = hpTextFollowBar and barTopY or y
                espObj.HealthText.Position = UDim2.new(0, textX, 0, textY)
            end
        else
            espObj.HealthText.Visible = false
        end
    else
        espObj.HealthBarOutline.Visible = false
        espObj.HealthText.Visible = false
    end

    local items = {}
    local styles = ESP.Style
    local function add(id, label, shown, value)
        if shown and styles and value and value ~= "" then
            table.insert(items, { label = label, text = value, style = styles[id] })
        elseif label.Visible then
            label.Visible = false
        end
    end
    local flagLabels = espObj.FlagLabels
    local owner = instance:IsA("Model") and Players:GetPlayerFromCharacter(instance) or nil

    add("Name", espObj.Text, GetCfg("Names"), name)

    local distance = nil
    if GetCfg("Distance.Enabled") then
        local per = GetCfg("Distance.Unit") == "Meters" and GetCfg("Distance.StudsPerMeter") or 1
        distance = math.floor(distanceStuds / per) .. GetCfg("Distance.Ending")
    end
    add("Distance", espObj.DistanceText, distance ~= nil, distance)

    local weaponName = nil
    if GetCfg("Weapon.Enabled") then
        -- this game marks the held item with a RayValue on the character, named after the item
        local held = instance:FindFirstChildOfClass("RayValue") or instance:FindFirstChildWhichIsA("Tool")
        weaponName = held and held.Name
    end
    add("Weapon", espObj.WeaponText, weaponName ~= nil, weaponName)

    local seen, moving = false, nil
    if GetCfg("Flags.Enabled") and humanoid and not noStatus then
        if GetCfg("Flags.Options.Visible") and ESP.VisibleHook then
            -- a few rays per target, refreshed five times a second
            if _now - (espObj.SeenAt or 0) > 0.2 then
                espObj.SeenAt = _now
                espObj.Seen = ESP.VisibleHook(instance)
            end
            seen = espObj.Seen == true
        end
        if GetCfg("Flags.Options.Moving") then
            local state = humanoid:GetState()
            if state == Enum.HumanoidStateType.Swimming then
                moving = "Swimming"
            elseif state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.FallingDown then
                moving = "Jumping"
            else
                moving = humanoid.MoveDirection.Magnitude > 0 and "Moving" or "Idle"
            end
        end
    end
    add("Visible", flagLabels[1], seen, "Visible")
    add("Flags", flagLabels[2], moving ~= nil, moving)

    local team = nil
    if GetCfg("TeamIndicator.Enabled") then
        -- npcs carry their side as an attribute; players only have one if the game ever uses Teams
        team = instance:GetAttribute("Faction") or (owner and owner.Team and owner.Team.Name)
    end
    add("Team", flagLabels[3], type(team) == "string", team)

    local friend = false
    if owner and GetCfg("FriendlyIndicator.Enabled") then
        friend = (ESP.FriendHook and ESP.FriendHook(owner)) or FriendStatus(owner.UserId)
    end
    add("Friend", flagLabels[4], friend, "Friend")

    espObj.TextKeys = espObj.TextKeys or {}
    ESP.PlaceTexts(items, x, y, sx, sy, { Top = topOffset, Bottom = bottomOffset, Left = leftOffset, Right = rightOffset }, espObj.TextKeys)

    if GetCfg("Skeleton.Enabled") and instance:IsA("Model") then
        espObj.BonesShown = true
        local skeletonOutline = GetCfg("Skeleton.Outline")
        local skeletonColor = GetCfg("Skeleton.Color")
        local skeletonOutlineColor = GetCfg("Skeleton.OutlineColor")

        local bonePositions = {}
        for _, def in ipairs(SKELETON_BONE_DEFS) do
            for _, bn in ipairs(def) do
                if bonePositions[bn] == nil then
                    local wp = GetBonePosition(instance, bn)
                    local sp, on = wp and WtS(Camera, wp)
                    bonePositions[bn] = (wp and on) and Vector2.new(sp.X, sp.Y) or false
                end
            end
        end

        for i, def in ipairs(SKELETON_BONE_DEFS) do
            local pA = bonePositions[def[1]]
            local pB = bonePositions[def[2]]

            if pA and pB then
                if skeletonOutline then
                    DrawLine(espObj.BoneOutlines[i], pA, pB, 3, skeletonOutlineColor)
                else
                    espObj.BoneOutlines[i].Visible = false
                end

                DrawLine(espObj.Bones[i], pA, pB, 1, skeletonColor)
            else
                espObj.Bones[i].Visible = false
                espObj.BoneOutlines[i].Visible = false
            end
        end
    else
        if espObj.Bones and espObj.BonesShown ~= false then
            espObj.BonesShown = false
            for _, b in ipairs(espObj.Bones) do b.Visible = false end
            for _, b in ipairs(espObj.BoneOutlines) do b.Visible = false end
        end
    end
end)

local Get2DBoundingBox = LPHNoVirtualize(function(instance, simple)
    local rootPart
    if instance:IsA("Model") then
        rootPart = instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("Torso") or
            instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart")
    elseif instance:IsA("BasePart") then
        rootPart = instance
    end

    if not rootPart then return false, nil, nil end

    local position, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
    if not onScreen then return false, nil, nil end

    if simple or not ESPConfig.DynamicBoxes then
        local humanoid = instance:IsA("Model") and instance:FindFirstChildOfClass("Humanoid")
        if humanoid then
            local isR6 = humanoid.RigType == Enum.HumanoidRigType.R6
            local topOffset = isR6 and 2.8 or 3.0
            local bottomOffset = isR6 and 3.0 or 3.5

            local topPos = rootPart.Position + Vector3.new(0, topOffset, 0)
            local bottomPos = rootPart.Position - Vector3.new(0, bottomOffset, 0)
            local top2D = Camera:WorldToViewportPoint(topPos)
            local bottom2D = Camera:WorldToViewportPoint(bottomPos)
            local height = math.abs(top2D.Y - bottom2D.Y)
            return true, Vector2.new(position.X, (top2D.Y + bottom2D.Y) / 2), Vector2.new(height * 0.65, height)
        end

        local cf, size
        if instance:IsA("Model") then
            cf, size = instance:GetBoundingBox()
        else
            cf, size = instance.CFrame, instance.Size
        end

        local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
        local corners = {
            cf * Vector3.new(size.X / 2, size.Y / 2, size.Z / 2),
            cf * Vector3.new(-size.X / 2, size.Y / 2, size.Z / 2),
            cf * Vector3.new(size.X / 2, -size.Y / 2, size.Z / 2),
            cf * Vector3.new(-size.X / 2, -size.Y / 2, size.Z / 2),
            cf * Vector3.new(size.X / 2, size.Y / 2, -size.Z / 2),
            cf * Vector3.new(-size.X / 2, size.Y / 2, -size.Z / 2),
            cf * Vector3.new(size.X / 2, -size.Y / 2, -size.Z / 2),
            cf * Vector3.new(-size.X / 2, -size.Y / 2, -size.Z / 2),
        }
        for _, corner in ipairs(corners) do
            local screenPos = Camera:WorldToViewportPoint(corner)
            if screenPos.X < minX then minX = screenPos.X end
            if screenPos.X > maxX then maxX = screenPos.X end
            if screenPos.Y < minY then minY = screenPos.Y end
            if screenPos.Y > maxY then maxY = screenPos.Y end
        end
        return true, Vector2.new((minX + maxX) / 2, (minY + maxY) / 2), Vector2.new(maxX - minX, maxY - minY)
    else
        local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
        local parts
        if instance:IsA("Model") then
            parts = instance:GetChildren()
        else
            parts = { instance }
        end
        local includeAll = ESPConfig.DynamicBoxesIncludeAll
        local counted = 0

        if ESPConfig.DynamicBoxesCheap then
            for _, part in ipairs(parts) do
                if not part:IsA("BasePart") or not (includeAll or (part.Name ~= "HumanoidRootPart" and part.Transparency ~= 1)) then
                    continue
                end
                counted += 1
                local cf, size = part.CFrame, (ESP.SizeHook and ESP.SizeHook(part)) or part.Size
                local hs = size / 2
                local p1 = cf * Vector3.new(hs.X, hs.Y, hs.Z)
                local p2 = cf * Vector3.new(-hs.X, -hs.Y, -hs.Z)
                local s1 = Camera:WorldToViewportPoint(p1)
                local s2 = Camera:WorldToViewportPoint(p2)
                if s1.X < minX then minX = s1.X end
                if s1.X > maxX then maxX = s1.X end
                if s1.Y < minY then minY = s1.Y end
                if s1.Y > maxY then maxY = s1.Y end
                if s2.X < minX then minX = s2.X end
                if s2.X > maxX then maxX = s2.X end
                if s2.Y < minY then minY = s2.Y end
                if s2.Y > maxY then maxY = s2.Y end
            end
        else
            for _, part in ipairs(parts) do
                if not part:IsA("BasePart") or not (includeAll or (part.Name ~= "HumanoidRootPart" and part.Transparency ~= 1)) then
                    continue
                end
                counted += 1
                local cf, size = part.CFrame, (ESP.SizeHook and ESP.SizeHook(part)) or part.Size
                local corners = {
                    cf * Vector3.new(size.X / 2, size.Y / 2, size.Z / 2),
                    cf * Vector3.new(-size.X / 2, size.Y / 2, size.Z / 2),
                    cf * Vector3.new(size.X / 2, -size.Y / 2, size.Z / 2),
                    cf * Vector3.new(-size.X / 2, -size.Y / 2, size.Z / 2),
                    cf * Vector3.new(size.X / 2, size.Y / 2, -size.Z / 2),
                    cf * Vector3.new(-size.X / 2, size.Y / 2, -size.Z / 2),
                    cf * Vector3.new(size.X / 2, -size.Y / 2, -size.Z / 2),
                    cf * Vector3.new(-size.X / 2, -size.Y / 2, -size.Z / 2),
                }
                for _, corner in ipairs(corners) do
                    local screenPos = Camera:WorldToViewportPoint(corner)
                    if screenPos.X < minX then minX = screenPos.X end
                    if screenPos.X > maxX then maxX = screenPos.X end
                    if screenPos.Y < minY then minY = screenPos.Y end
                    if screenPos.Y > maxY then maxY = screenPos.Y end
                end
            end
        end
        if counted == 0 then return false, nil, nil end
        return true, Vector2.new((minX + maxX) / 2, (minY + maxY) / 2), Vector2.new(maxX - minX, maxY - minY)
    end
end)

local function CheckContains(instance, containsList)
    if type(containsList) ~= "table" or #containsList == 0 then return true end
    if #containsList == 1 and containsList[1] == "" then return true end
    for _, containName in ipairs(containsList) do
        local found = false
        for _, child in ipairs(instance:GetChildren()) do
            if child.Name == containName then
                found = true
                break
            end
        end
        if not found then return false end
    end
    return true
end

local function CheckNames(instance, namesList)
    if type(namesList) ~= "table" or #namesList == 0 then return true end
    if #namesList == 1 and namesList[1] == "" then return true end
    for _, name in ipairs(namesList) do
        if instance.Name == name then
            return true
        end
    end
    return false
end

local function CheckBlockNames(inst, blockList)
    if not blockList or #blockList == 0 then return false end
    local current = inst
    while current and current ~= game do
        for _, name in ipairs(blockList) do
            if name ~= "" and current.Name:find(name) then
                return true
            end
        end
        current = current.Parent
    end
    return false
end

local ScanDirectories = LPHNoVirtualize(function()
    local newTracked = {}

    if ESPConfig.Players then
        for _, player in ipairs(Players:GetPlayers()) do
            if not ESPConfig.LocalPlayer and player == LocalPlayer then continue end
            if ESP.PlayerFilter and not ESP.PlayerFilter(player) then continue end
            if player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    newTracked[player.Character] = { name = (ESP.NameHook and ESP.NameHook(player)) or player.Name, Cheap = false }
                end
            end
        end
    end

    if ESP.ExtraTargets then
        for _, model in ESP.ExtraTargets() do
            if not newTracked[model] then
                newTracked[model] = { name = model.Name, Cheap = false }
            end
        end
    end

    for key, config in pairs(ESPConfig.Directories) do
        local displayName = nil
        if type(config) == "table" and config.DisplayName and config.DisplayName ~= "" then
            displayName = config.DisplayName
        elseif type(key) == "string" then
            displayName = key
        end

        if type(config) == "string" then
            local inst = GetInstanceFromPath(config)
            if inst then
                newTracked[inst] = { name = displayName or inst.Name, Cheap = false }
            end
        elseif type(config) == "table" then
            local path = config.Path
            if not path then continue end
            local inst = GetInstanceFromPath(path)
            if not inst then continue end

            local isCheap = config.Cheap or false
            local nonHuman = config.NonHuman or false
            local noStatus = config.NoStatus or false
            local customConfig = config.Config or {}
            local isRecursive = config.Recursive or false

            if config.Multiple then
                local children = isRecursive and inst:GetDescendants() or inst:GetChildren()
                for _, child in ipairs(children) do
                    if (child:IsA("Model") or child:IsA("BasePart")) then
                        local hasTrackedAncestor = false
                        local p = child.Parent
                        while p and p ~= inst and p ~= game do
                            if newTracked[p] then
                                hasTrackedAncestor = true
                                break
                            end
                            p = p.Parent
                        end

                        if not hasTrackedAncestor and CheckNames(child, config.Names) and CheckContains(child, config.Contains) and not CheckBlockNames(child, config.BlockNames) then
                            local humanoid = child:FindFirstChildOfClass("Humanoid")
                            if nonHuman or (not humanoid or humanoid.Health > 0) then
                                local actualName = (displayName and displayName ~= "") and displayName or child.Name
                                newTracked[child] = {
                                    name = actualName,
                                    Cheap = isCheap,
                                    NonHuman = nonHuman,
                                    NoStatus = noStatus,
                                    Config = customConfig
                                }
                            end
                        end
                    end
                end
            else
                if CheckNames(inst, config.Names) and CheckContains(inst, config.Contains) and not CheckBlockNames(inst, config.BlockNames) then
                    local humanoid = inst:FindFirstChildOfClass("Humanoid")
                    if nonHuman or (not humanoid or humanoid.Health > 0) then
                        local actualName = (displayName and displayName ~= "") and displayName or inst.Name
                        newTracked[inst] = {
                            name = actualName,
                            Cheap = isCheap,
                            NonHuman = nonHuman,
                            NoStatus = noStatus,
                            Config = customConfig
                        }
                    end
                end
            end
        end
    end

    for inst, data in pairs(newTracked) do
        if not TrackedInstances[inst] then
            TrackedInstances[inst] = {
                espObj = CreateESPObj(data.name),
                name = data.name,
                Cheap = data.Cheap,
                NonHuman = data.NonHuman,
                NoStatus = data.NoStatus,
                Config = data.Config
            }
        else
            TrackedInstances[inst].name = data.name
            TrackedInstances[inst].Cheap = data.Cheap
            TrackedInstances[inst].NonHuman = data.NonHuman
            TrackedInstances[inst].NoStatus = data.NoStatus
            TrackedInstances[inst].Config = data.Config
        end
    end

    for inst, data in pairs(TrackedInstances) do
        if not newTracked[inst] or not inst.Parent then
            data.espObj:Destroy()
            TrackedInstances[inst] = nil
        end
    end
end)

local lastScan = 0
local lastRender = 0
local lastFontRetry = 0
local DisabledApplied = false
local function RuntimeStep()
    Camera = Workspace.CurrentCamera or Camera
    local cfgNow = tick()
    if cfgNow - (SharedCfgCache.ClearedAt or 0) > 0.1 then
        table.clear(SharedCfgCache)
        SharedCfgCache.ClearedAt = cfgNow
    end
    if not ESPConfig.Enabled then
        if DisabledApplied then
            return
        end
        DisabledApplied = true
        for inst, data in pairs(TrackedInstances) do
            if data.espObj then
                local disabledConfig = DeepCopy(data.Config or {})
                disabledConfig.Chams = disabledConfig.Chams or {}
                disabledConfig.Chams.Enabled = false
                UpdateESPObj(data.espObj, nil, nil, "", 0, inst, data.Cheap, data.NonHuman, data.NoStatus, disabledConfig,
                    false)
            end
        end
        return
    end
    DisabledApplied = false

    local now = tick()

    if FontsStillLoading and now - lastFontRetry > 5 then
        lastFontRetry = now
        AttemptLoadFonts()
    end

    if ESPConfig.LimitFPS and ESPConfig.LimitFPS > 0 then
        if now - lastRender < (1 / ESPConfig.LimitFPS) then return end
        lastRender = now
    end

    if now - lastScan > 1 then
        lastScan = now
        ScanDirectories()
    end

    local simpleBox = not (ESPConfig.Boxes or ESPConfig.BoxFill.Enabled or ESPConfig.HealthBar.Enabled or ESPConfig.Flags.Enabled)
    for inst, data in pairs(TrackedInstances) do
        if not inst or not inst.Parent then
            data.espObj:Destroy()
            TrackedInstances[inst] = nil
            continue
        end

        local humanoid = not data.NonHuman and inst:FindFirstChildOfClass("Humanoid") or nil
        if humanoid and humanoid.Health <= 0 then
            data.espObj:Destroy()
            TrackedInstances[inst] = nil
            continue
        end

        local rootPart = inst:IsA("Model") and
            (inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChildWhichIsA("BasePart")) or
            (inst:IsA("BasePart") and inst)

        if rootPart then
            local distanceStuds = (Camera.CFrame.Position - rootPart.Position).Magnitude
            local maxDistance = ESPConfig.MaxDistance
            if type(maxDistance) == "number" and maxDistance > 0 and distanceStuds > maxDistance then
                if data.FarFor ~= data.Config or not data.FarConfig then
                    local far = DeepCopy(data.Config or {})
                    far.Chams = far.Chams or {}
                    far.Chams.Enabled = false
                    far.OffScreenArrows = far.OffScreenArrows or {}
                    far.OffScreenArrows.Enabled = false
                    data.FarConfig = far
                    data.FarFor = data.Config
                end
                UpdateESPObj(data.espObj, nil, nil, data.name, distanceStuds, inst, data.Cheap, data.NonHuman,
                    data.NoStatus, data.FarConfig, false)
            else
                local onscreen, pos2d, size2d = Get2DBoundingBox(inst, simpleBox)
                UpdateESPObj(data.espObj, pos2d, size2d, data.name, distanceStuds, inst, data.Cheap, data.NonHuman,
                    data.NoStatus, data.Config, onscreen)
            end
        else
            UpdateESPObj(data.espObj, nil, nil, data.name, 0, inst, data.Cheap, data.NonHuman, data.NoStatus, data
                .Config, false)
        end
    end
end

function ESP:Unload()
    for inst, data in pairs(TrackedInstances) do
        if data.espObj then
            data.espObj:Destroy()
        end
        TrackedInstances[inst] = nil
    end

    if PlayerRemovingConnection then
        PlayerRemovingConnection:Disconnect()
        PlayerRemovingConnection = nil
    end
    if InputBeganConnection then
        InputBeganConnection:Disconnect()
        InputBeganConnection = nil
    end
    if getgenv().UniversalESP_Loop then
        getgenv().UniversalESP_Loop:Disconnect()
        getgenv().UniversalESP_Loop = nil
    end
    if ScreenGui then
        ScreenGui:Destroy()
        ScreenGui = nil
    end
    if ChamsContainer then
        ChamsContainer:Destroy()
        ChamsContainer = nil
    end
    if MeshChamsFolder then
        MeshChamsFolder:Destroy()
        MeshChamsFolder = nil
    end

    CleanupMeshChams(Workspace)
    for _, player in ipairs(BootstrapPlayers:GetPlayers()) do
        CleanupCharacterMeshChams(player.Character)
    end

    getgenv().UniversalESP_UI = nil
end

function ESP:Load(config)
    self:Unload()

    ESPConfig = DeepMerge(DeepCopy(DefaultESPConfig), config or {})
    DisabledApplied = false
    EnsureRootInstances()
    CurrentRunId = HttpService:GenerateGUID(false)
    lastScan = 0
    lastRender = 0

    PlayerRemovingConnection = Players.PlayerRemoving:Connect(function(player)
        for inst, data in pairs(TrackedInstances) do
            if Players:GetPlayerFromCharacter(inst) == player then
                data.espObj:Destroy()
                TrackedInstances[inst] = nil
            end
        end
    end)

    InputBeganConnection = UserInputService.InputBegan:Connect(function(input, gpe)
        if not gpe and ESPConfig.Keybind.Enabled and input.KeyCode == ESPConfig.Keybind.Key then
            ESPConfig.Enabled = not ESPConfig.Enabled
        end
    end)

    getgenv().UniversalESP_Loop = RunService.RenderStepped:Connect(RuntimeStep)
    ScanDirectories()
    return self
end

function ESP:GetConfig()
    return ESPConfig
end

getgenv().UniversalESP_Unload = function()
    ESP:Unload()
end

task.spawn(function()
    ESP:Load()
end)

return ESP
end)()

local Shared = {
    Players = game:GetService("Players"),
    Run = game:GetService("RunService"),
    Input = game:GetService("UserInputService"),
    World = game:GetService("Workspace"),
}
Shared.Me = Shared.Players.LocalPlayer
Shared.Connections = {}
Shared.Cleanup = {}

function Shared.connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(Shared.Connections, connection)
    return connection
end

function Shared.flag(name, fallback)
    local value = Library.Flags[name]
    if value == nil then
        return fallback
    end
    return value
end

function Shared.active(name)
    if not Library.Flags[name] then
        return false
    end
    local bind = Library.Flags[name .. "Key"]
    if type(bind) ~= "table" or bind.Key == "" or string.find(tostring(bind.Key), "Backspace", 1, true) then
        return true
    end
    return bind.Toggled == true
end

function Shared.rig()
    local character = Shared.Me.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart)
    if not humanoid or not root or humanoid.Health <= 0 then
        return nil
    end
    return character, humanoid, root
end

function Shared.typing()
    return Library.WindowOpenState or Shared.Input:GetFocusedTextBox() ~= nil
end

local Aim = (function()
    local Players, Run, Input, World, Me = Shared.Players, Shared.Run, Shared.Input, Shared.World, Shared.Me
    local flag = Shared.flag
    local METHODS = {
        "Mouse move",
        "Mouse absolute",
        "Camera",
        "Body turn",
        "Silent: Raycast",
        "Silent: Old rays",
        "Silent: Mouse hit",
        "Silent: Screen ray",
        "Silent: All",
    }
    local PARTS = {
        Head = { "Head" },
        Torso = { "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart" },
        Root = { "HumanoidRootPart" },
    }
    local LIMBS = {
        "Head", "UpperTorso", "LowerTorso", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
        "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg", "LeftFoot", "RightFoot", "LeftHand", "RightHand",
    }
    local aim: any = { Methods = METHODS }
    local locked, picked, carry = nil, {}, Vector2.zero
    local turned = nil

    local hook = getgenv().UniversalCallHook
    if not hook then
        hook = {}
        getgenv().UniversalCallHook = hook
    end
    hook.on, hook.expand, hook.sends = false, nil, nil

    local function newParams()
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.IgnoreWater = true
        return params
    end
    local params = newParams()

    local function seen(from, point, character)
        local ignore = { World.CurrentCamera }
        if Me.Character then
            table.insert(ignore, Me.Character)
        end
        params.FilterDescendantsInstances = ignore
        local result = World:Raycast(from, point - from, params)
        return result == nil or result.Instance:IsDescendantOf(character)
    end

    local function valid(player)
        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if player == Me or not humanoid or humanoid.Health <= 0 then
            return nil
        end
        if flag("AimTeam", true) and player.Team ~= nil and player.Team == Me.Team then
            return nil
        end
        if flag("AimFriends", false) and aim.friends[player.UserId] then
            return nil
        end
        if flag("AimShield", true) and character:FindFirstChildOfClass("ForceField") then
            return nil
        end
        return character
    end

    local function pointOf(part)
        local lead = flag("AimPredict", 0) / 1000
        return part.Position + part.AssemblyLinearVelocity * lead
    end

    local function named(character, list)
        for _, name in list do
            local part = character:FindFirstChild(name)
            if part and part:IsA("BasePart") then
                return part
            end
        end
        return character:FindFirstChildWhichIsA("BasePart")
    end

    local function onScreen(camera, point, cursor)
        local screen, visible = camera:WorldToViewportPoint(point)
        if not visible then
            return nil, math.huge
        end
        local spot = Vector2.new(screen.X, screen.Y)
        return spot, (spot - cursor).Magnitude
    end

    local function partOf(character, camera, cursor)
        local mode = flag("AimPart", "Head")
        if mode == "Closest" then
            local best, bestAway = nil, math.huge
            for _, name in LIMBS do
                local part = character:FindFirstChild(name)
                if part and part:IsA("BasePart") then
                    local _, away = onScreen(camera, part.Position, cursor)
                    if away < bestAway then
                        best, bestAway = part, away
                    end
                end
            end
            return best
        elseif mode == "Random" then
            local pick = picked[character]
            if not pick or os.clock() - pick.at > 0.6 or not pick.part.Parent then
                local options = {}
                for _, name in LIMBS do
                    local part = character:FindFirstChild(name)
                    if part and part:IsA("BasePart") then
                        table.insert(options, part)
                    end
                end
                if #options == 0 then
                    return nil
                end
                pick = { part = options[math.random(#options)], at = os.clock() }
                picked[character] = pick
            end
            return pick.part
        end
        return named(character, PARTS[mode] or PARTS.Head)
    end

    local function measure(player, camera, cursor, radius)
        local character = valid(player)
        local part = character and partOf(character, camera, cursor)
        if not part then
            return nil
        end
        local point = pointOf(part)
        local eye = camera.CFrame.Position
        local range = flag("AimRange", 2000)
        if (point - eye).Magnitude > range then
            return nil
        end
        local spot, away = onScreen(camera, point, cursor)
        if not spot or away > radius then
            return nil
        end
        if flag("AimVisible", true) and not seen(eye, part.Position, character) then
            return nil
        end
        return { player = player, character = character, part = part, point = point, spot = spot, away = away }
    end

    local dice = setmetatable({}, { __mode = "k" })

    local function rate(order, player, pick, camera)
        local near = pick.away / 100000
        if order == "Closest to you" then
            return (pick.point - camera.CFrame.Position).Magnitude
        elseif order == "Lowest HP" or order == "Highest HP" then
            local humanoid = pick.character:FindFirstChildOfClass("Humanoid")
            local health = humanoid and humanoid.Health or 0
            if order == "Lowest HP" then
                return health + near
            end
            return near - health
        elseif order == "Looking at you" then
            local head = pick.character:FindFirstChild("Head") or pick.part
            local way = camera.CFrame.Position - head.Position
            if way.Magnitude < 0.1 then
                return -1
            end
            return near - head.CFrame.LookVector:Dot(way.Unit)
        elseif order == "Holding a weapon" then
            local armed = pick.character:FindFirstChildOfClass("Tool") ~= nil
            if armed then
                return near
            end
            return 1 + near
        elseif order == "Random" then
            local roll = dice[player]
            if not roll or os.clock() - roll.at > 2 then
                roll = { at = os.clock(), value = math.random() }
                dice[player] = roll
            end
            return roll.value
        end
        return pick.away
    end

    local lastOrder = nil
    local function find(camera, cursor)
        local order = flag("AimSort", "Closest to mouse")
        if order ~= lastOrder then
            lastOrder, locked = order, nil
        end
        local radius = if flag("AimUseFov", true) then flag("AimFov", 150) else math.huge
        if flag("AimSticky", true) and locked then
            local same = locked.Parent and measure(locked, camera, cursor, math.huge)
            if same then
                return same
            end
        end
        local best, bestScore = nil, math.huge
        for _, player in Players:GetPlayers() do
            local pick = measure(player, camera, cursor, radius)
            if pick then
                local score = rate(order, player, pick, camera)
                if score < bestScore then
                    best, bestScore = pick, score
                end
            end
        end
        locked = best and best.player
        return best
    end

    local function share(dt)
        local smooth = flag("AimSmooth", 20) / 100
        if smooth <= 0 then
            return 1
        end
        return 1 - math.exp(-dt / (0.35 * smooth * smooth + 0.005))
    end

    local function releaseBody()
        if turned then
            if turned.humanoid.Parent then
                turned.humanoid.AutoRotate = turned.before
            end
            turned = nil
        end
    end

    local APPLY = {
        ["Mouse move"] = function(target, camera, cursor, dt)
            if typeof(mousemoverel) ~= "function" then
                return
            end
            local move = (target.spot - cursor) * share(dt) + carry
            local x = if move.X >= 0 then math.floor(move.X) else math.ceil(move.X)
            local y = if move.Y >= 0 then math.floor(move.Y) else math.ceil(move.Y)
            carry = move - Vector2.new(x, y)
            if x ~= 0 or y ~= 0 then
                mousemoverel(x, y)
            end
        end,
        ["Mouse absolute"] = function(target, camera, cursor, dt)
            if typeof(mousemoveabs) ~= "function" then
                return
            end
            local goal = cursor + (target.spot - cursor) * share(dt)
            mousemoveabs(math.round(goal.X), math.round(goal.Y))
        end,
        ["Camera"] = function(target, camera, cursor, dt)
            local goal = CFrame.lookAt(camera.CFrame.Position, target.point)
            camera.CFrame = camera.CFrame:Lerp(goal, share(dt))
        end,
        ["Body turn"] = function(target, camera, cursor, dt)
            local _, humanoid, root = Shared.rig()
            if not root then
                return
            end
            if not turned or turned.humanoid ~= humanoid then
                releaseBody()
                turned = { humanoid = humanoid, before = humanoid.AutoRotate }
            end
            humanoid.AutoRotate = false
            local flat = Vector3.new(target.point.X, root.Position.Y, target.point.Z)
            if (flat - root.Position).Magnitude > 0.5 then
                root.CFrame = root.CFrame:Lerp(CFrame.lookAt(root.Position, flat), share(dt))
            end
        end,
    }

    local function installHook()
        if hook.installed then
            return true
        end
        if hook.missing then
            return false
        end
        if typeof(hookmetamethod) ~= "function" or typeof(getnamecallmethod) ~= "function" or typeof(setnamecallmethod) ~= "function" then
            hook.missing = true
            Library:Notification("Your executor can't hook rays, pick another method.", 4, Color3.fromRGB(255, 80, 80))
            return false
        end
        hook.installed = true
        local wrap = if typeof(newcclosure) == "function" then newcclosure else function(callback)
            return callback
        end
        local mine = if typeof(checkcaller) == "function" then checkcaller else function()
            return false
        end
        local isMouse = Me:GetMouse()
        local system = setmetatable({}, { __mode = "k" })
        local function fromControls()
            local source = if typeof(getcallingscript) == "function" then getcallingscript() else nil
            if not source then
                return false
            end
            if system[source] == nil then
                local found = false
                local at = source
                while at do
                    local name = at.Name
                    if name == "PlayerModule" or name == "CameraModule" or name == "ControlModule" then
                        found = true
                        break
                    end
                    at = at.Parent
                end
                system[source] = found
            end
            return system[source]
        end
        local function redirect(origin, direction)
            local length = direction.Magnitude
            local want = hook.point - origin
            if length < 15 or want.Magnitude < 0.1 or direction.Unit:Dot(hook.look) < 0.5 then
                return nil
            end
            return want.Unit * length
        end
        local OLD_RAYS = { FindPartOnRay = true, FindPartOnRayWithIgnoreList = true, FindPartOnRayWithWhitelist = true }
        local SCREEN_RAYS = { ScreenPointToRay = true, ViewportPointToRay = true }

        local before
        before = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            if not (hook.on or hook.expand or hook.sends) or mine() then
                return before(self, ...)
            end
            local method = getnamecallmethod()
            if method == "FireServer" then
                local work = hook.sends and hook.sends[self]
                if work then
                    local sent = table.pack(...)
                    local ok, block = pcall(work, sent)
                    if ok and block == true then
                        return
                    end
                    setnamecallmethod(method)
                    return before(self, table.unpack(sent, 1, sent.n))
                end
            elseif method == "Raycast" and self == World then
                local origin, direction = ...
                if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" and not fromControls() then
                    local turnedTo = (hook.on and hook.raycast and redirect(origin, direction)) or (hook.expand and hook.expand(origin, direction))
                    if turnedTo then
                        setnamecallmethod(method)
                        return before(self, origin, turnedTo, select(3, ...))
                    end
                end
                setnamecallmethod(method)
            elseif OLD_RAYS[method] and self == World then
                local ray = ...
                if typeof(ray) == "Ray" and not fromControls() then
                    local turnedTo = (hook.on and hook.oldRays and redirect(ray.Origin, ray.Direction)) or (hook.expand and hook.expand(ray.Origin, ray.Direction))
                    if turnedTo then
                        setnamecallmethod(method)
                        return before(self, Ray.new(ray.Origin, turnedTo), select(2, ...))
                    end
                end
                setnamecallmethod(method)
            elseif hook.on and hook.screenRay and SCREEN_RAYS[method] and self == hook.camera then
                if not fromControls() then
                    return Ray.new(hook.eye, (hook.point - hook.eye).Unit)
                end
                setnamecallmethod(method)
            end
            return before(self, ...)
        end))

        local beforeIndex
        beforeIndex = hookmetamethod(game, "__index", wrap(function(self, key)
            if hook.on and hook.mouseHit and (key == "Hit" or key == "Target" or key == "UnitRay") and self == isMouse and not mine() then
                if key == "Target" then
                    return hook.part
                elseif key == "Hit" then
                    return CFrame.lookAt(hook.point, hook.point + hook.look)
                end
                return Ray.new(hook.eye, (hook.point - hook.eye).Unit)
            end
            return beforeIndex(self, key)
        end))
        return true
    end

    aim.install, aim.Hook = installHook, hook
    function aim.changed(method)
        if string.sub(method, 1, 6) == "Silent" and Library.Flags.Aim then
            installHook()
        end
    end

    local circle = Instance.new("Frame")
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.BackgroundTransparency = 1
    circle.Visible = false
    local round = Instance.new("UICorner")
    round.CornerRadius = UDim.new(1, 0)
    round.Parent = circle
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Parent = circle
    local gui = Instance.new("ScreenGui")
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    circle.Parent = gui
    gui.Parent = gethui()

    aim.friends = {}
    local function learnFriend(player)
        task.spawn(function()
            local ok, friend = pcall(Me.IsFriendsWith, Me, player.UserId)
            aim.friends[player.UserId] = ok and friend == true
        end)
    end
    for _, player in Players:GetPlayers() do
        if player ~= Me then
            learnFriend(player)
        end
    end
    Shared.connect(Players.PlayerAdded, learnFriend)

    local rolledAt, lucky = 0, true

    local function step(dt)
        local camera = World.CurrentCamera
        local cursor = Input:GetMouseLocation()
        circle.Visible = Library.Flags.Aim == true and flag("AimCircle", true) and flag("AimUseFov", true)
        if circle.Visible then
            local size = flag("AimFov", 150) * 2
            circle.Position = UDim2.fromOffset(cursor.X, cursor.Y)
            circle.Size = UDim2.fromOffset(size, size)
            local color = Library.Flags.AimCircleColor
            stroke.Color = aim.color or (type(color) == "table" and color.Color) or Color3.new(1, 1, 1)
        end
        hook.on = false
        if not camera or not Shared.active("Aim") then
            locked, carry = nil, Vector2.zero
            releaseBody()
            return
        end
        local target = find(camera, cursor)
        if not target then
            carry = Vector2.zero
            releaseBody()
            return
        end
        local method = flag("AimMethod", "Camera")
        if method ~= "Body turn" then
            releaseBody()
        end
        if string.sub(method, 1, 6) == "Silent" then
            if os.clock() - rolledAt > 0.1 then
                rolledAt = os.clock()
                lucky = math.random(100) <= flag("AimChance", 100)
            end
            if not lucky or not installHook() then
                return
            end
            local all = method == "Silent: All"
            hook.point, hook.part = target.point, target.part
            hook.camera, hook.eye, hook.look = camera, camera.CFrame.Position, camera.CFrame.LookVector
            hook.raycast = all or method == "Silent: Raycast"
            hook.oldRays = all or method == "Silent: Old rays"
            hook.mouseHit = all or method == "Silent: Mouse hit"
            hook.screenRay = all or method == "Silent: Screen ray"
            hook.on = true
        elseif not Library.WindowOpenState and APPLY[method] then
            APPLY[method](target, camera, cursor, dt)
        end
    end

    Run:BindToRenderStep("UniversalAim", Enum.RenderPriority.Camera.Value + 1, function(dt)
        local ok, problem = pcall(step, dt)
        if not ok then
            hook.on = false
            if aim.problem ~= problem then
                aim.problem = problem
                warn("[aim] " .. tostring(problem))
            end
        end
    end)

    table.insert(Shared.Cleanup, function()
        Run:UnbindFromRenderStep("UniversalAim")
        hook.on = false
        releaseBody()
        gui:Destroy()
    end)
    return aim
end)()

local Runner = (function()
    local runner = {}

    function runner.new(name, methods, default)
        local current = nil
        local self = {}

        function self.stop()
            local old = current
            current = nil
            if not old then
                return
            end
            if old.method.stop then
                pcall(old.method.stop, old)
            end
            for _, item in old.items do
                pcall(item.Destroy, item)
            end
            if old.stood and old.humanoid.Parent then
                old.humanoid.PlatformStand = false
            end
        end

        function self.step(dt)
            local character, humanoid, root = Shared.rig()
            local key = Shared.flag(name .. "Method", default)
            local method = methods[key]
            if not root or not method or not Shared.active(name) then
                self.stop()
                return
            end
            local seat = humanoid.SeatPart
            local body = seat and seat.AssemblyRootPart or root
            if current and (current.key ~= key or current.root ~= root or current.body ~= body) then
                self.stop()
            end
            if not current then
                current = { key = key, method = method, character = character, humanoid = humanoid, root = root, body = body, seat = seat, items = {}, at = os.clock() }
                function current.make(class, properties, parent)
                    local item = Instance.new(class)
                    for property, value in properties do
                        item[property] = value
                    end
                    item.Parent = parent or body
                    table.insert(current.items, item)
                    return item
                end
                if method.start then
                    method.start(current)
                end
            end
            method.step(current, dt)
        end

        local failed = nil
        Shared.connect(Shared.Run.Stepped, function(_, dt)
            local ok, problem = pcall(self.step, dt)
            if not ok then
                self.stop()
                if failed ~= problem then
                    failed = problem
                    warn("[" .. name .. "] " .. tostring(problem))
                end
            end
        end)
        table.insert(Shared.Cleanup, self.stop)
        return self
    end

    return runner
end)()

local Fly = (function()
    local World, Input = Shared.World, Shared.Input
    local flag = Shared.flag
    local ORDER = {
        "Velocity",
        "CFrame",
        "Linear velocity",
        "Body velocity",
        "Align position",
        "Vector force",
        "Swim",
        "Platform",
        "Jump pulse",
        "Teleport step",
    }

    local function wish(humanoid)
        local camera = World.CurrentCamera
        if Shared.typing() then
            return Vector3.zero, 0
        end
        local look, right = camera.CFrame.LookVector, camera.CFrame.RightVector
        if not flag("FlyPitch", true) then
            look = Vector3.new(look.X, 0, look.Z)
            look = if look.Magnitude > 0.01 then look.Unit else Vector3.zero
        end
        local function held(key)
            return if Input:IsKeyDown(key) then 1 else 0
        end
        local ahead = held(Enum.KeyCode.W) - held(Enum.KeyCode.S)
        local side = held(Enum.KeyCode.D) - held(Enum.KeyCode.A)
        local rise = held(Enum.KeyCode.Space) - held(Enum.KeyCode.LeftControl)
        local move = look * ahead + right * side
        if ahead == 0 and side == 0 and humanoid.MoveDirection.Magnitude > 0.05 then
            move = humanoid.MoveDirection
        end
        if move.Magnitude > 1 then
            move = move.Unit
        end
        return move, rise
    end

    local function speed(humanoid)
        local move, rise = wish(humanoid)
        return move * flag("FlySpeed", 60) + Vector3.yAxis * rise * flag("FlyRise", 50)
    end

    local function facing(me)
        local camera = World.CurrentCamera
        local look = camera.CFrame.LookVector
        local flat = Vector3.new(look.X, 0, look.Z)
        if flat.Magnitude < 0.01 then
            return me.body.CFrame.Rotation
        end
        return CFrame.lookAt(Vector3.zero, flat).Rotation
    end

    local function hang(me)
        if not me.seat then
            me.humanoid.PlatformStand = true
            me.stood = true
        end
    end

    local function face(me)
        me.body.CFrame = CFrame.new(me.body.Position) * facing(me)
        me.body.AssemblyAngularVelocity = Vector3.zero
    end

    local function joint(me)
        return me.make("Attachment", { Name = "RootAttach" })
    end

    local function steady(me, attachment)
        me.align = me.make("AlignOrientation", {
            Mode = Enum.OrientationAlignmentMode.OneAttachment,
            Attachment0 = attachment,
            MaxTorque = math.huge,
            Responsiveness = 60,
            CFrame = facing(me),
        })
    end

    local function rest(me)
        me.body.AssemblyLinearVelocity = Vector3.zero
        me.body.AssemblyAngularVelocity = Vector3.zero
    end

    local METHODS = {
        ["Velocity"] = {
            start = hang,
            step = function(me, dt)
                me.body.AssemblyLinearVelocity = speed(me.humanoid) + Vector3.yAxis * World.Gravity * dt
                face(me)
            end,
            stop = rest,
        },
        ["CFrame"] = {
            start = hang,
            step = function(me, dt)
                me.spot = (me.spot or me.body.Position) + speed(me.humanoid) * dt
                me.body.CFrame = CFrame.new(me.spot) * facing(me)
                rest(me)
            end,
            stop = rest,
        },
        ["Linear velocity"] = {
            start = function(me)
                hang(me)
                local attachment = joint(me)
                me.force = me.make("LinearVelocity", {
                    Attachment0 = attachment,
                    MaxForce = math.huge,
                    RelativeTo = Enum.ActuatorRelativeTo.World,
                    VectorVelocity = Vector3.zero,
                })
                steady(me, attachment)
            end,
            step = function(me)
                me.force.VectorVelocity = speed(me.humanoid)
                me.align.CFrame = facing(me)
            end,
            stop = rest,
        },
        ["Body velocity"] = {
            start = function(me)
                hang(me)
                local most = Vector3.one * 9e9
                me.force = me.make("BodyVelocity", { MaxForce = most, P = 9e4, Velocity = Vector3.zero })
                me.gyro = me.make("BodyGyro", { MaxTorque = most, P = 9e4, D = 500, CFrame = facing(me) })
            end,
            step = function(me)
                me.force.Velocity = speed(me.humanoid)
                me.gyro.CFrame = facing(me)
            end,
            stop = rest,
        },
        ["Align position"] = {
            start = function(me)
                hang(me)
                local attachment = joint(me)
                me.spot = me.body.Position
                me.force = me.make("AlignPosition", {
                    Mode = Enum.PositionAlignmentMode.OneAttachment,
                    Attachment0 = attachment,
                    ApplyAtCenterOfMass = true,
                    MaxForce = math.huge,
                    MaxVelocity = math.huge,
                    Responsiveness = 100,
                    Position = me.spot,
                })
                steady(me, attachment)
            end,
            step = function(me, dt)
                me.spot += speed(me.humanoid) * dt
                local gap = me.spot - me.body.Position
                if gap.Magnitude > 12 then
                    me.spot = me.body.Position + gap.Unit * 12
                end
                me.force.Position = me.spot
                me.align.CFrame = facing(me)
            end,
            stop = rest,
        },
        ["Vector force"] = {
            start = function(me)
                hang(me)
                local attachment = joint(me)
                me.force = me.make("VectorForce", {
                    Attachment0 = attachment,
                    ApplyAtCenterOfMass = true,
                    RelativeTo = Enum.ActuatorRelativeTo.World,
                    Force = Vector3.zero,
                })
                steady(me, attachment)
            end,
            step = function(me)
                local mass = me.body.AssemblyMass
                local change = speed(me.humanoid) - me.body.AssemblyLinearVelocity
                me.force.Force = (change * 10 + Vector3.yAxis * World.Gravity) * mass
                me.align.CFrame = facing(me)
            end,
            stop = rest,
        },
        ["Swim"] = {
            start = function(me)
                me.gravity = World.Gravity
                World.Gravity = 0
                me.swim = me.humanoid:GetStateEnabled(Enum.HumanoidStateType.Swimming)
                me.humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            end,
            step = function(me)
                me.humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
                me.body.AssemblyLinearVelocity = speed(me.humanoid)
            end,
            stop = function(me)
                World.Gravity = me.gravity
                me.humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, me.swim)
                me.humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
                rest(me)
            end,
        },
        ["Platform"] = {
            start = function(me)
                me.level = me.root.Position.Y
                me.drop = me.humanoid.HipHeight + me.root.Size.Y / 2
                if me.humanoid.RigType == Enum.HumanoidRigType.R6 then
                    me.drop = me.humanoid.HipHeight + me.root.Size.Y / 2 + 2
                end
                me.floor = me.make("Part", {
                    Anchored = true,
                    CanQuery = true,
                    CanTouch = false,
                    Transparency = 1,
                    Size = Vector3.new(12, 1, 12),
                }, World)
            end,
            step = function(me, dt)
                local move, rise = wish(me.humanoid)
                me.level += rise * flag("FlyRise", 50) * dt
                local at = me.body.Position
                me.floor.CFrame = CFrame.new(at.X, me.level - me.drop - 0.5, at.Z)
                if rise ~= 0 or math.abs(at.Y - me.level) > 1 then
                    me.body.CFrame += Vector3.yAxis * (me.level - at.Y)
                end
                local flat = Vector3.new(move.X, 0, move.Z)
                local velocity = if flat.Magnitude > 0.05 then flat.Unit * flag("FlySpeed", 60) else Vector3.zero
                me.body.AssemblyLinearVelocity = Vector3.new(velocity.X, 0, velocity.Z)
            end,
        },
        ["Jump pulse"] = {
            step = function(me)
                local move, rise = wish(me.humanoid)
                local velocity = me.body.AssemblyLinearVelocity
                local flat = Vector3.new(move.X, 0, move.Z) * flag("FlySpeed", 60)
                local up = velocity.Y
                me.level = me.level or me.body.Position.Y
                if rise ~= 0 then
                    me.level = me.body.Position.Y
                end
                if rise < 0 then
                    up = -flag("FlyRise", 50)
                elseif (rise > 0 and up < flag("FlyRise", 50) * 0.5) or (up < -5 and me.body.Position.Y < me.level) then
                    me.humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    up = if rise > 0 then flag("FlyRise", 50) else 25
                end
                me.body.AssemblyLinearVelocity = Vector3.new(flat.X, up, flat.Z)
            end,
        },
        ["Teleport step"] = {
            start = hang,
            step = function(me, dt)
                me.spot = me.spot or me.body.Position
                me.owed = (me.owed or Vector3.zero) + speed(me.humanoid) * dt
                me.wait = (me.wait or 0) + dt
                if me.wait >= 0.12 then
                    me.spot += me.owed
                    me.owed, me.wait = Vector3.zero, 0
                end
                me.body.CFrame = CFrame.new(me.spot) * facing(me)
                rest(me)
            end,
            stop = rest,
        },
    }

    Runner.new("Fly", METHODS, "Velocity")
    return { Methods = ORDER }
end)()

local Noclip = (function()
    local World = Shared.World
    local flag = Shared.flag
    local ORDER = {
        "Ghost position",
        "Slow pass-through",
        "Collision off",
        "Smart collision",
        "No-collision constraints",
        "Walls near you",
        "Wall ahead",
        "Blink",
        "Over roof",
        "Ghost state",
    }

    local function drop(me, part, field)
        local list = me[field]
        if list[part] == nil then
            list[part] = part.CanCollide
        end
        if part.CanCollide then
            part.CanCollide = false
        end
    end

    local function giveBack(me, field, keep)
        local list = me[field]
        if not list then
            return
        end
        for part, before in list do
            if not keep or not keep[part] then
                if part.Parent then
                    part.CanCollide = before
                end
                list[part] = nil
            end
        end
    end

    local function ownParts(me)
        local parts = {}
        for _, item in me.character:GetDescendants() do
            if item:IsA("BasePart") then
                table.insert(parts, item)
            end
        end
        if me.seat then
            for _, item in me.body:GetConnectedParts(true) do
                table.insert(parts, item)
            end
        end
        return parts
    end

    local function feet(me)
        local humanoid, root = me.humanoid, me.root
        local legs = if humanoid.RigType == Enum.HumanoidRigType.R6 then 2 else 0
        return root.Position.Y - root.Size.Y / 2 - humanoid.HipHeight - legs
    end

    local function isFloor(me, part)
        local half = part.Size / 2
        local frame = part.CFrame
        local tall = math.abs(frame.RightVector.Y) * half.X + math.abs(frame.UpVector.Y) * half.Y + math.abs(frame.LookVector.Y) * half.Z
        return part.Position.Y + tall < feet(me) + 0.6
    end

    local function solidNear(me, reach)
        local overlap = OverlapParams.new()
        overlap.FilterType = Enum.RaycastFilterType.Exclude
        overlap.FilterDescendantsInstances = { me.character, World.CurrentCamera }
        overlap.MaxParts = 200
        local found = {}
        for _, part in World:GetPartBoundsInBox(me.root.CFrame, Vector3.new(reach * 2, 7, reach * 2), overlap) do
            if not part:IsA("Terrain") and not isFloor(me, part) then
                table.insert(found, part)
            end
        end
        return found
    end

    local function heading(me)
        local move = me.humanoid.MoveDirection
        if move.Magnitude < 0.05 then
            local velocity = me.body.AssemblyLinearVelocity
            move = Vector3.new(velocity.X, 0, velocity.Z)
            if move.Magnitude < 2 then
                return nil
            end
        end
        return move.Unit
    end

    local function castParams(me, ignore)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.RespectCanCollide = true
        local list = { me.character, World.CurrentCamera }
        for part in ignore or {} do
            table.insert(list, part)
        end
        params.FilterDescendantsInstances = list
        return params
    end

    local function wallAhead(me, reach, ignore)
        local way = heading(me)
        if not way then
            return nil
        end
        local params = castParams(me, ignore)
        for _, height in { 0, 1.5, -1.5 } do
            local hit = World:Raycast(me.root.Position + Vector3.yAxis * height, way * reach, params)
            if hit and math.abs(hit.Normal.Y) < 0.7 then
                return hit, way
            end
        end
        return nil, way
    end

    local function wayOut(me)
        local hit, way = wallAhead(me, 2.5)
        if not hit then
            return nil
        end
        local overlap = OverlapParams.new()
        overlap.FilterType = Enum.RaycastFilterType.Exclude
        overlap.FilterDescendantsInstances = { me.character, World.CurrentCamera }
        overlap.RespectCanCollide = true
        for gone = 3, flag("NoclipThick", 15) + 3 do
            local spot = me.root.Position + way * gone
            if #World:GetPartBoundsInBox(CFrame.lookAlong(spot, way), Vector3.new(2, 3.5, 1.2), overlap) == 0 then
                return gone, way
            end
        end
        return nil
    end

    local function dropOwn(me)
        for _, part in ownParts(me) do
            drop(me, part, "own")
        end
    end

    local function clearPath(me, from, to)
        local way = to - from
        if way.Magnitude < 0.1 then
            return true
        end
        return World:Raycast(from, way, castParams(me)) == nil
    end

    local function roofLift(me, from, to)
        local top = from.Y
        for _, spot in { from, to, (from + to) / 2 } do
            local hit = World:Raycast(spot + Vector3.yAxis * 120, Vector3.yAxis * -120, castParams(me))
            if hit then
                top = math.max(top, hit.Position.Y)
            end
        end
        return math.max(14, top - from.Y + 5)
    end

    local function slide(me, dt)
        local glide = me.glide
        if not glide then
            giveBack(me, "own")
            local gone, way = wayOut(me)
            if not gone then
                return false
            end
            glide = { from = me.body.Position, way = way, length = gone, done = 0 }
            me.glide = glide
        end
        dropOwn(me)
        local push = me.humanoid.MoveDirection:Dot(glide.way)
        local side = if push < -0.3 then -1 else 1
        glide.done += side * flag("NoclipGlide", 4) * dt
        local spot = glide.from + glide.way * math.clamp(glide.done, 0, glide.length)
        me.body.CFrame = CFrame.new(spot) * me.body.CFrame.Rotation
        me.body.AssemblyLinearVelocity = Vector3.zero
        me.body.AssemblyAngularVelocity = Vector3.zero
        if glide.done >= glide.length or glide.done <= 0 then
            me.glide = nil
        end
        return true
    end

    local function land(me)
        giveBack(me, "own")
        local glide = me.glide
        if glide and me.body.Parent then
            local spot = if glide.done * 2 >= glide.length then glide.from + glide.way * glide.length else glide.from
            me.body.CFrame = CFrame.new(spot) * me.body.CFrame.Rotation
        end
    end

    local METHODS = {
        ["Collision off"] = {
            start = function(me)
                me.own = {}
            end,
            step = dropOwn,
            stop = function(me)
                giveBack(me, "own")
            end,
        },
        ["Smart collision"] = {
            start = function(me)
                me.own, me.hold = {}, 0
            end,
            step = function(me)
                local inside = false
                for _, part in solidNear(me, 1.2) do
                    if part.CanCollide then
                        inside = true
                        break
                    end
                end
                if inside or wallAhead(me, flag("NoclipReach", 4)) then
                    me.hold = os.clock() + 0.15
                end
                if os.clock() < me.hold then
                    dropOwn(me)
                else
                    giveBack(me, "own")
                end
            end,
            stop = function(me)
                giveBack(me, "own")
            end,
        },
        ["No-collision constraints"] = {
            start = function(me)
                me.pairs = {}
                me.limbs = {}
                for _, part in ownParts(me) do
                    if part.CanCollide then
                        table.insert(me.limbs, part)
                    end
                end
            end,
            step = function(me)
                local now = os.clock()
                for _, part in solidNear(me, flag("NoclipReach", 4) + 2) do
                    local set = me.pairs[part]
                    if not set and part.CanCollide then
                        set = { list = {} }
                        me.pairs[part] = set
                        for _, limb in me.limbs do
                            if limb.Parent then
                                local link = Instance.new("NoCollisionConstraint")
                                link.Part0, link.Part1 = limb, part
                                link.Parent = limb
                                table.insert(set.list, link)
                            end
                        end
                    end
                    if set then
                        set.at = now
                    end
                end
                for part, set in me.pairs do
                    if now - set.at > 0.5 then
                        for _, link in set.list do
                            link:Destroy()
                        end
                        me.pairs[part] = nil
                    end
                end
            end,
            stop = function(me)
                for _, set in me.pairs do
                    for _, link in set.list do
                        link:Destroy()
                    end
                end
            end,
        },
        ["Walls near you"] = {
            start = function(me)
                me.walls = {}
            end,
            step = function(me)
                local keep = {}
                for _, part in solidNear(me, flag("NoclipReach", 4) + 1) do
                    if part.CanCollide or me.walls[part] ~= nil then
                        keep[part] = true
                        drop(me, part, "walls")
                    end
                end
                giveBack(me, "walls", keep)
            end,
            stop = function(me)
                giveBack(me, "walls")
            end,
        },
        ["Wall ahead"] = {
            start = function(me)
                me.walls = {}
            end,
            step = function(me)
                for _ = 1, 4 do
                    local hit = wallAhead(me, flag("NoclipReach", 4), me.walls)
                    if not hit or hit.Instance:IsA("Terrain") then
                        break
                    end
                    drop(me, hit.Instance, "walls")
                end
                local keep = {}
                for _, part in solidNear(me, flag("NoclipReach", 4) + 2) do
                    keep[part] = true
                end
                giveBack(me, "walls", keep)
            end,
            stop = function(me)
                giveBack(me, "walls")
            end,
        },
        ["Over roof"] = {
            start = function(me)
                me.own = {}
            end,
            step = function(me, dt)
                local trip = me.trip
                if not trip then
                    giveBack(me, "own")
                    if os.clock() < (me.next or 0) then
                        return
                    end
                    local gone, way = wayOut(me)
                    if not gone then
                        return
                    end
                    local from = me.body.Position
                    local to = from + way * gone
                    local lift = Vector3.yAxis * roofLift(me, from, to)
                    trip = { spots = { from + lift, to + lift, to }, at = 1, time = 0, from = from }
                    me.trip = trip
                elseif (me.body.Position - trip.spots[trip.at]).Magnitude > 3 then
                    me.trip = nil
                    me.next = os.clock() + 1
                    giveBack(me, "own")
                    return
                end
                dropOwn(me)
                trip.time += dt
                if trip.time > flag("NoclipRoof", 0.8) then
                    trip.time = 0
                    trip.at += 1
                end
                me.body.CFrame = CFrame.new(trip.spots[math.min(trip.at, 3)]) * me.body.CFrame.Rotation
                me.body.AssemblyLinearVelocity = Vector3.zero
                me.body.AssemblyAngularVelocity = Vector3.zero
                if trip.at > 3 then
                    me.trip = nil
                    me.next = os.clock() + 0.5
                end
            end,
            stop = function(me)
                giveBack(me, "own")
                local trip = me.trip
                if trip and me.body.Parent then
                    local rest = if trip.at == 1 then trip.from else trip.spots[3]
                    me.body.CFrame = CFrame.new(rest) * me.body.CFrame.Rotation
                    me.body.AssemblyLinearVelocity = Vector3.zero
                end
            end,
        },
        ["Slow pass-through"] = {
            start = function(me)
                me.own = {}
            end,
            step = function(me, dt)
                slide(me, dt)
            end,
            stop = land,
        },
        ["Ghost position"] = {
            start = function(me)
                me.own = {}
            end,
            step = function(me, dt)
                local stand = me.body.CFrame
                if slide(me, dt) then
                    if not me.held then
                        me.held = stand
                        Shared.Held = stand
                    end
                elseif me.held and clearPath(me, me.held.Position, me.root.Position) then
                    me.held = nil
                    Shared.Held = nil
                end
            end,
            stop = function(me)
                giveBack(me, "own")
                if me.held then
                    if me.body.Parent then
                        me.body.CFrame = me.held
                        me.body.AssemblyLinearVelocity = Vector3.zero
                    end
                    Shared.Held = nil
                end
            end,
        },
        ["Blink"] = {
            step = function(me)
                if os.clock() < (me.next or 0) then
                    return
                end
                local gone, way = wayOut(me)
                if gone then
                    me.body.CFrame += way * gone
                    me.next = os.clock() + 0.25
                end
            end,
        },
        ["Ghost state"] = {
            step = function(me)
                me.humanoid:ChangeState(Enum.HumanoidStateType.StrafingNoPhysics)
            end,
            stop = function(me)
                me.humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end,
        },
    }

    Runner.new("Noclip", METHODS, "Ghost position")
    return { Methods = ORDER }
end)()

local Hitbox = (function()
    local Players, World, Me = Shared.Players, Shared.World, Shared.Me
    local flag = Shared.flag
    local ORDER = {
        "Resize part",
        "Resize every part",
        "Fake part",
        "Ray redirect",
        "Pull to you",
        "Touch",
        "Tool reach",
    }
    local NAMES = {
        Head = { "Head" },
        Torso = { "UpperTorso", "Torso" },
        Root = { "HumanoidRootPart" },
    }
    local FIELDS = { "Size", "Transparency", "CanCollide", "Massless" }
    local hook = Aim.Hook
    local edits, fakes, pulled = {}, {}, {}
    local nextScan, nextTouch, running = 0, 0, nil

    local function targets()
        local list = {}
        local _, _, mine = Shared.rig()
        local range = flag("HitRange", 1000)
        for _, player in Players:GetPlayers() do
            local character = player.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local mate = flag("HitTeam", true) and player.Team ~= nil and player.Team == Me.Team
            if player ~= Me and root and humanoid and humanoid.Health > 0 and not mate then
                local held = pulled[root]
                local place = (held and held.real or root.CFrame).Position
                if not mine or (place - mine.Position).Magnitude <= range then
                    local part = root
                    for _, name in NAMES[flag("HitPart", "Head")] or NAMES.Head do
                        part = character:FindFirstChild(name) or part
                    end
                    table.insert(list, { character = character, root = root, part = part })
                end
            end
        end
        return list
    end

    local function put(part, field, value)
        if part[field] ~= value then
            part[field] = value
        end
    end

    local function grow(part, size, alpha)
        if not edits[part] then
            local before = {}
            for _, field in FIELDS do
                before[field] = part[field]
            end
            edits[part] = before
        end
        put(part, "Size", size)
        put(part, "CanCollide", false)
        put(part, "Massless", true)
        if alpha then
            put(part, "Transparency", alpha)
        end
    end

    local function restore(keep)
        for part, before in edits do
            if not keep or not keep[part] then
                if part.Parent then
                    for _, field in FIELDS do
                        put(part, field, before[field])
                    end
                end
                edits[part] = nil
            end
        end
        for part, fake in fakes do
            if not keep or not keep[part] then
                fake:Destroy()
                fakes[part] = nil
            end
        end
        for root, info in pulled do
            if not keep or not keep[root] then
                if root.Parent then
                    root.CFrame = info.real
                end
                pulled[root] = nil
            end
        end
    end

    local function tool()
        local character = Me.Character
        local held = character and character:FindFirstChildOfClass("Tool")
        if not held then
            return nil
        end
        local handle = held:FindFirstChild("Handle")
        if handle and handle:IsA("BasePart") then
            return handle
        end
        return held:FindFirstChildWhichIsA("BasePart")
    end

    local function widen(origin, direction)
        local length = direction.Magnitude
        if length < 5 then
            return nil
        end
        local unit, radius = direction.Unit, hook.radius
        local best, bestAlong = nil, math.huge
        for _, spot in hook.spots do
            local away = spot - origin
            local along = away:Dot(unit)
            if along > 0 and along < length + radius and along < bestAlong and (away - unit * along).Magnitude <= radius then
                best, bestAlong = away, along
            end
        end
        return best and best.Unit * length
    end

    local METHODS = {
        ["Resize part"] = function(list, size, alpha, keep)
            for _, target in list do
                keep[target.part] = true
                grow(target.part, Vector3.one * size, alpha)
            end
        end,
        ["Resize every part"] = function(list, size, alpha, keep)
            for _, target in list do
                for _, part in target.character:GetChildren() do
                    if part:IsA("BasePart") then
                        keep[part] = true
                        local shown = if part.Name == "HumanoidRootPart" then nil else alpha
                        grow(part, Vector3.one * size, shown)
                    end
                end
            end
        end,
        ["Fake part"] = function(list, size, alpha, keep)
            for _, target in list do
                local part = target.part
                keep[part] = true
                local fake = fakes[part]
                if not fake or fake.Parent ~= target.character then
                    if fake then
                        fake:Destroy()
                    end
                    fake = Instance.new("Part")
                    fake.Name = part.Name
                    fake.Anchored = true
                    fake.CanCollide = false
                    fake.Massless = true
                    fake.Material = Enum.Material.ForceField
                    fake.Color = Color3.fromRGB(152, 188, 255)
                    fake.Parent = target.character
                    fakes[part] = fake
                end
                put(fake, "Size", Vector3.one * size)
                put(fake, "Transparency", alpha)
                fake.CFrame = part.CFrame
            end
        end,
        ["Ray redirect"] = function(list, size)
            if not Aim.install() then
                return
            end
            local spots = {}
            for _, target in list do
                table.insert(spots, target.part.Position)
            end
            hook.spots, hook.radius, hook.expand = spots, size / 2, widen
        end,
        ["Pull to you"] = function(list, size, alpha, keep)
            local _, _, mine = Shared.rig()
            local camera = World.CurrentCamera
            if not mine or not camera then
                return
            end
            local look = camera.CFrame.LookVector
            local spot = CFrame.lookAlong(mine.Position + look * (flag("HitPull", 10)), -look)
            for _, target in list do
                local root = target.root
                local info = pulled[root]
                if not info then
                    info = { real = root.CFrame }
                    pulled[root] = info
                elseif (root.Position - info.sent).Magnitude > 0.05 then
                    info.real = root.CFrame
                end
                keep[root] = true
                root.CFrame = spot
                info.sent = root.Position
            end
        end,
        ["Touch"] = function(list, size)
            local now = os.clock()
            if now < nextTouch or typeof(firetouchinterest) ~= "function" then
                return
            end
            nextTouch = now + 0.1
            local handle = tool()
            if not handle then
                return
            end
            for _, target in list do
                if (target.part.Position - handle.Position).Magnitude <= size then
                    firetouchinterest(handle, target.part, 0)
                    firetouchinterest(handle, target.part, 1)
                end
            end
        end,
        ["Tool reach"] = function(list, size, alpha, keep)
            local handle = tool()
            if handle then
                keep[handle] = true
                grow(handle, Vector3.one * size, alpha)
            end
        end,
    }

    local function stop()
        hook.expand = nil
        restore()
        running = nil
    end

    local list = {}
    local function step()
        local key = flag("HitMethod", ORDER[1])
        local method = METHODS[key]
        if not method or not Shared.active("Hit") then
            if running then
                stop()
            end
            return
        end
        if running ~= key then
            stop()
            running, nextScan = key, 0
        end
        local now = os.clock()
        if now >= nextScan then
            nextScan = now + 0.2
            list = targets()
        end
        local keep = {}
        method(list, flag("HitSize", 6), flag("HitAlpha", 70) / 100, keep)
        restore(keep)
    end

    local failed = nil
    Shared.connect(Shared.Run.Stepped, function()
        local ok, problem = pcall(step)
        if not ok then
            pcall(stop)
            if failed ~= problem then
                failed = problem
                warn("[hitbox] " .. tostring(problem))
            end
        end
    end)
    table.insert(Shared.Cleanup, stop)

    ESP.SizeHook = function(part)
        local before = edits[part]
        if before then
            return before.Size
        end
        for _, fake in fakes do
            if fake == part then
                return Vector3.zero
            end
        end
        return nil
    end
    return { Methods = ORDER }
end)()

local Speed = (function()
    local World = Shared.World
    local flag = Shared.flag
    local ORDER = { "Velocity", "CFrame", "WalkSpeed", "Linear velocity", "Burst steps", "Bunny hop" }

    local function heading(me)
        local move = me.humanoid.MoveDirection
        if move.Magnitude < 0.05 or me.seat or Shared.active("Fly") then
            return nil
        end
        return Vector3.new(move.X, 0, move.Z).Unit
    end

    local function push(me, way)
        local velocity = me.body.AssemblyLinearVelocity
        local fast = way * flag("SpeedValue", 50)
        me.body.AssemblyLinearVelocity = Vector3.new(fast.X, velocity.Y, fast.Z)
    end

    local function shift(me, way, distance)
        if distance <= 0 then
            return
        end
        if not Shared.active("Noclip") then
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.RespectCanCollide = true
            params.FilterDescendantsInstances = { me.character, World.CurrentCamera }
            local hit = World:Raycast(me.root.Position, way * (distance + 1.2), params)
            if hit then
                distance = math.max(0, (hit.Position - me.root.Position).Magnitude - 1.2)
            end
        end
        me.body.CFrame += way * distance
    end

    local METHODS = {
        ["Velocity"] = {
            step = function(me)
                local way = heading(me)
                if way then
                    push(me, way)
                end
            end,
        },
        ["CFrame"] = {
            step = function(me, dt)
                local way = heading(me)
                if way then
                    shift(me, way, (flag("SpeedValue", 50) - me.humanoid.WalkSpeed) * dt)
                end
            end,
        },
        ["WalkSpeed"] = {
            step = function(me)
                if me.humanoid.WalkSpeed ~= me.sent then
                    me.before = me.humanoid.WalkSpeed
                end
                me.sent = flag("SpeedValue", 50)
                me.humanoid.WalkSpeed = me.sent
            end,
            stop = function(me)
                if me.before and me.humanoid.WalkSpeed == me.sent then
                    me.humanoid.WalkSpeed = me.before
                end
            end,
        },
        ["Linear velocity"] = {
            start = function(me)
                me.force = me.make("LinearVelocity", {
                    Attachment0 = me.make("Attachment", {}),
                    MaxForce = 1e6,
                    RelativeTo = Enum.ActuatorRelativeTo.World,
                    VelocityConstraintMode = Enum.VelocityConstraintMode.Plane,
                    PrimaryTangentAxis = Vector3.xAxis,
                    SecondaryTangentAxis = Vector3.zAxis,
                    Enabled = false,
                })
            end,
            step = function(me)
                local way = heading(me)
                me.force.Enabled = way ~= nil
                if way then
                    local fast = way * flag("SpeedValue", 50)
                    me.force.PlaneVelocity = Vector2.new(fast.X, fast.Z)
                end
            end,
        },
        ["Burst steps"] = {
            step = function(me, dt)
                local way = heading(me)
                me.wait = (me.wait or 0) + dt
                if me.wait >= 0.15 then
                    if way then
                        shift(me, way, (flag("SpeedValue", 50) - me.humanoid.WalkSpeed) * me.wait)
                    end
                    me.wait = 0
                end
            end,
        },
        ["Bunny hop"] = {
            step = function(me)
                local way = heading(me)
                if way then
                    if me.humanoid.FloorMaterial ~= Enum.Material.Air then
                        me.humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                    push(me, way)
                end
            end,
        },
    }

    Runner.new("Speed", METHODS, "Velocity")
    return { Methods = ORDER }
end)()

local AntiAim = (function()
    local Run, World = Shared.Run, Shared.World
    local flag = Shared.flag
    local real, fake, speed, hold, side = nil, nil, nil, 0, false

    local function restore()
        local back, sent = real, fake
        real = nil
        if not back then
            return
        end
        local _, _, root = Shared.rig()
        if not root then
            return
        end
        if (root.Position - sent.Position).Magnitude > 6 then
            hold = os.clock() + 0.6
            return
        end
        root.CFrame = back
        if speed then
            root.AssemblyLinearVelocity = speed
        end
    end

    local function send()
        if real then
            restore()
        end
        local under, turned, held = Shared.active("Under"), Shared.active("Yaw"), Shared.Held
        local _, humanoid, root = Shared.rig()
        if not (under or turned or held) or os.clock() < hold then
            return
        end
        if not root or humanoid.SeatPart then
            return
        end
        local now = root.CFrame
        local pose = now
        if turned then
            local look = World.CurrentCamera.CFrame.LookVector
            local yaw = math.atan2(-look.X, -look.Z)
            local mode = flag("YawMode", "Spin")
            if mode == "Backward" then
                yaw += math.pi
            elseif mode == "Spin" then
                yaw = math.rad((os.clock() * flag("YawSpin", 720)) % 360)
            else
                side = not side
                local swing = if side then flag("YawJitter", 60) else -flag("YawJitter", 60)
                yaw += math.pi + math.rad(swing)
            end
            pose = CFrame.new(now.Position) * CFrame.Angles(0, yaw, 0)
        end
        if under then
            local kind = flag("UnderPose", "Standing")
            pose = CFrame.new(now.Position - Vector3.new(0, flag("UnderDepth", 3.5), 0)) * pose.Rotation * CFrame.Angles(0, math.rad(flag("UnderTurn", 0)), 0)
            if kind == "Face down" then
                pose *= CFrame.Angles(math.rad(-90), 0, 0)
            elseif kind == "On back" then
                pose *= CFrame.Angles(math.rad(90), 0, 0)
            elseif kind == "On side" then
                pose *= CFrame.Angles(0, 0, math.rad(90))
            elseif kind == "Custom" then
                pose *= CFrame.Angles(math.rad(flag("UnderTilt", -90)), 0, 0)
            end
        end
        speed = nil
        if held then
            pose = CFrame.new(held.Position) * now.Rotation
            speed = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.zero
        end
        real, fake = now, pose
        root.CFrame = pose
    end

    local failed = nil
    local function safe(work)
        return function()
            local ok, problem = pcall(work)
            if not ok and failed ~= problem then
                failed = problem
                warn("[anti-aim] " .. tostring(problem))
            end
        end
    end
    Run:BindToRenderStep("UniversalAntiAim", Enum.RenderPriority.First.Value, safe(restore))
    Shared.connect(Run.Heartbeat, safe(send))
    table.insert(Shared.Cleanup, function()
        Run:UnbindFromRenderStep("UniversalAntiAim")
        pcall(restore)
        hold = math.huge
    end)
    return { Poses = { "Standing", "Face down", "On back", "On side", "Custom" }, Yaws = { "Spin", "Backward", "Jitter" } }
end)()

local Esp = (function()
    local flag = Shared.flag
    local view = {}
    local colors = {
        Box = Color3.new(1, 1, 1),
        Name = Color3.new(1, 1, 1),
        Fill = Color3.fromRGB(152, 188, 255),
        Fill2 = Color3.fromRGB(255, 255, 255),
        High = Color3.fromRGB(90, 255, 90),
        Low = Color3.fromRGB(255, 60, 60),
        Chams = Color3.fromRGB(152, 188, 255),
        Outline = Color3.new(1, 1, 1),
        Seen = Color3.fromRGB(90, 255, 140),
        Arrow = Color3.fromRGB(152, 188, 255),
        Skeleton = Color3.new(1, 1, 1),
    }

    function view.sync()
        local c = ESP:GetConfig()
        local on = flag("Esp", false) == true
        local function shown(name)
            return on and flag(name, false) == true
        end
        local function style(slot, size, color)
            return { Slot = slot, Size = size, Font = "Smallest Pixel-7", Color = color }
        end
        local size = flag("EspText", 9)
        ESP.Style = {
            Name = style("Top", size, colors.Name),
            Distance = style("Bottom", size, colors.Name),
            Weapon = style("Bottom", size, colors.Name),
            Visible = style("Right", size, colors.Name),
            Flags = style("Right", size, colors.Name),
            Team = style("Right", size, colors.Name),
            Friend = style("Right", size, Color3.fromRGB(110, 220, 120)),
        }
        c.Keybind.Enabled = false
        c.LocalPlayer = false
        c.Enabled = on
        c.Boxes = shown("EspBox")
        c.BoxType = flag("EspBoxType", "Normal")
        c.BoxColor = colors.Box
        c.BoxFill.Enabled = shown("EspFill")
        c.BoxFill.Gradient.Color1 = colors.Fill
        c.BoxFill.Gradient.Color2 = colors.Fill:Lerp(colors.Fill2, 0.5)
        c.BoxFill.Gradient.Color3 = colors.Fill2
        c.HealthBar.Gradient.Color1 = colors.High
        c.HealthBar.Gradient.Color2 = colors.High:Lerp(colors.Low, 0.5)
        c.HealthBar.Gradient.Color3 = colors.Low
        c.Names = shown("EspName")
        c.HealthBar.Enabled = shown("EspHealth")
        c.Distance.Enabled = shown("EspDistance")
        c.Weapon.Enabled = shown("EspTool")
        c.TeamIndicator.Enabled = shown("EspTeamName")
        c.FriendlyIndicator.Enabled = shown("EspFriend")
        c.Flags.Enabled = false
        c.Skeleton.Enabled = shown("EspSkeleton")
        c.Skeleton.Color = colors.Skeleton
        c.OffScreenArrows.Enabled = shown("EspArrow")
        c.OffScreenArrows.Color = colors.Arrow
        c.OffScreenArrows.Names.Enabled = false
        c.OffScreenArrows.Distance.Enabled = false
        c.Chams.Enabled = shown("EspChams")
        local kind = flag("EspChamsType", "Highlight")
        c.Chams.Type = if kind == "Boxes" then "Adornment" elseif kind == "Mesh" then "MeshChams" else "Highlight"
        local see, walls = flag("EspSeen", false) == true, flag("EspWalls", true) == true
        c.Chams.VisibleColorEnabled = see
        c.Chams.VisibleColor = colors.Seen
        for _, name in { "Highlight", "MeshChams" } do
            local look = c.Chams[name]
            look.FillColor, look.OutlineColor = colors.Chams, colors.Outline
            look.FillTransparency = flag("EspFillAlpha", 60) / 100
            look.OutlineTransparency = flag("EspLineAlpha", 0) / 100
            look.VisibleCheck = not walls
        end
        c.Chams.Adornment.Color = colors.Chams
        c.Chams.Adornment.VisibleColor = colors.Seen
        c.Chams.Adornment.VisibleCheck = see
        c.Chams.Adornment.AlwaysOnTop = walls
        c.Chams.Adornment.Transparency = flag("EspFillAlpha", 60) / 100
        c.MaxDistance = flag("EspRange", 2000)
    end

    function view.color(name)
        return function(value)
            if typeof(value) == "Color3" then
                colors[name] = value
                view.sync()
            end
        end
    end
    view.colors = colors

    ESP.PlayerFilter = function(player)
        return not (flag("EspTeam", false) and player.Team ~= nil and player.Team == Shared.Me.Team)
    end
    table.insert(Shared.Cleanup, function()
        ESP:Unload()
    end)
    return view
end)()

local Watermark = Library:Watermark({ Name = "OGUHAXX" })
Watermark:SetDynamicTextProvider(function(Fps)
    return string.format("OGUHAXX | %dfps | %s", Fps, os.date("%X"))
end)
local KeybindList = Library:KeybindList({ Name = "Keybinds" })
Library:RegisterSettingsWidget({
    Name = "Watermark",
    Default = true,
    Callback = function(value)
        Watermark:SetVisibility(value)
    end,
})
Library:RegisterSettingsWidget({
    Name = "Keybind List",
    Default = true,
    Callback = function(value)
        KeybindList:SetVisibility(value)
    end,
})

local Window = Library:Window({ Title = "OGUHAXX", ButtonName = "Main UI" })

local Preview = Library:ESPPreview({ Name = "OGUHAXX | ESP preview" })

;(function()
    local flag, Me = Shared.flag, Shared.Me
    local viewport = Library.Holder.Instance:FindFirstChildWhichIsA("ViewportFrame", true)
    local canvas = viewport and viewport.Parent
    if not canvas then
        return
    end
    local BONES = {
        { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
        { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
        { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
        { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
        { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
        { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" }, { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
    }
    local BODY = {}
    for _, bone in BONES do
        BODY[bone[1]], BODY[bone[2]] = true, true
    end
    local black = Color3.new(0, 0, 0)
    local HEALTH = 0.75

    local function frame(color)
        local item = Instance.new("Frame")
        item.BorderSizePixel = 0
        item.BackgroundColor3 = color or Color3.new(1, 1, 1)
        item.Visible = false
        item.Parent = canvas
        return item
    end

    local function label(anchor)
        local item = Instance.new("TextLabel")
        item.BackgroundTransparency = 1
        item.FontFace = Library.Font
        item.Size = UDim2.fromOffset(0, 0)
        item.AutomaticSize = Enum.AutomaticSize.XY
        item.AnchorPoint = anchor
        item.Visible = false
        local edge = Instance.new("UIStroke")
        edge.LineJoinMode = Enum.LineJoinMode.Miter
        edge.Parent = item
        item.Parent = canvas
        return item
    end

    local fill = frame()
    fill.BackgroundTransparency = 0.85
    local fade = Instance.new("UIGradient")
    fade.Rotation = 90
    fade.Parent = fill
    local shades, edges = {}, {}
    for index = 1, 8 do
        shades[index] = frame(black)
    end
    for index = 1, 8 do
        edges[index] = frame()
    end
    local barBack, bar = frame(black), frame()
    local bones = {}
    for index = 1, #BONES do
        bones[index] = frame()
        bones[index].AnchorPoint = Vector2.new(0.5, 0.5)
    end
    local nameText = label(Vector2.new(0.5, 1))
    local farText, toolText = label(Vector2.new(0.5, 0)), label(Vector2.new(0.5, 0))
    local teamText, friendText = label(Vector2.new(0, 0)), label(Vector2.new(0, 0))

    local function place(item, x, y, wide, tall)
        item.Position = UDim2.fromOffset(math.round(x), math.round(y))
        item.Size = UDim2.fromOffset(math.round(wide), math.round(tall))
        item.Visible = true
    end

    local function hideAll(list)
        for _, item in list do
            item.Visible = false
        end
    end

    local function write(item, on, text, x, y, color)
        item.Visible = on
        if on then
            item.Text = text
            item.TextSize = flag("EspText", 9)
            item.TextColor3 = color
            item.Position = UDim2.fromOffset(math.round(x), math.round(y))
        end
    end

    local function draw()
        local character = Me.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        local size = canvas.AbsoluteSize
        local eye = CFrame.lookAt((root.CFrame * CFrame.new(0, 2.5, -8.5)).Position, root.Position)
        local scale = size.Y / 2 / math.tan(math.rad(35))
        local function project(point)
            local seen = eye:PointToObjectSpace(point)
            local depth = math.max(-seen.Z, 0.1)
            return size.X / 2 + seen.X / depth * scale, size.Y / 2 - seen.Y / depth * scale
        end
        local left, top, right, bottom = math.huge, math.huge, -math.huge, -math.huge
        for _, part in character:GetChildren() do
            if part:IsA("BasePart") and BODY[part.Name] then
                local half = part.Size / 2
                for _, x in { -1, 1 } do
                    for _, y in { -1, 1 } do
                        for _, z in { -1, 1 } do
                            local px, py = project(part.CFrame:PointToWorldSpace(Vector3.new(half.X * x, half.Y * y, half.Z * z)))
                            left, top = math.min(left, px), math.min(top, py)
                            right, bottom = math.max(right, px), math.max(bottom, py)
                        end
                    end
                end
            end
        end
        if left == math.huge then
            return
        end
        left, top, right, bottom = math.round(left - 2), math.round(top - 2), math.round(right + 2), math.round(bottom + 2)
        local wide, tall = right - left, bottom - top
        local middle = left + wide / 2

        hideAll(shades)
        hideAll(edges)
        if flag("EspBox", true) then
            local lines
            if flag("EspBoxType", "Normal") == "Corner" then
                local x, y = wide * 0.25, tall * 0.2
                lines = {
                    { left, top, x, 1 }, { left, top, 1, y }, { right - x, top, x, 1 }, { right - 1, top, 1, y },
                    { left, bottom - 1, x, 1 }, { left, bottom - y, 1, y }, { right - x, bottom - 1, x, 1 }, { right - 1, bottom - y, 1, y },
                }
            else
                lines = { { left, top, wide, 1 }, { left, bottom - 1, wide, 1 }, { left, top, 1, tall }, { right - 1, top, 1, tall } }
            end
            for index, line in lines do
                place(shades[index], line[1] - 1, line[2] - 1, line[3] + 2, line[4] + 2)
                place(edges[index], line[1], line[2], line[3], line[4])
                edges[index].BackgroundColor3 = Esp.colors.Box
            end
        end
        fill.Visible = false
        if flag("EspFill", false) then
            place(fill, left, top, wide, tall)
            fade.Color = ColorSequence.new(Esp.colors.Fill, Esp.colors.Fill2)
        end

        local health = flag("EspHealth", true) == true
        barBack.Visible, bar.Visible = health, health
        if health then
            place(barBack, left - 7, top - 1, 4, tall + 2)
            place(bar, left - 6, bottom - tall * HEALTH, 2, tall * HEALTH)
            bar.BackgroundColor3 = Esp.colors.Low:Lerp(Esp.colors.High, HEALTH)
        end

        local color, line = Esp.colors.Name, flag("EspText", 9) + 2
        write(nameText, flag("EspName", true), "OGUHAXX", middle, top - 3, color)
        local below = bottom + 3
        write(farText, flag("EspDistance", true), "25m", middle, below, color)
        if farText.Visible then
            below += line
        end
        write(toolText, flag("EspTool", false), "Tool", middle, below, color)
        write(teamText, flag("EspTeamName", false), "Team", right + 4, top, color)
        local beside = if teamText.Visible then top + line else top
        write(friendText, flag("EspFriend", false), "Friend", right + 4, beside, Color3.fromRGB(110, 220, 120))

        for index, bone in BONES do
            local item = bones[index]
            local from, to = character:FindFirstChild(bone[1]), character:FindFirstChild(bone[2])
            item.Visible = false
            if flag("EspSkeleton", false) and from and to then
                local ax, ay = project(from.Position)
                local bx, by = project(to.Position)
                local length = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
                place(item, (ax + bx) / 2, (ay + by) / 2, length, 1)
                item.Rotation = math.deg(math.atan2(by - ay, bx - ax))
                item.BackgroundColor3 = Esp.colors.Skeleton
            end
        end
        viewport.ImageColor3 = if flag("EspChams", false) then Esp.colors.Chams else Color3.new(1, 1, 1)
    end

    local broken = false
    Shared.connect(Shared.Run.RenderStepped, function()
        if broken or not Library.WindowOpenState or not flag("EspPreview", true) then
            return
        end
        local ok, problem = pcall(draw)
        if not ok then
            broken = true
            warn("[preview] " .. tostring(problem))
        end
    end)
end)()

local function toggle(section, name, flag, default, callback)
    return section:Toggle({ Name = name, Flag = flag, Default = default, Callback = callback })
end

local function slider(section, name, flag, default, min, max, suffix, callback)
    return section:Slider({ Name = name, Flag = flag, Default = default, Min = min, Max = max, Decimals = 1, Suffix = suffix or "", Callback = callback })
end

local function dropdown(section, name, flag, items, default, callback)
    return section:Dropdown({
        Name = name,
        Flag = flag,
        Items = items,
        Default = default,
        Callback = function(value)
            if callback and value then
                callback(value)
            end
        end,
    })
end

;(function()
    local page = Window:Page({ Name = "Aimbot" })
    local sub = page:SubPage({ Name = "Aimbot" })
    local main = sub:Section({ Name = "Aimbot", Side = 1 })
    toggle(main, "Aimbot", "Aim", false, function()
        Aim.changed(Shared.flag("AimMethod", "Camera"))
    end):Keybind({ Name = "Aimbot", Flag = "AimKey", Default = Enum.UserInputType.MouseButton2, Mode = "Hold" })
    dropdown(main, "Method", "AimMethod", Aim.Methods, "Camera", Aim.changed)
    dropdown(main, "Aim part", "AimPart", { "Head", "Torso", "Root", "Closest", "Random" }, "Head")
    dropdown(main, "Target priority", "AimSort", {
        "Closest to mouse", "Closest to you", "Lowest HP", "Highest HP", "Looking at you", "Holding a weapon", "Random",
    }, "Closest to mouse")
    slider(main, "Smoothness", "AimSmooth", 20, 0, 100, "%")
    slider(main, "Prediction", "AimPredict", 0, 0, 500, "ms")
    slider(main, "Silent hit chance", "AimChance", 100, 1, 100, "%")

    local fov = sub:Section({ Name = "FOV", Side = 2 })
    toggle(fov, "Use FOV", "AimUseFov", true)
    toggle(fov, "Show circle", "AimCircle", true):Colorpicker({
        Flag = "AimCircleColor",
        Default = Color3.new(1, 1, 1),
        Callback = function(value)
            if typeof(value) == "Color3" then
                Aim.color = value
            end
        end,
    })
    slider(fov, "FOV", "AimFov", 150, 10, 1000, "px")

    local checks = sub:Section({ Name = "Checks", Side = 2 })
    toggle(checks, "Team check", "AimTeam", true)
    toggle(checks, "Visible check", "AimVisible", true)
    toggle(checks, "Skip friends", "AimFriends", false)
    toggle(checks, "Skip force fields", "AimShield", true)
    toggle(checks, "Sticky target", "AimSticky", true)
    slider(checks, "Max distance", "AimRange", 2000, 50, 5000, " studs")

    local boxes = page:SubPage({ Name = "Hitbox" })
    local hit = boxes:Section({ Name = "Hitbox expander", Side = 1 })
    toggle(hit, "Hitbox expander", "Hit", false):Keybind({ Name = "Hitbox", Flag = "HitKey" })
    dropdown(hit, "Method", "HitMethod", Hitbox.Methods, "Resize part")
    dropdown(hit, "Part", "HitPart", { "Head", "Torso", "Root" }, "Head")
    slider(hit, "Size", "HitSize", 6, 2, 50, " studs")
    slider(hit, "Transparency", "HitAlpha", 70, 0, 100, "%")
    local rules = boxes:Section({ Name = "Options", Side = 2 })
    toggle(rules, "Team check", "HitTeam", true)
    slider(rules, "Max distance", "HitRange", 1000, 10, 5000, " studs")
    slider(rules, "Pull distance", "HitPull", 10, 3, 50, " studs")
end)()

;(function()
    local page = Window:Page({ Name = "Visuals" })
    local sub = page:SubPage({ Name = "ESP" })
    local main = sub:Section({ Name = "ESP", Side = 1 })
    local function show(section, name, flag, default, ...)
        local row = toggle(section, name, flag, default, Esp.sync)
        for _, color in { ... } do
            row:Colorpicker({ Flag = "EspColor" .. color, Default = Esp.colors[color], Callback = Esp.color(color) })
        end
    end
    show(main, "ESP", "Esp", false)
    show(main, "Boxes", "EspBox", true, "Box")
    dropdown(main, "Box type", "EspBoxType", { "Normal", "Corner" }, "Normal", Esp.sync)
    show(main, "Box fill", "EspFill", false, "Fill", "Fill2")
    show(main, "Names", "EspName", true, "Name")
    show(main, "Health bar", "EspHealth", true, "High", "Low")
    show(main, "Distance", "EspDistance", true)
    show(main, "Held tool", "EspTool", false)

    local chams = sub:Section({ Name = "Chams (fill, outline)", Side = 2 })
    show(chams, "Chams", "EspChams", false, "Chams", "Outline")
    show(chams, "Color when visible", "EspSeen", false, "Seen")
    show(chams, "Through walls", "EspWalls", true)
    dropdown(chams, "Chams type", "EspChamsType", { "Highlight", "Mesh", "Boxes" }, "Highlight", Esp.sync)
    slider(chams, "Fill transparency", "EspFillAlpha", 60, 0, 100, "%", Esp.sync)
    slider(chams, "Outline transparency", "EspLineAlpha", 0, 0, 100, "%", Esp.sync)

    local more = sub:Section({ Name = "More", Side = 2 })
    show(more, "Skeleton", "EspSkeleton", false, "Skeleton")
    show(more, "Off-screen arrows", "EspArrow", false, "Arrow")
    show(more, "Team name", "EspTeamName", false)
    show(more, "Friend tag", "EspFriend", false)
    show(more, "Hide teammates", "EspTeam", false)
    toggle(more, "ESP preview", "EspPreview", true, function(value)
        Preview:SetVisibility(value)
    end)
    slider(more, "Text size", "EspText", 9, 8, 20, "px", Esp.sync)
    slider(more, "Max distance", "EspRange", 2000, 50, 10000, " studs", Esp.sync)
end)()

;(function()
    local page = Window:Page({ Name = "Movement" })
    local sub = page:SubPage({ Name = "Movement" })
    local fly = sub:Section({ Name = "Fly", Side = 1 })
    toggle(fly, "Fly", "Fly", false):Keybind({ Name = "Fly", Flag = "FlyKey" })
    dropdown(fly, "Method", "FlyMethod", Fly.Methods, "Velocity")
    slider(fly, "Speed", "FlySpeed", 60, 5, 500)
    slider(fly, "Up / down speed", "FlyRise", 50, 5, 300)
    toggle(fly, "Fly where you look", "FlyPitch", true)

    local run = sub:Section({ Name = "Speed", Side = 1 })
    toggle(run, "Speed", "Speed", false):Keybind({ Name = "Speed", Flag = "SpeedKey" })
    dropdown(run, "Method", "SpeedMethod", Speed.Methods, "Velocity")
    slider(run, "Speed", "SpeedValue", 50, 16, 300, " studs/s")

    local clip = sub:Section({ Name = "Noclip", Side = 2 })
    toggle(clip, "Noclip", "Noclip", false):Keybind({ Name = "Noclip", Flag = "NoclipKey" })
    dropdown(clip, "Method", "NoclipMethod", Noclip.Methods, "Ghost position")
    clip:Slider({ Name = "Over roof step time", Flag = "NoclipRoof", Default = 0.8, Min = 0.1, Max = 2, Decimals = 0.1, Suffix = "s" })
    slider(clip, "Pass-through speed", "NoclipGlide", 4, 1, 30, " studs/s")
    slider(clip, "Wall reach", "NoclipReach", 4, 2, 15, " studs")
    local hidden = page:SubPage({ Name = "Anti-aim" })
    local under = hidden:Section({ Name = "Underground", Side = 1 })
    toggle(under, "Underground", "Under", false):Keybind({ Name = "Underground", Flag = "UnderKey" })
    under:Slider({ Name = "Depth", Flag = "UnderDepth", Default = 3.5, Min = 0.5, Max = 8, Decimals = 0.1, Suffix = " studs" })
    dropdown(under, "Pose", "UnderPose", AntiAim.Poses, "Standing")
    slider(under, "Turn", "UnderTurn", 0, -180, 180, " deg")
    slider(under, "Custom pose tilt", "UnderTilt", -90, -180, 180, " deg")
    local spin = hidden:Section({ Name = "Yaw", Side = 2 })
    toggle(spin, "Fake yaw", "Yaw", false):Keybind({ Name = "Fake yaw", Flag = "YawKey" })
    dropdown(spin, "Yaw mode", "YawMode", AntiAim.Yaws, "Spin")
    slider(spin, "Spin speed", "YawSpin", 720, 30, 3000, " deg/s")
    slider(spin, "Jitter angle", "YawJitter", 60, 0, 180, " deg")
    slider(clip, "Max wall thickness", "NoclipThick", 15, 2, 60, " studs")
end)()

;(function()
    if game.PlaceId ~= 138857780930989 and game.GameId ~= 7797557521 then
        return
    end
    local Players, World, Me = Shared.Players, Shared.World, Shared.Me
    local Storage = game:GetService("ReplicatedStorage")
    local Tags = game:GetService("CollectionService")
    local flag = Shared.flag
    local alive = true

    local function load(...)
        local at = Storage
        for _, name in { ... } do
            at = at and at:WaitForChild(name, 10)
        end
        if not at then
            return nil
        end
        local ok, module = pcall(require, at)
        if not ok and typeof(setthreadidentity) == "function" and typeof(getthreadidentity) == "function" then
            local before = getthreadidentity()
            setthreadidentity(2)
            ok, module = pcall(require, at)
            setthreadidentity(before)
        end
        if ok and type(module) == "table" then
            return module
        end
        warn("[austerity] couldn't load " .. at.Name .. ": " .. tostring(module))
        return nil
    end

    local colors = {
        Printer = Color3.fromRGB(120, 255, 150),
        Drop = Color3.fromRGB(255, 225, 120),
        Stash = Color3.fromRGB(255, 176, 32),
        Crate = Color3.fromRGB(170, 215, 110),
        Safe = Color3.fromRGB(150, 190, 255),
        Carrier = Color3.fromRGB(255, 90, 90),
        Criminal = Color3.fromRGB(255, 70, 70),
        Police = Color3.fromRGB(80, 160, 255),
        Tracer = Color3.fromRGB(152, 188, 255),
        Minister = Color3.fromRGB(255, 170, 60),
    }

    local folder = Instance.new("Folder")
    folder.Name = "OguWorld"
    folder.Parent = gethui()
    local signs = {}

    local function money(amount)
        local text = tostring(math.floor(amount))
        local count
        repeat
            text, count = string.gsub(text, "^(%d+)(%d%d%d)", "%1,%2")
        until count == 0
        return "£" .. text
    end

    local function anchor(thing)
        if thing:IsA("BasePart") then
            return thing
        end
        local handle = thing:FindFirstChild("Handle")
        if handle and handle:IsA("BasePart") then
            return handle
        end
        if thing:IsA("Model") and thing.PrimaryPart then
            return thing.PrimaryPart
        end
        return thing:FindFirstChildWhichIsA("BasePart", true)
    end

    local function printerCash(printer)
        local fast = printer:GetAttribute("Overclocked") == true
        local life = if fast then 3500 else 2000
        local rate = if fast then 43.75 else 25
        local bitcoin = Storage:FindFirstChild("Bitcoin")
        if bitcoin and bitcoin:GetAttribute("PrivateServer") == true then
            rate /= 3
        end
        local afk = printer:GetAttribute("AfkSpeed")
        if type(afk) == "number" then
            rate *= math.clamp(afk, 0, 1)
        end
        local now = World:GetServerTimeNow()
        local claimed = math.clamp(tonumber(printer:GetAttribute("Claimed")) or 0, 0, life)
        local made = (printer:GetAttribute("Base") or 0) + rate / 60 * math.max(0, now - (printer:GetAttribute("BaseAt") or now))
        return math.clamp(made, 0, life - claimed)
    end

    local function inside(name)
        local found = World:FindFirstChild(name)
        return if found then found:GetChildren() else {}
    end

    local function carrier(name, text, add)
        local found = World:FindFirstChild(name)
        local id = found and found:GetAttribute("CarrierId")
        local player = type(id) == "number" and id ~= 0 and Players:GetPlayerByUserId(id)
        local character = player and player ~= Me and player.Character
        if character then
            add(character, player.Name .. "\n" .. text, colors.Carrier)
        end
    end

    local LAW = { Police = true, Mi5 = true, Military = true }

    local function role(player)
        local stats = player:FindFirstChild("Stats")
        local function read(name)
            local item = stats and stats:FindFirstChild(name)
            return item and item.Value
        end
        local team = read("Team")
        local bounty = tonumber(read("Bounty")) or 0
        local jailed = (tonumber(read("InPrison")) or 0) > World:GetServerTimeNow()
        local wanted = read("Wanted") == true
        local fugitive = player:GetAttribute("Fugitive") == true
        local kind = nil
        if team == "Prime Minister" then
            kind = "Minister"
        elseif wanted or fugitive or team == "Crook" then
            kind = "Criminal"
        elseif LAW[team] then
            kind = "Police"
        end
        if kind then
            local text = tostring(team) .. " | " .. (if wanted or fugitive then "WANTED" else "Not wanted")
            if fugitive then
                text ..= " | fugitive"
            end
            if jailed then
                text ..= " | in prison"
            end
            if bounty > 0 then
                text ..= " | " .. money(bounty) .. " bounty"
            end
            return kind, text, wanted or fugitive
        end
        return nil
    end

    local function people(add)
        for _, player in Players:GetPlayers() do
            local character = player ~= Me and player.Character
            if character then
                local kind, text, wanted = role(player)
                if kind and flag("Aus" .. kind, false) and not (kind == "Criminal" and flag("AusWantedOnly", false) and not wanted) then
                    add(character, player.Name .. "\n" .. text, colors[kind], player)
                end
            end
        end
    end

    local function gather(add)
        people(add)
        if flag("AusPrinter", false) then
            for _, printer in inside("Laptops") do
                local owner = printer:GetAttribute("Owner")
                if owner then
                    local cash, locked = printerCash(printer), printer:GetAttribute("Locked") == true
                    local mine = printer:GetAttribute("OwnerId") == Me.UserId
                    if cash >= flag("AusMinCash", 0) and not (locked and flag("AusOpenOnly", false)) and not (mine and flag("AusHideMine", false)) then
                        local whose = if mine then "YOUR" else owner .. "'s"
                        local text = whose .. " printer\n" .. money(cash) .. (if locked then " | locked" else " | UNLOCKED")
                        if printer:GetAttribute("Overclocked") == true then
                            text ..= " | overclocked"
                        end
                        add(printer, text, colors.Printer)
                    end
                end
            end
        end
        if flag("AusDrop", false) then
            for _, item in World:GetChildren() do
                if item:IsA("Tool") then
                    local stats = item:FindFirstChild("Stats")
                    local price = stats and stats:FindFirstChild("Price")
                    local worth = if price then "\n" .. money(price.Value) else ""
                    add(item, item.Name .. worth, colors.Drop)
                end
            end
        end
        if flag("AusStash", false) then
            for _, box in inside("StashBoxes") do
                add(box, if box.Name == "Station" then "Stash hand in" else "STASH BOX", colors.Stash)
            end
            carrier("StashBoxes", "has the stash box", add)
        end
        if flag("AusCrate", false) then
            for _, crate in inside("MilitaryDrops") do
                add(crate, "Military crate" .. (if crate:GetAttribute("Locked") == false then "\nOPEN" else "\nlocked"), colors.Crate)
            end
            carrier("MilitaryDrops", "has the military crate", add)
        end
        if flag("AusSafe", false) then
            for _, safe in Tags:GetTagged("Safe") do
                if safe:IsDescendantOf(World) then
                    local count = tonumber(safe:GetAttribute("Count")) or 0
                    add(safe, "Safe\n" .. count .. " items" .. (if safe:GetAttribute("DoorOpen") == true then " | OPEN" else ""), colors.Safe)
                end
            end
        end
    end

    local function sign(thing)
        local board = Instance.new("BillboardGui")
        board.AlwaysOnTop = true
        board.LightInfluence = 0
        board.ResetOnSpawn = false
        board.Size = UDim2.fromOffset(220, 44)
        board.StudsOffsetWorldSpace = Vector3.new(0, 2, 0)
        local label = Instance.new("TextLabel")
        label.BackgroundTransparency = 1
        label.Size = UDim2.fromScale(1, 1)
        label.FontFace = Library.Font
        label.Parent = board
        local edge = Instance.new("UIStroke")
        edge.LineJoinMode = Enum.LineJoinMode.Miter
        edge.Parent = label
        board.Parent = folder
        local made = { board = board, label = label }
        signs[thing] = made
        return made
    end

    local function drop(thing)
        local made = signs[thing]
        signs[thing] = nil
        made.board:Destroy()
        if made.point then
            made.point:Destroy()
        end
    end

    local function refresh()
        local keep = {}
        local camera = World.CurrentCamera
        local eye, range, size = camera.CFrame.Position, flag("AusRange", 3000), flag("AusText", 9)
        gather(function(thing, text, color, key)
            key = key or thing
            local part = anchor(thing)
            local spot = part and part.Position
            if not part and thing:IsA("Model") then
                spot = thing:GetPivot().Position
            end
            if not spot or spot.Magnitude < 0.01 then
                return
            end
            local away = (spot - eye).Magnitude
            if away > range then
                return
            end
            keep[key] = true
            local made = signs[key] or sign(key)
            if not part then
                if not made.point then
                    made.point = Instance.new("Attachment")
                    made.point.Name = "Point"
                    made.point.Parent = World.Terrain
                end
                made.point.WorldPosition = spot
            end
            made.board.Adornee = part or made.point
            local up = if key == thing then 2 else 5.5
            made.board.StudsOffsetWorldSpace = Vector3.new(0, up, 0)
            made.label.TextSize = size
            made.label.TextColor3 = color
            made.label.Text = text .. "\n" .. math.floor(away) .. " studs"
        end)
        for thing in signs do
            if not keep[thing] then
                drop(thing)
            end
        end
    end

    local Guns, Melee = nil, nil
    local configs, stats = {}, setmetatable({}, { __mode = "k" })
    local GUN_FIELDS = { "Spread", "MoveSpread", "AirSpread", "Bloom", "BloomMax", "Auto", "Range", "Recoil", "TracerColor", "TracerWidth", "AimFov" }

    local function scaled(source, share)
        local copy = {}
        for key, value in source do
            copy[key] = if type(value) == "number" then value * share else value
        end
        return copy
    end

    local function tuneGuns(off)
        if not Guns then
            return
        end
        local on = not off and flag("AusGun", false) == true
        local recoil = if on then flag("AusRecoil", 100) / 100 else 1
        local spread = if on then flag("AusSpread", 100) / 100 else 1
        for _, name in Guns.GunNames do
            local config = Guns.GetConfig(name)
            local before = configs[name]
            if not before then
                before = {}
                for _, field in GUN_FIELDS do
                    before[field] = config[field]
                end
                configs[name] = before
            end
            for _, field in { "Spread", "MoveSpread", "AirSpread", "Bloom", "BloomMax" } do
                config[field] = before[field] * spread
            end
            config.Recoil = if recoil == 1 then before.Recoil else scaled(before.Recoil, recoil)
            config.Auto = before.Auto or (on and flag("AusAuto", false) == true)
            local paint = on and flag("AusTracer", false) == true
            config.TracerColor = if paint then colors.Tracer else before.TracerColor
            config.TracerWidth = before.TracerWidth * (if paint then flag("AusTracerSize", 100) / 100 else 1)
            config.AimFov = before.AimFov / (if on then flag("AusZoom", 100) / 100 else 1)
            config.Range = if on and flag("AusFar", false) then math.max(before.Range, 3000) else before.Range
        end
        for _, place in { Me.Character or false, Me:FindFirstChildOfClass("Backpack") or false } do
            for _, tool in if place then place:GetChildren() else {} do
                if Guns.IsGun(tool) then
                    local live = Guns.GetStats(tool)
                    local before = stats[tool]
                    if not before then
                        before = { Firerate = live.Firerate, ReloadLength = live.ReloadLength }
                        stats[tool] = before
                    end
                    live.Firerate = before.Firerate / (if on then flag("AusRate", 100) / 100 else 1)
                    live.ReloadLength = before.ReloadLength / (if on then flag("AusReload", 100) / 100 else 1)
                end
            end
        end
    end

    local meleeGet, meleeStats = nil, nil
    local function hookMelee()
        meleeGet, meleeStats = Melee.Get, Melee.Stats
        Melee.Get = function(tool)
            local config = meleeGet(tool)
            if config and alive and flag("AusMelee", false) then
                config.Range += flag("AusReach", 0)
                config.Arc = math.max(config.Arc, flag("AusArc", 65))
                config.Targets = math.max(config.Targets, flag("AusTargets", 2))
                if flag("AusInstant", false) then
                    config.Windup = 0
                end
            end
            return config
        end
        Melee.Stats = function(tool)
            local damage, speed = meleeStats(tool)
            if alive and flag("AusMelee", false) then
                speed /= flag("AusSwing", 100) / 100
            end
            return damage, speed
        end
    end

    local function heldMelee()
        local character, humanoid, root = Shared.rig()
        local tool = character and character:FindFirstChildOfClass("Tool")
        if tool and Melee and meleeGet(tool) then
            return tool, humanoid, root
        end
        return nil
    end

    local regrip = nil
    local function meleeChanged()
        regrip = os.clock() + 0.6
    end

    local Locks, Events, Sight = nil, nil, nil
    local picking, nextPick, nextCash = 0, 0, 0
    local PICK = {
        ["Printers"] = { Laptop = true },
        ["Printers, safes, crates"] = { Laptop = true, Safe = true, Crate = true },
        ["Everything"] = { Laptop = true, Safe = true, Crate = true, Door = true, Vehicle = true },
    }

    local function police()
        local stats = Me:FindFirstChild("Stats")
        local team = stats and stats:FindFirstChild("Team")
        return team ~= nil and (LAW[team.Value] == true)
    end

    local function clip()
        local character = Me.Character
        return character and character:FindFirstChild("Paperclip")
    end

    local function headshots(sent)
        if not (flag("AusGun", false) and flag("AusHead", false)) or type(sent[2]) ~= "table" then
            return
        end
        for _, shot in sent[2] do
            local ends, hits = shot[2], shot[3]
            for _, hit in hits do
                local part = hit[2]
                local body = part and part.Parent
                if body and not body:FindFirstChildOfClass("Humanoid") then
                    body = body.Parent
                end
                local head = body and body:FindFirstChildOfClass("Humanoid") and body:FindFirstChild("Head")
                if head then
                    hit[2] = head
                    ends[hit[1]] = head.Position
                end
            end
        end
    end

    local function keepPicking(sent)
        return sent[1] == "Cancel" and flag("AusPick", false) == true and os.clock() < picking and clip() ~= nil
    end

    local function listen()
        Events = Storage:WaitForChild("Events", 10)
        Locks = load("Modules", "Lockpicks")
        Sight = load("Modules", "ArrestSight")
        local fire = Storage:FindFirstChild("Guns")
        fire = fire and fire:FindFirstChild("Remotes")
        fire = fire and fire:FindFirstChild("Fire")
        local pick = Events and Events:FindFirstChild("Lockpick")
        if fire and pick then
            Aim.Hook.sends = { [fire] = headshots, [pick] = keepPicking }
        end
        if pick then
            Shared.connect(pick.OnClientEvent, function(what)
                if what == "End" then
                    picking = 0
                end
            end)
        end
    end

    local function autoPick(now)
        if not flag("AusPick", false) or not Locks or now < picking or not clip() or police() then
            return
        end
        local _, _, root = Shared.rig()
        if not root or not Aim.install() then
            return
        end
        local wanted = PICK[flag("AusPickWhat", "Printers")] or PICK.Printers
        local overlap = OverlapParams.new()
        overlap.FilterType = Enum.RaycastFilterType.Exclude
        overlap.FilterDescendantsInstances = { Me.Character }
        local best, bestAway = nil, math.huge
        for _, part in World:GetPartBoundsInRadius(root.Position, 12, overlap) do
            local info = Locks.Resolve(part)
            local kind = info and wanted[info.Kind] and Locks.KINDS[info.Kind]
            if kind then
                local locked, mine = Locks.State(info, Me)
                local away = Locks.Distance(info, root.Position)
                if locked and not mine and away <= kind.Range and away < bestAway then
                    best, bestAway = info, away
                end
            end
        end
        if best then
            picking = now + Locks.KINDS[best.Kind].Time + 2
            Events:FindFirstChild("Lockpick"):FireServer("Begin", best.Part)
        end
    end

    local function autoCash()
        if not flag("AusCash", false) or not Events then
            return
        end
        local _, _, root = Shared.rig()
        if not root then
            return
        end
        local law = police()
        for _, printer in inside("Laptops") do
            local mine = printer:GetAttribute("OwnerId") == Me.UserId
            local main = printer.PrimaryPart
            local ready = printer:GetAttribute("Locked") ~= true and printerCash(printer) >= flag("AusCashMin", 50)
            if law and not mine then
                ready = flag("AusBust", false) == true
            end
            if main and ready and (main.Position - root.Position).Magnitude <= 13 then
                Events:FindFirstChild("Interact"):FireServer(main, "E")
            end
        end
    end

    local cuffing, nextCuff, cuffTries = nil, 0, setmetatable({}, { __mode = "k" })

    local function wantedNow(player)
        local stats = player:FindFirstChild("Stats")
        local wanted = stats and stats:FindFirstChild("Wanted")
        return (wanted ~= nil and wanted.Value == true) or player:GetAttribute("Fugitive") == true
    end

    local function cuffable(player, root, reach)
        local character = player.Character
        local body = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if player == Me or not body or not humanoid or humanoid.Health <= 0 or not wantedNow(player) then
            return nil
        end
        local away = (body.Position - root.Position).Magnitude
        if away > reach or not Sight.SightClear(Me.Character, character) then
            return nil
        end
        return away
    end

    local function autoArrest(now)
        if not Shared.active("AusArrest") or not Sight or not Events or not police() then
            cuffing = nil
            return
        end
        local character, humanoid, root = Shared.rig()
        if not root then
            cuffing = nil
            return
        end
        local remote = Events:FindFirstChild("Arrest")
        if cuffing then
            if not cuffable(cuffing.player, root, 14) then
                cuffing = nil
            elseif now >= cuffing.done then
                remote:FireServer(cuffing.player)
                cuffTries[cuffing.player] = (cuffTries[cuffing.player] or 0) + 1
                cuffing = nil
                nextCuff = now + 0.6
            end
            return
        end
        if now < nextCuff then
            return
        end
        local best, bestAway = nil, 10
        for _, player in Players:GetPlayers() do
            local away = cuffable(player, root, 10)
            if away and away <= bestAway then
                best, bestAway = player, away
            end
        end
        if not best then
            return
        end
        local cuffs = character:FindFirstChild("Handcuffs")
        if not cuffs then
            local bag = Me:FindFirstChildOfClass("Backpack")
            cuffs = bag and bag:FindFirstChild("Handcuffs")
            if cuffs and flag("AusCuffs", true) then
                humanoid:EquipTool(cuffs)
                nextCuff = now + 0.25
            end
            return
        end
        local wait = Sight.HoldFor(best) + 0.1
        if flag("AusInstaArrest", true) and (cuffTries[best] or 0) % 2 == 0 then
            wait = 0
        end
        remote:FireServer(best, "Begin")
        cuffing = { player = best, done = now + wait }
    end

    local function aura()
        if not flag("AusAura", false) or not Guns then
            return
        end
        local tool, _, root = heldMelee()
        if not tool then
            return
        end
        local reach = Melee.Get(tool).Range + 1.5
        local best, bestAway = nil, reach
        for _, player in Players:GetPlayers() do
            local character = player.Character
            local body = character and (character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso"))
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if player ~= Me and body and humanoid and humanoid.Health > 0 and Guns.CanDamagePlayer(Me, player) then
                local away = (body.Position - root.Position).Magnitude
                if away <= bestAway then
                    best, bestAway = body, away
                end
            end
        end
        if best then
            local flat = Vector3.new(best.Position.X, root.Position.Y, best.Position.Z)
            if (flat - root.Position).Magnitude > 0.5 then
                root.CFrame = CFrame.lookAt(root.Position, flat)
            end
            tool:Activate()
        end
    end

    local page = Window:Page({ Name = "Austerity" })
    local sub = page:SubPage({ Name = "World ESP" })
    local left = sub:Section({ Name = "Show", Side = 1 })
    local function show(name, key, color, section)
        toggle(section or left, name, key, false):Colorpicker({
            Flag = key .. "Color",
            Default = colors[color],
            Callback = function(value)
                if typeof(value) == "Color3" then
                    colors[color] = value
                end
            end,
        })
    end
    show("Money printers", "AusPrinter", "Printer")
    show("Dropped items", "AusDrop", "Drop")
    show("Stash box", "AusStash", "Stash")
    show("Military crate", "AusCrate", "Crate")
    show("Safes", "AusSafe", "Safe")
    local folk = sub:Section({ Name = "Players", Side = 2 })
    show("Criminals", "AusCriminal", "Criminal", folk)
    toggle(folk, "Only wanted criminals", "AusWantedOnly", false)
    show("Police", "AusPolice", "Police", folk)
    show("Prime Minister", "AusMinister", "Minister", folk)
    local right = sub:Section({ Name = "Options", Side = 2 })
    toggle(right, "Only unlocked printers", "AusOpenOnly", false)
    toggle(right, "Hide my printers", "AusHideMine", false)
    slider(right, "Printer min money", "AusMinCash", 0, 0, 3500)
    slider(right, "Max distance", "AusRange", 3000, 50, 5000, " studs")
    slider(right, "Text size", "AusText", 9, 8, 20, "px")

    local arms = page:SubPage({ Name = "Weapons" })
    local gun = arms:Section({ Name = "Gun mods", Side = 1 })
    local function tuned()
        tuneGuns()
    end
    toggle(gun, "Gun mods", "AusGun", false, tuned)
    slider(gun, "Recoil", "AusRecoil", 0, 0, 100, "%", tuned)
    slider(gun, "Spread", "AusSpread", 0, 0, 100, "%", tuned)
    toggle(gun, "Full auto", "AusAuto", false, tuned)
    toggle(gun, "Long range", "AusFar", false, tuned)
    slider(gun, "Fire rate", "AusRate", 100, 100, 300, "%", tuned)
    slider(gun, "Reload speed", "AusReload", 100, 100, 300, "%", tuned)
    slider(gun, "Aim zoom", "AusZoom", 100, 100, 500, "%", tuned)
    toggle(gun, "Always headshot", "AusHead", false, function(value)
        if value then
            Aim.install()
        end
    end)
    toggle(gun, "Custom tracers", "AusTracer", false, tuned):Colorpicker({
        Flag = "AusTracerColor",
        Default = colors.Tracer,
        Callback = function(value)
            if typeof(value) == "Color3" then
                colors.Tracer = value
                tuneGuns()
            end
        end,
    })
    slider(gun, "Tracer size", "AusTracerSize", 100, 50, 1000, "%", tuned)

    local work = page:SubPage({ Name = "Printers & locks" })
    local pick = work:Section({ Name = "Lockpicking", Side = 1 })
    toggle(pick, "Hands-free lockpick", "AusPick", false, function(value)
        if value then
            Aim.install()
        end
    end)
    dropdown(pick, "Pick", "AusPickWhat", { "Printers", "Printers, safes, crates", "Everything" }, "Printers")
    pick:Label({ Name = "Hold a Paperclip near a lock." })
    pick:Label({ Name = "Doors and cars make you WANTED." })
    local law = page:SubPage({ Name = "Police" })
    local cuffs = law:Section({ Name = "Arrest", Side = 1 })
    toggle(cuffs, "Arrest aura", "AusArrest", false):Keybind({ Name = "Arrest aura", Flag = "AusArrestKey" })
    toggle(cuffs, "Insta arrest", "AusInstaArrest", true)
    toggle(cuffs, "Equip handcuffs", "AusCuffs", true)
    cuffs:Label({ Name = "Arrests wanted people within 10 studs." })
    cuffs:Label({ Name = "You need to be on a police team." })
    local cash = work:Section({ Name = "Printers", Side = 2 })
    toggle(cash, "Auto cash out", "AusCash", false)
    slider(cash, "Only above", "AusCashMin", 50, 0, 3500)
    toggle(cash, "Destroy others as police", "AusBust", false)

    local blade = arms:Section({ Name = "Melee mods", Side = 2 })
    toggle(blade, "Melee mods", "AusMelee", false, meleeChanged)
    slider(blade, "Swing speed", "AusSwing", 130, 100, 300, "%")
    slider(blade, "Extra reach", "AusReach", 2, 0, 10, " studs", meleeChanged)
    slider(blade, "Swing angle", "AusArc", 110, 65, 180, " deg", meleeChanged)
    slider(blade, "Targets per swing", "AusTargets", 4, 1, 4, "", meleeChanged)
    toggle(blade, "No windup", "AusInstant", true, meleeChanged)
    toggle(blade, "Melee aura", "AusAura", false)

    task.spawn(function()
        Guns = load("Guns", "Shared")
        local teams = load("Modules", "TeamHandler")
        for _, name in teams and teams.PolicingTeams or {} do
            LAW[name] = true
        end
        Melee = load("Melee", "Config")
        listen()
        if Melee then
            hookMelee()
        end
        if not Guns or not Melee then
            Library:Notification("Some Austerity weapon mods couldn't load.", 5, Color3.fromRGB(255, 80, 80))
        end
    end)

    local nextLook, nextTune, nextAura, failed = 0, 0, 0, nil
    Shared.connect(Shared.Run.Stepped, function()
        local now = os.clock()
        local ok, problem = pcall(function()
            if now >= nextLook then
                nextLook = now + 0.3
                refresh()
            end
            if now >= nextTune then
                nextTune = now + 1
                tuneGuns()
            end
            if now >= nextPick then
                nextPick = now + 0.3
                autoPick(now)
            end
            autoArrest(now)
            if now >= nextCash then
                nextCash = now + 1.5
                autoCash()
            end
            if now >= nextAura then
                nextAura = now + 0.05
                aura()
            end
            if regrip and now >= regrip and Melee then
                regrip = nil
                local tool, humanoid = heldMelee()
                if tool then
                    humanoid:UnequipTools()
                    task.delay(0.1, function()
                        if humanoid.Health > 0 and tool.Parent and tool.Parent ~= Me.Character then
                            humanoid:EquipTool(tool)
                        end
                    end)
                end
            end
        end)
        if not ok and failed ~= problem then
            failed = problem
            warn("[austerity] " .. tostring(problem))
        end
    end)

    table.insert(Shared.Cleanup, function()
        alive = false
        Aim.Hook.sends = nil
        tuneGuns(true)
        if meleeGet then
            Melee.Get, Melee.Stats = meleeGet, meleeStats
        end
        for thing in signs do
            drop(thing)
        end
        folder:Destroy()
    end)
end)()

Window:CreateSettingsPage()
Esp.sync()

local exit = Library.Exit
Library.Exit = function(self)
    for _, clean in Shared.Cleanup do
        pcall(clean)
    end
    for _, connection in Shared.Connections do
        connection:Disconnect()
    end
    return exit(self)
end

Library:Notification("OGUHAXX loaded", 3, Library.Theme["Accent"])
