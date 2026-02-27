-- Rush E Professional AutoPlayer
-- GUI + Toggle + Speed

local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-------------------------------------------------
-- AYARLAR
-------------------------------------------------

local speedMultiplier = 1
local playing = false
local loopSong = false

-- MIDI'den çevrilmiş örnek nota dizisi (yoğunlaştırılmış)
local song = {
    {"e",0.05},{"r",0.05},{"t",0.05},{"y",0.05},
    {"u",0.05},{"i",0.05},{"o",0.05},{"p",0.05},
    {"o",0.05},{"i",0.05},{"u",0.05},{"y",0.05},
    {"t",0.05},{"r",0.05},{"e",0.05},
}

-------------------------------------------------
-- TUŞ BASMA
-------------------------------------------------

local function press(key)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(0.02)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
end

-------------------------------------------------
-- ŞARKI ÇALMA
-------------------------------------------------

local function playSong()
    repeat
        for _,note in ipairs(song) do
            if not playing then return end
            press(note[1])
            task.wait(note[2] / speedMultiplier)
        end
    until not loopSong or not playing
end

-------------------------------------------------
-- GUI
-------------------------------------------------

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "RushEAutoPlayer"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,200,0,120)
frame.Position = UDim2.new(0.4,0,0.4,0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "Auto Player"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.SourceSansBold
title.TextScaled = true

local toggleBtn = Instance.new("TextButton", frame)
toggleBtn.Size = UDim2.new(0.8,0,0,30)
toggleBtn.Position = UDim2.new(0.1,0,0.4,0)
toggleBtn.Text = "OFF"
toggleBtn.BackgroundColor3 = Color3.fromRGB(170,0,0)
toggleBtn.TextColor3 = Color3.new(1,1,1)
toggleBtn.TextScaled = true

local speedBox = Instance.new("TextBox", frame)
speedBox.Size = UDim2.new(0.8,0,0,25)
speedBox.Position = UDim2.new(0.1,0,0.75,0)
speedBox.PlaceholderText = "Speed (1 = normal)"
speedBox.Text = ""
speedBox.TextScaled = true

-------------------------------------------------
-- BUTONLAR
-------------------------------------------------

toggleBtn.MouseButton1Click:Connect(function()
    playing = not playing

    if playing then
        toggleBtn.Text = "ON"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0,170,0)
        task.spawn(playSong)
    else
        toggleBtn.Text = "OFF"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(170,0,0)
    end
end)

speedBox.FocusLost:Connect(function()
    local num = tonumber(speedBox.Text)
    if num and num > 0 then
        speedMultiplier = num
    end
end)
