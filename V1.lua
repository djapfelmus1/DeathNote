
local _0xd72a72 = {
	p = game:GetService("Players"),
	u = game:GetService("UserInputService"),
	r = game:GetService("ReplicatedStorage"),
	h = game:GetService("HttpService"),
	rs = game:GetService("RunService"),
	ss = game:GetService("SoundService"),
}
local LocalPlayer = _0xd72a72.p.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local _0x121175 = "dj_deathnote_cache/"
local _0xd8bef1 = nil
local _0xc66861 = _0x121175 .. "config_v1.json"
local function _0x9dfe6e()
	if typeof(makefolder) == "function" then
		pcall(makefolder, "dj_deathnote_cache")
	end
end
local function _0x71c0aa(bytes)
	local out = {}
	for i = 1, #bytes do
		out[i] = string.char(bytes[i])
	end
	return table.concat(out)
end
local _0xf1d4c3 = _0x71c0aa({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 100, 106, 97, 112, 102, 101, 108, 109, 117, 115, 49, 47, 68, 101, 97, 116, 104, 78, 111, 116, 101, 47, 109, 97, 105, 110, 47, 87, 76, 37, 50, 49, 37, 50, 50, 51 })
local _0x71c0ab = _0x71c0aa({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 100, 106, 97, 112, 102, 101, 108, 109, 117, 115, 49, 47, 68, 101, 97, 116, 104, 78, 111, 116, 101, 47, 109, 97, 105, 110, 47 })

local function _0x71c0ac(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" and #body > 0 then
		return body
	end
	local ok2, body2 = pcall(function()
		return game:HttpGetAsync(url)
	end)
	if ok2 and type(body2) == "string" and #body2 > 0 then
		return body2
	end
	if typeof(request) == "function" then
		local ok3, res = pcall(function()
			return request({ Url = url, Method = "GET" })
		end)
		if ok3 and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
			return res.Body
		end
	end
	return nil
end
local function _0x7ea01f()
	local body = _0x71c0ac(_0xf1d4c3 .. "?cb=" .. tostring(os.time()) .. tostring(math.random(1000, 9999)))
	if type(body) ~= "string" or #body == 0 then
		body = _0x71c0ac(_0xf1d4c3)
	end
	if type(body) ~= "string" or #body == 0 then
		_0xd8bef1 = nil
		return false
	end
	_0xd8bef1 = body
	return true
end
local function _0x50734a(name)
	local s = string.lower(tostring(name or ""))
	local h1 = 2166136261
	local h2 = 5381
	for i = 1, #s do
		local b = string.byte(s, i)
		h1 = (bit32.bxor(h1, b) * 16777619) % 4294967296
		h2 = (h2 * 33 + b) % 4294967296
	end
	return tostring(h1) .. ":" .. tostring(h2)
end
local _0x22c0c6 = {}
local function _0x3768e1()
	if not _0x7ea01f() then
		return false
	end
	_0x22c0c6 = {}
	for line in string.gmatch(_0xd8bef1, "[^\r\n]+") do
		local token = string.match(line, "^%s*(.-)%s*$")
		if token ~= "" and string.sub(token, 1, 1) ~= "#" then
			if string.sub(token, 1, 1) == "@" then
				token = string.sub(token, 2)
			end
			if string.match(token, "^[%w_]+$") ~= nil and #token >= 2 then
				_0x22c0c6[_0x50734a(token)] = true
			end
		end
	end
	return next(_0x22c0c6) ~= nil
end
if not _0x3768e1() then
	return
end
local function _0xbddce0()
	return type(_0xd8bef1) == "string" and #_0xd8bef1 > 0 and next(_0x22c0c6) ~= nil
end

local _0xdafa26 = {
	Leather = Color3.fromRGB(27, 21, 17),
	LeatherHi = Color3.fromRGB(50, 39, 30),
	Gold = Color3.fromRGB(198, 164, 92),
	GoldBright = Color3.fromRGB(235, 203, 128),
	GoldDim = Color3.fromRGB(122, 99, 55),
	Paper = Color3.fromRGB(238, 227, 199),
	PaperDark = Color3.fromRGB(214, 199, 166),
	PaperRow = Color3.fromRGB(226, 212, 182),
	PaperLine = Color3.fromRGB(196, 181, 150),
	Ink = Color3.fromRGB(42, 32, 27),
	InkSoft = Color3.fromRGB(112, 94, 80),
	Red = Color3.fromRGB(118, 24, 24),
	RedBright = Color3.fromRGB(168, 34, 34),
	Green = Color3.fromRGB(45, 112, 65),
}

local _0x791371 = {
	ignore = {},
	macros = {},
	loop = false,
	targetPart = "Head",
	protectMode = "Wait",
	fireScale = 1.0,
	scanInterval = 0.2,
	restoreItem = true,
}
do
	if typeof(readfile) == "function" then
		local ok, raw = pcall(readfile, _0xc66861)
		if ok and type(raw) == "string" and raw ~= "" then
			local okDec, data = pcall(function()
				return _0xd72a72.h:JSONDecode(raw)
			end)
			if okDec and type(data) == "table" then
				if type(data.ignore) == "table" then
					_0x791371.ignore = data.ignore
				end
				if type(data.macros) == "table" then
					_0x791371.macros = data.macros
				end
				if type(data.loop) == "boolean" then
					_0x791371.loop = data.loop
				end
				if data.targetPart == "Head" or data.targetPart == "Torso" then
					_0x791371.targetPart = data.targetPart
				end
				if data.protectMode == "Wait" or data.protectMode == "Ignore" then
					_0x791371.protectMode = data.protectMode
				end
				if type(data.fireScale) == "number" then
					_0x791371.fireScale = math.clamp(data.fireScale, 0.5, 2.0)
				end
				if type(data.scanInterval) == "number" then
					_0x791371.scanInterval = math.clamp(data.scanInterval, 0.1, 1.0)
				end
				if type(data.restoreItem) == "boolean" then
					_0x791371.restoreItem = data.restoreItem
				end
			end
		end
	end
end
local function _0x19f5a9()
	if typeof(writefile) ~= "function" then
		return
	end
	_0x9dfe6e()
	local ok, encoded = pcall(function()
		return _0xd72a72.h:JSONEncode(_0x791371)
	end)
	if ok and type(encoded) == "string" then
		pcall(writefile, _0xc66861, encoded)
	end
end

local function _0xe69421(cls, props, parent)
	local o = Instance.new(cls)
	if props then
		for k, v in pairs(props) do
			o[k] = v
		end
	end
	if parent then
		o.Parent = parent
	end
	return o
end
local function _0x62f0c7(o, rad)
	_0xe69421("UICorner", { CornerRadius = UDim.new(0, rad or 4) }, o)
end
local function _0x41cc42(o, color, thick, trans)
	_0xe69421("UIStroke", { Color = color or _0xdafa26.GoldDim, Thickness = thick or 1, Transparency = trans or 0 }, o)
end
local function _0xd0cc89(p)
	return p ~= nil and LocalPlayer.Team ~= nil and p.Team ~= nil and p.Team == LocalPlayer.Team
end
local function _0x42e642(player)
	if player == nil then
		return true
	end
	return _0x22c0c6[_0x50734a(player.Name)] == true
end
local function _0x18c9a1(player)
	if player == nil then
		return true
	end
	local key = string.lower(tostring(player.Name or ""))
	return _0x791371.ignore[key] == true or _0x42e642(player)
end
local function _0xed499a()
	return { "glock", "1911", "draco", "ak-47", "ak47", "ak-308", "ak308", "svdm", "remington", "mk18", "usp", "m16", "m4", "mp5", "g18", "g17" }
end
local function _0xfacf90(tool)
	if tool == nil or not tool:IsA("Tool") then
		return false
	end
	local l = string.lower(tostring(tool.Name or ""))
	for _, k in ipairs(_0xed499a()) do
		if string.find(l, k, 1, true) then
			return true
		end
	end
	return false
end
local function _0x4bbae3(tool)
	local l = string.lower(tostring(tool and tool.Name or ""))
	if string.find(l, "ak47", 1, true) or string.find(l, "ak-47", 1, true) then
		return { damage = 74, headx = 5, rpm = 0.1 }
	end
	if string.find(l, "mk18", 1, true) then
		return { damage = 70, headx = 5, rpm = 0.0706 }
	end
	if string.find(l, "svdm", 1, true) then
		return { damage = 115, headx = 8, rpm = 0.4 }
	end
	if string.find(l, "ak-308", 1, true) or string.find(l, "ak308", 1, true) then
		return { damage = 76, headx = 5, rpm = 0.0857 }
	end
	if string.find(l, "1911", 1, true) then
		return { damage = 61, headx = 4.3, rpm = 0.12 }
	end
	if string.find(l, "glock 18", 1, true) or string.find(l, "glock18", 1, true) or string.find(l, "g18", 1, true) then
		return { damage = 50, headx = 4, rpm = 0.06 }
	end
	if string.find(l, "glock 17", 1, true) or string.find(l, "glock17", 1, true) or string.find(l, "g17", 1, true) then
		return { damage = 50, headx = 4, rpm = 0.12 }
	end
	if string.find(l, "draco", 1, true) then
		return { damage = 65, headx = 5, rpm = 0.12 }
	end
	if string.find(l, "usp", 1, true) then
		return { damage = 61, headx = 4.3, rpm = 0.12 }
	end
	return { damage = 60, headx = 5, rpm = 0.1 }
end
local function _0xffcea1(char)
	if char == nil then
		return false
	end
	local prot = false
	pcall(function()
		local hl = char:FindFirstChild("Highlight") or char:FindFirstChildOfClass("Highlight")
		if hl ~= nil and hl.Enabled ~= false then
			if hl:FindFirstChildOfClass("Script") ~= nil or hl:FindFirstChild("Script") ~= nil then
				prot = true
			end
		end
		if char:FindFirstChildOfClass("ForceField") ~= nil then
			prot = true
		end
	end)
	return prot
end
local function _0x179c25(p, char)
	if char == nil then
		return true
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum == nil or (tonumber(hum.Health) or 0) <= 0 then
		return true
	end
	local ds = false
	pcall(function()
		ds = hum:GetState() == Enum.HumanoidStateType.Dead
	end)
	if ds or hum.PlatformStand == true then
		return true
	end
	if char:FindFirstChild("HumanoidRootPart") == nil and char:FindFirstChild("Torso") == nil then
		return true
	end
	return false
end
local function _0x31045e()
	local names, seen = {}, {}
	local bp = LocalPlayer:FindFirstChild("Backpack")
	local ch = LocalPlayer.Character
	for _, cont in ipairs({ bp, ch }) do
		if cont then
			for _, x in ipairs(cont:GetChildren()) do
				if _0xfacf90(x) and not seen[x.Name] then
					seen[x.Name] = true
					names[#names + 1] = tostring(x.Name)
				end
			end
		end
	end
	table.sort(names)
	return names
end
local function _0xb159da(name)
	local ch = LocalPlayer.Character
	if ch then
		local eq = ch:FindFirstChildOfClass("Tool")
		if eq ~= nil and tostring(eq.Name) == name then
			return eq
		end
	end
	local bp = LocalPlayer:FindFirstChild("Backpack")
	if bp then
		for _, x in ipairs(bp:GetChildren()) do
			if x:IsA("Tool") and tostring(x.Name) == name then
				return x
			end
		end
	end
	return nil
end

local _0x9dc94d = {}
local function _0xba084a()
	if typeof(getcustomasset) == "function" then
		return getcustomasset
	end
	if typeof(getsynasset) == "function" then
		return getsynasset
	end
	return nil
end
local function _0x22b980(data)
	return type(data) == "string" and #data > 1000 and string.sub(data, 1, 4) == "RIFF"
end
local function _0xba8169(label, filename)
	if _0x9dc94d[label] ~= nil then
		return _0x9dc94d[label]
	end
	local fn = _0xba084a()
	if fn == nil or typeof(writefile) ~= "function" or typeof(readfile) ~= "function" then
		_0x9dc94d[label] = false
		return false
	end
	_0x9dfe6e()
	local path = _0x121175 .. "sfx_" .. label .. "_v1.wav"
	local okRead, existing = pcall(readfile, path)
	if not okRead or not _0x22b980(existing) then
		local body = _0x71c0ac(_0x71c0ab .. filename)
		if body == nil or not _0x22b980(body) then
			_0x9dc94d[label] = false
			return false
		end
		if not pcall(writefile, path, body) then
			_0x9dc94d[label] = false
			return false
		end
	end
	local okAsset, id = pcall(fn, path)
	if okAsset and type(id) == "string" and id ~= "" then
		_0x9dc94d[label] = id
		return id
	end
	_0x9dc94d[label] = false
	return false
end
local function _0x8acc24(kind, pitch, volume)
	local id = nil
	if kind == "page" then
		id = _0xba8169("page", "mixkit-single-book-paging-1101-%5BAudioTrimmer.com%5D.wav")
	else
		id = _0xba8169("write", "write.wav")
	end
	if id == nil or id == false then
		id = "rbxasset://sounds/volume_slider.ogg"
		pitch = (pitch or 1) * 1.15
		volume = (volume or 0.4) * 0.55
	end
	local snd = _0xe69421("Sound", {
		SoundId = id,
		PlaybackSpeed = pitch or 1,
		Volume = volume or 0.4,
		Parent = _0xd72a72.ss,
	})
	pcall(function()
		snd:Play()
	end)
	task.delay(3.5, function()
		pcall(function()
			snd:Destroy()
		end)
	end)
end
task.spawn(function()
	_0xba8169("page", "mixkit-single-book-paging-1101-%5BAudioTrimmer.com%5D.wav")
	_0xba8169("write", "write.wav")
end)

local function _0x20471b()
	if typeof(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and typeof(h) == "Instance" then
			return h
		end
	end
	local ok, cg = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and cg ~= nil then
		return cg
	end
	return PlayerGui
end

local _0x31e4e6 = {
	selectedWeapon = nil,
	selectedPlayers = {},
	loop = _0x791371.loop,
	killToken = 0,
	active = false,
	unloaded = false,
	page = 1,
	macroSlot = "1",
	macroMode = "Once",
	searchPlayers = "",
	searchIgnore = "",
	selBar = nil,
	controls = nil,
	savedWS = nil,
	savedJP = nil,
	cursorForceUntil = 0,
}

local _0xde857a = _0xe69421("ScreenGui", {
	Name = "DeathNoteBookGui",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 2147483647,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = false,
	Parent = PlayerGui,
})
do
	local tp = _0x20471b()
	if tp ~= PlayerGui then
		local ok = pcall(function()
			_0xde857a.Parent = tp
		end)
		if not ok then
			_0xde857a.Parent = PlayerGui
		end
	end
	if typeof(protect_gui) == "function" then
		pcall(protect_gui, _0xde857a)
	end
	if typeof(syn) == "table" and type(syn.protect_gui) == "function" then
		pcall(syn.protect_gui, _0xde857a)
	end
end
local _0xfbdc61 = _0xe69421("Frame", {
	Name = "Dim",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BackgroundTransparency = 0.48,
	BorderSizePixel = 0,
	ZIndex = 1,
}, _0xde857a)
local _0x025be0 = _0xe69421("Frame", {
	Name = "Book",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(840, 520),
	BackgroundColor3 = _0xdafa26.Leather,
	BorderSizePixel = 0,
	ZIndex = 2,
}, _0xde857a)
_0x62f0c7(_0x025be0, 12)
_0x41cc42(_0x025be0, _0xdafa26.Gold, 2.5, 0.1)
_0xe69421("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, _0xdafa26.LeatherHi),
		ColorSequenceKeypoint.new(0.45, _0xdafa26.Leather),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 10, 8)),
	}),
	Rotation = 90,
}, _0x025be0)
local _0x17e9c8 = _0xe69421("Frame", {
	Position = UDim2.fromOffset(410, 16),
	Size = UDim2.fromOffset(20, 488),
	BackgroundColor3 = Color3.fromRGB(25, 19, 15),
	BorderSizePixel = 0,
	ZIndex = 6,
}, _0x025be0)
_0xe69421("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(84, 67, 50)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(22, 17, 13)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(84, 67, 50)),
	}),
	Rotation = 0,
}, _0x17e9c8)
local _0xcc42f8 = _0xe69421("TextButton", {
	Name = "Close",
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -12, 0.5, 0),
	Size = UDim2.fromOffset(26, 26),
	BackgroundColor3 = Color3.fromRGB(20, 15, 12),
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "X",
	Font = Enum.Font.Garamond,
	TextSize = 16,
	TextColor3 = _0xdafa26.GoldBright,
	ZIndex = 20,
}, _0x025be0)
_0x62f0c7(_0xcc42f8, 4)
_0x41cc42(_0xcc42f8, _0xdafa26.Gold, 1, 0.2)
local _0x7b6452 = _0xe69421("Frame", {
	Name = "DragArea",
	Size = UDim2.new(1, -48, 0, 44),
	BackgroundTransparency = 1,
	ZIndex = 18,
}, _0x025be0)

local _0xf081f4 = {}
local function _0x95040f(index)
	local container = _0xe69421("Frame", {
		Name = "Page" .. tostring(index),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 3,
	}, _0x025be0)
	local function paper(pos)
		local pg = _0xe69421("Frame", {
			Position = UDim2.fromOffset(pos, 16),
			Size = UDim2.fromOffset(pos < 300 and 392 or 396, 488),
			BackgroundColor3 = _0xdafa26.Paper,
			BorderSizePixel = 0,
			ZIndex = 3,
		}, container)
		_0x62f0c7(pg, 4)
		_0x41cc42(pg, Color3.fromRGB(164, 143, 108), 1, 0.25)
		for i = 1, 15 do
			_0xe69421("Frame", {
				Size = UDim2.new(1, -32, 0, 1),
				Position = UDim2.new(0, 16, 0, 54 + (i - 1) * 28),
				BackgroundColor3 = _0xdafa26.PaperLine,
				BackgroundTransparency = 0.5,
				BorderSizePixel = 0,
				ZIndex = 4,
			}, pg)
		end
		return pg
	end
	local left = paper(18)
	local right = paper(426)
	_0xf081f4[index] = { container = container, left = left, right = right }
	if index == 1 then
		container.Visible = true
	end
	return container, left, right
end
local function _0xc21e6f(page, text)
	_0xe69421("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(20, 8),
		Size = UDim2.new(1, -40, 0, 38),
		Text = text,
		Font = Enum.Font.Garamond,
		TextSize = 28,
		TextColor3 = _0xdafa26.Red,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = 6,
	}, page)
end
local function _0x8faa8d(parent, text, pos, size, color, textColor)
	local b = _0xe69421("TextButton", {
		Position = pos,
		Size = size,
		BackgroundColor3 = color or _0xdafa26.PaperDark,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = text,
		Font = Enum.Font.Garamond,
		TextSize = 14,
		TextColor3 = textColor or _0xdafa26.Ink,
		ZIndex = 8,
	}, parent)
	_0x62f0c7(b, 3)
	_0x41cc42(b, _0xdafa26.GoldDim, 1, 0.4)
	return b
end

local _, p1Left, p1Right = _0x95040f(1)
_0xc21e6f(p1Left, "Death Note")
_0xc21e6f(p1Right, "Weapons")
_0xe69421("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(22, 36),
	Size = UDim2.new(1, -44, 0, 16),
	Text = "The human whose name is written in this note shall die.",
	Font = Enum.Font.Garamond,
	TextSize = 11,
	TextColor3 = _0xdafa26.InkSoft,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, p1Left)
local _0xec9cd9 = _0xe69421("TextBox", {
	Position = UDim2.fromOffset(22, 56),
	Size = UDim2.fromOffset(348, 24),
	BackgroundColor3 = _0xdafa26.PaperDark,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = "",
	PlaceholderText = "Search names...",
	PlaceholderColor3 = _0xdafa26.InkSoft,
	Font = Enum.Font.Garamond,
	TextSize = 14,
	TextColor3 = _0xdafa26.Ink,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 7,
}, p1Left)
_0x62f0c7(_0xec9cd9, 3)
_0x41cc42(_0xec9cd9, _0xdafa26.PaperLine, 1, 0.2)
local _0xf34546 = _0x8faa8d(p1Left, "Select All", UDim2.fromOffset(22, 86), UDim2.fromOffset(112, 24))
local _0xdf254c = _0x8faa8d(p1Left, "Auto Select All", UDim2.fromOffset(140, 86), UDim2.fromOffset(126, 24))
local _0x96f27a = _0x8faa8d(p1Left, "Unselect All", UDim2.fromOffset(272, 86), UDim2.fromOffset(98, 24))
local _0x054b19 = _0xe69421("ScrollingFrame", {
	Position = UDim2.fromOffset(22, 118),
	Size = UDim2.fromOffset(348, 332),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = _0xdafa26.Red,
	ZIndex = 7,
}, p1Left)
_0xe69421("UIListLayout", {
	Name = "Layout",
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 2),
}, _0x054b19)

local _0x14571f = _0xe69421("ScrollingFrame", {
	Position = UDim2.fromOffset(22, 52),
	Size = UDim2.fromOffset(352, 196),
	BackgroundColor3 = Color3.fromRGB(228, 215, 184),
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = _0xdafa26.Red,
	ZIndex = 7,
}, p1Right)
_0x62f0c7(_0x14571f, 3)
_0x41cc42(_0x14571f, _0xdafa26.PaperLine, 1, 0.25)
_0xe69421("UIListLayout", {
	Name = "Layout",
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 2),
}, _0x14571f)
local _0xd7660f = _0xe69421("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(22, 90),
	Size = UDim2.new(1, -44, 0, 60),
	Text = "No weapons in inventory",
	Font = Enum.Font.Garamond,
	TextSize = 20,
	TextColor3 = _0xdafa26.Red,
	Visible = false,
	ZIndex = 8,
}, p1Right)
local _0xdf94ca = _0x8faa8d(p1Right, "Loop: OFF", UDim2.fromOffset(22, 258), UDim2.fromOffset(170, 30))
local _0x1fdd43 = _0xe69421("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(22, 296),
	Size = UDim2.new(1, -44, 0, 42),
	Text = "Choose a weapon and a name.",
	Font = Enum.Font.Garamond,
	TextSize = 14,
	TextColor3 = _0xdafa26.InkSoft,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextWrapped = true,
	ZIndex = 7,
}, p1Right)
local _0x52cdcf = _0x8faa8d(p1Right, "KILL", UDim2.fromOffset(190, 392), UDim2.fromOffset(184, 52), _0xdafa26.Red, _0xdafa26.GoldBright)
_0x52cdcf.TextSize = 25
_0x41cc42(_0x52cdcf, _0xdafa26.Gold, 1.5, 0.1)
local _0x3ab7d1 = _0x8faa8d(p1Right, "ABORT", UDim2.fromOffset(22, 392), UDim2.fromOffset(150, 52), _0xdafa26.PaperDark, _0xdafa26.Red)
_0x3ab7d1.TextSize = 19

local function _0x8c3d57(text)
	_0x1fdd43.Text = tostring(text)
end
local function _0xe6af85(scroll)
	for _, ch in ipairs(scroll:GetChildren()) do
		if ch.ClassName ~= "UIListLayout" then
			ch:Destroy()
		end
	end
end
local function _0x675078()
	local list = {}
	for _, p in ipairs(_0xd72a72.p:GetPlayers()) do
		if p ~= LocalPlayer and not _0xd0cc89(p) and not _0x42e642(p) then
			list[#list + 1] = p
		end
	end
	table.sort(list, function(a, b)
		return string.lower(tostring(a.Name)) < string.lower(tostring(b.Name))
	end)
	return list
end
local function _0xa1f3c9(q, text)
	q = string.lower(tostring(q or ""))
	text = string.lower(tostring(text or ""))
	q = string.gsub(q, "[^%w%s]", " ")
	q = string.gsub(q, "%s+", " ")
	q = string.match(q, "^%s*(.-)%s*$")
	text = string.gsub(text, "[^%w%s]", " ")
	text = string.gsub(text, "%s+", " ")
	if q == "" then
		return true
	end
	if string.find(text, q, 1, true) then
		return true
	end
	local function dist(a, b)
		local la, lb = #a, #b
		if math.abs(la - lb) > 3 then
			return 99
		end
		local prev = {}
		for j = 0, lb do
			prev[j] = j
		end
		for i = 1, la do
			local cur = { [0] = i, i }
			for j = 1, lb do
				local cost = string.sub(a, i, i) == string.sub(b, j, j) and 0 or 1
				local v = math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
				cur[j] = v
			end
			prev = cur
		end
		return prev[lb] or 99
	end
	for word in string.gmatch(q, "%S+") do
		local ok = false
		for tw in string.gmatch(text, "%S+") do
			local limit = #word <= 3 and 0 or math.max(1, math.floor(#word * 0.3))
			if string.find(tw, word, 1, true) or dist(word, tw) <= limit then
				ok = true
				break
			end
		end
		if not ok then
			local compactQ = string.gsub(q, "%s+", "")
			local compactT = string.gsub(text, "%s+", "")
			if dist(compactQ, compactT) <= math.max(2, math.floor(#compactQ * 0.2)) then
				ok = true
			end
		end
		if not ok then
			return false
		end
	end
	return true
end
local function _0x5e1c9a(q)
	local n = string.lower(tostring(q or ""))
	n = string.gsub(n, "%s+", "")
	return n == "staff" or n == "staf" or n == "stff" or n == "satff" or n == "satf"
end
local function _0x5e1c9b(q, p)
	if q == nil or q == "" then
		return true
	end
	local team = tostring(p.Team and p.Team.Name or "")
	local teamLower = string.lower(team)
	if _0x5e1c9a(q) then
		return not string.find(teamLower, "patient", 1, true)
	end
	local display = tostring(p.DisplayName or p.Name or "")
	local name = tostring(p.Name or "")
	return _0xa1f3c9(q, display .. " " .. name .. " " .. team)
end
local _0x215dcf
local _0x3a409a
local _0xdca5f6
local _0x8f8318

_0x215dcf = function()
	_0xe6af85(_0x054b19)
	_0xe6af85(_0x14571f)
	local query = string.lower(tostring(_0x31e4e6.searchPlayers or ""))
	local players = _0x675078()
	local shown = 0
	for _, p in ipairs(players) do
		local display = tostring(p.DisplayName or p.Name or "")
		local name = tostring(p.Name or "")
		if _0x5e1c9b(query, p) then
			shown = shown + 1
			local team = "No Team"
			local teamColor = Color3.fromRGB(90, 75, 60)
			pcall(function()
				if p.Team then
					team = tostring(p.Team.Name)
				end
				if p.TeamColor then
					teamColor = p.TeamColor.Color
				end
			end)
			local ignored = _0x18c9a1(p)
			local key = name
			local selected = _0x31e4e6.selectedPlayers[key] == true and not ignored
			local row = _0xe69421("TextButton", {
				Name = "Player_" .. key,
				LayoutOrder = shown,
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundColor3 = selected and Color3.fromRGB(220, 200, 160) or Color3.new(1, 1, 1),
				BackgroundTransparency = selected and 0 or 1,
				BorderSizePixel = 0,
				AutoButtonColor = false,
				Text = (ignored and "[ignored] " or (selected and "[x] " or "[ ] ")) .. display .. "  -  " .. team,
				Font = Enum.Font.Garamond,
				TextSize = 15,
				TextColor3 = ignored and _0xdafa26.InkSoft or (selected and _0xdafa26.Red or _0xdafa26.Ink),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 8,
			}, _0x054b19)
			_0xe69421("Frame", {
				Size = UDim2.new(0, 2, 1, 0),
				BackgroundColor3 = teamColor,
				BorderSizePixel = 0,
				ZIndex = 9,
			}, row)
			row.MouseButton1Click:Connect(function()
				if ignored then
					return
				end
				if _0x31e4e6.selectedPlayers[key] then
					_0x31e4e6.selectedPlayers[key] = nil
				else
					_0x31e4e6.selectedPlayers[key] = true
				end
				_0x8acc24("write", 1.05, 0.3)
				_0x215dcf()
			end)
		end
	end
	if shown == 0 then
		_0xe69421("TextLabel", {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Text = "No names found",
			Font = Enum.Font.Garamond,
			TextSize = 15,
			TextColor3 = _0xdafa26.InkSoft,
			ZIndex = 8,
		}, _0x054b19)
	end
	_0x054b19.CanvasSize = UDim2.new(0, 0, 0, math.max(1, shown) * 28)

	local weapons = _0x31045e()
	_0xd7660f.Visible = #weapons == 0
	_0x14571f.Visible = #weapons > 0
	if #weapons > 0 then
		if _0x31e4e6.selectedWeapon == nil or table.find(weapons, _0x31e4e6.selectedWeapon) == nil then
			_0x31e4e6.selectedWeapon = weapons[1]
		end
		for i, name in ipairs(weapons) do
			local sel = _0x31e4e6.selectedWeapon == name
			local b = _0xe69421("TextButton", {
				Name = "Weapon_" .. name,
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 28),
				BackgroundColor3 = sel and Color3.fromRGB(214, 190, 145) or Color3.new(1, 1, 1),
				BackgroundTransparency = sel and 0 or 1,
				BorderSizePixel = 0,
				AutoButtonColor = false,
				Text = (sel and "* " or "  ") .. name,
				Font = Enum.Font.Garamond,
				TextSize = 16,
				TextColor3 = sel and _0xdafa26.Red or _0xdafa26.Ink,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 8,
			}, _0x14571f)
			b.MouseButton1Click:Connect(function()
				_0x31e4e6.selectedWeapon = name
				_0x8acc24("write", 1.15, 0.3)
				_0x215dcf()
				_0xdca5f6()
			end)
		end
	end
	_0x14571f.CanvasSize = UDim2.new(0, 0, 0, math.max(1, #weapons) * 30)
	_0xdf94ca.Text = "Loop: " .. (_0x31e4e6.loop and "ON" or "OFF")
	_0xdf94ca.BackgroundColor3 = _0x31e4e6.loop and Color3.fromRGB(196, 166, 108) or _0xdafa26.PaperDark
	_0xdf94ca.TextColor3 = _0x31e4e6.loop and _0xdafa26.Ink or _0xdafa26.Ink
	if _0x3a409a then
		_0x3a409a()
	end
end
_0x3a409a = function()
	
end
_0xdca5f6 = function()
	
end
_0x8f8318 = function()
	
end

local _, p2Left, p2Right = _0x95040f(2)
_0xc21e6f(p2Left, "Settings")
_0xc21e6f(p2Right, "Ignore List")
local _0x87fe7f = nil
local function _0x2d6cba(parent, y, labelText, minV, maxV, stepV, getter, setter, formatter)
	local row = _0xe69421("Frame", {
		Position = UDim2.fromOffset(20, y),
		Size = UDim2.fromOffset(352, 44),
		BackgroundTransparency = 1,
		ZIndex = 6,
	}, parent)
	_0xe69421("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, -80, 0, 20),
		Text = labelText,
		Font = Enum.Font.Garamond,
		TextSize = 15,
		TextColor3 = _0xdafa26.Ink,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 7,
	}, row)
	local valLabel = _0xe69421("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -78, 0, 0),
		Size = UDim2.fromOffset(78, 20),
		Text = "",
		Font = Enum.Font.Garamond,
		TextSize = 14,
		TextColor3 = _0xdafa26.Red,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 7,
	}, row)
	local bar = _0xe69421("Frame", {
		Position = UDim2.fromOffset(0, 26),
		Size = UDim2.fromOffset(352, 7),
		BackgroundColor3 = _0xdafa26.PaperDark,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, row)
	_0x62f0c7(bar, 3)
	local fill = _0xe69421("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = _0xdafa26.Red,
		BorderSizePixel = 0,
		ZIndex = 8,
	}, bar)
	_0x62f0c7(fill, 3)
	local knob = _0xe69421("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = _0xdafa26.GoldBright,
		BorderSizePixel = 0,
		ZIndex = 9,
	}, bar)
	_0x62f0c7(knob, 6)
	local hit = _0xe69421("TextButton", {
		Position = UDim2.fromOffset(0, 16),
		Size = UDim2.fromOffset(352, 26),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 10,
	}, row)
	local function paint()
		local v = getter()
		local alpha = maxV > minV and (v - minV) / (maxV - minV) or 0
		alpha = math.clamp(alpha, 0, 1)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		knob.Position = UDim2.new(alpha, 0, 0.5, 0)
		valLabel.Text = formatter(v)
	end
	hit.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			_0x87fe7f = { bar = bar, min = minV, max = maxV, step = stepV, setter = setter, repaint = paint }
		end
	end)
	paint()
	return paint
end
local _0xad8bfc = {}
local _0x204c0f = _0x2d6cba(p2Left, 48, "Fire Rate Scale", 0.5, 2.0, 0.05, function()
	return _0x791371.fireScale
end, function(v)
	_0x791371.fireScale = v
	_0x19f5a9()
end, function(v)
	return string.format("%d%%", math.floor(v * 100 + 0.5))
end)
local _0x14e418 = _0x2d6cba(p2Left, 96, "Respawn Scan Interval", 0.1, 1.0, 0.05, function()
	return _0x791371.scanInterval
end, function(v)
	_0x791371.scanInterval = v
	_0x19f5a9()
end, function(v)
	return string.format("%.2f s", v)
end)
table.insert(_0xad8bfc, _0x204c0f)
table.insert(_0xad8bfc, _0x14e418)

local function _0xbfe613(parent, y, labelText, getter, setter, formatter)
	local row = _0xe69421("Frame", {
		Position = UDim2.fromOffset(20, y),
		Size = UDim2.fromOffset(352, 32),
		BackgroundTransparency = 1,
		ZIndex = 6,
	}, parent)
	_0xe69421("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, -120, 1, 0),
		Text = labelText,
		Font = Enum.Font.Garamond,
		TextSize = 15,
		TextColor3 = _0xdafa26.Ink,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 7,
	}, row)
	local btn = _0x8faa8d(row, "", UDim2.new(1, -116, 0.5, -13), UDim2.fromOffset(116, 26), _0xdafa26.PaperDark)
	local function paint()
		btn.Text = formatter(getter())
		btn.BackgroundColor3 = getter() and Color3.fromRGB(196, 166, 108) or _0xdafa26.PaperDark
	end
	btn.MouseButton1Click:Connect(function()
		setter(not getter())
		_0x19f5a9()
		_0x8acc24("write", 1.08, 0.28)
		paint()
	end)
	paint()
	return paint
end
local _0x8d1740 = _0xbfe613(p2Left, 146, "Restore Previous Item", function()
	return _0x791371.restoreItem
end, function(v)
	_0x791371.restoreItem = v
end, function(v)
	return v and "ON" or "OFF"
end)
local _0xed6b2f = _0xbfe613(p2Left, 182, "Target Part", function()
	return _0x791371.targetPart == "Head"
end, function(v)
	_0x791371.targetPart = v and "Head" or "Torso"
end, function(v)
	return v and "Head" or "Torso"
end)
local _0x726bfd = _0xbfe613(p2Left, 218, "Spawn Protection", function()
	return _0x791371.protectMode == "Wait"
end, function(v)
	_0x791371.protectMode = v and "Wait" or "Ignore"
end, function(v)
	return v and "Wait" or "Ignore"
end)
local _0x5f8220 = _0x8faa8d(p2Left, "UNLOAD SCRIPT", UDim2.fromOffset(20, 410), UDim2.fromOffset(352, 38), _0xdafa26.Red, _0xdafa26.GoldBright)
_0x5f8220.TextSize = 18
_0x41cc42(_0x5f8220, _0xdafa26.Gold, 1.2, 0.1)

local _0x5c31fa = _0xe69421("TextBox", {
	Position = UDim2.fromOffset(20, 48),
	Size = UDim2.fromOffset(356, 24),
	BackgroundColor3 = _0xdafa26.PaperDark,
	BorderSizePixel = 0,
	ClearTextOnFocus = false,
	Text = "",
	PlaceholderText = "Search players...",
	PlaceholderColor3 = _0xdafa26.InkSoft,
	Font = Enum.Font.Garamond,
	TextSize = 14,
	TextColor3 = _0xdafa26.Ink,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 7,
}, p2Right)
_0x62f0c7(_0x5c31fa, 3)
_0x41cc42(_0x5c31fa, _0xdafa26.PaperLine, 1, 0.2)
local _0x76d641 = _0xe69421("ScrollingFrame", {
	Position = UDim2.fromOffset(20, 80),
	Size = UDim2.fromOffset(356, 368),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = _0xdafa26.Red,
	ZIndex = 7,
}, p2Right)
_0xe69421("UIListLayout", {
	Name = "Layout",
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 2),
}, _0x76d641)
_0x8f8318 = function()
	for _, p in ipairs(_0xad8bfc) do
		p()
	end
	_0x8d1740()
	_0xed6b2f()
	_0x726bfd()
end
_0x3a409a = function()
	_0xe6af85(_0x76d641)
	local q = string.lower(tostring(_0x31e4e6.searchIgnore or ""))
	local list = {}
	for _, p in ipairs(_0xd72a72.p:GetPlayers()) do
		if p ~= LocalPlayer then
			local txt = string.lower(tostring(p.Name or "") .. " " .. tostring(p.DisplayName or ""))
			if _0xa1f3c9(q, txt) then
				list[#list + 1] = p
			end
		end
	end
	table.sort(list, function(a, b)
		return string.lower(tostring(a.Name)) < string.lower(tostring(b.Name))
	end)
	if #list == 0 then
		_0xe69421("TextLabel", {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Text = "No players found",
			Font = Enum.Font.Garamond,
			TextSize = 15,
			TextColor3 = _0xdafa26.InkSoft,
			ZIndex = 8,
		}, _0x76d641)
	end
	for i, p in ipairs(list) do
		local key = string.lower(tostring(p.Name or ""))
		local row = _0xe69421("Frame", {
			LayoutOrder = i,
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundColor3 = _0xdafa26.PaperRow,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			ZIndex = 7,
		}, _0x76d641)
		_0x62f0c7(row, 3)
		local protected = _0x42e642(p)
		_0xe69421("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -110, 1, 0),
			Text = tostring(p.DisplayName or p.Name or "") .. (protected and " (whitelisted)" or ""),
			Font = Enum.Font.Garamond,
			TextSize = 14,
			TextColor3 = _0xdafa26.Ink,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 8,
		}, row)
		local ignored = _0x791371.ignore[key] == true
		local btn = _0x8faa8d(row, ignored and "IGNORED" or "IGNORE", UDim2.new(1, -92, 0.5, -12), UDim2.fromOffset(86, 24), ignored and _0xdafa26.Red or _0xdafa26.PaperDark, ignored and _0xdafa26.GoldBright or _0xdafa26.Ink)
		if protected then
			btn.Text = "PROTECTED"
			btn.TextSize = 11
		end
		btn.MouseButton1Click:Connect(function()
			if protected then
				return
			end
			if _0x791371.ignore[key] then
				_0x791371.ignore[key] = nil
			else
				_0x791371.ignore[key] = true
				_0x31e4e6.selectedPlayers[tostring(p.Name)] = nil
			end
			_0x19f5a9()
			_0x8acc24("write", 1.05, 0.28)
			_0x3a409a()
			_0x215dcf()
		end)
	end
	_0x76d641.CanvasSize = UDim2.new(0, 0, 0, math.max(1, #list) * 30)
end

local _, p3Left, p3Right = _0x95040f(3)
_0xc21e6f(p3Left, "Macros")
_0xc21e6f(p3Right, "Macro Editor")
local _0x886716 = {}
for slot = 1, 3 do
	local btn = _0x8faa8d(p3Left, "Slot " .. tostring(slot) .. ": empty", UDim2.fromOffset(20, 54 + (slot - 1) * 74), UDim2.fromOffset(352, 56))
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.TextSize = 15
	_0x886716[slot] = btn
	btn.MouseButton1Click:Connect(function()
		_0x31e4e6.macroSlot = tostring(slot)
		_0x8acc24("write", 1.05, 0.28)
		_0xdca5f6()
	end)
end
local _0x012189 = _0xe69421("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(22, 52),
	Size = UDim2.new(1, -44, 0, 90),
	Text = "",
	Font = Enum.Font.Garamond,
	TextSize = 16,
	TextColor3 = _0xdafa26.Ink,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextWrapped = true,
	TextYAlignment = Enum.TextYAlignment.Top,
	ZIndex = 7,
}, p3Right)
local _0x401071 = _0x8faa8d(p3Right, "Use Current Selection + Weapon", UDim2.fromOffset(22, 150), UDim2.fromOffset(352, 32))
local _0x1f7713 = _0x8faa8d(p3Right, "Mode: Once", UDim2.fromOffset(22, 190), UDim2.fromOffset(352, 32))
local _0xf4dd96 = _0x8faa8d(p3Right, "RUN MACRO", UDim2.fromOffset(22, 232), UDim2.fromOffset(170, 38), _0xdafa26.Red, _0xdafa26.GoldBright)
local _0x975e70 = _0x8faa8d(p3Right, "STOP", UDim2.fromOffset(204, 232), UDim2.fromOffset(170, 38))
local _0xbeb377 = _0x8faa8d(p3Right, "CLEAR SLOT", UDim2.fromOffset(22, 280), UDim2.fromOffset(352, 30))

_0xdca5f6 = function()
	for slot = 1, 3 do
		local m = _0x791371.macros[tostring(slot)]
		local btn = _0x886716[slot]
		if type(m) == "table" then
			local count = 0
			if type(m.players) == "table" then
				for _, v in pairs(m.players) do
					if v then
						count = count + 1
					end
				end
			end
			btn.Text = "Slot " .. tostring(slot) .. ": " .. tostring(m.weapon or "-") .. " | " .. tostring(count) .. " names | " .. tostring(m.mode or "Once")
		else
			btn.Text = "Slot " .. tostring(slot) .. ": empty"
		end
		btn.TextColor3 = tostring(slot) == _0x31e4e6.macroSlot and _0xdafa26.Red or _0xdafa26.Ink
	end
	local cur = _0x791371.macros[_0x31e4e6.macroSlot]
	if type(cur) == "table" then
		local names = {}
		if type(cur.players) == "table" then
			for n, v in pairs(cur.players) do
				if v then
					names[#names + 1] = tostring(n)
				end
			end
		end
		table.sort(names)
		_0x012189.Text = "Slot " .. _0x31e4e6.macroSlot .. "\nWeapon: " .. tostring(cur.weapon or "-") .. "\nMode: " .. tostring(cur.mode or "Once") .. "\nTargets: " .. (#names > 0 and table.concat(names, ", ") or "none")
	else
		_0x012189.Text = "Slot " .. _0x31e4e6.macroSlot .. " is empty.\nSave the current selection and weapon first."
	end
	_0x1f7713.Text = "Mode: " .. _0x31e4e6.macroMode
end

local _0x15aacf = _0x8faa8d(_0x025be0, "<", UDim2.new(0.5, -58, 1, -26), UDim2.fromOffset(26, 22), _0xdafa26.LeatherHi, _0xdafa26.GoldBright)
local _0x53b0ba = _0x8faa8d(_0x025be0, ">", UDim2.new(0.5, 32, 1, -26), UDim2.fromOffset(26, 22), _0xdafa26.LeatherHi, _0xdafa26.GoldBright)
local _0x9a0549 = _0xe69421("TextLabel", {
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 1, -24),
	Size = UDim2.fromOffset(40, 20),
	Text = "1 / 3",
	Font = Enum.Font.Garamond,
	TextSize = 12,
	TextColor3 = _0xdafa26.GoldBright,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 20,
}, _0x025be0)
local function _0xbdf2dc(index)
	_0x31e4e6.page = math.clamp(index, 1, 3)
	for i, data in ipairs(_0xf081f4) do
		data.container.Visible = i == _0x31e4e6.page
	end
	_0x9a0549.Text = tostring(_0x31e4e6.page) .. " / 3"
	if _0x31e4e6.page == 1 then
		_0x215dcf()
	elseif _0x31e4e6.page == 2 then
		_0x8f8318()
		_0x3a409a()
	else
		_0xdca5f6()
	end
	_0x8acc24("page", _0x31e4e6.page == 1 and 0.92 or 1.05, 0.35)
end
_0x15aacf.MouseButton1Click:Connect(function()
	if _0x31e4e6.page <= 1 then
		_0xbdf2dc(3)
	else
		_0xbdf2dc(_0x31e4e6.page - 1)
	end
end)
_0x53b0ba.MouseButton1Click:Connect(function()
	if _0x31e4e6.page >= 3 then
		_0xbdf2dc(1)
	else
		_0xbdf2dc(_0x31e4e6.page + 1)
	end
end)

local function _0x7dc99b(char)
	if _0x791371.targetPart == "Torso" then
		local t = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
		if t and t:IsA("BasePart") then
			return t
		end
	end
	local h = char:FindFirstChild("Head")
	if h and h:IsA("BasePart") then
		return h
	end
	return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
end
local function _0xcdcda7(prev)
	local ch = LocalPlayer.Character
	if ch == nil then
		return
	end
	local hum = ch:FindFirstChildOfClass("Humanoid")
	if prev ~= nil and prev.Parent ~= nil then
		if hum then
			pcall(function()
				hum:EquipTool(prev)
			end)
		end
		if prev.Parent ~= ch then
			pcall(function()
				prev.Parent = ch
			end)
		end
	else
		if hum then
			pcall(function()
				hum:UnequipTools()
			end)
		end
		local cur = ch:FindFirstChildOfClass("Tool")
		if cur then
			local bp = LocalPlayer:FindFirstChild("Backpack")
			if bp then
				pcall(function()
					cur.Parent = bp
				end)
			end
		end
	end
end
local function _0xc0a2b5(name)
	local ch = LocalPlayer.Character
	if ch == nil then
		return nil
	end
	local tool = _0xb159da(name)
	if tool == nil then
		return nil
	end
	if tool.Parent ~= ch then
		local hum = ch:FindFirstChildOfClass("Humanoid")
		if hum then
			pcall(function()
				hum:EquipTool(tool)
			end)
		end
		if tool.Parent ~= ch then
			pcall(function()
				tool.Parent = ch
			end)
		end
	end
	if tool.Parent == ch then
		return tool
	end
	return nil
end
local function _0x914ff9(targets, weaponName, forceLoop)
	if not _0xbddce0() or _0x31e4e6.unloaded or _0xd72a72.p:FindFirstChild(tostring(LocalPlayer.Name)) ~= LocalPlayer then
		_0x31e4e6.unloaded = true
		_0x31e4e6.killToken = _0x31e4e6.killToken + 1
		_0xde857a.Enabled = false
		return
	end
	if weaponName == nil or weaponName == "" or #targets == 0 then
		return
	end
	local ch = LocalPlayer.Character
	if ch == nil then
		_0x8c3d57("No character.")
		return
	end
	if _0xb159da(weaponName) == nil then
		_0x8c3d57("Weapon not found.")
		return
	end
	local prev = ch:FindFirstChildOfClass("Tool")
	_0x31e4e6.killToken = _0x31e4e6.killToken + 1
	local token = _0x31e4e6.killToken
	local loop = _0x31e4e6.loop
	if forceLoop ~= nil then
		loop = forceLoop
	end
	_0x8c3d57("Writing " .. tostring(#targets) .. " name(s)...")
	local shooters = 0
	local remaining = #targets
	for _, target in ipairs(targets) do
		task.spawn(function()
			local stop = false
			while token == _0x31e4e6.killToken and not _0x31e4e6.unloaded and not stop do
				if not _0xbddce0() then
					_0x31e4e6.unloaded = true
					_0x31e4e6.killToken = _0x31e4e6.killToken + 1
					_0xde857a.Enabled = false
					return
				end
				local ready = false
				while token == _0x31e4e6.killToken and not _0x31e4e6.unloaded and not stop do
					if target.Parent == nil or _0xd72a72.p:FindFirstChild(tostring(target.Name)) ~= target then
						_0x31e4e6.selectedPlayers[tostring(target.Name)] = nil
						if #targets == 1 then
							_0x8c3d57("Target left.")
						end
						stop = true
						break
					end
					if _0xd0cc89(target) or _0x18c9a1(target) then
						stop = true
						break
					end
					local tc = target.Character
					local th = tc and tc:FindFirstChildOfClass("Humanoid")
					if tc and th and (tonumber(th.Health) or 0) > 0 and not _0x179c25(target, tc) then
						if not _0xffcea1(tc) then
							ready = true
							break
						end
						if not loop or _0x791371.protectMode == "Ignore" then
							_0x31e4e6.selectedPlayers[tostring(target.Name)] = nil
							if #targets == 1 then
								_0x8c3d57("Protected, ignored.")
							end
							stop = true
							break
						end
					elseif not loop then
						break
					end
					task.wait(math.clamp(_0x791371.scanInterval, 0.05, 1))
				end
				if not ready or token ~= _0x31e4e6.killToken or stop then
					break
				end
				shooters = shooters + 1
				if _0xc0a2b5(weaponName) == nil then
					shooters = math.max(0, shooters - 1)
					if shooters == 0 and _0x791371.restoreItem then
						_0xcdcda7(prev)
					end
					_0x8c3d57("Weapon not found.")
					break
				end
				local lastTry = 0
				while token == _0x31e4e6.killToken and not _0x31e4e6.unloaded do
					if not _0xbddce0() then
						_0x31e4e6.unloaded = true
						_0x31e4e6.killToken = _0x31e4e6.killToken + 1
						_0xde857a.Enabled = false
						return
					end
					if target.Parent == nil or _0xd72a72.p:FindFirstChild(tostring(target.Name)) ~= target then
						_0x31e4e6.selectedPlayers[tostring(target.Name)] = nil
						if #targets == 1 then
							_0x8c3d57("Target left.")
						end
						stop = true
						break
					end
					if _0xd0cc89(target) or _0x18c9a1(target) then
						stop = true
						break
					end
					local tc = target.Character
					local th = tc and tc:FindFirstChildOfClass("Humanoid")
					if tc == nil or th == nil or (tonumber(th.Health) or 0) <= 0 or _0x179c25(target, tc) then
						break
					end
					if _0xffcea1(tc) then
						break
					end
					local part = _0x7dc99b(tc)
					if part == nil or not part:IsA("BasePart") then
						task.wait(0.05)
						continue
					end
					local mc = LocalPlayer.Character
					if mc == nil then
						task.wait(0.1)
						continue
					end
					local tool = _0xb159da(weaponName)
					if tool == nil then
						_0x8c3d57("Weapon not found.")
						stop = true
						break
					end
					if tool.Parent ~= mc then
						if os.clock() - lastTry < 0.6 then
							task.wait(0.05)
							continue
						end
						lastTry = os.clock()
						local mh = mc:FindFirstChildOfClass("Humanoid")
						if mh then
							pcall(function()
								mh:EquipTool(tool)
							end)
						end
						if tool.Parent ~= mc then
							pcall(function()
								tool.Parent = mc
							end)
						end
						if tool.Parent ~= mc then
							task.wait(0.1)
							continue
						end
					end
					local st = _0x4bbae3(tool)
					local dmg = tonumber(st.damage) or 60
					if part.Name == "Head" then
						dmg = dmg * (tonumber(st.headx) or 5)
					end
					local coms = _0xd72a72.r:FindFirstChild("Coms")
					if coms then
						pcall(function()
							coms:FireServer("damage", dmg, tool, tc, part)
						end)
					end
					local interval = math.max(tonumber(st.rpm) or 0.1, 0.06) / math.clamp(_0x791371.fireScale, 0.3, 3) * (0.95 + math.random() * 0.1)
					task.wait(interval)
				end
				shooters = math.max(0, shooters - 1)
				if shooters == 0 then
					if _0x791371.restoreItem then
						_0xcdcda7(prev)
					end
					if loop and not stop then
						_0x8c3d57("Waiting for respawn...")
					end
				end
				if not loop or token ~= _0x31e4e6.killToken or stop then
					break
				end
				task.wait(math.clamp(_0x791371.scanInterval, 0.05, 1))
			end
			remaining = math.max(0, remaining - 1)
			if remaining == 0 and token == _0x31e4e6.killToken then
				_0x8c3d57("Done.")
			end
		end)
	end
end

local function _0x52e23f()
	local ch = LocalPlayer.Character
	if ch then
		local hum = ch:FindFirstChildOfClass("Humanoid")
		if hum then
			_0x31e4e6.savedWS = hum.WalkSpeed
			_0x31e4e6.savedJP = hum.JumpPower
			pcall(function()
				hum.WalkSpeed = 0
				hum.JumpPower = 0
			end)
		end
	end
	pcall(function()
		local pm = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
		if pm == nil then
			pm = LocalPlayer.PlayerScripts:WaitForChild("PlayerModule", 1)
		end
		if pm ~= nil then
			local mod = require(pm)
			local controls = mod:GetControls()
			controls:Disable()
			_0x31e4e6.controls = controls
		end
	end)
end
local function _0x1e75c2()
	local ch = LocalPlayer.Character
	if ch then
		local hum = ch:FindFirstChildOfClass("Humanoid")
		if hum then
			pcall(function()
				hum.WalkSpeed = _0x31e4e6.savedWS or 16
				hum.JumpPower = _0x31e4e6.savedJP or 25
			end)
		end
	end
	if _0x31e4e6.controls then
		pcall(function()
			_0x31e4e6.controls:Enable()
		end)
		_0x31e4e6.controls = nil
	end
	_0x31e4e6.cursorForceUntil = os.clock() + 0.5
end

local function _0x7d1c4e()
	local list = {}
	local seen = {}
	local function scan(root)
		if root == nil then
			return
		end
		for _, d in ipairs(root:GetDescendants()) do
			if d.Name == "Death Note" and d:IsA("Tool") and not seen[d] then
				seen[d] = true
				list[#list + 1] = d
			end
		end
	end
	scan(LocalPlayer)
	scan(LocalPlayer.Character)
	return list
end
local function _0x97f41c()
	local toRemove = _0x7d1c4e()
	for _, tool in ipairs(toRemove) do
		pcall(function()
			tool:Destroy()
		end)
	end
end
local function _0x2eab90(unload)
	if _0x31e4e6.active then
		_0x31e4e6.active = false
		_0xde857a.Enabled = false
		_0x8acc24("page", 0.82, 0.45)
		_0x1e75c2()
		local tool = _0xb159da("Death Note")
		if tool and tool.Parent == LocalPlayer.Character then
			local bp = LocalPlayer:FindFirstChild("Backpack")
			if bp then
				pcall(function()
					tool.Parent = bp
				end)
			end
		end
	end
	if unload then
		_0x31e4e6.unloaded = true
		_0x31e4e6.killToken = _0x31e4e6.killToken + 1
		_0x97f41c()
		pcall(function()
			_0xde857a:Destroy()
		end)
	end
end
local function _0xf95dfa()
	if _0x31e4e6.unloaded then
		return
	end
	if _0x31e4e6.active then
		return
	end
	_0x31e4e6.active = true
	_0xde857a.Enabled = true
	_0x8acc24("page", 1.05, 0.55)
	_0x52e23f()
	_0xbdf2dc(_0x31e4e6.page)
	_0x215dcf()
	_0x8c3d57("Choose a weapon and a name.")
	task.defer(function()
		if not _0x31e4e6.active then
			return
		end
		_0xbdf2dc(_0x31e4e6.page)
		_0x215dcf()
		_0xde857a.Enabled = false
		task.wait()
		if _0x31e4e6.active then
			_0xde857a.Enabled = true
			_0xbdf2dc(_0x31e4e6.page)
			_0x215dcf()
		end
	end)
end

_0xec9cd9:GetPropertyChangedSignal("Text"):Connect(function()
	_0x31e4e6.searchPlayers = _0xec9cd9.Text
	_0x215dcf()
end)
_0x5c31fa:GetPropertyChangedSignal("Text"):Connect(function()
	_0x31e4e6.searchIgnore = _0x5c31fa.Text
	_0x3a409a()
end)
_0xf34546.MouseButton1Click:Connect(function()
	local q = string.lower(tostring(_0x31e4e6.searchPlayers or ""))
	for _, p in ipairs(_0x675078()) do
		if not _0x18c9a1(p) and _0x5e1c9b(q, p) then
			_0x31e4e6.selectedPlayers[tostring(p.Name)] = true
		end
	end
	_0x8acc24("write", 1.1, 0.3)
	_0x215dcf()
end)
_0xdf254c.MouseButton1Click:Connect(function()
	for _, p in ipairs(_0x675078()) do
		if not _0x18c9a1(p) then
			_0x31e4e6.selectedPlayers[tostring(p.Name)] = true
		end
	end
	_0x8acc24("write", 1.14, 0.3)
	_0x215dcf()
	_0x8c3d57("All names selected.")
end)
_0x96f27a.MouseButton1Click:Connect(function()
	_0x31e4e6.selectedPlayers = {}
	_0x8acc24("write", 0.96, 0.3)
	_0x215dcf()
	_0x8c3d57("Names cleared.")
end)
_0xdf94ca.MouseButton1Click:Connect(function()
	_0x31e4e6.loop = not _0x31e4e6.loop
	_0x791371.loop = _0x31e4e6.loop
	_0x19f5a9()
	_0x8acc24("write", _0x31e4e6.loop and 1.18 or 0.92, 0.35)
	_0x215dcf()
	_0x8c3d57(_0x31e4e6.loop and "Loop enabled." or "Loop disabled.")
end)
_0x52cdcf.MouseButton1Click:Connect(function()
	if _0x31e4e6.selectedWeapon == nil or _0x31e4e6.selectedWeapon == "" then
		_0x8acc24("write", 0.9, 0.25)
		_0x8c3d57("Choose a weapon first.")
		return
	end
	local targets = {}
	for _, p in ipairs(_0x675078()) do
		if _0x31e4e6.selectedPlayers[tostring(p.Name)] and not _0x18c9a1(p) then
			targets[#targets + 1] = p
		end
	end
	if #targets == 0 then
		_0x8acc24("write", 0.9, 0.25)
		_0x8c3d57("Select at least one name.")
		return
	end
	_0x8acc24("page", 1.35, 0.5)
	_0x914ff9(targets, _0x31e4e6.selectedWeapon)
end)
_0x5f8220.MouseButton1Click:Connect(function()
	_0x8acc24("write", 0.8, 0.4)
	_0x2eab90(true)
end)
_0x401071.MouseButton1Click:Connect(function()
	if _0x31e4e6.selectedWeapon == nil or _0x31e4e6.selectedWeapon == "" then
		_0x8c3d57("Choose a weapon first.")
		return
	end
	local saved = {}
	for name, v in pairs(_0x31e4e6.selectedPlayers) do
		if v then
			saved[name] = true
		end
	end
	_0x791371.macros[_0x31e4e6.macroSlot] = {
		weapon = _0x31e4e6.selectedWeapon,
		players = saved,
		mode = _0x31e4e6.macroMode,
	}
	_0x19f5a9()
	_0x8acc24("write", 1.12, 0.35)
	_0xdca5f6()
end)
_0x1f7713.MouseButton1Click:Connect(function()
	if _0x31e4e6.macroMode == "Once" then
		_0x31e4e6.macroMode = "Loop"
	elseif _0x31e4e6.macroMode == "Loop" then
		_0x31e4e6.macroMode = "Spawn Kill"
	else
		_0x31e4e6.macroMode = "Once"
	end
	_0x8acc24("write", 1.08, 0.3)
	_0xdca5f6()
end)
_0xf4dd96.MouseButton1Click:Connect(function()
	local m = _0x791371.macros[_0x31e4e6.macroSlot]
	if type(m) ~= "table" or m.weapon == nil or m.weapon == "" then
		_0x8c3d57("Macro slot is empty.")
		return
	end
	local targets = {}
	if type(m.players) == "table" then
		for name, enabled in pairs(m.players) do
			if enabled then
				local p = _0xd72a72.p:FindFirstChild(tostring(name))
				if p and p ~= LocalPlayer and not _0xd0cc89(p) and not _0x18c9a1(p) then
					targets[#targets + 1] = p
				end
			end
		end
	end
	if #targets == 0 then
		_0x8c3d57("No macro targets online.")
		return
	end
	_0x31e4e6.selectedWeapon = tostring(m.weapon)
	_0x215dcf()
	_0x8acc24("page", 1.25, 0.45)
	_0x914ff9(targets, _0x31e4e6.selectedWeapon, m.mode ~= "Once")
end)
_0x975e70.MouseButton1Click:Connect(function()
	_0x31e4e6.killToken = _0x31e4e6.killToken + 1
	_0x8c3d57("Stopped.")
	_0x8acc24("write", 0.9, 0.3)
end)
_0x3ab7d1.MouseButton1Click:Connect(function()
	_0x31e4e6.killToken = _0x31e4e6.killToken + 1
	_0x8c3d57("Stopped.")
	_0x8acc24("write", 0.85, 0.35)
end)
_0xbeb377.MouseButton1Click:Connect(function()
	_0x791371.macros[_0x31e4e6.macroSlot] = nil
	_0x19f5a9()
	_0x8acc24("write", 0.9, 0.3)
	_0xdca5f6()
end)

_0xd72a72.u.InputChanged:Connect(function(input)
	if _0x87fe7f ~= nil and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mp = _0xd72a72.u:GetMouseLocation()
		local bar = _0x87fe7f.bar
		local alpha = (mp.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1)
		alpha = math.clamp(alpha, 0, 1)
		local val = _0x87fe7f.min + (_0x87fe7f.max - _0x87fe7f.min) * alpha
		local step = _0x87fe7f.step or 0.05
		val = math.floor(val / step + 0.5) * step
		_0x87fe7f.setter(val)
		_0x87fe7f.repaint()
	end
end)
_0xd72a72.u.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		_0x87fe7f = nil
	end
end)

local _0x5dca1e = false
local _0xab4a61 = Vector2.new(0, 0)
_0x7b6452.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local mp = _0xd72a72.u:GetMouseLocation()
		_0xab4a61 = Vector2.new(mp.X - _0x025be0.AbsolutePosition.X, mp.Y - _0x025be0.AbsolutePosition.Y)
		_0x5dca1e = true
	end
end)
_0xd72a72.u.InputChanged:Connect(function(input)
	if _0x5dca1e and _0x31e4e6.active and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mp = _0xd72a72.u:GetMouseLocation()
		_0x025be0.Position = UDim2.fromOffset(mp.X - _0xab4a61.X, mp.Y - _0xab4a61.Y)
	end
end)
_0xd72a72.u.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		_0x5dca1e = false
	end
end)
_0xcc42f8.MouseButton1Click:Connect(function()
	_0x8acc24("page", 0.82, 0.4)
	_0x2eab90(false)
end)
_0xd72a72.u.InputBegan:Connect(function(input, gp)
	if gp or not _0x31e4e6.active then
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.RightShift then
		_0x2eab90(false)
	end
end)
_0xd72a72.rs.RenderStepped:Connect(function()
	if _0x31e4e6.unloaded then
		return
	end
	if _0x31e4e6.active then
		if _0xd72a72.u.MouseBehavior ~= Enum.MouseBehavior.Default then
			_0xd72a72.u.MouseBehavior = Enum.MouseBehavior.Default
		end
		if not _0xd72a72.u.MouseIconEnabled then
			_0xd72a72.u.MouseIconEnabled = true
		end
		local ch = LocalPlayer.Character
		if ch then
			local hum = ch:FindFirstChildOfClass("Humanoid")
			if hum and hum.WalkSpeed ~= 0 then
				pcall(function()
					hum.WalkSpeed = 0
					hum.JumpPower = 0
				end)
			end
		end
	elseif os.clock() < _0x31e4e6.cursorForceUntil then
		if _0xd72a72.u.MouseBehavior ~= Enum.MouseBehavior.Default then
			_0xd72a72.u.MouseBehavior = Enum.MouseBehavior.Default
		end
		if not _0xd72a72.u.MouseIconEnabled then
			_0xd72a72.u.MouseIconEnabled = true
		end
	end
	if _0x31e4e6.page == 1 and _0xde857a.Enabled and _0x31e4e6.active then
		
	end
end)

local _0xb5fa27 = nil
local function _0xf58222()
	local oldTools = _0x7d1c4e()
	for _, old in ipairs(oldTools) do
		pcall(function()
			old:Destroy()
		end)
	end
	local tool = _0xe69421("Tool", {
		Name = "Death Note",
		RequiresHandle = true,
		CanBeDropped = false,
	})
	local handle = _0xe69421("Part", {
		Name = "Handle",
		Size = Vector3.new(0.05, 0.05, 0.05),
		Transparency = 1,
		CanCollide = false,
		CanTouch = false,
		CanQuery = false,
		Massless = true,
		Anchored = false,
	}, tool)
	tool.Equipped:Connect(function()
		_0xf95dfa()
	end)
	tool.Unequipped:Connect(function()
		_0x2eab90(false)
	end)
	local bp = LocalPlayer:FindFirstChild("Backpack")
	if bp then
		tool.Parent = bp
	end
	return tool
end
_0xb5fa27 = _0xf58222()
task.spawn(function()
	while not _0x31e4e6.unloaded do
		task.wait(0.5)
		if _0x31e4e6.unloaded then
			break
		end
		if LocalPlayer.Character ~= nil then
			local found = _0x7d1c4e()
			if #found == 0 then
				_0xb5fa27 = _0xf58222()
			else
				local keep = found[1]
				for i = 2, #found do
					pcall(function()
						found[i]:Destroy()
					end)
				end
				_0xb5fa27 = keep
			end
		end
	end
end)
task.spawn(function()
	while not _0x31e4e6.unloaded do
		task.wait(0.4)
		if _0x31e4e6.unloaded then
			break
		end
		if _0x31e4e6.active and _0xde857a.Enabled and _0x31e4e6.page == 1 then
			pcall(_0x215dcf)
		end
	end
end)
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.4)
	if _0x31e4e6.unloaded then
		return
	end
	_0x31e4e6.savedWS = nil
	_0x31e4e6.savedJP = nil
	if _0x31e4e6.active then
		_0x52e23f()
	end
	if _0xb5fa27 == nil or _0xb5fa27.Parent == nil then
		_0xb5fa27 = _0xf58222()
	end
end)
