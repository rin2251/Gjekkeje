local NotifyLib = {}

function NotifyLib.Show(title, desc, duration)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "XerionNotify"
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.Parent = game:GetService("CoreGui")

    local main = Instance.new("Frame")
    main.Name = "MainFrame"
    -- ใช้ Scale เพื่อให้ขนาดสัมพันธ์กับความกว้าง/สูงของจอ
    main.Size = UDim2.new(0.2, 0, 0.12, 0) 
    main.Position = UDim2.new(1.1, 0, 0.85, 0) -- เริ่มจากนอกจอทางขวา
    main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
    main.BackgroundTransparency = 0.1
    main.BorderSizePixel = 0
    main.Parent = screenGui

    -- ล็อคสัดส่วน UI ไม่ให้เบี้ยวเวลาขยายหน้าจอ
    local aspect = Instance.new("UIAspectRatioConstraint")
    aspect.AspectRatio = 3.2
    aspect.Parent = main

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0.2, 0)
    corner.Parent = main

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(88, 199, 255)
    stroke.Thickness = 2
    stroke.Parent = main

    local icon = Instance.new("ImageLabel")
    icon.Name = "Logo"
    icon.Size = UDim2.new(0.25, 0, 0.7, 0)
    icon.Position = UDim2.new(0.05, 0, 0.5, 0)
    icon.AnchorPoint = Vector2.new(0, 0.5)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://1000013300" -- ใส่ ID โลโก้ของคุณ
    icon.Parent = main

    local tLabel = Instance.new("TextLabel")
    tLabel.Name = "Title"
    tLabel.Size = UDim2.new(0.6, 0, 0.3, 0)
    tLabel.Position = UDim2.new(0.35, 0, 0.25, 0)
    tLabel.BackgroundTransparency = 1
    tLabel.Text = title:upper()
    tLabel.TextColor3 = Color3.fromRGB(88, 199, 255)
    tLabel.TextScaled = true -- ปรับขนาดตัวอักษรตามขนาดจออัตโนมัติ
    tLabel.Font = Enum.Font.GothamBold
    tLabel.TextXAlignment = Enum.TextXAlignment.Left
    tLabel.Parent = main

    local dLabel = Instance.new("TextLabel")
    dLabel.Name = "Desc"
    dLabel.Size = UDim2.new(0.6, 0, 0.2, 0)
    dLabel.Position = UDim2.new(0.35, 0, 0.55, 0)
    dLabel.BackgroundTransparency = 1
    dLabel.Text = desc
    dLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    dLabel.TextScaled = true -- ปรับขนาดตัวอักษรตามขนาดจออัตโนมัติ
    dLabel.Font = Enum.Font.Gotham
    dLabel.TextXAlignment = Enum.TextXAlignment.Left
    dLabel.Parent = main

    -- Animation: เลื่อนเข้ามาในจอ (อิงตาม Scale)
    main:TweenPosition(UDim2.new(0.78, 0, 0.85, 0), "Out", "Quart", 0.5, true)

    task.delay(duration or 5, function()
        main:TweenPosition(UDim2.new(1.1, 0, 0.85, 0), "In", "Quart", 0.5, true, function()
            screenGui:Destroy()
        end)
    end)
end

return NotifyLib
