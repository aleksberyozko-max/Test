-- 🔥 MAX AGGRESSIVE SEED SPAWNER | Grow a Garden 2
-- Non-visual (пытается влиять на сервер)

local player = game.Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local ReplicatedStorage = RS

print("🔥 Запуск MAX AGGRESSIVE SEED SPAWNER...")

-- Сбор ВСЕХ возможных RemoteEvent / RemoteFunction
local remotes = {}
for _, obj in ipairs(game:GetDescendants()) do
    if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
        local name = obj.Name:lower()
        if name:find("seed") or name:find("buy") or name:find("give") or name:find("plant") or name:find("item") or name:find("purchase") then
            table.insert(remotes, obj)
            print("[+] Remote найден: " .. obj:GetFullName())
        end
    end
end

print("Найдено " .. #remotes .. " потенциальных Remote для семян.")

local seedsList = {
    "Bamboo", "Mushroom", "Strawberry", "Blueberry", "Tomato", 
    "Corn", "Pineapple", "Cactus", "Apple", "Tulip", 
    "Rainbow", "Golden", "Legendary", "Mythic"
}

local function superAggressiveSpawn(seedName, count)
    for i = 1, count do
        for _, remote in ipairs(remotes) do
            pcall(function()
                if remote:IsA("RemoteEvent") then
                    -- Несколько способов вызова
                    remote:FireServer(seedName, 1)
                    remote:FireServer(seedName, 999999)
                    remote:FireServer(seedName, count, true)
                    remote:FireServer({Type = seedName, Amount = 999})
                elseif remote:IsA("RemoteFunction") then
                    remote:InvokeServer(seedName, count)
                    remote:InvokeServer(seedName)
                end
            end)
        end
        task.wait(0.025) -- Максимально агрессивно
    end
end

-- Авто-спавн в фоне
task.spawn(function()
    while true do
        for _, seed in ipairs(seedsList) do
            pcall(function()
                superAggressiveSpawn(seed, 25)
            end)
        end
        task.wait(8) -- Каждые 8 секунд новый цикл
    end
end)

-- GUI
local sg = Instance.new("ScreenGui")
sg.ResetOnSpawn = false
sg.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 360, 0, 500)
frame.Position = UDim2.new(0.5, -180, 0.5, -250)
frame.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
frame.Parent = sg
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,60)
title.Text = "🔥 MAX AGGRESSIVE SPAWNER"
title.TextColor3 = Color3.fromRGB(255, 60, 60)
title.BackgroundTransparency = 1
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,0,0,40)
status.Position = UDim2.new(0,0,0,60)
status.Text = "Статус: Активен (Non-Visual)"
status.TextColor3 = Color3.fromRGB(0, 255, 100)
status.BackgroundTransparency = 1
status.TextScaled = true
status.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.9,0,0,70)
btn.Position = UDim2.new(0.05,0,0,120)
btn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
btn.Text = "🚀 СПАВН ВСЕХ СЕМЯН x100"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.Parent = frame
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

btn.MouseButton1Click:Connect(function()
    status.Text = "🔥 Спавним все семена..."
    for _, seed in ipairs(seedsList) do
        superAggressiveSpawn(seed, 100)
    end
    status.Text = "✅ Цикл завершён"
end)

print("✅ MAX AGGRESSIVE SPAWNER запущен! Перезайди после спавна и проверь инвентарь.")
