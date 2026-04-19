-- Инициализация библиотеки интерфейса
local Library = loadstring(game:HttpGet("https://githubusercontent.com"))()
local Window = Library.CreateLib("Brainrot Tsunami Admin", "BloodTheme")

-- Вкладка
local Main = Window:NewTab("Main")
local Section = Main:NewSection("Money & Farm")

-- Переменная для количества денег
local amountToGet = 0

Section:NewTextBox("Кол-во денег (циклов)", "Например: 100", function(val)
    amountToGet = tonumber(val)
end)

Section:NewButton("Запустить начисление", "Имитация победы", function()
    if amountToGet == nil or amountToGet <= 0 then return end
    
    -- Пытаемся найти событие победы в ReplicatedStorage
    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("WinEvent") or 
                   game:GetService("ReplicatedStorage"):FindFirstChild("AddCash") or
                   game:GetService("ReplicatedStorage"):FindFirstChild("GiveMoney")

    for i = 1, amountToGet do
        if remote then
            remote:FireServer()
        end
        
        -- Попытка телепорта к финишу (часто дает деньги автоматически)
        local finish = game.Workspace:FindFirstChild("Finish") or game.Workspace:FindFirstChild("EndPart")
        if finish and game.Players.LocalPlayer.Character then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = finish.CFrame
        end
        
        task.wait(0.1) -- Небольшая задержка для стабильности
    end
end)

Section:NewToggle("Auto Collect Coins", "Собирать монеты вокруг", function(state)
    _G.CollectCoins = state
    while _G.CollectCoins do
        for _, obj in pairs(game.Workspace:GetChildren()) do
            if obj.Name == "Coin" or obj.Name == "Money" or obj:FindFirstChild("TouchInterest") then
                if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, obj, 0)
                    firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, obj, 1)
                end
            end
        end
        task.wait(0.5)
    end
end)

-- Анти-АФК
local vu = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
   vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
   task.wait(1)
   vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)
