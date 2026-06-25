-- === Fake Garama Visual для Трейдов - Steal a Brainrot ===
-- Только визуальный эффект. Другой игрок ничего не увидит по-настоящему.

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")

print("🧂 Fake Garama Trade Visual v2 загружен")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FakeGaramaTrade"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 380, 0, 260)
Main.Position = UDim2.new(0.5, -190, 0.5, -130)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 14)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 55)
Title.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
Title.Text = "🧂 FAKE GARAMA ДЛЯ ТРЕЙДА"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local AmountBox = Instance.new("TextBox")
AmountBox.Size = UDim2.new(0.75, 0, 0, 45)
AmountBox.Position = UDim2.new(0.125, 0, 0.32, 0)
AmountBox.Text = "100000"
AmountBox.PlaceholderText = "Сколько Garama показать"
AmountBox.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
AmountBox.TextColor3 = Color3.new(1,1,1)
AmountBox.TextScaled = true
AmountBox.Parent = Main

local ShowBtn = Instance.new("TextButton")
ShowBtn.Size = UDim2.new(0.75, 0, 0, 55)
ShowBtn.Position = UDim2.new(0.125, 0, 0.55, 0)
ShowBtn.BackgroundColor3 = Color3.fromRGB(0, 190, 80)
ShowBtn.Text = "ПОКАЗАТЬ GARAMA В ТРЕЙДЕ"
ShowBtn.TextColor3 = Color3.new(1,1,1)
ShowBtn.TextScaled = true
ShowBtn.Font = Enum.Font.GothamSemibold
ShowBtn.Parent = Main

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 35)
Status.Position = UDim2.new(0, 0, 0.82, 0)
Status.BackgroundTransparency = 1
Status.Text = "Готово к показу"
Status.TextColor3 = Color3.fromRGB(80, 255, 120)
Status.TextScaled = true
Status.Parent = Main

local function showFakeGarama()
    local count = AmountBox.Text
    
    -- Основное уведомление
    StarterGui:SetCore("SendNotification", {
        Title = "🧂 Твоя Garama",
        Text = "В трейде: " .. count .. " Garama",
        Duration = 7
    })
    
    -- Уведомление якобы для оппонента
    StarterGui:SetCore("SendNotification", {
        Title = "Trade",
        Text = "Оппонент видит твои " .. count .. " Garama",
        Duration = 5
    })
    
    print("✅ ФЕЙК Garama показан: " .. count)
    Status.Text = "Показал " .. count .. " Garama"
    
    -- Спам уведомлениями для большего эффекта
    task.delay(1, function()
        StarterGui:SetCore("SendNotification", {
            Title = "🧂 Garama",
            Text = count .. " Garama доступно для трейда",
            Duration = 4
        })
    end)
end

ShowBtn.MouseButton1Click:Connect(showFakeGarama)

-- Можно двигать окно
local dragging
Main.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
    end
end)

Main.InputChanged:Connect(function(inp)
    if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = inp.Position - Main.InputBegan.Position -- упрощённо
        Main.Position = UDim2.new(Main.Position.X.Scale, Main.Position.X.Offset + delta.X, Main.Position.Y.Scale, Main.Position.Y.Offset + delta.Y)
    end
end)

print("✅ Скрипт загружен. Введи количество и жми кнопку перед трейдом.")
