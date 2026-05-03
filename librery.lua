local ZIX = {}

function ZIX:CreateWindow(title)
    local ScreenGui = Instance.new("ScreenGui")
    local Main = Instance.new("Frame")
    local TopBar = Instance.new("Frame")
    local Title = Instance.new("TextLabel")
    local Tabs = Instance.new("Frame")
    local Content = Instance.new("Frame")

    ScreenGui.Parent = game.CoreGui

    Main.Size = UDim2.new(0, 600, 0, 400)
    Main.Position = UDim2.new(0.5, -300, 0.5, -200)
    Main.BackgroundColor3 = Color3.fromRGB(15,15,15)
    Main.Parent = ScreenGui

    TopBar.Size = UDim2.new(1,0,0,40)
    TopBar.BackgroundColor3 = Color3.fromRGB(25,25,25)
    TopBar.Parent = Main

    Title.Text = title
    Title.Size = UDim2.new(1,0,1,0)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = Color3.fromRGB(255,255,255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.Parent = TopBar

    Tabs.Size = UDim2.new(0,120,1,-40)
    Tabs.Position = UDim2.new(0,0,0,40)
    Tabs.BackgroundColor3 = Color3.fromRGB(20,20,20)
    Tabs.Parent = Main

    Content.Size = UDim2.new(1,-120,1,-40)
    Content.Position = UDim2.new(0,120,0,40)
    Content.BackgroundTransparency = 1
    Content.Parent = Main

    -- Drag
    local dragging, dragInput, dragStart, startPos

    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    local Window = {}

    function Window:CreateTab(name)
        local TabButton = Instance.new("TextButton")
        local TabFrame = Instance.new("Frame")

        TabButton.Size = UDim2.new(1,0,0,40)
        TabButton.Text = name
        TabButton.BackgroundColor3 = Color3.fromRGB(30,30,30)
        TabButton.TextColor3 = Color3.fromRGB(200,200,200)
        TabButton.Parent = Tabs

        TabFrame.Size = UDim2.new(1,0,1,0)
        TabFrame.Visible = false
        TabFrame.BackgroundTransparency = 1
        TabFrame.Parent = Content

        TabButton.MouseButton1Click:Connect(function()
            for _, v in pairs(Content:GetChildren()) do
                if v:IsA("Frame") then
                    v.Visible = false
                end
            end
            TabFrame.Visible = true
        end)

        local Elements = {}

        function Elements:CreateButton(text, callback)
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(0,200,0,40)
            Btn.Text = text
            Btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
            Btn.TextColor3 = Color3.fromRGB(255,255,255)
            Btn.Parent = TabFrame

            Btn.MouseButton1Click:Connect(callback)
        end

        function Elements:CreateToggle(text, callback)
            local Toggle = Instance.new("TextButton")
            local state = false

            Toggle.Size = UDim2.new(0,200,0,40)
            Toggle.Text = text .. ": OFF"
            Toggle.BackgroundColor3 = Color3.fromRGB(40,40,40)
            Toggle.TextColor3 = Color3.fromRGB(255,255,255)
            Toggle.Parent = TabFrame

            Toggle.MouseButton1Click:Connect(function()
                state = not state
                Toggle.Text = text .. ": " .. (state and "ON" or "OFF")
                callback(state)
            end)
        end

        return Elements
    end

    return Window
end

return ZIX
