-- Redeem -> Sold Out sayaci (Roblox LocalScript)
-- StarterPlayer > StarterPlayerScripts icine koy

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "RedeemSayac"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = playerGui

local buton = Instance.new("TextButton") -- tiklayinca sifirlar
buton.Size = UDim2.fromOffset(220, 60)
buton.Position = UDim2.new(1, -230, 0, 10)
buton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
buton.TextColor3 = Color3.new(1, 1, 1)
buton.TextSize = 20
buton.Parent = gui

local hal, baslangic, ilkSoldOut

local function gorunur(obj)
	local o = obj
	while o and o ~= playerGui do
		if o:IsA("GuiObject") and not o.Visible then return false end
		if o:IsA("LayerCollector") and not o.Enabled then return false end
		o = o.Parent
	end
	return true
end

local function tara()
	local redeem, soldOut = 0, 0
	for _, obj in ipairs(playerGui:GetDescendants()) do
		if (obj:IsA("TextLabel") or obj:IsA("TextButton"))
			and not obj:IsDescendantOf(gui) and gorunur(obj) then
			local t = obj.Text:lower():match("^%s*(.-)%s*$")
			-- Oyundaki yazi farkliysa buradan degistir
			if t == "redeem" or t == "redeem code" or t == "redeem now" then
				redeem += 1
			end
			if t:find("sold%s*out") then
				soldOut += 1
			end
		end
	end
	return redeem, soldOut
end

local function reset()
	hal = "bekliyor"
	buton.Text = "Redeem bekleniyor"
end

buton.Activated:Connect(reset)
reset()

RunService.Heartbeat:Connect(function()
	if hal == "bitti" then return end
	local redeem, soldOut = tara()

	if hal == "bekliyor" and redeem > 0 then
		hal, baslangic, ilkSoldOut = "sayiyor", os.clock(), soldOut
	end

	if hal == "sayiyor" then
		local gecen = string.format("%.3f sn", os.clock() - baslangic)
		if soldOut > ilkSoldOut then
			hal = "bitti"
			buton.Text = "SOLD OUT: " .. gecen
			print("Sold out suresi:", gecen)
		else
			buton.Text = gecen
		end
	end
end)
