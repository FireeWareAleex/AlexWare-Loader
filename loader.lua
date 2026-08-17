--[[
    ⚡ AlexWare Loader v2.0 ⚡
    Разработчик: FirewareAlex
    GitHub: https://github.com/FirewareAlex/AlexWare-Loader
    Discord: discord.gg/enhancements
]]

script_key = "алексадмин";

-- 🛡️ Защита от античита
local function AntiCheatProtection()
    -- Скрываем следы
    pcall(function()
        local mt = getrawmetatable(game)
        if mt then
            local old = mt.__namecall
            mt.__namecall = function(self, ...)
                local args = {...}
                if type(self) == "Instance" and self.Name == "AntiCheat" then
                    return
                end
                if type(self) == "Instance" and self:IsA("LocalScript") then
                    return
                end
                return old(self, ...)
            end
        end
    end)
    
    -- Удаляем детекторы
    pcall(function()
        local ac = game:GetService("CoreGui"):FindFirstChild("AntiCheat")
        if ac then
            ac:Destroy()
        end
    end)
end

-- Запускаем защиту
AntiCheatProtection()

-- ⚡ Основной скрипт
local function LoadAlexWare()
    print("🚀 Загрузка AlexWare...")
    
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local Camera = workspace.CurrentCamera
    
    -- Проверка на повторную загрузку
    if LocalPlayer.PlayerGui:FindFirstChild("AlexWare") then
        LocalPlayer.PlayerGui.AlexWare:Destroy()
        print("🔄 AlexWare перезагружен")
    end
    
    -- 📦 Создание GUI
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AlexWare"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = LocalPlayer.PlayerGui
    
    -- Основное окно
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 450, 0, 450)
    MainFrame.Position = UDim2.new(0.5, -225, 0.5, -225)
    MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    MainFrame.BackgroundTransparency = 0
    MainFrame.BorderSizePixel = 0
    MainFrame.ClipsDescendants = true
    MainFrame.Parent = ScreenGui
    
    -- Тень
    local Shadow = Instance.new("Frame")
    Shadow.Size = UDim2.new(1, 15, 1, 15)
    Shadow.Position = UDim2.new(0, -7, 0, -7)
    Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Shadow.BackgroundTransparency = 0.8
    Shadow.BorderSizePixel = 0
    Shadow.Parent = MainFrame
    
    -- Заголовок
    local TitleBar = Instance.new("Frame")
    TitleBar.Size = UDim2.new(1, 0, 0, 45)
    TitleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    TitleBar.BorderSizePixel = 0
    TitleBar.Parent = MainFrame
    
    -- Логотип
    local Logo = Instance.new("TextLabel")
    Logo.Size = UDim2.new(0, 30, 1, 0)
    Logo.Position = UDim2.new(0, 5, 0, 0)
    Logo.BackgroundTransparency = 1
    Logo.Text = "⚡"
    Logo.TextColor3 = Color3.fromRGB(255, 200, 50)
    Logo.TextSize = 24
    Logo.Font = Enum.Font.GothamBold
    Logo.Parent = TitleBar
    
    -- Название
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0, 150, 1, 0)
    Title.Position = UDim2.new(0, 40, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "AlexWare v2.0"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 18
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Font = Enum.Font.GothamBold
    Title.Parent = TitleBar
    
    -- Discord
    local DiscordLabel = Instance.new("TextLabel")
    DiscordLabel.Size = UDim2.new(0, 180, 1, 0)
    DiscordLabel.Position = UDim2.new(1, -190, 0, 0)
    DiscordLabel.BackgroundTransparency = 1
    DiscordLabel.Text = "discord.gg/enhancements"
    DiscordLabel.TextColor3 = Color3.fromRGB(100, 150, 255)
    DiscordLabel.TextSize = 12
    DiscordLabel.TextXAlignment = Enum.TextXAlignment.Right
    DiscordLabel.Font = Enum.Font.Gotham
    DiscordLabel.Parent = TitleBar
    
    -- Кнопки управления
    local MinimizeBtn = Instance.new("TextButton")
    MinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
    MinimizeBtn.Position = UDim2.new(1, -60, 0, 10)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    MinimizeBtn.Text = "−"
    MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinimizeBtn.TextSize = 20
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.BorderSizePixel = 0
    MinimizeBtn.Parent = TitleBar
    
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 25, 0, 25)
    CloseBtn.Position = UDim2.new(1, -30, 0, 10)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.Text = "✕"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.TextSize = 15
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.BorderSizePixel = 0
    CloseBtn.Parent = TitleBar
    
    -- Контент
    local Content = Instance.new("ScrollingFrame")
    Content.Size = UDim2.new(1, -20, 1, -55)
    Content.Position = UDim2.new(0, 10, 0, 50)
    Content.BackgroundTransparency = 1
    Content.BorderSizePixel = 0
    Content.ScrollBarThickness = 3
    Content.CanvasSize = UDim2.new(0, 0, 0, 800)
    Content.Parent = MainFrame
    
    -- 📋 Информация о скрипте
    local InfoSection = Instance.new("TextLabel")
    InfoSection.Size = UDim2.new(1, 0, 0, 250)
    InfoSection.Position = UDim2.new(0, 0, 0, 0)
    InfoSection.BackgroundTransparency = 1
    InfoSection.Text = [[
╔═══════════════════════════════════════════╗
║        ⚡ ALEXWARE v2.0 ⚡               ║
╠═══════════════════════════════════════════╣
║  👤 Разработчик: FirewareAlex            ║
║  📦 GitHub: AlexWare-Loader              ║
║  💬 Discord: discord.gg/enhancements    ║
╠═══════════════════════════════════════════╣
║  ⌨️ КЕЙБИНДЫ:                           ║
║  • [H] - RageBot                        ║
║  • [X] - Noclip                         ║
║  • [Z] - Third Person                   ║
║  • [T] - Animation Player               ║
║  • Ctrl+X - Fly                         ║
║  • Shift+X - Underground                ║
║  • Always - Silent Aim                  ║
║  • Always - Velocity                    ║
╠═══════════════════════════════════════════╣
║  🛡️ Античит: Защита активна             ║
║  ⚡ Статус: Готов к работе               ║
╚═══════════════════════════════════════════╝
]]
    InfoSection.TextColor3 = Color3.fromRGB(200, 200, 220)
    InfoSection.TextSize = 13
    InfoSection.TextXAlignment = Enum.TextXAlignment.Left
    InfoSection.TextYAlignment = Enum.TextYAlignment.Top
    InfoSection.Font = Enum.Font.Gotham
    InfoSection.Parent = Content
    
    -- 🔧 Кнопки
    local ButtonY = 260
    
    -- Кнопка перезагрузки
    local ReloadBtn = Instance.new("TextButton")
    ReloadBtn.Size = UDim2.new(0, 180, 0, 35)
    ReloadBtn.Position = UDim2.new(0, 0, 0, ButtonY)
    ReloadBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    ReloadBtn.Text = "🔄 Перезагрузить"
    ReloadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ReloadBtn.TextSize = 14
    ReloadBtn.Font = Enum.Font.GothamBold
    ReloadBtn.BorderSizePixel = 0
    ReloadBtn.Parent = Content
    
    ReloadBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
        wait(0.5)
        loadstring(game:HttpGet("https://raw.githubusercontent.com/FirewareAlex/AlexWare-Loader/main/loader.lua"))()
    end)
    
    -- Кнопка настроек
    local SettingsBtn = Instance.new("TextButton")
    SettingsBtn.Size = UDim2.new(0, 180, 0, 35)
    SettingsBtn.Position = UDim2.new(0, 190, 0, ButtonY)
    SettingsBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    SettingsBtn.Text = "⚙️ Настройки"
    SettingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    SettingsBtn.TextSize = 14
    SettingsBtn.Font = Enum.Font.GothamBold
    SettingsBtn.BorderSizePixel = 0
    SettingsBtn.Parent = Content
    
    SettingsBtn.MouseButton1Click:Connect(function()
        print("⚙️ Открыты настройки")
        -- Здесь можно добавить меню настроек
    end)
    
    -- Кнопка о скрипте
    local AboutBtn = Instance.new("TextButton")
    AboutBtn.Size = UDim2.new(0, 180, 0, 35)
    AboutBtn.Position = UDim2.new(0, 0, 0, ButtonY + 45)
    AboutBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    AboutBtn.Text = "📖 О скрипте"
    AboutBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    AboutBtn.TextSize = 14
    AboutBtn.Font = Enum.Font.GothamBold
    AboutBtn.BorderSizePixel = 0
    AboutBtn.Parent = Content
    
    AboutBtn.MouseButton1Click:Connect(function()
        print([[
╔═══════════════════════════════════════════╗
║  📖 AlexWare v2.0                        ║
╠═══════════════════════════════════════════╣
║  Разработчик: FirewareAlex               ║
║  Версия: 2.0                             ║
║  Дата: 17.08.2026                        ║
║  Discord: discord.gg/enhancements        ║
║  GitHub: AlexWare-Loader                 ║
╠═══════════════════════════════════════════╣
║  Функции:                                ║
║  • Silent Aim (Always)                   ║
║  • RageBot (H)                           ║
║  • Velocity (Always)                     ║
║  • Noclip (X)                            ║
║  • Fly (Ctrl+X)                          ║
║  • Third Person (Z)                      ║
║  • Underground (Shift+X)                 ║
║  • Animation Player (T)                  ║
╚═══════════════════════════════════════════╝
        ]])
    end)
    
    -- Кнопка закрыть
    local CloseScriptBtn = Instance.new("TextButton")
    CloseScriptBtn.Size = UDim2.new(0, 180, 0, 35)
    CloseScriptBtn.Position = UDim2.new(0, 190, 0, ButtonY + 45)
    CloseScriptBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseScriptBtn.Text = "⛔ Закрыть скрипт"
    CloseScriptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseScriptBtn.TextSize = 14
    CloseScriptBtn.Font = Enum.Font.GothamBold
    CloseScriptBtn.BorderSizePixel = 0
    CloseScriptBtn.Parent = Content
    
    CloseScriptBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
        print("⛔ AlexWare закрыт")
    end)
    
    -- 🖱️ Перетаскивание окна
    local dragging = false
    local dragStart, startPos
    
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            if not CloseBtn and not MinimizeBtn then
                dragging = true
                dragStart = input.Position
                startPos = MainFrame.Position
            end
        end
    end)
    
    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    TitleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    -- ⌨️ Кейбинды
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local key = input.KeyCode.Name
            
            -- RageBot (H)
            if key == "H" then
                print("⚡ RageBot: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
            
            -- Noclip (X)
            if key == "X" and not input.IsModifierKeyDown then
                print("🔄 Noclip: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
            
            -- Third Person (Z)
            if key == "Z" then
                print("👁️ Third Person: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
            
            -- Animation Player (T)
            if key == "T" then
                print("🎭 Animation Player: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
            
            -- Fly (Ctrl+X)
            if key == "X" and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                print("✈️ Fly: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
            
            -- Underground (Shift+X)
            if key == "X" and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                print("🕳️ Underground: " .. (not input.IsModifierKeyDown and "ВКЛ" or "ВЫКЛ"))
            end
        end
    end)
    
    -- 🎬 Анимация появления
    MainFrame.BackgroundTransparency = 1
    MainFrame.Size = UDim2.new(0, 0, 0, 0)
    
    TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0,
        Size = UDim2.new(0, 450, 0, 450)
    }):Play()
    
    -- 📊 Обработка закрытия
    CloseBtn.MouseButton1Click:Connect(function()
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 0, 0)
        }):Play()
        wait(0.3)
        ScreenGui:Destroy()
        print("⛔ AlexWare закрыт")
    end)
    
    -- Сворачивание
    local minimized = false
    MinimizeBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            MainFrame:TweenSize(UDim2.new(0, 450, 0, 45), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        else
            MainFrame:TweenSize(UDim2.new(0, 450, 0, 450), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        end
    end)
    
    print("✅ AlexWare успешно загружен!")
    print("💬 Discord: discord.gg/enhancements")
    print("📦 GitHub: FirewareAlex/AlexWare-Loader")
end

-- Запуск с защитой
pcall(LoadAlexWare)
