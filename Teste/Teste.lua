print("[SkinDiag3] comecou")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local out = {"[SkinDiag3] jogador=" .. player.Name}
for _, screen in ipairs(gui:GetChildren()) do
	local line = screen.Name .. " [" .. screen.ClassName .. "]"
	if screen:IsA("ScreenGui") then
		line ..= " enabled=" .. tostring(screen.Enabled)
	end
	table.insert(out, line)
	for _, child in ipairs(screen:GetChildren()) do
		local cl = "  " .. child.Name .. " [" .. child.ClassName .. "]"
		if child:IsA("GuiObject") then
			cl ..= " vis=" .. tostring(child.Visible)
		end
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			cl ..= " text=" .. child.Text
		end
		table.insert(out, cl)
	end
	task.wait(0.2)
end
local result = table.concat(out, "\n")
print("[SkinDiag3] linhas=" .. #out)
if setclipboard then
	setclipboard(result)
	print("[SkinDiag3] copiado pro Ctrl+V")
else
	print(result)
end
