-- UI Test / Teste da UI
local URL = "https://raw.githubusercontent.com/Jutsu777/Jutsu-Ui/refs/heads/main/JutsuLib.lua"
local Lib = loadstring(game:HttpGet(URL))()

local Window = Lib:CreateWindow({
	Title = "Test UI",
	Subtitle = "Teste / Test",
	Name = "TestUI",
	Theme = "Full black",
})

local Main = Window:AddTab("Main")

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
Main:AddDropdown({
	Name = "Dropdown",
	Options = { "Option 1", "Option 2", "Option 3" },
	Callback = function(v) print("Dropdown:", v) end,
})

local Info = Window:AddTab("Info")
Info:AddLabel("EN: Press RightShift or tap the floating button to open/close.")
Info:AddLabel("PT: Aperte RightShift ou toque no botão flutuante para abrir/fechar.")

-- Always last / Sempre por último
Window:AddConfigTab()
