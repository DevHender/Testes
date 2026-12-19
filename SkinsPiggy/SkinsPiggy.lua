local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local out = {}
local function add(s)
	table.insert(out, s)
end
local tabs = {
	{label = "Book 1", keys = {"book1", "book 1"}},
	{label = "Book 2", keys = {"book2", "book 2"}},
	{label = "Extra", keys = {"extra"}},
	{label = "Community", keys = {"community", "comunidade"}},
}
local function norm(s)
	return string.lower(string.gsub(tostring(s), "[%s_%-]", ""))
end
local function matches(obj, keys)
	local name = norm(obj.Name)
	local text = ""
	if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		text = norm(obj.Text)
	end
	for _, key in ipairs(keys) do
		local k = norm(key)
		if name == k or text == k or string.find(name, k, 1, true) then
			return true
		end
	end
	return false
end
local function dumpObj(obj, prefix)
	local line = prefix .. obj.Name .. " [" .. obj.ClassName .. "]"
	if obj:IsA("GuiObject") then
		line ..= " vis=" .. tostring(obj.Visible)
	end
	if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		line ..= " text=" .. obj.Text
	end
	if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
		line ..= " img=" .. obj.Image .. " transp=" .. tostring(obj.ImageTransparency) .. " color=" .. tostring(obj.ImageColor3)
	end
	if obj:IsA("GuiObject") then
		line ..= " bg=" .. tostring(obj.BackgroundColor3) .. " bgTransp=" .. tostring(obj.BackgroundTransparency)
	end
	for k, v in pairs(obj:GetAttributes()) do
		line ..= " @" .. k .. "=" .. tostring(v)
	end
	add(line)
end
add("[SkinDiag2] jogador=" .. player.Name)
for _, tab in ipairs(tabs) do
	print("[SkinDiag2] verificando " .. tab.label)
	add("==== " .. tab.label .. " ====")
	local roots = {}
	for _, obj in ipairs(gui:GetDescendants()) do
		if matches(obj, tab.keys) then
			table.insert(roots, obj)
		end
	end
	add("objetos da aba=" .. #roots)
	for i, root in ipairs(roots) do
		if i > 12 then
			break
		end
		add("-- raiz " .. i .. ": " .. root:GetFullName())
		dumpObj(root, "")
		local count = 0
		for _, obj in ipairs(root:GetDescendants()) do
			count += 1
			if count <= 250 then
				dumpObj(obj, "  ")
			end
			if count % 40 == 0 then
				task.wait()
			end
		end
		add("descendentes=" .. count)
		task.wait(0.5)
	end
	task.wait(2)
end
local result = table.concat(out, "\n")
print("[SkinDiag2] linhas=" .. #out)
if setclipboard then
	setclipboard(result)
	print("[SkinDiag2] copiado pro Ctrl+V")
else
	print(result)
end
