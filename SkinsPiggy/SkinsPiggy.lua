print("[SkinDiag4] comecou")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local out = {"[SkinDiag4] jogador=" .. player.Name}
local function add(s)
	if #out < 4000 then
		table.insert(out, s)
	end
end
local function attrs(obj)
	local s = ""
	for k, v in pairs(obj:GetAttributes()) do
		s ..= " @" .. k .. "=" .. tostring(v)
	end
	return s
end
print("[SkinDiag4] dados do jogador")
add("==== jogador ====")
add(player.Name .. attrs(player))
local count = 0
local function scanValues(obj, depth)
	for _, child in ipairs(obj:GetChildren()) do
		count += 1
		if count > 300 then
			return
		end
		local line = string.rep("  ", depth) .. child.Name .. " [" .. child.ClassName .. "]"
		if child:IsA("ValueBase") then
			line ..= " valor=" .. tostring(child.Value)
		end
		add(line .. attrs(child))
		if depth < 3 and not child:IsA("PlayerGui") and not child:IsA("Backpack") then
			scanValues(child, depth + 1)
		end
		if count % 25 == 0 then
			task.wait()
		end
	end
end
scanValues(player, 0)
task.wait(1)
print("[SkinDiag4] ReplicatedStorage")
add("==== ReplicatedStorage ====")
local keys = {"skin", "shop", "loja", "invent", "data", "profile", "player", "piggy", "alt", "own", "unlock"}
local function interesting(name)
	local n = string.lower(name)
	for _, k in ipairs(keys) do
		if string.find(n, k, 1, true) then
			return true
		end
	end
	return false
end
count = 0
for _, child in ipairs(ReplicatedStorage:GetChildren()) do
	count += 1
	add(child.Name .. " [" .. child.ClassName .. "]" .. (interesting(child.Name) and " *" or "") .. attrs(child))
	for _, grand in ipairs(child:GetChildren()) do
		count += 1
		if count <= 600 then
			add("  " .. grand.Name .. " [" .. grand.ClassName .. "]" .. (interesting(grand.Name) and " *" or "") .. attrs(grand))
		end
	end
	if count % 25 == 0 then
		task.wait()
	end
end
task.wait(1)
print("[SkinDiag4] telas visiveis")
add("==== telas ====")
count = 0
local function scanGui(obj, depth)
	for _, child in ipairs(obj:GetChildren()) do
		count += 1
		if count > 2500 then
			return
		end
		local line = string.rep("  ", depth) .. child.Name .. " [" .. child.ClassName .. "]"
		if child:IsA("GuiObject") then
			line ..= " vis=" .. tostring(child.Visible)
		end
		if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
			line ..= " text=" .. child.Text
		end
		if child:IsA("ImageLabel") or child:IsA("ImageButton") then
			line ..= " img=" .. child.Image .. " transp=" .. tostring(child.ImageTransparency)
		end
		add(line .. attrs(child))
		if depth < 8 and not child:IsA("ViewportFrame") then
			scanGui(child, depth + 1)
		end
		if count % 25 == 0 then
			task.wait()
		end
	end
end
for _, screen in ipairs(gui:GetChildren()) do
	local line = screen.Name .. " [" .. screen.ClassName .. "]"
	if screen:IsA("ScreenGui") then
		line ..= " enabled=" .. tostring(screen.Enabled)
	end
	add(line .. attrs(screen))
	if screen:IsA("ScreenGui") and screen.Enabled then
		scanGui(screen, 1)
	end
	task.wait(0.5)
end
local result = table.concat(out, "\n")
print("[SkinDiag4] linhas=" .. #out)
if setclipboard then
	setclipboard(result)
	print("[SkinDiag4] copiado pro Ctrl+V")
else
	print(result)
end
