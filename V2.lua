
--==================================================
-- 💜 HOANG HUB | GET KEY + AUTO OPEN
-- Android Executor
--==================================================

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local WORKER = "https://hoang-hub-key.maotinh110.workers.dev"
local LINKVERTISE_URL = "https://link-center.net/10945081/412utmALGykX"

local req = request or http_request or
    (syn and syn.request)

if not req then
    warn("Executor khong ho tro HTTP request")
    return
end

-- Xoa giao dien cu
for _, name in ipairs({"HOANG_GETKEY", "HOANG_HUB"}) do
    local old = CoreGui:FindFirstChild(name)
    if old then old:Destroy() end
end

local function create(class, parent, props)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    create("UICorner", obj, {
        CornerRadius = UDim.new(0, radius or 10)
    })
end

local function stroke(obj, color)
    create("UIStroke", obj, {
        Color = color or Color3.fromRGB(150,75,255),
        Thickness = 1.5
    })
end

local purple = Color3.fromRGB(130,65,210)
local white = Color3.fromRGB(245,240,255)
local dark = Color3.fromRGB(23,20,32)

--==================================================
-- MENU CHINH (MAU)
--==================================================

local function OpenHoangHub()
    local old = CoreGui:FindFirstChild("HOANG_HUB")
    if old then old:Destroy() end

    local hub = create("ScreenGui", CoreGui, {
        Name = "HOANG_HUB",
        ResetOnSpawn = false
    })

    local frame = create("Frame", hub, {
        Size = UDim2.fromOffset(570,370),
        Position = UDim2.new(.5,-285,.5,-185),
        BackgroundColor3 = dark,
        Active = true,
        Draggable = true
    })
    round(frame,12)
    stroke(frame)

    local header = create("TextLabel",frame,{
        Size = UDim2.new(1,0,0,48),
        BackgroundColor3 = Color3.fromRGB(42,25,60),
        Text = "💜 HOANG HUB | 99 ĐÊM",
        TextColor3 = white,
        Font = Enum.Font.GothamBold,
        TextSize = 19
    })
    round(header,10)

    local close = create("TextButton",frame,{
        Size = UDim2.fromOffset(38,32),
        Position = UDim2.new(1,-45,0,8),
        BackgroundColor3 = Color3.fromRGB(190,45,70),
        Text = "X",
        TextColor3 = white,
        Font = Enum.Font.GothamBold,
        TextSize = 16
    })
    round(close,8)
    close.MouseButton1Click:Connect(function()
        hub:Destroy()
    end)

    local content = create("Frame",frame,{
        Size = UDim2.new(1,-20,1,-65),
        Position = UDim2.fromOffset(10,55),
        BackgroundTransparency = 1
    })

    local message = create("TextLabel",content,{
        Size = UDim2.new(1,0,0,50),
        BackgroundTransparency = 1,
        Text = "CHÀO MỪNG ĐẾN HOANG HUB",
        TextColor3 = white,
        Font = Enum.Font.GothamBold,
        TextSize = 18
    })

    local function addButton(text, y, callback)
        local b = create("TextButton",content,{
            Size = UDim2.new(1,-20,0,42),
            Position = UDim2.fromOffset(10,y),
            BackgroundColor3 = Color3.fromRGB(48,34,68),
            Text = text,
            TextColor3 = white,
            Font = Enum.Font.GothamBold,
            TextSize = 14
        })
        round(b,8)
        stroke(b)
        b.MouseButton1Click:Connect(callback)
    end

    addButton("⚡ FIX LAG",65,function()
        message.Text = "Đã chọn FIX LAG"
    end)

    addButton("📍 DỊCH CHUYỂN",115,function()
        message.Text = "Đã chọn DỊCH CHUYỂN"
    end)

    addButton("👤 NHÂN VẬT",165,function()
        message.Text = "Đã chọn NHÂN VẬT"
    end)

    addButton("🧲 BRING",215,function()
        message.Text = "Đã chọn BRING"
    end)

    addButton("🌲 AUTO FARM",265,function()
        message.Text = "Đã chọn AUTO FARM"
    end)
end

--==================================================
-- GET KEY GUI
--==================================================

local gui = create("ScreenGui",CoreGui,{
    Name = "HOANG_GETKEY",
    ResetOnSpawn = false
})

local main = create("Frame",gui,{
    Size = UDim2.fromOffset(330,270),
    Position = UDim2.new(.5,-165,.5,-135),
    BackgroundColor3 = dark,
    Active = true,
    Draggable = true
})
round(main,12)
stroke(main)

create("TextLabel",main,{
    Size = UDim2.new(1,0,0,40),
    Position = UDim2.fromOffset(0,5),
    BackgroundTransparency = 1,
    Text = "HOANG HUB",
    TextColor3 = Color3.fromRGB(220,175,255),
    Font = Enum.Font.GothamBold,
    TextSize = 21
})

create("TextLabel",main,{
    Size = UDim2.new(1,0,0,25),
    Position = UDim2.fromOffset(0,45),
    BackgroundTransparency = 1,
    Text = "GET KEY SYSTEM • 24 HOURS",
    TextColor3 = white,
    Font = Enum.Font.GothamBold,
    TextSize = 13
})

local input = create("TextBox",main,{
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,85),
    BackgroundColor3 = Color3.fromRGB(43,36,57),
    PlaceholderText = "Enter your key...",
    Text = "",
    TextColor3 = white,
    PlaceholderColor3 = Color3.fromRGB(160,150,175),
    Font = Enum.Font.Gotham,
    TextSize = 14,
    ClearTextOnFocus = false
})
round(input,8)

local function makeButton(text,y)
    local b = create("TextButton",main,{
        Size = UDim2.new(1,-40,0,38),
        Position = UDim2.fromOffset(20,y),
        BackgroundColor3 = purple,
        Text = text,
        TextColor3 = white,
        Font = Enum.Font.GothamBold,
        TextSize = 14
    })
    round(b,8)
    return b
end

local get = makeButton("GET KEY",140)
local verify = makeButton("VERIFY KEY",185)

local status = create("TextLabel",main,{
    Size = UDim2.new(1,-20,0,25),
    Position = UDim2.fromOffset(10,230),
    BackgroundTransparency = 1,
    Text = "Status: Waiting...",
    TextColor3 = Color3.fromRGB(190,170,220),
    Font = Enum.Font.Gotham,
    TextSize = 12
})

--==================================================
-- GET KEY
--==================================================

get.MouseButton1Click:Connect(function()
    if typeof(openurl) == "function" then
        local ok = pcall(openurl,LINKVERTISE_URL)
        if ok then
            status.Text = "Opening Linkvertise..."
        else
            status.Text = "Cannot open link"
        end
    elseif typeof(setclipboard) == "function" then
        setclipboard(LINKVERTISE_URL)
        status.Text = "Link copied to clipboard!"
    else
        status.Text = "Cannot open link in executor"
    end
end)

--==================================================
-- VERIFY KEY
--==================================================

local checking = false

verify.MouseButton1Click:Connect(function()
    if checking then return end

    local key = input.Text:gsub("^%s+",""):gsub("%s+$","")

    if key == "" then
        status.Text = "Please enter your key!"
        return
    end

    checking = true
    verify.Text = "CHECKING..."

    local ok, response = pcall(function()
        return req({
            Url = WORKER .. "/verify",
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = HttpService:JSONEncode({
                key = key
            })
        })
    end)

    checking = false
    verify.Text = "VERIFY KEY"

    if not ok or not response then
        status.Text = "Connection failed!"
        return
    end

    local decoded, data = pcall(function()
        return HttpService:JSONDecode(response.Body)
    end)

    if not decoded or type(data) ~= "table" then
        status.Text = "Invalid server response!"
        return
    end

    if data.success == true then
        status.Text = "KEY VERIFIED!"
        task.wait(0.5)
        gui:Destroy()
        OpenHoangHub()
    else
        status.Text = data.message or "Invalid key!"
    end
end)
