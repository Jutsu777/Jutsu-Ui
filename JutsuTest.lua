-- UI Test / Teste da UI
local URL = "https://raw.githubusercontent.com/Jutsu777/Jutsu-Ui/refs/heads/main/JutsuLib.lua"
-- "?t=" avoids old cached versions / evita versão antiga em cache
local Lib = loadstring(game:HttpGet(URL .. "?t=" .. os.time()))()
print("UI version / versão:", Lib.Version)

local Window = Lib:CreateWindow({
	Title = "Test UI",
	Subtitle = "Teste / Test",
	Name = "TestUI",
})

-- TAB ICONS / ÍCONES NAS ABAS
-- EN: the 2nd argument of AddTab is the icon (asset id or emoji/text)
-- PT: o 2º argumento do AddTab é o ícone (asset id ou emoji/texto)
local Main = Window:AddTab("Main", "rbxassetid://10723407389") -- home

Main:AddSection("Buttons / Botões")
Main:AddButton({
	Name = "Click me / Clique aqui",
	Callback = function() print("Button OK") end,
})

Main:AddSection("Controls / Controles")
Main:AddToggle({
	Name = "Toggle",
	Default = false,
	Callback = function(v) print("Toggle:", v) end,
})
Main:AddSlider({
	Name = "Slider",
	Min = 0, Max = 100, Default = 50,
	Callback = function(v) print("Slider:", v) end,
})
-- PLAYER LIST / LISTA DE PLAYERS
local function getPlayers()
	local names = {}
	for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
		table.insert(names, player.Name)
	end
	return names
end

local PlayerDrop = Main:AddDropdown({
	Name = "Players",
	Options = getPlayers(),
	Callback = function(v) print("Player:", v) end,
})
Main:AddButton({
	Name = "Refresh list / Atualizar lista",
	Callback = function() PlayerDrop:SetOptions(getPlayers()) end,
})

Main:AddSection("Info")
Main:AddLabel("EN: Press RightShift or tap the floating button to open/close.")
Main:AddLabel("PT: Aperte RightShift ou toque no botão flutuante para abrir/fechar.")

-- Always last / Sempre por último
Window:AddConfigTab()
