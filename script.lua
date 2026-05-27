local ScreenGui = Instance.new("ScreenGui", game.CoreGui)  
local Frame = Instance.new("Frame", ScreenGui)  
Frame.Size = UDim2.new(0, 300, 0, 250)  
Frame.Position = UDim2.new(0.5, -150, 0.5, -125)  
Frame.Active = true  
Frame.Draggable = true

local TextBox = Instance.new("TextBox", Frame)  
TextBox.Size = UDim2.new(0, 280, 0, 80)  
TextBox.Position = UDim2.new(0, 10, 0, 10)  
TextBox.PlaceholderText = "A,S,D,F,1,2,!"

local BPMBox = Instance.new("TextBox", Frame)  
BPMBox.Size = UDim2.new(0, 280, 0, 40)  
BPMBox.Position = UDim2.new(0, 10, 0, 100)  
BPMBox.Text = "120"

local Button = Instance.new("TextButton", Frame)  
Button.Size = UDim2.new(0, 280, 0, 40)  
Button.Position = UDim2.new(0, 10, 0, 150)  
Button.Text = "Play"

local VIM = game:GetService("VirtualInputManager")

local KeyMap = {  
    ["!"] = {Enum.KeyCode.One, true}, ["@"] = {Enum.KeyCode.Two, true}, ["#"] = {Enum.KeyCode.Three, true},  
    ["$"] = {Enum.KeyCode.Four, true}, ["%"] = {Enum.KeyCode.Five, true}, ["^"] = {Enum.KeyCode.Six, true},  
    ["&"] = {Enum.KeyCode.Seven, true}, ["*"] = {Enum.KeyCode.Eight, true}, ["("] = {Enum.KeyCode.Nine, true},  
    [")"] = {Enum.KeyCode.Zero, true}, ["1"] = {Enum.KeyCode.One, false}, ["2"] = {Enum.KeyCode.Two, false},  
    ["3"] = {Enum.KeyCode.Three, false}, ["4"] = {Enum.KeyCode.Four, false}, ["5"] = {Enum.KeyCode.Five, false}  
}

Button.MouseButton1Click:Connect(function()  
    local bpm = tonumber(BPMBox.Text) or 120  
    local delay = 60 / bpm  
    local notes = string.split(TextBox.Text, ",")

    for _, note in pairs(notes) do  
        local clean = string.upper(string.gsub(note, "%s+", ""))  
        local mapping = KeyMap[clean]  
        local keyCode, shift = nil, false

        if mapping then  
            keyCode, shift = mapping[1], mapping[2]  
        else  
            pcall(function() keyCode = Enum.KeyCode[clean] end)  
        end

        if keyCode then  
            if shift then VIM:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game) end  
            VIM:SendKeyEvent(true, keyCode, false, game)  
            task.wait(0.05)  
            VIM:SendKeyEvent(false, keyCode, false, game)  
            if shift then VIM:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game) end  
            task.wait(delay - 0.05)  
        end  
    end  
end)  
