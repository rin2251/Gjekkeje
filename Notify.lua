local NotifyLib = {}

function NotifyLib.Show(title, desc, duration)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "HayatexhubNotify"
    screenGui.Parent = game:GetService("CoreGui")

    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, 320, 0, 110)
    main.Position = UDim2.new(1, 10, 0.8, 0)
    main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    main.BorderSizePixel = 0
    main.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 25)
    corner.Parent = main

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(88, 199, 255)
    stroke.Thickness = 2
    stroke.Parent = main

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 70, 0, 70)
    icon.Position = UDim2.new(0, 20, 0.5, -35)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://71719340803855" -- ใส่ ID โลโก้ของคุณ
    icon.Parent = main

    local tLabel = Instance.new("TextLabel")
    tLabel.Size = UDim2.new(0, 200, 0, 30)
    tLabel.Position = UDim2.new(0, 100, 0, 25)
    tLabel.BackgroundTransparency = 1
    tLabel.Text = title:upper()
    tLabel.TextColor3 = Color3.fromRGB(88, 199, 255)
    tLabel.TextSize = 26
    tLabel.Font = Enum.Font.GothamBold
    tLabel.TextXAlignment = Enum.TextXAlignment.Left
    tLabel.Parent = main

    local dLabel = Instance.new("TextLabel")
    dLabel.Size = UDim2.new(0, 200, 0, 30)
    dLabel.Position = UDim2.new(0, 100, 0, 55)
    dLabel.BackgroundTransparency = 1
    dLabel.Text = desc
    dLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    dLabel.TextSize = 18
    dLabel.Font = Enum.Font.Gotham
    dLabel.TextXAlignment = Enum.TextXAlignment.Left
    dLabel.Parent = main

    main:TweenPosition(UDim2.new(1, -340, 0.8, 0), "Out", "Quart", 0.5, true)

    task.delay(duration or 5, function()
        main:TweenPosition(UDim2.new(1, 10, 0.8, 0), "In", "Quart", 0.5, true, function()
            screenGui:Destroy()
        end)
    end)
end

return NotifyLib
