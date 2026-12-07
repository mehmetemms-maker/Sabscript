--[[
	TranslateClient  (LocalScript)
	Konum: StarterPlayer > StarterPlayerScripts
	İngilizce yazdığın metni seçtiğin dile otomatik çevirir.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("TranslateRequest")

local MAX_CHARS = 1000
local AUTO_DELAY = 0.8

-- Görselleri Roblox'a yükle (Creator Hub > Assets > Decal/Image),
-- sonra çıkan ID'yi buraya yaz. Örn: "rbxassetid://123456789"
local BACKGROUND_IMAGE = "rbxassetid://0" -- arka plan (8355.jpg)
local LOGO_IMAGE = "rbxassetid://0"       -- logo (7845.png)
local TITLE_TEXT = "LEGEND"

-- { görünen ad, dil kodu }
local LANGUAGES = {
	{"Türkçe", "tr"}, {"Afrikaans", "af"}, {"Albanian", "sq"}, {"Amharic", "am"}, {"Arabic", "ar"},
	{"Armenian", "hy"}, {"Azerbaijani", "az"}, {"Basque", "eu"}, {"Belarusian", "be"}, {"Bengali", "bn"},
	{"Bosnian", "bs"}, {"Bulgarian", "bg"}, {"Catalan", "ca"}, {"Cebuano", "ceb"},
	{"Chinese (Simplified)", "zh-CN"}, {"Chinese (Traditional)", "zh-TW"}, {"Corsican", "co"},
	{"Croatian", "hr"}, {"Czech", "cs"}, {"Danish", "da"}, {"Dutch", "nl"}, {"Esperanto", "eo"},
	{"Estonian", "et"}, {"Finnish", "fi"}, {"French", "fr"}, {"Frisian", "fy"}, {"Galician", "gl"},
	{"Georgian", "ka"}, {"German", "de"}, {"Greek", "el"}, {"Gujarati", "gu"}, {"Haitian Creole", "ht"},
	{"Hausa", "ha"}, {"Hawaiian", "haw"}, {"Hebrew", "he"}, {"Hindi", "hi"}, {"Hmong", "hmn"},
	{"Hungarian", "hu"}, {"Icelandic", "is"}, {"Igbo", "ig"}, {"Indonesian", "id"}, {"Irish", "ga"},
	{"Italian", "it"}, {"Japanese", "ja"}, {"Javanese", "jv"}, {"Kannada", "kn"}, {"Kazakh", "kk"},
	{"Khmer", "km"}, {"Korean", "ko"}, {"Kurdish", "ku"}, {"Kyrgyz", "ky"}, {"Lao", "lo"},
	{"Latin", "la"}, {"Latvian", "lv"}, {"Lithuanian", "lt"}, {"Luxembourgish", "lb"},
	{"Macedonian", "mk"}, {"Malagasy", "mg"}, {"Malay", "ms"}, {"Malayalam", "ml"}, {"Maltese", "mt"},
	{"Maori", "mi"}, {"Marathi", "mr"}, {"Mongolian", "mn"}, {"Myanmar (Burmese)", "my"},
	{"Nepali", "ne"}, {"Norwegian", "no"}, {"Nyanja (Chichewa)", "ny"}, {"Pashto", "ps"},
	{"Persian", "fa"}, {"Polish", "pl"}, {"Portuguese", "pt"}, {"Punjabi", "pa"}, {"Romanian", "ro"},
	{"Russian", "ru"}, {"Samoan", "sm"}, {"Scots Gaelic", "gd"}, {"Serbian", "sr"}, {"Sesotho", "st"},
	{"Shona", "sn"}, {"Sindhi", "sd"}, {"Sinhala", "si"}, {"Slovak", "sk"}, {"Slovenian", "sl"},
	{"Somali", "so"}, {"Spanish", "es"}, {"Sundanese", "su"}, {"Swahili", "sw"}, {"Swedish", "sv"},
	{"Filipino (Tagalog)", "tl"}, {"Tajik", "tg"}, {"Tamil", "ta"}, {"Telugu", "te"}, {"Thai", "th"},
	{"Ukrainian", "uk"}, {"Urdu", "ur"}, {"Uzbek", "uz"}, {"Vietnamese", "vi"}, {"Welsh", "cy"},
	{"Xhosa", "xh"}, {"Yiddish", "yi"}, {"Yoruba", "yo"}, {"Zulu", "zu"},
}

local COLORS = {
	bg = Color3.fromRGB(235, 235, 238),
	panel = Color3.fromRGB(255, 255, 255),
	field = Color3.fromRGB(238, 239, 243),
	accent = Color3.fromRGB(88, 101, 242),
	accentOff = Color3.fromRGB(74, 78, 94),
	text = Color3.fromRGB(30, 32, 40),
	white = Color3.fromRGB(255, 255, 255),
	muted = Color3.fromRGB(105, 110, 128),
	good = Color3.fromRGB(80, 200, 130),
	bad = Color3.fromRGB(240, 100, 100),
}

----------------------------------------------------------------
-- UI yardımcıları
----------------------------------------------------------------
local function new(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		inst[k] = v
	end
	inst.Parent = parent
	return inst
end

local function round(inst, radius)
	new("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, inst)
end

local function pad(inst, p)
	new("UIPadding", {
		PaddingTop = UDim.new(0, p), PaddingBottom = UDim.new(0, p),
		PaddingLeft = UDim.new(0, p), PaddingRight = UDim.new(0, p),
	}, inst)
end

local function label(props, parent)
	props.BackgroundTransparency = 1
	props.Font = props.Font or Enum.Font.GothamMedium
	props.TextColor3 = props.TextColor3 or COLORS.text
	props.TextSize = props.TextSize or 14
	return new("TextLabel", props, parent)
end

local function button(props, parent)
	props.AutoButtonColor = true
	props.Font = props.Font or Enum.Font.GothamBold
	props.TextColor3 = props.TextColor3 or COLORS.text
	props.TextSize = props.TextSize or 14
	local b = new("TextButton", props, parent)
	round(b, 8)
	return b
end

----------------------------------------------------------------
-- Ana pencere
----------------------------------------------------------------
local gui = new("ScreenGui", {
	Name = "TranslatorGui",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 50,
}, player:WaitForChild("PlayerGui"))

local main = new("Frame", {
	Name = "Main",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(400, 420),
	BackgroundColor3 = COLORS.bg,
}, gui)
round(main, 12)

local bgImage = new("ImageLabel", {
	Name = "Background",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Image = BACKGROUND_IMAGE,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
}, main)
round(bgImage, 12)

new("UIStroke", { Color = COLORS.accent, Thickness = 1.5, Transparency = 0.4 }, main)

-- Başlık çubuğu (sürüklenebilir)
local titleBar = new("Frame", {
	Size = UDim2.new(1, 0, 0, 40),
	BackgroundColor3 = COLORS.panel,
	BackgroundTransparency = 0.3,
}, main)
round(titleBar, 12)

local logo = new("ImageLabel", {
	Name = "Logo",
	Size = UDim2.fromOffset(32, 32),
	Position = UDim2.fromOffset(8, 4),
	BackgroundTransparency = 1,
	Image = LOGO_IMAGE,
	ScaleType = Enum.ScaleType.Fit,
}, titleBar)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, logo) -- tam yuvarlak logo

label({
	Text = TITLE_TEXT,
	Size = UDim2.new(1, -150, 1, 0),
	Position = UDim2.fromOffset(75, 0),
	TextXAlignment = Enum.TextXAlignment.Center,
	Font = Enum.Font.GothamBlack,
	TextSize = 24,
}, titleBar)

local minBtn = button({
	Text = "–",
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.new(1, -66, 0, 6),
	BackgroundColor3 = COLORS.accentOff,
	TextColor3 = COLORS.white,
}, titleBar)

local closeBtn = button({
	Text = "✕",
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.new(1, -34, 0, 6),
	BackgroundColor3 = COLORS.bad,
	TextColor3 = COLORS.white,
}, titleBar)

-- Gövde
local body = new("Frame", {
	Name = "Body",
	Position = UDim2.fromOffset(0, 40),
	Size = UDim2.new(1, 0, 1, -40),
	BackgroundTransparency = 1,
}, main)

-- Dil satırı
local fromBox = label({
	Text = "🇬🇧  English",
	Size = UDim2.new(0.5, -22, 0, 36),
	Position = UDim2.fromOffset(12, 10),
	BackgroundTransparency = 0,
	BackgroundColor3 = COLORS.field,
}, body)
round(fromBox, 8)

label({
	Text = "→",
	Size = UDim2.fromOffset(20, 36),
	Position = UDim2.new(0.5, -10, 0, 10),
	TextSize = 20,
	TextColor3 = COLORS.accent,
	Font = Enum.Font.GothamBold,
}, body)

local langBtn = button({
	Text = "Türkçe  ▼",
	Size = UDim2.new(0.5, -22, 0, 36),
	Position = UDim2.new(0.5, 10, 0, 10),
	BackgroundColor3 = COLORS.accent,
	TextColor3 = COLORS.white,
}, body)

-- Girdi
local inputBox = new("TextBox", {
	Size = UDim2.new(1, -24, 0, 100),
	Position = UDim2.fromOffset(12, 56),
	BackgroundColor3 = COLORS.panel,
	BackgroundTransparency = 0.1,
	Font = Enum.Font.Gotham,
	TextSize = 15,
	TextColor3 = COLORS.text,
	PlaceholderText = "İngilizce metni buraya yaz...",
	PlaceholderColor3 = COLORS.muted,
	Text = "",
	TextWrapped = true,
	MultiLine = true,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
}, body)
round(inputBox, 8)
pad(inputBox, 8)

-- Butonlar
local translateBtn = button({
	Text = "Çevir",
	Size = UDim2.new(0.55, -16, 0, 36),
	Position = UDim2.fromOffset(12, 166),
	BackgroundColor3 = COLORS.accent,
	TextColor3 = COLORS.white,
}, body)

local autoBtn = button({
	Text = "Otomatik: AÇIK",
	Size = UDim2.new(0.45, -8, 0, 36),
	Position = UDim2.new(0.55, 4, 0, 166),
	BackgroundColor3 = COLORS.good,
	TextColor3 = COLORS.text,
	TextSize = 13,
}, body)

local status = label({
	Text = "",
	Size = UDim2.new(1, -24, 0, 18),
	Position = UDim2.fromOffset(12, 208),
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = COLORS.muted,
	TextSize = 12,
}, body)

local counter = label({
	Text = "0/" .. MAX_CHARS,
	Size = UDim2.fromOffset(80, 18),
	Position = UDim2.new(1, -92, 0, 208),
	TextXAlignment = Enum.TextXAlignment.Right,
	TextColor3 = COLORS.muted,
	TextSize = 12,
}, body)

-- Çıktı (seçilip kopyalanabilir)
local outputBox = new("TextBox", {
	Size = UDim2.new(1, -24, 0, 130),
	Position = UDim2.fromOffset(12, 230),
	BackgroundColor3 = COLORS.panel,
	BackgroundTransparency = 0.1,
	Font = Enum.Font.Gotham,
	TextSize = 15,
	TextColor3 = COLORS.text,
	PlaceholderText = "Çeviri burada görünecek...",
	PlaceholderColor3 = COLORS.muted,
	Text = "",
	TextWrapped = true,
	MultiLine = true,
	TextEditable = false,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
}, body)
round(outputBox, 8)
pad(outputBox, 8)

----------------------------------------------------------------
-- Dil seçici (açılır liste + arama)
----------------------------------------------------------------
local dropdown = new("Frame", {
	Name = "Dropdown",
	Visible = false,
	ZIndex = 10,
	Position = UDim2.new(0.5, 10, 0, 88),
	Size = UDim2.new(0.5, -22, 0, 260),
	BackgroundColor3 = COLORS.panel,
}, main)
round(dropdown, 10)
new("UIStroke", { Color = COLORS.accent, Thickness = 1 }, dropdown)

local search = new("TextBox", {
	Size = UDim2.new(1, -12, 0, 30),
	Position = UDim2.fromOffset(6, 6),
	BackgroundColor3 = COLORS.field,
	Font = Enum.Font.Gotham,
	TextSize = 14,
	TextColor3 = COLORS.text,
	PlaceholderText = "🔍 Dil ara...",
	PlaceholderColor3 = COLORS.muted,
	Text = "",
	ClearTextOnFocus = false,
}, dropdown)
round(search, 6)

local list = new("ScrollingFrame", {
	Position = UDim2.fromOffset(6, 42),
	Size = UDim2.new(1, -12, 1, -48),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, dropdown)
new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, list)

----------------------------------------------------------------
-- Çeviri mantığı
----------------------------------------------------------------
local selected = LANGUAGES[1]
local autoOn = true
local requestId = 0
local debounceToken = 0

local function setStatus(text, color)
	status.Text = text
	status.TextColor3 = color or COLORS.muted
end

local function translateNow()
	local text = inputBox.Text
	if text:match("^%s*$") then
		outputBox.Text = ""
		setStatus("")
		return
	end

	requestId += 1
	local myId = requestId
	setStatus("Çevriliyor...", COLORS.muted)

	local ok, success, result = pcall(function()
		return remote:InvokeServer(text, selected[2])
	end)
	if myId ~= requestId then
		return -- daha yeni bir istek var
	end

	if ok and success then
		outputBox.Text = result
		setStatus("✓ " .. selected[1], COLORS.good)
	else
		setStatus("Hata: " .. tostring(ok and result or success), COLORS.bad)
	end
end

local function chooseLanguage(lang)
	selected = lang
	langBtn.Text = lang[1] .. "  ▼"
	dropdown.Visible = false
	if autoOn then
		task.spawn(translateNow)
	end
end

for i, lang in ipairs(LANGUAGES) do
	local b = button({
		Name = lang[1],
		Text = lang[1] .. "  (" .. lang[2] .. ")",
		Size = UDim2.new(1, -6, 0, 30),
		BackgroundColor3 = COLORS.field,
		Font = Enum.Font.Gotham,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = i,
		ZIndex = 11,
	}, list)
	pad(b, 8)
	b.MouseButton1Click:Connect(function()
		chooseLanguage(lang)
	end)
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	local q = search.Text:lower()
	for _, child in ipairs(list:GetChildren()) do
		if child:IsA("TextButton") then
			child.Visible = q == "" or child.Text:lower():find(q, 1, true) ~= nil
		end
	end
end)

----------------------------------------------------------------
-- Olaylar
----------------------------------------------------------------
langBtn.MouseButton1Click:Connect(function()
	dropdown.Visible = not dropdown.Visible
	if dropdown.Visible then
		search.Text = ""
	end
end)

translateBtn.MouseButton1Click:Connect(function()
	dropdown.Visible = false
	translateNow()
end)

autoBtn.MouseButton1Click:Connect(function()
	autoOn = not autoOn
	autoBtn.Text = autoOn and "Otomatik: AÇIK" or "Otomatik: KAPALI"
	autoBtn.BackgroundColor3 = autoOn and COLORS.good or COLORS.accentOff
	autoBtn.TextColor3 = autoOn and COLORS.text or COLORS.white
end)

inputBox:GetPropertyChangedSignal("Text"):Connect(function()
	local text = inputBox.Text
	local len = utf8.len(text)
	if len and len > MAX_CHARS then
		inputBox.Text = text:sub(1, utf8.offset(text, MAX_CHARS + 1) - 1)
		return
	end
	counter.Text = (len or #text) .. "/" .. MAX_CHARS

	if autoOn then
		debounceToken += 1
		local token = debounceToken
		task.delay(AUTO_DELAY, function()
			if token == debounceToken then
				translateNow()
			end
		end)
	end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	dropdown.Visible = false
	body.Visible = not minimized
	TweenService:Create(main, TweenInfo.new(0.2), {
		Size = minimized and UDim2.fromOffset(400, 40) or UDim2.fromOffset(400, 420),
	}):Play()
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

----------------------------------------------------------------
-- Sürükleme (PC + mobil)
----------------------------------------------------------------
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)
