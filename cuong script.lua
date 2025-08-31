-- Tải UI Redz Script từ URL
loadstring(game:HttpGet("https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/refs/heads/main/UiREDzV2.lua"))()

-- Tạo cửa sổ chính
local Window = MakeWindow({
    Hub = {
        Title = "Lý Nam Cường script",
        Animation = "Cường mê gái vó tu script"
    },
    Key = {
        KeySystem = false,
        Title = "Key System",
        Description = "",
        KeyLink = "",
        Keys = {"1234"},
        Notifi = {
            Notifications = true,
            CorrectKey = "Running the Script...",
            Incorrectkey = "The key is incorrect",
            CopyKeyLink = "Copied to Clipboard"
        }
    }
})

-- Tạo nút minimize cửa sổ
MinimizeButton({
    Image = "http://www.roblox.com/asset/?id=72939512240078",
    Size = {60, 60},
    Color = Color3.fromRGB(10, 10, 10),
    Corner = true,
    Stroke = false,
    StrokeColor = Color3.fromRGB(255, 0, 0)
})

-- Tạo các tab trong giao diện người dùng
local Tab1o = MakeTab({Name = "grow a garden"})
local Tab2o = MakeTab({Name = "hunty zombie"})
--========================================
-- Tab AutoBuy
--========================================
local Tab3o = MakeTab({Name = "AutoBuy"})

-- Trạng thái AutoBuy
local autobuy = {Seeds = false, Gear = false, All = false}

-- Lấy RemoteEvents trong ReplicatedStorage
local Rep = game:GetService("ReplicatedStorage")
local Remotes = Rep:WaitForChild("Remotes")

-- Danh sách seeds trong shop Sam
local seedList = {
    "Carrot","Strawberry","Blueberry","Orange Tulip","Tomato","Corn","Daffodil","Watermelon",
    "Pumpkin","Apple","Bamboo","Coconut","Cactus","Dragon Fruit","Mango","Grape","Mushroom",
    "Pepper","Cacao","Beanstalk","Ember Lily","Sugar Apple","Burning Bud","Giant Pinecone",
    "Elder Strawberry","Romanesco"
}

-- Danh sách gear trong Gear Shop
local gearList = {
    "Watering Can","Trading Ticket","Trowel","Recall Wrench",
    "Basic Sprinkler","Advanced Sprinkler","Godly Sprinkler","Master Sprinkler",
    "Magnifying Glass","Cleaning Spray",
    "Night Staff","Star Caller","Nectar Staff",
    "Honey Sprinkler","Spritzer Sprinkler","Sweet Soaker Sprinkler",
    "Pollinated Mutation Spray","Shocked Mutation Spray"
}

-- Hàm AutoBuy Seeds
local function startAutoBuySeeds()
    task.spawn(function()
        while autobuy.Seeds do
            for _, seed in ipairs(seedList) do
                if not autobuy.Seeds then break end
                Remotes.BuySeed:FireServer(seed, 1)
                task.wait(1)
            end
        end
    end)
end

-- Hàm AutoBuy Gear
local function startAutoBuyGear()
    task.spawn(function()
        while autobuy.Gear do
            for _, gear in ipairs(gearList) do
                if not autobuy.Gear then break end
                Remotes.BuyGear:FireServer(gear, 1)
                task.wait(1)
            end
        end
    end)
end

-- Hàm AutoBuy All (Seeds + Gear)
local function startAutoBuyAll()
    task.spawn(function()
        while autobuy.All do
            -- Loop seeds
            for _, seed in ipairs(seedList) do
                if not autobuy.All then break end
                Remotes.BuySeed:FireServer(seed, 1)
                task.wait(0.5)
            end

            -- Loop gears
            for _, gear in ipairs(gearList) do
                if not autobuy.All then break end
                Remotes.BuyGear:FireServer(gear, 1)
                task.wait(0.5)
            end
        end
    end)
end

-- Toggle AutoBuy Seeds
AddToggle(Tab3o, {
    Name = "AutoBuy Seeds",
    Default = false,
    Callback = function(state)
        autobuy.Seeds = state
        if state then startAutoBuySeeds() end
    end
})

-- Toggle AutoBuy Gear
AddToggle(Tab3o, {
    Name = "AutoBuy Gear",
    Default = false,
    Callback = function(state)
        autobuy.Gear = state
        if state then startAutoBuyGear() end
    end
})

-- Toggle AutoBuy All
AddToggle(Tab3o, {
    Name = "AutoBuy All (Seeds + Gear)",
    Default = false,
    Callback = function(state)
        autobuy.All = state
        if state then startAutoBuyAll() end
    end
})
--========================================
-- Các nút Tab1 & Tab2
--========================================

-- Nút "speed hub"
AddButton(Tab1o, {
    Name = "speed hub",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua"))()
    end
})

-- Nút "zombie" trên Tab2
AddButton(Tab2o, {
    Name = "zombie",
    Callback = function()
        script_key = "(script_key)."  
        loadstring(game:HttpGet("https://raw.githubusercontent.com/mazino45/main/refs/heads/main/MainScript.lua"))()
    end
})

-- Nút "ak gaming" trên Tab1
AddButton(Tab1o, {
    Name = "ak gaming",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hehej97/AkGamingEzv2.1/refs/heads/main/AKGaming.lua"))()
    end
})