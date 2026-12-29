# Roblox UI Library

A light, mobile-friendly UI library for Roblox.
*Uma UI library leve para Roblox, que funciona bem no celular.*

## Features / Recursos

- 6 themes / temas: Ocean, Sky, Full Black, Purple, Pink, Hack
- Optional gradient / Gradiente opcional
- Floating button / Botão flutuante: Rounded Square, Circle, Square
- Swipeable theme picker / Seletor de temas arrastável
- Light blur on open, close and tap / Blur leve ao abrir, fechar e tocar
- Draggable and resizable window / Janela arrastável e redimensionável
- Creator card in the Config tab (copies the YouTube link) / Card do criador na aba Config (copia o link do YouTube)

## Load / Carregar

```lua
local Lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Jutsu777/Jutsu-Ui/refs/heads/main/JutsuLib.lua"))()
```

A full example is in `test.lua`. / Um exemplo completo está no `test.lua`.

## Window / Janela

```lua
local Window = Lib:CreateWindow({
	Title = "My Hub",
	Subtitle = "v1.0",
	Name = "MyHub",                    -- unique id / id único
	Theme = "Full Black",              -- default / padrão
	Gradient = false,
	FloatShape = "Rounded Square",     -- "Circle", "Square"
	FloatButton = true,
	Key = Enum.KeyCode.RightShift,     -- false = no key / sem tecla
	Size = Vector2.new(480, 300),
	Logo = nil,                        -- "rbxassetid://..."
})
```

| Method | EN | PT |
|---|---|---|
| `Window:AddTab(name, icon)` | New tab (icon optional) | Nova aba (ícone opcional) |
| `Window:AddConfigTab()` | Settings tab, call it last | Aba Config, chame por último |
| `Window:Toggle(state)` | Open or close | Abrir ou fechar |
| `Window:SetTheme(name)` / `GetTheme()` | Theme | Tema |
| `Window:SetGradient(bool)` / `GetGradient()` | Gradient | Gradiente |
| `Window:SetFloatShape(name)` / `GetFloatShape()` | Floating button shape | Formato do botão |
| `Window:Destroy()` | Remove the UI | Remove a UI |

## Tab icons / Ícones nas abas

```lua
Window:AddTab("Main", "rbxassetid://10723407389")  -- image / imagem
Window:AddTab("Info", "★")                         -- emoji or text / emoji ou texto
Window:AddTab("Other")                             -- no icon / sem ícone
```

## Elements / Elementos

```lua
local Tab = Window:AddTab("Main")

Tab:AddSection("Title")

local label = Tab:AddLabel("Some text")
label:Set("New text")

local button = Tab:AddButton({ Name = "Button", Callback = function() end })
button:SetText("New name")

local toggle = Tab:AddToggle({ Name = "Toggle", Default = false, Callback = function(value) end })
toggle:Set(true)
print(toggle:Get())

local slider = Tab:AddSlider({ Name = "Slider", Min = 0, Max = 100, Default = 50, Callback = function(value) end })
slider:Set(75)
print(slider:Get())

local dropdown = Tab:AddDropdown({ Name = "Dropdown", Options = { "A", "B" }, Default = "A", Callback = function(value) end })
dropdown:Set("B")                  -- does not run Callback / não roda o Callback
dropdown:SetOptions({ "C", "D" })
print(dropdown:Get())

Tab:AddThemes()                    -- theme circles / bolinhas de tema
```

**EN:** Toggle and slider callbacks also run once when created.
**PT:** O Callback do toggle e do slider também roda uma vez na criação.

## Update a dropdown / Atualizar um dropdown

```lua
local Drop = Tab:AddDropdown({ Name = "Players", Options = { "A", "B" }, Callback = function(v) print(v) end })

Drop:SetOptions({ "C", "D", "E" })  -- new list / nova lista
Drop:Set("D")                       -- select / seleciona
print(Drop:Get())                   -- current / atual
```

**EN:** If the selected option is not in the new list, the first one is selected.
**PT:** Se a opção selecionada não estiver na lista nova, a primeira é selecionada.

## Custom theme / Tema personalizado

Add it before `AddConfigTab()`. / Adicione antes do `AddConfigTab()`.

```lua
Lib:AddTheme("Red", {
	bg = Color3.fromRGB(28, 10, 12),
	top = Color3.fromRGB(42, 16, 18),
	item = Color3.fromRGB(56, 22, 26),
	stroke = Color3.fromRGB(110, 44, 50),
	accent = Color3.fromRGB(235, 70, 80),
	onAccent = Color3.fromRGB(255, 255, 255),
	text = Color3.fromRGB(255, 235, 236),
	sub = Color3.fromRGB(200, 145, 150),
	knob = Color3.fromRGB(255, 245, 245),
})
```

## Loader

```lua
local Loader = Lib:ShowLoader({ Title = "My Hub", Subtitle = "Loading...", Theme = "Full Black", MinTime = 1 })
Loader:SetProgress(0.5, "Halfway / Metade")
Loader:Close(function()
	-- create the window here / crie a janela aqui
end)
```
