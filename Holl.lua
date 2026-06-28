-- =================================================================================
-- SWILL PHANTOM // TSUM BETA // VERSION 26.09.25
-- РЕАЛИЗАЦИЯ: ФАНТОМНОЕ МЕНЮ, ESP, AUTO-FARM
-- =================================================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- [КОНФИГУРАЦИЯ СИСТЕМЫ]
local Swill = {
    Settings = {
        ESP = false,
        AutoSell = false,
        AutoBuy = false,
        Rarity = "legendary",
        MoneyToKeep = 0
    },
    Data = {"common", "uncommon", "rare", "epic", "legendary"}
}

-- [ДВИЖОК UI]
local Screen = Instance.new("ScreenGui", CoreGui)
Screen.Name = "SwillPhantomUI"

local Menu = Instance.new("Frame", Screen)
Menu.Size = UDim2.new(0.35, 0, 0.4, 0)
Menu.Position = UDim2.new(0.32, 0, 0.3, 0)
Menu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Menu.BackgroundTransparency = 0.2
Menu.Active = true
Menu.Draggable = true -- Встроена поддержка перетаскивания

local UICorner = Instance.new("UICorner", Menu)
UICorner.CornerRadius = UDim.new(0, 10)

-- [ГЕНЕРАТОР КНОПОК]
local function AddBtn(text, pos, callback)
    local btn = Instance.new("TextButton", Menu)
    btn.Size = UDim2.new(0.9, 0, 0.12, 0)
    btn.Position = pos
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- [ИНТЕРФЕЙС]
AddBtn("TOGGLE ESP", UDim2.new(0.05, 0, 0.05, 0), function(b) 
    Swill.Settings.ESP = not Swill.Settings.ESP
    b.Text = "ESP: " .. (Swill.Settings.ESP and "ON" or "OFF")
end)

AddBtn("RARITY: " .. Swill.Settings.Rarity, UDim2.new(0.05, 0, 0.2, 0), function(b)
    local idx = table.find(Swill.Data, Swill.Settings.Rarity)
    Swill.Settings.Rarity = Swill.Data[(idx % #Swill.Data) + 1]
    b.Text = "RARITY: " .. Swill.Settings.Rarity
end)

AddBtn("AUTO SELL", UDim2.new(0.05, 0, 0.35, 0), function(b)
    Swill.Settings.AutoSell = not Swill.Settings.AutoSell
    b.Text = "AUTO SELL: " .. (Swill.Settings.AutoSell and "ON" or "OFF")
end)

AddBtn("AUTO BUY", UDim2.new(0.05, 0, 0.5, 0), function(b)
    Swill.Settings.AutoBuy = not Swill.Settings.AutoBuy
    b.Text = "AUTO BUY: " .. (Swill.Settings.AutoBuy and "ON" or "OFF")
end)

-- [ESP ЛОГИКА - РАБОТАЕТ С WORKSPACE.MODEL]
RunService.RenderStepped:Connect(function()
    if not Swill.Settings.ESP then return end
    
    -- Сканируем только модели в Workspace
    for _, item in pairs(Workspace:GetChildren()) do
        if item.Name == "Model" and item:FindFirstChild("Rarity") then
            -- Фильтрация по выбранной редкости
            if item.Rarity.Value == Swill.Settings.Rarity then
                if not item:FindFirstChild("SwillHighlight") then
                    local h = Instance.new("Highlight", item)
                    h.Name = "SwillHighlight"
                    h.FillColor = Color3.new(1, 1, 1)
                    h.OutlineColor = Color3.new(0, 1, 1)
                    
                    local bb = Instance.new("BillboardGui", item)
                    bb.AlwaysOnTop = true
                    bb.Size = UDim2.new(0, 200, 0, 50)
                    local txt = Instance.new("TextLabel", bb)
                    txt.Text = "ITEM: " .. item.Rarity.Value
                    txt.TextColor3 = Color3.new(1, 1, 1)
                    txt.BackgroundTransparency = 1
                end
            else
                if item:FindFirstChild("SwillHighlight") then item.SwillHighlight:Destroy() end
                if item:FindFirstChild("BillboardGui") then item.BillboardGui:Destroy() end
            end
        end
    end
end)

-- [АВТО-ФАРМ ЛОГИКА]
task.spawn(function()
    while true do
        task.wait(1)
        if Swill.Settings.AutoSell then
            -- ВАЖНО: Сюда вписывается путь к RemoteEvent для продажи
            print("Swill: Selling items of rarity " .. Swill.Settings.Rarity)
        end
        if Swill.Settings.AutoBuy then
            -- ВАЖНО: Сюда вписывается путь к RemoteEvent для покупки
            print("Swill: Buying items of rarity " .. Swill.Settings.Rarity)
        end
    end
end)

print("SWILL SYSTEM: UI перетаскиваемый, ESP активен на Workspace.Model")
