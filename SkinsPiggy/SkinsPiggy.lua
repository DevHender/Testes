print("[SkinDiag5] comecou")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local out = {"[SkinDiag5] jogador=" .. player.Name}
local function add(s)
	table.insert(out, s)
end
local owned = player:WaitForChild("Data"):WaitForChild("PlayerData"):WaitForChild("SkinsOwned")
local names = {}
for _, child in ipairs(owned:GetChildren()) do
	if child:IsA("BoolValue") and child.Value then
		table.insert(names, child.Name)
	end
end
table.sort(names)
add("==== SkinsOwned total=" .. #names .. " ====")
for i, name in ipairs(names) do
	add(i .. ". " .. name)
	if i % 50 == 0 then
		task.wait()
	end
end
task.wait(1)
print("[SkinDiag5] catalogo")
add("==== modulo Data.Skins ====")
local ok, catalog = pcall(function()
	return require(ReplicatedStorage:WaitForChild("Data"):WaitForChild("Skins"))
end)
add("require ok=" .. tostring(ok) .. " tipo=" .. typeof(catalog))
if ok and typeof(catalog) == "table" then
	local count = 0
	local function dump(t, depth, path)
		local keys = {}
		for k in pairs(t) do
			table.insert(keys, k)
		end
		table.sort(keys, function(a, b)
			return tostring(a) < tostring(b)
		end)
		for _, k in ipairs(keys) do
			count += 1
			if count > 800 then
				return
			end
			local v = t[k]
			local line = string.rep("  ", depth) .. tostring(k) .. " [" .. typeof(v) .. "]"
			if typeof(v) ~= "table" and typeof(v) ~= "function" then
				line ..= " = " .. tostring(v)
			end
			add(line)
			if typeof(v) == "table" and depth < 3 then
				dump(v, depth + 1, path .. "/" .. tostring(k))
			end
			if count % 50 == 0 then
				task.wait()
			end
		end
	end
	dump(catalog, 0, "")
	add("linhas catalogo=" .. count)
end
task.wait(1)
add("==== Client.Skins ====")
local clientSkins = ReplicatedStorage:FindFirstChild("Client") and ReplicatedStorage.Client:FindFirstChild("Skins")
if clientSkins then
	for _, child in ipairs(clientSkins:GetChildren()) do
		add(child.Name .. " [" .. child.ClassName .. "] filhos=" .. #child:GetChildren())
	end
else
	add("nao encontrado")
end
local result = table.concat(out, "\n")
print("[SkinDiag5] linhas=" .. #out)
if setclipboard then
	setclipboard(result)
	print("[SkinDiag5] copiado pro Ctrl+V")
else
	print(result)
end
