local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- ═══ CLICK SOUND (criado uma vez, tocado em todo clique de tab) ═══
local ClickSound = Instance.new("Sound")
ClickSound.Name = "JutsuClickSound"
ClickSound.SoundId = "rbxassetid://6895079853"
ClickSound.Volume = 0.4
ClickSound.Parent = SoundService

local function playClick()
	if ClickSound.Parent then
		ClickSound.TimePosition = 0
		pcall(function() ClickSound:Play() end)
	end
end

local Lib = {}
Lib.Version = "1.6"

local C = Color3.fromRGB

local UI = {
	tabGap = 7,
	tabHeight = 32,
	rowGap = 6,
	labelHeight = 28,
	buttonHeight = 34,
	toggleHeight = 36,
	sliderHeight = 52,
	dropdownHeight = 36,
	sectionHeight = 22,
	barHeight = 44,
}
Lib.UI = UI

local THEMES = {
	Ocean = {
		bg = C(9, 24, 36), top = C(13, 35, 52), item = C(18, 46, 67), stroke = C(30, 76, 104),
		accent = C(34, 158, 201), onAccent = C(255, 255, 255),
		text = C(224, 242, 250), sub = C(124, 166, 188), knob = C(240, 250, 255),
	},
	Sky = {
		light = true,
		bg = C(236, 245, 255), top = C(218, 234, 252), item = C(250, 252, 255), stroke = C(184, 207, 236),
		accent = C(64, 148, 238), onAccent = C(255, 255, 255),
		text = C(26, 46, 72), sub = C(96, 122, 152), knob = C(255, 255, 255),
	},
	["Full Black"] = {
		black = true,
		btn = C(68, 68, 68), onBtn = C(240, 240, 240), tabOn = C(22, 22, 22), tabOff = C(0, 0, 0),
		bg = C(0, 0, 0), top = C(6, 6, 6), item = C(22, 22, 22), stroke = C(52, 52, 52),
		accent = C(235, 235, 235), onAccent = C(8, 8, 8), dot = C(0, 0, 0),
		text = C(240, 240, 240), sub = C(128, 128, 128), knob = C(255, 255, 255),
	},
	Purple = {
		bg = C(19, 14, 31), top = C(29, 21, 47), item = C(39, 29, 63), stroke = C(78, 58, 124),
		accent = C(147, 102, 255), onAccent = C(255, 255, 255),
		text = C(240, 233, 255), sub = C(163, 148, 194), knob = C(250, 246, 255),
	},
	Pink = {
		bg = C(30, 14, 24), top = C(43, 21, 35), item = C(58, 29, 48), stroke = C(115, 58, 90),
		accent = C(255, 107, 170), onAccent = C(255, 255, 255),
		text = C(255, 236, 245), sub = C(205, 152, 178), knob = C(255, 246, 250),
	},
	Hack = {
		bg = C(0, 6, 0), top = C(0, 14, 4), item = C(2, 22, 8), stroke = C(10, 60, 20),
		accent = C(0, 255, 90), onAccent = C(0, 0, 0),
		text = C(180, 255, 180), sub = C(60, 140, 60), knob = C(200, 255, 200),
		dot = C(0, 80, 20),
	},
}
local ORDER = { "Ocean", "Sky", "Full Black", "Purple", "Pink", "Hack" }
Lib.Themes = THEMES
Lib.ThemeOrder = ORDER

local GEAR_ICON = "rbxassetid://10734950309"
local SHAPES = {
	["Rounded Square"] = UDim.new(0, 14),
	["Circle"] = UDim.new(1, 0),
	["Square"] = UDim.new(0, 0),
}
local SHAPE_ORDER = { "Rounded Square", "Circle", "Square" }
-- devolve (cor de cima, cor de baixo), sempre no mesmo tom
local SURFACE = { bg = true, top = true, item = true, tab = true }
local function shade(color, kind, theme)
	local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	if kind ~= "accent" and not SURFACE[kind] then return color, color end
	if theme.black then
		-- tabs: preto em cima, cinza bem escuro embaixo
		if kind == "tab" then return color:Lerp(black, 0.4), color:Lerp(white, 0.06) end
		if kind == "top" then return black, color end
		-- único tema mais escuro em cima
		if kind == "accent" then return color:Lerp(black, 0.15), color end
		return color:Lerp(black, 0.7), color:Lerp(white, 0.1)
	end
	if kind == "accent" then
		return color:Lerp(white, 0.18), color:Lerp(black, 0.4)
	end
	if theme.light then
		return color, color:Lerp(theme.accent, 0.2)
	end
	return color:Lerp(theme.accent, 0.12), color:Lerp(black, 0.4)
end

-- ═══ SEU CANAL (aparece na aba Config) ═══
local YOUTUBE = {
	Name = "Jutsu",
	Link = "https://youtube.com/@SEU_CANAL", -- troque pelo link do seu canal
	Image = "rbxassetid://79972103478381",   -- foto do canal (asset id do Roblox)
}

local MONT = "rbxasset://fonts/families/Montserrat.json"
local montOk = pcall(function()
	return game:GetService("TextService"):GetFamilyInfoAsync(MONT)
end)
local function mkFont(weight, fallback)
	if montOk then return Font.new(MONT, weight) end
	return Font.fromEnum(fallback)
end
local FONT_REG = mkFont(Enum.FontWeight.Regular, Enum.Font.Gotham)
local FONT_MED = mkFont(Enum.FontWeight.Medium, Enum.Font.GothamMedium)
local FONT_BOLD = mkFont(Enum.FontWeight.Bold, Enum.Font.GothamBold)

local function new(class, props, parent)
	local i = Instance.new(class)
	for k, v in pairs(props) do i[k] = v end
	i.Parent = parent
	return i
end

local function corner(p, r)
	return new("UICorner", { CornerRadius = UDim.new(0, r or 8) }, p)
end

local function tween(o, t, p, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), p)
	tw:Play()
	return tw
end

local function isPress(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

local function isMove(i)
	return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
end

local function pressFx(btn)
	local s = new("UIScale", {}, btn)
	local function up() tween(s, 0.28, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end
	btn.InputBegan:Connect(function(i)
		if isPress(i) then tween(s, 0.08, { Scale = 0.96 }) end
	end)
	btn.InputEnded:Connect(function(i)
		if isPress(i) then up() end
	end)
	btn.MouseLeave:Connect(up)
end

local function bounce(s)
	tween(s, 0.1, { Scale = 1.18 })
	task.delay(0.1, function()
		tween(s, 0.3, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	end)
end

local function makeDraggable(handle, target, o, bind)
	o = o or {}
	local dragging, moved, start, startPos = false, false, nil, nil
	handle.InputBegan:Connect(function(i)
		if isPress(i) then
			dragging, moved = true, false
			start, startPos = i.Position, target.Position
			if o.onDown then o.onDown() end
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then
					dragging = false
					if o.onUp then o.onUp(moved) end
					if not moved and o.onClick then o.onClick() end
				end
			end)
		end
	end)
	bind(UIS.InputChanged, function(i)
		if dragging and isMove(i) then
			local d = i.Position - start
			if d.Magnitude > 6 then moved = true end
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local function getUiParent()
	local ok, ui = pcall(function()
		return (gethui and gethui()) or game:GetService("CoreGui")
	end)
	if ok and ui then return ui end
	return lp:WaitForChild("PlayerGui")
end

function Lib:CreateWindow(opts)
	if type(opts) ~= "table" then opts = { Title = opts } end
	local title, subtitle = opts.Title or "Window", opts.Subtitle
	if not subtitle then
		local a, b = title:match("^(.-)%s*|%s*(.+)$")
		if a then title, subtitle = a, b end
	end
	local guiName = opts.Name or "JutsuLib"
	local toggleKey = opts.Key
	if toggleKey == nil then toggleKey = Enum.KeyCode.RightShift end

	local env = (getgenv and getgenv()) or _G
	local prev = env["JutsuLib_" .. guiName]
	if type(prev) == "function" then pcall(prev) end
	local old = getUiParent():FindFirstChild(guiName)
	if old then old:Destroy() end

	local conns = {}
	local function bind(signal, fn)
		local c = signal:Connect(fn)
		table.insert(conns, c)
		return c
	end

	local Theme = THEMES[opts.Theme] or THEMES["Full Black"]
	local currentTheme = THEMES[opts.Theme] and opts.Theme or "Full Black"

	local reg, onTheme = {}, {}
	local selected

	local function resolve(r)
		if type(r) == "function" then return r() end
		return Theme[r]
	end
	local function themed(inst, prop, r)
		inst[prop] = resolve(r)
		table.insert(reg, { inst, prop, r })
	end
	local function applyTheme(name, animate)
		Theme = THEMES[name]
		currentTheme = name
		for _, e in ipairs(reg) do
			if e[1].Parent then
				local v = resolve(e[3])
				if animate then
					tween(e[1], 0.35, { [e[2]] = v })
				else
					e[1][e[2]] = v
				end
			end
		end
		for _, f in ipairs(onTheme) do f() end
	end

	-- ═══ PINTURA (cor sólida ou gradiente) ═══
	local gradientOn = opts.Gradient == true
	local paints = {}

	local function btnColor()
		if Theme.btn then return Theme.btn, "item" end
		return Theme.accent, "accent"
	end
	local function onBtn() return Theme.onBtn or Theme.onAccent end

	local function paintColors(role)
		local color, kind, second, theme
		if type(role) == "function" then
			color, kind, second, theme = role()
		else
			color, kind = Theme[role], role
		end
		if not gradientOn then return color, color end
		if second then return color, second end
		return shade(color, kind, theme or Theme)
	end

	local function repaint(inst, animate)
		local p = paints[inst]
		if not p then return end
		local a, b = paintColors(p.role)
		if animate then
			local t = type(animate) == "number" and animate or 0.3
			tween(p.a, t, { Value = a })
			tween(p.b, t, { Value = b })
		else
			p.a.Value, p.b.Value = a, b
		end
	end

	local function paint(inst, role, prop)
		-- o UIGradient multiplica a cor, então a base precisa ser branca
		inst[prop or "BackgroundColor3"] = Color3.new(1, 1, 1)
		local g = new("UIGradient", { Rotation = 90 }, inst)
		local a = new("Color3Value", { Name = "A" }, g)
		local b = new("Color3Value", { Name = "B" }, g)
		local function render() g.Color = ColorSequence.new(a.Value, b.Value) end
		a.Changed:Connect(render)
		b.Changed:Connect(render)
		paints[inst] = { role = role, a = a, b = b }
		repaint(inst)
		render()
		return inst
	end

	local function repaintAll(animate)
		for inst in pairs(paints) do
			if inst.Parent then
				repaint(inst, animate)
			else
				paints[inst] = nil
			end
		end
	end
	table.insert(onTheme, function() repaintAll(0.35) end)

	-- ═══ BLUR ═══
	local blurName = guiName .. "_Blur"
	local oldBlur = Lighting:FindFirstChild(blurName)
	if oldBlur then oldBlur:Destroy() end
	local blur = new("BlurEffect", { Name = blurName, Size = 0 }, Lighting)
	local blurToken = 0
	local function blurPulse(amount, hold)
		blurToken += 1
		local my = blurToken
		tween(blur, 0.12, { Size = amount })
		task.delay(hold or 0.12, function()
			if blurToken == my and blur.Parent then
				tween(blur, 0.3, { Size = 0 })
			end
		end)
	end
	local function tapBlur() blurPulse(4) end
	local function border(inst)
		local st = new("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
		themed(st, "Color", "stroke")
		return st
	end

	local function flash(st)
		st.Color = Theme.accent
		st.Thickness = 2.5
		tween(st, 0.5, { Color = Theme.stroke, Thickness = 1 })
	end

	local gui = new("ScreenGui", {
		Name = guiName, ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
	}, getUiParent())

	local view = cam.ViewportSize
	local size = opts.Size or Vector2.new(480, 300)
	local w = math.min(size.X, view.X - 40)
	local h = math.min(size.Y, view.Y - 60)

	local main = new("CanvasGroup", {
		Size = UDim2.fromOffset(w, h), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0), BorderSizePixel = 0,
		GroupTransparency = 1, Visible = false, BackgroundTransparency = 1,
	}, gui)
	local bgFrame = new("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, ZIndex = -1 }, main)
	corner(bgFrame, 16)
	paint(bgFrame, "bg")
	corner(main, 16)
	border(main)
	local mainScale = new("UIScale", { Scale = 0.6 }, main)

	-- ═══ MATRIX BACKGROUND (tema Hack) ═══
	local matrixFrame = new("Frame", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 0,
		Visible = (currentTheme == "Hack"),
	}, main)
	corner(matrixFrame, 16)

	local MATRIX_CHARS = "アイウエオカキクケコサシスセソタチツテト0123456789ABCDEF<>[]{}!@#$%&*"
	local MATRIX_COL_W = 14
	local MATRIX_COLS = math.ceil(math.max(w, 800) / MATRIX_COL_W) + 2
	local matrixCols = {}

	local function randText(n)
		local s = ""
		for _ = 1, n do
			local i = math.random(1, #MATRIX_CHARS)
			s = s .. string.sub(MATRIX_CHARS, i, i) .. "\n"
		end
		return s
	end

	local function spawnMatrix()
		for _, c in ipairs(matrixCols) do c:Destroy() end
		matrixCols = {}
		for i = 1, MATRIX_COLS do
			local n = math.random(10, 22)
			local col = new("TextLabel", {
				Size = UDim2.fromOffset(MATRIX_COL_W - 3, n * 14 + 100),
				Position = UDim2.fromOffset((i - 1) * MATRIX_COL_W, -math.random(150, 900)),
				BackgroundTransparency = 1, Text = randText(n),
				TextColor3 = THEMES.Hack.accent,
				FontFace = FONT_BOLD, TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextTransparency = math.random(45, 75) / 100,
				ZIndex = 0,
			}, matrixFrame)
			col:SetAttribute("Spd", math.random(25, 60))
			matrixCols[i] = col
		end
	end
	spawnMatrix()

	bind(RunService.Heartbeat, function(dt)
		if not matrixFrame.Visible or not matrixFrame.Parent then return end
		local hpx = main.AbsoluteSize.Y
		if hpx <= 0 then hpx = h end
		for _, col in ipairs(matrixCols) do
			if col.Parent then
				local p = col.Position
				local ny = p.Y.Offset + dt * (col:GetAttribute("Spd") or 35)
				if ny > hpx + 60 then
					ny = -math.random(200, 900)
					col.TextTransparency = math.random(45, 75) / 100
					col.Text = randText(math.random(10, 22))
				end
				col.Position = UDim2.new(0, p.X.Offset, 0, ny)
			end
		end
	end)

	table.insert(onTheme, function()
		matrixFrame.Visible = (currentTheme == "Hack")
	end)
	-- ═══ FIM MATRIX ═══

	local BAR = UI.barHeight
	local bar = new("Frame", { Size = UDim2.new(1, 0, 0, BAR), BorderSizePixel = 0 }, main)
	paint(bar, "top")
	-- linha que separa a barra de cima do resto
	local divider = new("Frame", {
		Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BorderSizePixel = 0, ZIndex = 3,
	}, bar)
	themed(divider, "BackgroundColor3", function() return Theme.black and C(22, 22, 22) or Theme.stroke end)

	local LOGO = 28
	local logoX = 10
	local logoY = (BAR - LOGO) / 2
	if opts.Logo then
		local logo = new("ImageLabel", {
			Size = UDim2.fromOffset(LOGO, LOGO), Position = UDim2.fromOffset(logoX, logoY),
			BackgroundTransparency = 1, Image = opts.Logo, ScaleType = Enum.ScaleType.Crop,
		}, bar)
		corner(logo, 8)
	else
		local tile = new("Frame", {
			Size = UDim2.fromOffset(LOGO, LOGO), Position = UDim2.fromOffset(logoX, logoY), BorderSizePixel = 0,
		}, bar)
		corner(tile, 8)
		paint(tile, btnColor)
		local letter = new("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = string.upper(string.sub(title, 1, 1)), FontFace = FONT_BOLD, TextSize = 16,
		}, tile)
		themed(letter, "TextColor3", onBtn)
	end

	local textX = logoX + LOGO + 8
	local titleLbl = new("TextLabel", {
		Size = UDim2.new(1, -(textX + 34), 0, subtitle and 18 or BAR),
		Position = UDim2.fromOffset(textX, subtitle and 6 or 0),
		BackgroundTransparency = 1, Text = title, TextXAlignment = Enum.TextXAlignment.Left,
		FontFace = FONT_BOLD, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd,
	}, bar)
	paint(titleLbl, function() return Theme.text, "text", Theme.text:Lerp(Theme.accent, 0.45) end, "TextColor3")

	if subtitle then
		local subLbl = new("TextLabel", {
			Size = UDim2.new(1, -(textX + 34), 0, 14), Position = UDim2.fromOffset(textX, 23),
			BackgroundTransparency = 1, Text = subtitle, TextXAlignment = Enum.TextXAlignment.Left,
			FontFace = FONT_MED, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd,
		}, bar)
		themed(subLbl, "TextColor3", "sub")
	end

	local closeBtn = new("TextButton", {
		Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -24, 0, (BAR - 14) / 2),
		BackgroundColor3 = Color3.fromRGB(200, 60, 70), Text = "",
		AutoButtonColor = false, BorderSizePixel = 0,
	}, bar)

	corner(closeBtn, 100)
	pressFx(closeBtn)
	makeDraggable(bar, main, nil, bind)

	local grip = new("TextButton", {
		Size = UDim2.fromOffset(22, 22), AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -2, 1, -2), BackgroundTransparency = 1,
		Text = "◢", FontFace = FONT_BOLD, TextSize = 14,
		AutoButtonColor = false, ZIndex = 5,
	}, main)
	themed(grip, "TextColor3", "sub")

	local MIN_W, MIN_H = 300, 200
	local resizing, rStart, rSize, rPos = false, nil, nil, nil
	grip.InputBegan:Connect(function(i)
		if isPress(i) then
			resizing = true
			rStart, rSize, rPos = i.Position, main.Size, main.Position
			tween(grip, 0.12, { TextColor3 = Theme.accent, TextSize = 18 })
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then
					resizing = false
					tween(grip, 0.2, { TextColor3 = Theme.sub, TextSize = 14 })
				end
			end)
		end
	end)
	bind(UIS.InputChanged, function(i)
		if resizing and isMove(i) then
			local d = (i.Position - rStart) / mainScale.Scale
			local vs = cam.ViewportSize
			local nw = math.clamp(rSize.X.Offset + d.X, MIN_W, vs.X - 20)
			local nh = math.clamp(rSize.Y.Offset + d.Y, MIN_H, vs.Y - 20)
			main.Size = UDim2.fromOffset(nw, nh)
			main.Position = UDim2.new(
				rPos.X.Scale, rPos.X.Offset + (nw - rSize.X.Offset) / 2,
				rPos.Y.Scale, rPos.Y.Offset + (nh - rSize.Y.Offset) / 2
			)
		end
	end)

	local tabList = new("ScrollingFrame", {
		Size = UDim2.new(0, 104, 1, -(BAR + 10)), Position = UDim2.fromOffset(6, BAR + 6), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
	}, main)
	new("UIListLayout", { Padding = UDim.new(0, UI.tabGap), SortOrder = Enum.SortOrder.LayoutOrder }, tabList)
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3),
		PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3),
	}, tabList)

	local content = new("Frame", {
		Size = UDim2.new(1, -124, 1, -(BAR + 12)), Position = UDim2.fromOffset(116, BAR + 6),
		BackgroundTransparency = 1, ClipsDescendants = true,
	}, main)

	local float = new("TextButton", {
		Size = UDim2.fromOffset(46, 46), Position = UDim2.new(0, 14, 0.5, -23),
		Text = "", AutoButtonColor = false, BorderSizePixel = 0, Visible = opts.FloatButton ~= false,
	}, gui)
	paint(float, btnColor)
	local floatShape = SHAPES[opts.FloatShape] and opts.FloatShape or "Rounded Square"
	local floatCorner = new("UICorner", { CornerRadius = SHAPES[floatShape] }, float)
	local floatStroke = new("UIStroke", { Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, float)
	paint(floatStroke, function()
		if gradientOn and not Theme.black then return Theme.accent, "accent" end
		return Theme.stroke
	end, "Color")
	local floatScale = new("UIScale", {}, float)
	local logoCorner
	if opts.Logo then
		-- imagem separada para o gradiente não tingir o logo
		local img = new("ImageLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Image = opts.Logo, ScaleType = Enum.ScaleType.Crop,
		}, float)
		logoCorner = new("UICorner", { CornerRadius = SHAPES[floatShape] }, img)
	else
		local letter = new("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = string.upper(string.sub(title, 1, 1)), FontFace = FONT_BOLD, TextSize = 20,
		}, float)
		themed(letter, "TextColor3", onBtn)
	end

	local function setFloatShape(name)
		if not SHAPES[name] then return end
		floatShape = name
		tween(floatCorner, 0.3, { CornerRadius = SHAPES[name] })
		if logoCorner then tween(logoCorner, 0.3, { CornerRadius = SHAPES[name] }) end
	end

	local function setGradient(v)
		v = v == true
		if v == gradientOn then return end
		gradientOn = v
		repaintAll(0.45)
	end

	local Window = {}
	local tabs = {}
	local isOpen = false
	local token = 0

	function Window:Toggle(state)
		if state == nil then state = not isOpen end
		if state == isOpen then return end
		isOpen = state
		token += 1
		local my = token
		blurPulse(12, 0.22)
		if state then
			main.Visible = true
			tween(mainScale, 0.34, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(main, 0.22, { GroupTransparency = 0 })
		else
			tween(mainScale, 0.22, { Scale = 0.6 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(main, 0.2, { GroupTransparency = 1 })
			task.delay(0.24, function()
				if token == my then main.Visible = false end
			end)
		end
	end

	local function toggleWin() Window:Toggle() end

	makeDraggable(float, float, {
		onDown = function() tween(floatScale, 0.08, { Scale = 0.88 }) end,
		onUp = function(moved)
			if moved then
				tween(floatScale, 0.15, { Scale = 1 })
			else
				bounce(floatScale)
			end
		end,
		onClick = toggleWin,
	}, bind)
	closeBtn.MouseButton1Click:Connect(function() Window:Toggle(false) end)

	bind(UIS.InputBegan, function(i, gp)
		if not gp and toggleKey and i.KeyCode == toggleKey then toggleWin() end
	end)

	function Window:Destroy()
		for _, c in ipairs(conns) do c:Disconnect() end
		blur:Destroy()
		gui:Destroy()
	end
	function Window:SetTheme(name)
		if THEMES[name] then applyTheme(name, true) end
	end
	function Window:GetTheme() return currentTheme end
	function Window:SetGradient(v) setGradient(v) end
	function Window:GetGradient() return gradientOn end
	function Window:SetFloatShape(name) setFloatShape(name) end
	function Window:GetFloatShape() return floatShape end
	env["JutsuLib_" .. guiName] = function() Window:Destroy() end

	local function select(t, silent)
		selected = t
		for _, o in ipairs(tabs) do
			local on = o == t
			o.page.Visible = on
			repaint(o.btn, 0.22)
			tween(o.lbl, 0.22, { TextColor3 = resolve(o.txtRole) })
			if o.ico then tween(o.ico, 0.22, { [o.iconProp] = resolve(o.icoRole) }) end
			tween(o.edge, 0.22, { Transparency = Theme.black and 0 or (on and 1 or 0.35) })
		end
		if not silent then
			t.page.Position = UDim2.fromOffset(0, 14)
			tween(t.page, 0.3, { Position = UDim2.new() }, Enum.EasingStyle.Quint)
			t.glow.Transparency = Theme.black and 1 or 0.1
			tween(t.glow, 0.6, { Transparency = 1 })
		end
	end

	table.insert(onTheme, function()
		for _, o in ipairs(tabs) do
			o.edge.Transparency = Theme.black and 0 or (o == selected and 1 or 0.35)
		end
	end)

	function Window:AddTab(name, icon)
		local t = {}
		t.bgRole = function()
			if Theme.black then
				return selected == t and Theme.tabOn or Theme.tabOff, "tab"
			end
			if selected == t then return btnColor() end
			return Theme.item, "item"
		end
		t.txtRole = function() return selected == t and onBtn() or Theme.sub end
		t.icoRole = function() return selected == t and onBtn() or Theme.sub end

		local btn = new("TextButton", {
			Size = UDim2.new(1, 0, 0, UI.tabHeight), Text = "", AutoButtonColor = false,
			BorderSizePixel = 0, LayoutOrder = #tabs + 1,
		}, tabList)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, btn)
		paint(btn, t.bgRole)
		pressFx(btn)

		local ico
		if icon then
			if icon:find("rbxasset") then
				ico = new("ImageLabel", {
					Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 10, 0.5, -8),
					BackgroundTransparency = 1, Image = icon,
				}, btn)
				t.iconProp = "ImageColor3"
			else
				ico = new("TextLabel", {
					Size = UDim2.fromOffset(20, 32), Position = UDim2.fromOffset(8, 0),
					BackgroundTransparency = 1, Text = icon, FontFace = FONT_BOLD, TextSize = 15,
				}, btn)
				t.iconProp = "TextColor3"
			end
			themed(ico, t.iconProp, t.icoRole)
		end

		local lx = ico and 32 or 0
		local lbl = new("TextLabel", {
			Size = UDim2.new(1, -lx, 1, 0), Position = UDim2.fromOffset(lx, 0),
			BackgroundTransparency = 1, Text = name,
			TextXAlignment = ico and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
			FontFace = FONT_MED, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
		}, btn)
		themed(lbl, "TextColor3", t.txtRole)

		local edge = new("UIStroke", {
			Thickness = 1, Transparency = 0.35, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, btn)
		themed(edge, "Color", function() return Theme.black and C(38, 38, 38) or Theme.stroke end)

		local glow = new("UIStroke", {
			Thickness = 3, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, btn)
		themed(glow, "Color", "accent")

		local page = new("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
		}, content)
		themed(page, "ScrollBarImageColor3", "accent")
		new("UIListLayout", { Padding = UDim.new(0, UI.rowGap), SortOrder = Enum.SortOrder.LayoutOrder }, page)
		new("UIPadding", { PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 4), PaddingTop = UDim.new(0, 2) }, page)

		t.btn, t.lbl, t.ico, t.edge, t.page, t.glow = btn, lbl, ico, edge, page, glow
		table.insert(tabs, t)
		btn.MouseButton1Click:Connect(function()
			playClick()
			tapBlur()
			if selected ~= t then select(t) end
		end)
		edge.Transparency = Theme.black and 0 or 0.35
		if #tabs == 1 then select(t, true) end

		local Tab = {}
		local nextOrder = 0

		local function setOrder(obj)
			nextOrder += 1
			obj.LayoutOrder = nextOrder
			return obj
		end

		local function row(height, clickable)
			local r = new(clickable and "TextButton" or "Frame", {
				Size = UDim2.new(1, 0, 0, height), BorderSizePixel = 0,
			}, page)
			setOrder(r)
			if clickable then
				r.Text = ""
				r.AutoButtonColor = false
			end
			corner(r, 14)
			paint(r, "item")
			return r, border(r)
		end

		local function rowLabel(parent, text, size)
			local l = new("TextLabel", {
				Size = size or UDim2.new(1, -70, 0, 20), Position = UDim2.fromOffset(10, 0),
				BackgroundTransparency = 1, Text = text, TextXAlignment = Enum.TextXAlignment.Left,
				FontFace = FONT_REG, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
			}, parent)
			themed(l, "TextColor3", "text")
			return l
		end

		function Tab:AddSection(text)
			local l = new("TextLabel", {
				Size = UDim2.new(1, 0, 0, UI.sectionHeight), BackgroundTransparency = 1, Text = string.upper(text),
				TextXAlignment = Enum.TextXAlignment.Left, FontFace = FONT_BOLD, TextSize = 11,
			}, page)
			setOrder(l)
			new("UIPadding", { PaddingLeft = UDim.new(0, 4) }, l)
			paint(l, function() return Theme.accent, "accent" end, "TextColor3")
		end

		function Tab:AddLabel(text)
			local r = row(UI.labelHeight)
			r.AutomaticSize = Enum.AutomaticSize.Y
			new("UIPadding", { PaddingBottom = UDim.new(0, 6) }, r)
			local l = rowLabel(r, text, UDim2.new(1, -20, 0, 0))
			l.Position = UDim2.fromOffset(10, 6)
			l.AutomaticSize = Enum.AutomaticSize.Y
			l.TextWrapped = true
			l.TextTruncate = Enum.TextTruncate.None
			l.TextYAlignment = Enum.TextYAlignment.Top
			themed(l, "TextColor3", "sub")
			return { Set = function(_, s) l.Text = s end }
		end

		function Tab:AddButton(o)
			local pressed = false
			local b = new("TextButton", {
				Size = UDim2.new(1, 0, 0, UI.buttonHeight), Text = "",
				AutoButtonColor = false, BorderSizePixel = 0,
			}, page)
			setOrder(b)

			new("UICorner", { CornerRadius = UDim.new(1, 0) }, b)
			paint(b, function()
				if pressed then return btnColor() end
				return Theme.item, "item"
			end)
			local lbl = new("TextLabel", {
				Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0),
				BackgroundTransparency = 1, Text = o.Name, FontFace = FONT_MED,
				TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
			}, b)
			themed(lbl, "TextColor3", function() return pressed and onBtn() or Theme.text end)
			local st = border(b)
			pressFx(b)
			local press = 0
			b.MouseButton1Click:Connect(function()
				tapBlur()
				press += 1
				local my = press
				pressed = true
				repaint(b, 0.08)
				tween(lbl, 0.08, { TextColor3 = onBtn() })
				task.delay(0.14, function()
					if press ~= my then return end
					pressed = false
					repaint(b, 0.3)
					tween(lbl, 0.3, { TextColor3 = Theme.text })
				end)
				flash(st)
				if o.Callback then task.spawn(o.Callback) end
			end)
			return { SetText = function(_, t) lbl.Text = t end }
		end

		function Tab:AddToggle(o)
			local state = o.Default or false
			local r, st = row(UI.toggleHeight, true)
			pressFx(r)
			rowLabel(r, o.Name, UDim2.new(1, -70, 1, 0))

			local function pos(v) return v and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2) end

			local sw = new("Frame", {
				Size = UDim2.fromOffset(40, 20), Position = UDim2.new(1, -50, 0.5, -10), BorderSizePixel = 0,
			}, r)
			corner(sw, 10)
			paint(sw, function()
				if state then return Theme.accent, "accent" end
				return Theme.stroke, "stroke"
			end)
			local knob = new("Frame", {
				Size = UDim2.fromOffset(16, 16), Position = pos(state), BorderSizePixel = 0,
			}, sw)
			corner(knob, 8)
			themed(knob, "BackgroundColor3", "knob")

			local function set(v)
				state = v
				repaint(sw, 0.22)
				tween(knob, 0.3, { Position = pos(v) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				flash(st)
				if o.Callback then task.spawn(o.Callback, v) end
			end
			r.MouseButton1Click:Connect(function()
				tapBlur()
				set(not state)
			end)
			if o.Callback then task.spawn(o.Callback, state) end
			return { Set = function(_, v) set(v) end, Get = function() return state end }
		end

		function Tab:AddSlider(o)
			local min, max = o.Min, o.Max
			local val = math.clamp(o.Default or min, min, max)
			local function alpha(v) return (v - min) / (max - min) end

			local r = row(UI.sliderHeight)
			rowLabel(r, o.Name, UDim2.new(1, -80, 0, 26))
			local valLbl = new("TextLabel", {
				Size = UDim2.fromOffset(60, 26), Position = UDim2.new(1, -70, 0, 0),
				BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right,
				FontFace = FONT_BOLD, TextSize = 13, Text = tostring(val),
			}, r)
			themed(valLbl, "TextColor3", "accent")

			local hit = new("TextButton", {
				Size = UDim2.new(1, -24, 0, 26), Position = UDim2.fromOffset(12, 24),
				BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
			}, r)
			local track = new("Frame", {
				Size = UDim2.new(1, 0, 0, 6), Position = UDim2.new(0, 0, 0.5, -3), BorderSizePixel = 0,
			}, hit)
			corner(track, 3)
			themed(track, "BackgroundColor3", "stroke")
			local fill = new("Frame", { Size = UDim2.new(alpha(val), 0, 1, 0), BorderSizePixel = 0 }, track)
			corner(fill, 3)
			paint(fill, "accent")
			local thumb = new("Frame", {
				Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(alpha(val), 0, 0.5, 0), BorderSizePixel = 0, ZIndex = 2,
			}, track)
			new("UICorner", { CornerRadius = UDim.new(1, 0) }, thumb)
			themed(thumb, "BackgroundColor3", "knob")
			local ts = new("UIStroke", { Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, thumb)
			themed(ts, "Color", "accent")

			local function set(v)
				v = math.clamp(math.floor(v + 0.5), min, max)
				val = v
				fill.Size = UDim2.new(alpha(v), 0, 1, 0)
				thumb.Position = UDim2.new(alpha(v), 0, 0.5, 0)
				valLbl.Text = tostring(v)
				if o.Callback then o.Callback(v) end
			end
			local function fromX(x)
				local a = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
				set(min + (max - min) * a)
			end

			local dragging = false
			hit.InputBegan:Connect(function(i)
				if isPress(i) then
					dragging = true
					page.ScrollingEnabled = false
					tween(thumb, 0.15, { Size = UDim2.fromOffset(20, 20) }, Enum.EasingStyle.Back)
					fromX(i.Position.X)
				end
			end)
			bind(UIS.InputChanged, function(i)
				if dragging and isMove(i) then fromX(i.Position.X) end
			end)
			bind(UIS.InputEnded, function(i)
				if dragging and isPress(i) then
					dragging = false
					page.ScrollingEnabled = true
					tapBlur()
					tween(thumb, 0.2, { Size = UDim2.fromOffset(14, 14) })
				end
			end)
			if o.Callback then o.Callback(val) end
			return { Set = function(_, v) set(v) end, Get = function() return val end }
		end

		function Tab:AddDropdown(o)
			local opts = o.Options
			local current = o.Default or opts[1] or ""
			local isOpen = false
			local HEAD, ITEM = UI.dropdownHeight, 30

			local r, st = row(HEAD)
			r.ClipsDescendants = true

			local head = new("TextButton", {
				Size = UDim2.new(1, 0, 0, HEAD), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
			}, r)
			rowLabel(head, o.Name, UDim2.new(1, -130, 1, 0))

			local valLbl = new("TextLabel", {
				Size = UDim2.new(0, 100, 1, 0), Position = UDim2.new(1, -130, 0, 0),
				BackgroundTransparency = 1, Text = current, TextXAlignment = Enum.TextXAlignment.Right,
				FontFace = FONT_BOLD, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
			}, head)
			themed(valLbl, "TextColor3", "accent")

			local arrow = new("TextLabel", {
				Size = UDim2.fromOffset(20, HEAD), Position = UDim2.new(1, -26, 0, 0),
				BackgroundTransparency = 1, Text = "▼", FontFace = FONT_BOLD, TextSize = 10,
			}, head)
			themed(arrow, "TextColor3", "sub")

			local sep = new("Frame", {
				Size = UDim2.new(1, -20, 0, 1), Position = UDim2.fromOffset(10, HEAD - 1), BorderSizePixel = 0,
			}, r)
			themed(sep, "BackgroundColor3", "stroke")

			local list = new("Frame", {
				Size = UDim2.new(1, 0, 0, #opts * ITEM), Position = UDim2.fromOffset(0, HEAD), BackgroundTransparency = 1,
			}, r)
			new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)

			local btns = {}
			local function refresh()
				valLbl.Text = current
				for name, b in pairs(btns) do
					tween(b, 0.2, { TextColor3 = name == current and Theme.accent or Theme.text })
				end
			end

			local function setOpen(v)
				isOpen = v
				tween(r, 0.25, { Size = UDim2.new(1, 0, 0, v and (HEAD + #opts * ITEM + 4) or HEAD) }, Enum.EasingStyle.Quint)
				tween(arrow, 0.25, { Rotation = v and 180 or 0 })
			end
			head.MouseButton1Click:Connect(function()
				tapBlur()
				setOpen(not isOpen)
			end)

			local function choose(name, silent)
				current = name
				refresh()
				if not silent then
					flash(st)
					if o.Callback then task.spawn(o.Callback, name) end
				end
			end

			local function rebuild()
				for _, b in pairs(btns) do b:Destroy() end
				btns = {}
				list.Size = UDim2.new(1, 0, 0, #opts * ITEM)
				for i, name in ipairs(opts) do
					local b = new("TextButton", {
						Size = UDim2.new(1, 0, 0, ITEM), LayoutOrder = i, BackgroundTransparency = 1,
						Text = name, FontFace = FONT_MED, TextSize = 13, AutoButtonColor = false,
					}, list)
					themed(b, "TextColor3", function() return name == current and Theme.accent or Theme.text end)
					btns[name] = b
					b.MouseButton1Click:Connect(function()
						tapBlur()
						setOpen(false)
						if name ~= current then choose(name) end
					end)
				end
				refresh()
				if isOpen then setOpen(true) end
			end
			rebuild()

			return {
				Set = function(_, name) choose(name, true) end,
				Get = function() return current end,
				SetOptions = function(_, newOpts)
					opts = newOpts
					if not table.find(opts, current) then current = opts[1] or "" end
					rebuild()
				end,
			}
		end

		function Tab:AddYouTube(o)
			o = o or YOUTUBE
			local r = row(60)

			local photo = new("ImageLabel", {
				Size = UDim2.fromOffset(42, 42), Position = UDim2.new(0, 10, 0.5, -21),
				Image = o.Image or "", ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0,
			}, r)
			themed(photo, "BackgroundColor3", "stroke")
			new("UICorner", { CornerRadius = UDim.new(1, 0) }, photo)
			new("UIStroke", { Color = C(230, 45, 45), Thickness = 2 }, photo)

			local nameLbl = rowLabel(r, o.Name, UDim2.new(1, -172, 0, 18))
			nameLbl.Position = UDim2.fromOffset(62, 12)
			nameLbl.FontFace = FONT_BOLD
			local info = rowLabel(r, "YouTube", UDim2.new(1, -172, 0, 16))
			info.Position = UDim2.fromOffset(62, 31)
			info.TextSize = 11
			themed(info, "TextColor3", "sub")

			local btn = new("TextButton", {
				Size = UDim2.fromOffset(94, 24), Position = UDim2.new(1, -104, 0.5, -12),
				BackgroundColor3 = C(34, 170, 80), Text = "Copy link", TextColor3 = C(255, 255, 255),
				FontFace = FONT_BOLD, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
			}, r)
			corner(btn, 4)
			pressFx(btn)

			local press = 0
			btn.MouseButton1Click:Connect(function()
				playClick()
				tapBlur()
				press += 1
				local my = press
				-- o Roblox não abre sites, então copia o link
				local copy = setclipboard or toclipboard
				local ok = copy ~= nil and pcall(copy, o.Link)
				btn.Text = ok and "Copied!" or "Error"
				if not ok then info.Text = o.Link end
				task.delay(2, function()
					if press == my then btn.Text = "Copy link" end
				end)
			end)
		end

		function Tab:AddThemes()
			local r = row(44)
			local scroll = new("ScrollingFrame", {
				Size = UDim2.new(1, -12, 1, 0), Position = UDim2.fromOffset(6, 0),
				BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
				CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
				ScrollingDirection = Enum.ScrollingDirection.X,
				ElasticBehavior = Enum.ElasticBehavior.Always,
			}, r)
			new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder,
			}, scroll)
			new("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, scroll)

			-- arrastar com o mouse (no celular o ScrollingFrame já arrasta sozinho)
			local dragX, startCanvas, dragged = nil, 0, false
			local function startDrag(i)
				if isPress(i) then dragged, startCanvas = false, scroll.CanvasPosition.X end
				if i.UserInputType == Enum.UserInputType.MouseButton1 then
					dragX, startCanvas = i.Position.X, scroll.CanvasPosition.X
				end
			end
			scroll.InputBegan:Connect(startDrag)
			bind(UIS.InputChanged, function(i)
				if dragX and i.UserInputType == Enum.UserInputType.MouseMovement then
					local d = i.Position.X - dragX
					if math.abs(d) > 6 then dragged = true end
					scroll.CanvasPosition = Vector2.new(math.max(0, startCanvas - d), 0)
				end
			end)
			bind(UIS.InputEnded, function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 then dragX = nil end
			end)

			for index, name in ipairs(ORDER) do
				local th = THEMES[name]
				local dot = new("TextButton", {
					Size = UDim2.fromOffset(22, 22), Text = "", AutoButtonColor = false,
					BorderSizePixel = 0, LayoutOrder = index,
				}, scroll)
				new("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
				paint(dot, function()
					if th.black then return th.dot, "custom", C(45, 45, 45) end
					if gradientOn then return th.accent, "accent", nil, th end
					return th.dot or th.accent
				end)
				-- contorno da bolinha (mais forte no tema escolhido)
				local ring = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, dot)
				themed(ring, "Color", function() return currentTheme == name and Theme.text or Theme.sub end)
				ring.Thickness = currentTheme == name and 2.5 or 1
				table.insert(onTheme, function()
					tween(ring, 0.25, { Thickness = currentTheme == name and 2.5 or 1 })
				end)
				pressFx(dot)
				dot.InputBegan:Connect(startDrag)
				dot.MouseButton1Click:Connect(function()
					if dragged or math.abs(scroll.CanvasPosition.X - startCanvas) > 6 then return end
					tapBlur()
					if currentTheme ~= name then applyTheme(name, true) end
				end)
			end
		end

		return Tab
	end

	-- ═══ ABA CONFIG (sempre por último) ═══
	local configTab
	function Window:AddConfigTab()
		if configTab then return configTab end
		configTab = Window:AddTab("Config", GEAR_ICON)
		tabs[#tabs].btn.LayoutOrder = 1000

		configTab:AddSection("Botão flutuante")
		configTab:AddDropdown({
			Name = "Formato", Options = SHAPE_ORDER, Default = floatShape,
			Callback = setFloatShape,
		})
		configTab:AddSection("Temas")
		configTab:AddToggle({ Name = "Gradiente", Default = gradientOn, Callback = setGradient })
		configTab:AddThemes()
		configTab:AddSection("Creator / Criador")
		configTab:AddYouTube()
		return configTab
	end

	task.defer(function() Window:Toggle(true) end)
	return Window
end

function Lib:AddTheme(name, colors)
	local theme = {}
	for k, v in pairs(THEMES.Ocean) do theme[k] = colors[k] or v end
	theme.dot = colors.dot
	THEMES[name] = theme
	if not table.find(ORDER, name) then table.insert(ORDER, name) end
end

-- ═══ LOADER ═══
function Lib:ShowLoader(opts)
	opts = opts or {}
	local title = opts.Title or "Jutsu"
	local subtitle = opts.Subtitle or "Carregando..."
	local themeName = opts.Theme or "Full Black"
	local Th = THEMES[themeName] or THEMES["Full Black"]
	local logo = opts.Logo
	local minTime = opts.MinTime or 1
	local key = opts.Key
	if key == nil then key = Enum.KeyCode.RightShift end

	local gui = new("ScreenGui", {
		Name = "JutsuLoader", ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 1001,
	}, getUiParent())

	local cardW, cardH = 340, 160
	local card = new("CanvasGroup", {
		Size = UDim2.fromOffset(cardW, cardH),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundColor3 = Th.bg, BorderSizePixel = 0,
		GroupTransparency = 1,
	}, gui)
	corner(card, 14)
	new("UIStroke", { Color = Th.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, card)

	local cs = new("UIScale", { Scale = 0.85 }, card)
	tween(card, 0.35, { GroupTransparency = 0 })
	tween(cs, 0.35, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	local LOGO_SIZE = 52
	local logoTile
	if logo then
		logoTile = new("ImageLabel", {
			Size = UDim2.fromOffset(LOGO_SIZE, LOGO_SIZE),
			Position = UDim2.new(0.5, -LOGO_SIZE / 2, 0, 22),
			BackgroundTransparency = 1, Image = logo, ScaleType = Enum.ScaleType.Crop,
		}, card)
		corner(logoTile, 12)
	else
		logoTile = new("Frame", {
			Size = UDim2.fromOffset(LOGO_SIZE, LOGO_SIZE),
			Position = UDim2.new(0.5, -LOGO_SIZE / 2, 0, 22),
			BackgroundColor3 = Th.accent, BorderSizePixel = 0,
		}, card)
		corner(logoTile, 12)
		new("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = string.upper(string.sub(title, 1, 1)),
			FontFace = FONT_BOLD, TextSize = 26, TextColor3 = Th.onAccent,
		}, logoTile)
	end

	local logoGlow = new("UIStroke", {
		Color = Th.accent, Thickness = 2, Transparency = 0.5,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, logoTile)
	local pulse = TweenService:Create(
		logoGlow,
		TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Transparency = 0.05, Thickness = 4 }
	)
	pulse:Play()

	new("TextLabel", {
		Size = UDim2.new(1, -40, 0, 20), Position = UDim2.fromOffset(20, 84),
		BackgroundTransparency = 1, Text = title,
		FontFace = FONT_BOLD, TextSize = 16, TextColor3 = Th.text,
	}, card)

	local subLbl = new("TextLabel", {
		Size = UDim2.new(1, -40, 0, 16), Position = UDim2.fromOffset(20, 104),
		BackgroundTransparency = 1, Text = subtitle,
		FontFace = FONT_REG, TextSize = 12, TextColor3 = Th.sub,
	}, card)

	local track = new("Frame", {
		Size = UDim2.fromOffset(cardW - 40, 6), Position = UDim2.fromOffset(20, 130),
		BackgroundColor3 = Th.stroke, BorderSizePixel = 0,
	}, card)
	corner(track, 3)
	local fill = new("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = Th.accent, BorderSizePixel = 0,
	}, track)
	corner(fill, 3)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Th.accent),
			ColorSequenceKeypoint.new(1, Th.accent:Lerp(Color3.new(1, 1, 1), 0.4)),
		}),
	}, fill)

	local pctLbl = new("TextLabel", {
		Size = UDim2.fromOffset(60, 14), Position = UDim2.new(1, -80, 0, 130),
		BackgroundTransparency = 1, Text = "0%",
		FontFace = FONT_BOLD, TextSize = 12, TextColor3 = Th.accent,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, card)

	local Loader = {}
	local closed = false
	local progress = 0
	local startTime = os.clock()

	local function setBar(v)
		progress = math.clamp(v, 0, 1)
		tween(fill, 0.3, { Size = UDim2.new(progress, 0, 1, 0) })
		pctLbl.Text = math.floor(progress * 100) .. "%"
	end

	function Loader:SetProgress(v, msg)
		setBar(v)
		if msg then subLbl.Text = msg end
	end
	function Loader:SetStatus(msg) subLbl.Text = msg end

	task.spawn(function()
		local fake = 0
		while not closed and progress < 0.9 do
			task.wait(0.15)
			if closed then break end
			fake = math.min(fake + math.random(2, 6) / 100, 0.9)
			if progress < fake then setBar(fake) end
		end
	end)

	if key then
		UIS.InputBegan:Connect(function(i, gp)
			if not gp and not closed and i.KeyCode == key then Loader:Close() end
		end)
	end

	function Loader:Close(onDone)
		if closed then return end
		closed = true
		pulse:Cancel()
		task.spawn(function()
			local elapsed = os.clock() - startTime
			if elapsed < minTime then task.wait(minTime - elapsed) end
			setBar(1)
			subLbl.Text = "Pronto"
			task.wait(0.3)
			tween(cs, 0.3, { Scale = 0.85 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(card, 0.3, { GroupTransparency = 1 })
			task.wait(0.35)
			gui:Destroy()
			if onDone then onDone() end
		end)
	end

	return Loader
end

return Lib
