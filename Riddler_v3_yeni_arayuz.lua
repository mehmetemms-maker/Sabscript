--[[

  /$$$$$$  /$$       /$$$$$$  /$$$$$$  /$$$$$$$$ /$$$$$$$ 
 /$$__  $$| $$      |_  $$_/ /$$__  $$| $$_____/| $$__  $$
| $$  \__/| $$        | $$  | $$  \__/| $$      | $$  \ $$
|  $$$$$$ | $$        | $$  | $$      | $$$$$   | $$  | $$
 \____  $$| $$        | $$  | $$      | $$__/   | $$  | $$
 /$$  \ $$| $$        | $$  | $$    $$| $$      | $$  | $$
|  $$$$$$/| $$$$$$$$ /$$$$$$|  $$$$$$/| $$$$$$$$| $$$$$$$/
 \______/ |________/|______/ \______/ |________/|_______/

              [ LEAKED BY SLICED ]
            [ discord.gg/pubmethod ]

]]

do
	slicedfn29 = cloneref or function(arg)
		return arg
	end

	do
		local sliced99 = slicedfn29(game:GetService("Players"))
		sliced86 = slicedfn29(game:GetService("ReplicatedStorage"))
		sliced96 = slicedfn29(game:GetService("UserInputService"))
		sliced97 = slicedfn29(game:GetService("TweenService"))
		sliced98 = slicedfn29(game:GetService("HttpService"))  -- LEAKED BY SLICED | discord.gg/pubmethod
		sliced87 = slicedfn29(game:GetService("RunService"))
		sliced88 = slicedfn29(game:GetService("Workspace"))
		localPlayer = sliced99.LocalPlayer
	end
end

playerGui = localPlayer:WaitForChild("PlayerGui")
sliced89 = sliced86:WaitForChild("Packages"):WaitForChild("Net")
-- YAKINDA EKLENECEK BRAINROT: event sirasinda aciklaninca tirnaklarin arasina yaz
-- ornek: "UPCOMING BRAINROT = ISIM, 500M/S."
_G.__RiddlerUpcoming = ""
_G.__RiddlerProxyUrl = "https://riddler-proxy.rp-relay-7k2m.workers.dev"
-- Gemini API key (hardcoded on request). Do not share this file while it contains your key.
_G.__RiddlerGeminiKey = "AQ.Ab8RN6KNBHZRJ3xOoXUmaxFFO1Kc41yCZkIenIjqlFqkleTKxw"
_G.__RiddlerClientToken = "2b1f85fb32a1bbe4faf71cf47f64ee8777f9190b35337ee59d05e7b0081a6ad7"

do  -- LEAKED BY SLICED | discord.gg/pubmethod
	local tbl19 = {}

	if readfile and isfile then
		local ok, result = pcall(function()
			if isfile("riddler_settings.txt") then
				return readfile("riddler_settings.txt")
			end
		end)

		if ok and type(result) == "string" then
			for match in result:gmatch("[^\n]+") do
				local match2, sliced99 = match:match("^(%w+)=(.*)$")  -- LEAKED BY SLICED | discord.gg/pubmethod

				if match2 then
					tbl19[match2] = sliced99
				end
			end
		end
	end

	_G.__RiddlerCfgBool = function(arg, arg2)
		local sliced99 = tbl19[arg]
		if sliced99 == "1" then
			return true  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if sliced99 ~= "0" then
			return arg2
		end

		return false
	end

	_G.__RiddlerCfgStr = function(arg, arg2)
		local sliced99 = tbl19[arg]
		return type(sliced99) == "string" and sliced99 ~= "" and sliced99 or arg2
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	_G.__RiddlerCfgSet = function(arg, arg2)
		local sliced99 = tbl19
		local sliced100 = "boolean"
		sliced99[arg] = type(arg2) == sliced100 and (arg2 and "1" or "0") or tostring(arg2)
		if not writefile then
			return
		end
		local tbl20 = {}

		for k, sliced101 in pairs(tbl19) do
			tbl20[#tbl20 + 1] = k .. "=" .. tostring(sliced101)  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		table.sort(tbl20)
		pcall(writefile, "riddler_settings.txt", table.concat(tbl20, "\n"))
	end
end

do
	local slicedfn60

	do
		do
			_G.__RiddlerUiMult = function()  -- LEAKED BY SLICED | discord.gg/pubmethod
				return ({ BIG = 1.4, SMALL = 1 })[_G.__RiddlerCfgStr("uiSize", "MEDIUM")] or 1.2
			end

			model = "FASTER"


			getupvalues_ = debug and debug.getupvalues or getupvalues
			_G.__RiddlerGetConstants = debug and debug.getconstants or getconstants
			_G.__RiddlerGetLoadedModules = getloadedmodules

			do  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced99 = getconnections

				if sliced99 then
					getconnections_ = sliced99
				else
					getconnections_ = debug and debug.getconnections
				end
			end
		end

		do
			local setupvalue_, writeClipboard  -- LEAKED BY SLICED | discord.gg/pubmethod

			do
				setupvalue_ = debug and debug.setupvalue or setupvalue

				do
					local sliced99 = setclipboard or toclipboard

					if sliced99 then
						writeClipboard = sliced99
					else
						writeClipboard = syn and syn.write_clipboard
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			request_ = syn and syn.request or http and http.request or http_request or request
			flag18 = sliced96.TouchEnabled and not sliced96.KeyboardEnabled
			flag19 = _G.__RiddlerCfgBool("wordMode", false)
			flag20 = false
			sliced90 = _G.__RiddlerCfgBool("autoType", false)
			secure = true
			openFeed = _G.__RiddlerCfgBool("openFeed", true)
			sliced91 = _G.__RiddlerCfgBool("autoRedeem", true)  -- LEAKED BY SLICED | discord.gg/pubmethod
			sliced92 = true
			

			_G.__SabClassifyDrop = function(arg)
				local str8 = tostring(arg or "")
				local str9 = str8:lower()
				local tbl19 = {}

				for match in str8:gmatch("[%w']+") do
					tbl19[#tbl19 + 1] = match
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				local slicedn34 = #tbl19
				if slicedn34 == 0 then
					return nil
				end
				local str10 = " " .. str9:gsub("[^%w]", " ") .. " "
				if str9:find("?", 1, true) then
					return "riddle"
				end

				for _, sliced99 in ipairs({
					" what ",  -- LEAKED BY SLICED | discord.gg/pubmethod
					" whats ",
					" which ",
					" how ",
					" when ",
					" who ",
					" whos ",
					" where ",
					" why ",
					" guess ",
					" riddle ",  -- LEAKED BY SLICED | discord.gg/pubmethod
					" name the ",
				}) do
					if str10:find(sliced99, 1, true) then
						return "riddle"
					end
				end

				if str10:find(" my ", 1, true) then
					return "riddle"
				end

				if slicedn34 >= 2 and (str10:find(" plus ", 1, true) or str9:find("+", 1, true)) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return "riddle"
				end

				if slicedn34 >= 4 and str10:find(" and ", 1, true) then
					return "riddle"
				end
				local flag24 = not str8:find("%l")

				local tbl20 = {
					LOL = 1,
					OMG = 1,
					GOOD = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					LUCK = 1,
					CAPS = 1,
					ALL = 1,
					SPACES = 1,
					WINS = 1,
					WIN = 1,
					HINT = 1,
					NOT = 1,
					LAST = 1,
					ONE = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					UPPERCASE = 1,
					CAPITALS = 1,
					SECONDS = 1,
					FAST = 1,
					NEW = 1,
					THE = 1,
					AND = 1,
					FIRST = 1,
					GUYS = 1,
					BRO = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					YES = 1,
					NICE = 1,
				}

				local tbl21 = {
					colour = 1,
					color = 1,
					colours = 1,
					colors = 1,
					name = 1,
					rarity = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					income = 1,
					gen = 1,
					generation = 1,
					mps = 1,
					mutation = 1,
					mutations = 1,
					trait = 1,
					traits = 1,
					exist = 1,
					exists = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					date = 1,
					month = 1,
					year = 1,
					age = 1,
					value = 1,
					price = 1,
					speed = 1,
					tier = 1,
					amount = 1,
					stock = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					count = 1,
					multiplier = 1,
					birthday = 1,
					cost = 1,
					earnings = 1,
					fav = 1,
					favourite = 1,
					favorite = 1,
				}

				local flag25 = str9:find("code%s+was") ~= nil or str9:find("answer%s+was") ~= nil  -- LEAKED BY SLICED | discord.gg/pubmethod

				local tbl22 = {
					prize = 1,
					hint = 1,
					reward = 1,
					time = 1,
					limit = 1,
					winners = 1,
					redeems = 1,
					uses = 1,
					ends = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					giveaway = 1,
				}

				if not flag25 then
					local match, sliced99 = str8:match("(%a+):%s*([%w]+)[%s%p]*$")

					if match and sliced99 and not tbl22[match:lower()] then
						flag25 = true
					end
				end

				if not flag25 then
					local tbl23 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

					for match in str8:gmatch("[%w']+") do
						tbl23[#tbl23 + 1] = match
					end

					local flag26 = false

					for i, sliced99 in ipairs(tbl23) do
						local str11 = sliced99:gsub("'[sS]$", "")
						local str12 = str11:lower()
						local str13 = tbl23[i + 1] or ""
						local str14 = tbl23[i + 2] or ""
						local match = (sliced99:match("'[sS]$") or sliced99:match("[sS]$")) and tbl21[str13:lower()] or str13:match("'[sS]$") and tbl21[str14:lower()]  -- LEAKED BY SLICED | discord.gg/pubmethod

						if not match then
							match = tbl22[(tbl23[i - 1] or ""):lower()]

							if match then
								local str15 = tbl23[i - 2] or ""
								local sliced100 = "of"
								match = str15:lower() ~= sliced100
							end

							if match then
								match = (tbl23[i - 2] or ""):lower() ~= "is"
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						if str12 == "of" then
							flag26 = true
						elseif not (flag26 and str12 == "of") then
							if str11:match("^%d+[snrt][tdh]$") then
								flag26 = false
							else
								local match2 = #str11 >= 4 and str11:match("^%d+$")
								local flag27

								if match2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
									flag27 = not (tbl23[i + 1] or ""):match("^%l")
								else
									flag27 = match2
								end

								flag27 = flag27 or str11:match("^%d+%u+$") or str11:match("%d") and select(2, str11:gsub("%a", "")) >= 2

								if flag27 then
									flag25 = true
									break
								elseif not flag24 and #str11 >= 3 and str11:match("^%u+$") and not tbl20[str11] then
									if not (flag26 or match) then  -- LEAKED BY SLICED | discord.gg/pubmethod
										flag25 = true
										break
									end
								else
									flag26 = false
								end
							end
						end
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if not flag25 then
					local tbl23 = {
						the = 1,
						its = 1,
						his = 1,
						this = 1,
						that = 1,
						their = 1,
						our = 1,
						sammys = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
						todays = 1,
						current = 1,
						sabs = 1,
					}

					local tbl24 = {
						prize = 1,
						brainrot = 1,
						sab = 1,
						sammy = 1,
						dev = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
						game = 1,
						secret = 1,
						new = 1,
					}

					local tbl25 = {
						next = 1,
						same = 1,
						one = 1,
						below = 1,
						above = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
						weekend = 1,
						week = 1,
						monday = 1,
						tuesday = 1,
						wednesday = 1,
						thursday = 1,
						friday = 1,
						saturday = 1,
						sunday = 1,
						message = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
						worth = 1,
						last = 1,
						final = 1,
						first = 1,
					}

					local tbl26 = {
						just = 1,
						literally = 1,
						also = 1,
						actually = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
						still = 1,
						gonna = 1,
						going = 1,
						to = 1,
						be = 1,
					}

					local tbl27 = nil

					for _, sliced99 in ipairs({
						"code%s+is[%s%p]*",
						"code%s+will%s+be[%s%p]*",  -- LEAKED BY SLICED | discord.gg/pubmethod
						"code%s*=%s*",
						"code%s*:%s*",
						"code%s+equals%s+",
						"code%s+would%s+be%s+",
						"codes?%s+gonna%s+be%s+",
						"code's%s+",
						"code%s+this%s+time%s+is%s+",
						"code%s+today%s+is%s+",
						"code%s+this%s+time%s+will%s+be%s+",
						"code%s+for%s+[%a%s]-%s+is%s+",  -- LEAKED BY SLICED | discord.gg/pubmethod
						"code%s+for%s+[%a%s]-%s+will%s+be%s+",
						"code%s+for%s+[%a%s]-:%s*",
					}) do
						local pos, sliced100 = str9:find(sliced99)

						if pos and (not tbl27 or pos < tbl27[1] or pos == tbl27[1] and sliced100 > tbl27[2]) then
							tbl27 = { pos, sliced100 }
						end
					end

					if tbl27 then
						local tbl28 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
						local tbl29 = {}

						for match in str8:sub(tbl27[2] + 1):gmatch("[%w']+") do
							tbl28[#tbl28 + 1] = match:lower():gsub("'", "")
							tbl29[#tbl29 + 1] = match
							if not (8 <= #tbl28) then
								continue
							end
							break
						end

						local slicedn35 = 1  -- LEAKED BY SLICED | discord.gg/pubmethod

						while tbl28[slicedn35] and tbl26[tbl28[slicedn35]] do
							slicedn35 += 1
						end

						local sliced99 = tbl28[slicedn35]
						local flag26 = tbl29[slicedn35]
						flag26 = flag26 and flag26:match("^%u%l") and sliced99 ~= "the" and sliced99 ~= "its"

						if sliced99 and not flag26 then
							local sliced100 = tbl28[slicedn35 + 1]
							local flag27 = sliced100 ~= nil and sliced100:match("^%d+[snrt][tdh]$") ~= nil and tbl28[slicedn35 + 2] == "of"

							for i = slicedn35 + 1, math.min(slicedn35 + 5, #tbl28) do  -- LEAKED BY SLICED | discord.gg/pubmethod
								local sliced101 = tbl28[i]

								if sliced101 == "message" or sliced101 == "messages" or sliced101 == "timer" or sliced101 == "announcement" or sliced101 == "below" or sliced101 == "top" or sliced101 == "following" then
									flag27 = true
								end
							end

							local tbl30 = {
								morning = 1,
								afternoon = 1,
								evening = 1,
								night = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
								tonight = 1,
								time = 1,
								hour = 1,
								month = 1,
								year = 1,
							}

							local flag28 = sliced99 == "this" or sliced99 == "that"

							if flag28 then
								flag28 = tbl30[sliced100 or ""]
							end  -- LEAKED BY SLICED | discord.gg/pubmethod

							if flag28 then
								flag28 = not tbl21[tbl28[slicedn35 + 2] or ""]
							end

							if flag28 then
								flag27 = true
							end

							if sliced99 == "this" and str8:sub(tbl27[2] + 1):match("^[%s%p]*this[%s]*[,%.!:%-]") then
								flag27 = true
							end

							if tbl23[sliced99] and tbl29[slicedn35 + 1] and tbl29[slicedn35 + 1]:match("^%u%l") and not flag24 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								local flag29 = false

								for i = slicedn35 + 1, math.min(slicedn35 + 4, #tbl28) do
									if tbl21[tbl28[i]] or tbl29[i]:match("'[sS]$") then
										flag29 = true
									end
								end

								if not flag29 then
									flag27 = true
								end
							end  -- LEAKED BY SLICED | discord.gg/pubmethod

							if tbl23[sliced99] and sliced100 ~= nil and not flag27 and (sliced100 == "one" and (tbl28[slicedn35 + 2] == "that" or tbl28[slicedn35 + 2] == "with" or tbl28[slicedn35 + 2] == "one") or not tbl25[sliced100]) then
								return "riddle", "property"
							end

							if sliced99:match("^%d+[snrt][tdh]$") then
								return "riddle", "property"
							end

							if tbl21[sliced99] then
								return "riddle", "property"
							end
							local sliced101 = tbl24[sliced99]  -- LEAKED BY SLICED | discord.gg/pubmethod
							local sliced102

							if sliced101 then
								local sliced103 = tbl21[sliced100 or ""]

								if sliced103 then
									sliced102 = sliced103
								else
									sliced102 = tbl21[tbl28[slicedn35 + 2] or ""]
								end
							else
								sliced102 = sliced101  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							if sliced102 then
								return "riddle", "property"
							end
						end

						if sliced99 then
							for i = slicedn35, math.min(slicedn35 + 4, #tbl28) do
								local match = tbl29[i]:match("'[sS]$") or tbl28[i]:match("s$") and tbl28[i] ~= "it" and tbl28[i] ~= "its" and tbl28[i] ~= "his"
								local sliced100

								if match then  -- LEAKED BY SLICED | discord.gg/pubmethod
									sliced100 = tbl21[tbl28[i + 1] or ""]
								else
									sliced100 = match
								end

								if sliced100 then
									return "riddle", "property"
								end

								if not (tbl29[i]:match("^%u") or tbl28[i]:match("s$")) then
									break
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end
					end

					local match = str9:match("^(.-)%s+is%s+the%s+code") or str9:match("^(.-)%s+is%s+today'?s%s+code") or str9:match("^(.-)%s+will%s+be%s+the%s+code") or str9:match("^(.-)%s*=%s*the%s+code")

					if match and #match < 40 then
						for match2 in match:gmatch("%a+") do
							if tbl21[match2] then
								return "riddle", "property"
							end
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					for _, sliced99 in ipairs({
						" of the brainrot ",
						" of the prize ",
						" of this brainrot ",
						" of that brainrot ",
						" of that brainrot ",
						" of the reward ",
						" of the item ",
					}) do  -- LEAKED BY SLICED | discord.gg/pubmethod
						local pos = str10:find(sliced99, 1, true)

						if pos then
							pos = tbl21[str10:sub(1, pos):match("(%a+)%s*$") or ""]
						end

						if pos then
							return "riddle", "property"
						end
					end
				end

				if str9:find("code", 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return "code"
				end

				for _, sliced99 in ipairs({ " redeem ", " type ", " enter ", " claim " }) do
					if str10:find(sliced99, 1, true) then
						return "code"
					end
				end

				if slicedn34 >= 7 then
					return "riddle"
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if slicedn34 == 1 then
					return "code"
				end

				if slicedn34 <= 3 then
					local slicedn35 = 0

					for _, sliced99 in ipairs(tbl19) do
						if #sliced99 >= 3 and (sliced99 == sliced99:upper() and sliced99:match("%a") or sliced99:match("%d")) then
							slicedn35 += 1
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					if slicedn35 == slicedn34 then
						return "code"
					end
				end

				return nil
			end

			do
				local sliced99 = nil
				sliced93 = nil
				flag22 = false  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl17 = {}
				flag23 = false
				str7 = ""
				sliced94 = nil
				sliced95 = nil
				slicedfn30 = nil

				slicedfn31 = function(arg)
					if type(arg) ~= "string" then
						return tostring(arg)
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
					return (arg:gsub("<[^>]->", ""))
				end

				slicedfn32 = function(arg)
					return (arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
				end

				slicedfn33 = function(arg)
					if not writeClipboard then
						return false
					end

					return (pcall(writeClipboard, arg))  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				slicedfn34 = function(arg)
					if not arg then
						return nil
					end
					local ok, result = pcall(require, arg)
					if not ok then
						return
					end

					return result  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				_G.__RiddlerRequireIfLoaded = function(arg)
					if not (arg and _G.__RiddlerGetLoadedModules) then
						return nil
					end
					local ok, result = pcall(_G.__RiddlerGetLoadedModules)
					if not ok or type(result) ~= "table" then
						return nil
					end

					for _, sliced100 in ipairs(result) do  -- LEAKED BY SLICED | discord.gg/pubmethod
						if sliced100 == arg then
							return slicedfn34(arg)
						end
					end
				end

				_G.__RiddlerFindUpvalueTable = function(arg, arg2)
					if type(arg) ~= "function" or not getupvalues_ then
						return nil
					end
					local ok, result = pcall(getupvalues_, arg)  -- LEAKED BY SLICED | discord.gg/pubmethod
					if not ok or type(result) ~= "table" then
						return nil
					end

					for _, sliced100 in pairs(result) do
						if type(sliced100) == "table" and rawget(sliced100, arg2) ~= nil then
							return sliced100
						end
					end
				end

				_G.__RiddlerGetSynchronizedPlayerCache = function()  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced100 = sliced86:FindFirstChild("Controllers")
					local sliced101 = _G.__RiddlerRequireIfLoaded(sliced100 and sliced100:FindFirstChild("DataController"))
					local sliced102 = _G.__RiddlerFindUpvalueTable(type(sliced101) == "table" and sliced101.Load or nil, "CacheTable")
					local value = type(sliced102) == "table" and rawget(sliced102, "CacheTable") or nil
					local sliced103 = "table"
					if type(value) == sliced103 then
						return value
					end
				end

				_G.__RiddlerGetCachedRNGMachineConfig = function()  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced100 = sliced86:FindFirstChild("Controllers")
					local sliced101 = _G.__RiddlerRequireIfLoaded(sliced100 and sliced100:FindFirstChild("RNGMachineController"))
					if type(sliced101) ~= "table" then
						return nil
					end

					for _, sliced102 in pairs(sliced101) do
						local sliced103 = _G.__RiddlerFindUpvalueTable(sliced102, "Config")
						if type(sliced103) == "table" and type(sliced103.SkillTree) == "table" then
							return sliced103
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end

				_G.__RiddlerExtremes = {}

				_G.__RiddlerRecordExtreme = function(arg, arg2, arg3, arg4, arg5)
					local str8 = tostring(arg2 or "")
					if str8 == "" then
						return
					end

					local function slicedfn61(arg6)
						local tbl19 = _G.__RiddlerExtremes[arg6]  -- LEAKED BY SLICED | discord.gg/pubmethod

						if not tbl19 then
							tbl19 = {}
							_G.__RiddlerExtremes[arg6] = tbl19
						end

						local flag24 = arg5 == nil

						local function slicedfn62(arg7, arg8, arg9)
							if not arg8 then
								return true
							end

							if arg7 ~= arg8.value then  -- LEAKED BY SLICED | discord.gg/pubmethod
								return arg9 and arg7 < arg8.value or not arg9 and arg7 > arg8.value
							end

							if flag24 ~= arg8.normal then
								return flag24
							end
							return str8 < arg8.name
						end

						if arg3 and arg3 > 0 then
							if slicedfn62(arg3, tbl19.cheapest, true) then
								tbl19.cheapest = { name = str8, value = arg3, normal = flag24 }  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							if slicedfn62(arg3, tbl19.expensive, false) then
								tbl19.expensive = { name = str8, value = arg3, normal = flag24 }
							end
						end

						if arg4 and arg4 > 0 and slicedfn62(arg4, tbl19.income, false) then
							tbl19.income = { name = str8, value = arg4, normal = flag24 }
						end
					end

					slicedfn61(tostring(arg or "Unknown"):upper())  -- LEAKED BY SLICED | discord.gg/pubmethod
					slicedfn61("*")
				end

				_G.__RiddlerExtremeSummary = function()
					local tbl19 = {}
					local tbl20 = { "LIVE_EXTREMES: zero-price placeholders excluded; price ties prefer a normal/non-event entry." }

					for k in pairs(_G.__RiddlerExtremes) do
						tbl19[#tbl19 + 1] = k
					end

					table.sort(tbl19)

					for _, sliced100 in ipairs(tbl19) do  -- LEAKED BY SLICED | discord.gg/pubmethod
						local sliced101 = _G.__RiddlerExtremes[sliced100]
						tbl20[#tbl20 + 1] = ("  %s: CHEAPEST=%s($%s); MOST_EXPENSIVE=%s($%s); HIGHEST_INCOME=%s(%s/s)"):format(sliced100 == "*" and "ALL" or sliced100, sliced101.cheapest and sliced101.cheapest.name or "?", sliced101.cheapest and tostring(sliced101.cheapest.value) or "?", sliced101.expensive and sliced101.expensive.name or "?", sliced101.expensive and tostring(sliced101.expensive.value) or "?", sliced101.income and sliced101.income.name or "?", sliced101.income and tostring(sliced101.income.value) or "?")
					end

					return table.concat(tbl20, "\n")
				end

				_G.__RiddlerResolveLiveExtreme = function(arg)
					local str8 = tostring(arg or ""):lower()

					for _, sliced100 in ipairs({ "second", "third", "fourth", "fifth", "2nd", "3rd", "fourth", "5th" }) do
						if (" " .. str8 .. " "):find(" " .. sliced100 .. " ", 1, true) then
							return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					local str9

					if str8:find("cheapest", 1, true) or str8:find("lowest price", 1, true) then
						str9 = "cheapest"
					elseif str8:find("most expensive", 1, true) or str8:find("highest price", 1, true) then
						str9 = "expensive"
					elseif str8:find("highest income", 1, true) or str8:find("most income", 1, true) or str8:find("highest earning", 1, true) then
						str9 = "income"
					else  -- LEAKED BY SLICED | discord.gg/pubmethod
						if not ((" " .. str8 .. " "):find(" best ", 1, true) or str8:find(" greatest ", 1, true) or (" " .. str8 .. " "):find(" top ", 1, true)) then
							return nil
						end
						str9 = "best"
					end

					for _, sliced100 in ipairs({ "merchant", "shop", "machine", "stall", "sell", "sold", "stock" }) do
						if str8:find(sliced100, 1, true) then
							return nil
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					local match = str8:match("%splus%s+(%d+)%s*[%?%.!]*$") or str8:match("%+%s*(%d+)%s*[%?%.!]*$")
					local str10

					if match then
						str10 = str8:gsub("%splus%s+%d+%s*[%?%.!]*$", ""):gsub("%+%s*%d+%s*[%?%.!]*$", "")
					else
						str10 = str8
					end

					if str10:find(" plus ", 1, true) or str10:find("+", 1, true) or str10:find(" and ", 1, true) then
						return nil
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced100 = " "
					local str11 = " " .. str8:gsub("[^%w]", " ") .. sliced100
					local sliced101 = _G.__RiddlerExtremes["*"]
					local str12 = "*"

					for k, riddlerExtreme in pairs(_G.__RiddlerExtremes) do
						local pos = k ~= "*" and str11:find(" " .. k:lower() .. " ", 1, true)
						local flag24

						if pos then
							flag24 = str12 == "*" or #k > #str12
						else  -- LEAKED BY SLICED | discord.gg/pubmethod
							flag24 = pos
						end

						if flag24 then
							str12 = k
							sliced101 = riddlerExtreme
						end
					end

					if str9 == "best" then
						if str12 == "*" or str12 == "OG" then
							return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
						str9 = "income"
					end

					sliced101 = sliced101 and sliced101[str9]
					if not sliced101 then
						return nil
					end
					local riddlerCodeName = _G.__RiddlerCodeName and _G.__RiddlerCodeName(sliced101.name)

					if not riddlerCodeName then
						riddlerCodeName = sliced101.name:gsub("[^%w]", ""):upper()  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if match and riddlerCodeName:sub(-#match) ~= match then
						riddlerCodeName ..= match
					end

					return riddlerCodeName
				end

				_G.__RiddlerMalformedCodeBody = function(arg)
					local str8 = " " .. tostring(arg or ""):lower() .. " "

					if #str8 > 100 then
						return true  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					for _, sliced100 in ipairs({ " because ", " between ", " normally ", " but ", " tied ", " than ", " versus " }) do
						if str8:find(sliced100, 1, true) then
							return true
						end
					end

					return false
				end

				slicedfn35 = function()
					if sliced99 and sliced99.Parent then  -- LEAKED BY SLICED | discord.gg/pubmethod
						return sliced99
					end
					local ok, result = pcall(require, sliced89)

					if ok and type(result) == "table" then
						local ok2, result2 = pcall(function()
							return result:RemoteFunction("7d14a912-1040-4867-b005-98838eb9acc4")
						end)

						if ok2 and typeof(result2) == "Instance" then
							sliced99 = result2
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					return sliced99
				end
			end

			slicedfn36 = function()
				local sliced99 = playerGui:FindFirstChild("Codes")
				if not sliced99 then
					return nil
				end
				local codeRedeem = (sliced99:FindFirstChild("Codes") or sliced99):FindFirstChild("CodeRedeem")  -- LEAKED BY SLICED | discord.gg/pubmethod
				codeRedeem = codeRedeem and codeRedeem:FindFirstChild("TextBox")
				if codeRedeem and codeRedeem:IsA("TextBox") then
					return codeRedeem
				end

				for _, descendant in ipairs(sliced99:GetDescendants()) do
					if descendant:IsA("TextBox") then
						return descendant
					end
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			slicedfn60 = nil

			slicedfn60 = function(arg, arg2)
				if not (arg and setupvalue_ and getupvalues_) then
					return
				end
				arg2 = arg2 or 1
				local ok, result = pcall(getupvalues_, arg)

				if ok and type(result) == "table" then
					for k, sliced99 in pairs(result) do
						if type(sliced99) == "boolean" then  -- LEAKED BY SLICED | discord.gg/pubmethod
							pcall(setupvalue_, arg, k, false)
						elseif type(sliced99) == "function" and arg2 > 0 then
							slicedfn60(sliced99, arg2 - 1)
						end
					end
				end
			end
		end
	end

	do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local slicedfn61

		do
			do
				local function slicedfn62()
					local codes = playerGui:FindFirstChild("Codes")
					if not codes then
						return nil
					end
					local sliced99 = codes:FindFirstChild("Codes") or codes
					local confirm = (sliced99:FindFirstChild("Main") or sliced99):FindFirstChild("Confirm")  -- LEAKED BY SLICED | discord.gg/pubmethod
					local isImageButton

					if confirm then
						isImageButton = confirm:IsA("ImageButton") or confirm:IsA("TextButton")
					else
						isImageButton = confirm
					end

					if isImageButton then
						return confirm
					end
					local sliced100 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

					for _, descendant in ipairs(codes:GetDescendants()) do
						if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
							local str8 = descendant.Name:lower()
							if str8:find("confirm") or str8:find("submit") or str8:find("redeem") or str8:find("enter") then
								return descendant
							end
							sliced100 = sliced100 or descendant
						end
					end

					return sliced100  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				local function slicedfn63(arg, ...)
					if not getconnections_ then
						return false
					end
					local ok, result = pcall(getconnections_, arg)
					if not ok or type(result) ~= "table" or #result == 0 then
						return false
					end
					local sliced99 = table.pack(...)  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced100, sliced101, sliced102 = ipairs(result)
					local flag24 = false

					for _, sliced103 in sliced100, sliced101, sliced102 do
						if sliced103.Enabled ~= false then
							local function_ = nil

							pcall(function()
								function_ = sliced103.Function
							end)

							slicedfn60(function_)
							local ok2  -- LEAKED BY SLICED | discord.gg/pubmethod

							if function_ then
								ok2 = pcall(task.spawn, function_, table.unpack(sliced99, 1, sliced99.n))
							else
								ok2 = pcall(function()
									sliced103:Fire(table.unpack(sliced99, 1, sliced99.n))
								end)
							end

							flag24 = flag24 or ok2
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					return flag24
				end

				slicedfn61 = function(text)
					if not getconnections_ then
						return false, "no getconnections"
					end
					local sliced99 = slicedfn36()
					if not sliced99 then
						return false, "no codebox"
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					pcall(function()
						sliced99.Text = text
						sliced99.Active = true
						sliced99.Selectable = true
					end)

					local sliced100 = slicedfn62()
					local flag24 = false

					if sliced100 then
						flag24 = slicedfn63(sliced100.MouseButton1Click)
						flag24 = flag24 or false  -- LEAKED BY SLICED | discord.gg/pubmethod
						flag24 = slicedfn63(sliced100.Activated) or flag24
					end

					if not flag24 then
						flag24 = slicedfn63(sliced99.FocusLost, true) or flag24
					end

					return flag24, flag24 and "sent" or "no submit control"
				end
			end
		end

		do  -- LEAKED BY SLICED | discord.gg/pubmethod
			local function slicedfn62(arg)
				local sliced99 = slicedfn35()
				if not sliced99 then
					return false, "no remote"
				end

				local ok, result = pcall(function()
					return sliced99:InvokeServer(arg)
				end)

				if not ok then
					return false, tostring(result)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
				return true, result
			end

			slicedfn37 = function(arg)
				local sliced99, sliced100 = slicedfn61(arg)
				if sliced99 then
					return true, sliced100
				end

				if getconnections_ then
					return false, sliced100  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
				return slicedfn62(arg)
			end
		end
	end
end

do
	local function slicedfn60()
		local sliced99 = sliced86:FindFirstChild("Datas")
		if not sliced99 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return "GAME DATA UNAVAILABLE"
		end
		local tbl19 = { "GAME: Steal a Brainrot (creator group: BRAZILIAN SPYDER)" }
		local slicedn34 = -math.huge
		local shared = sliced86:FindFirstChild("Shared")
		shared = shared and slicedfn34(shared:FindFirstChild("Updates"))
		local flag24 = type(shared) == "table" and type(shared.List) == "table"
		local latestUpdate = nil

		if flag24 then
			latestUpdate = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

			for k, sliced100 in pairs(shared.List) do
				local num = type(sliced100) == "table" and tonumber(sliced100.UnixTimeStamp) or nil

				if num and num > slicedn34 then
					latestUpdate = tostring(k)
					slicedn34 = num
				end
			end
		end

		if latestUpdate then
			tbl19[#tbl19 + 1] = "LATEST UPDATE: " .. latestUpdate  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		local sliced100 = slicedfn34(sliced99:FindFirstChild("Mutations"))

		if sliced100 then
			local tbl20 = {}

			for k, sliced101 in pairs(sliced100) do
				if type(sliced101) == "table" then
					local num = tonumber(sliced101.Modifier)
					tbl20[#tbl20 + 1] = ("%s=%s=%s"):format(tostring(k), tostring(sliced101.DisplayText or k), num and tostring(1 + num) or "?")
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			table.sort(tbl20)
			tbl19[#tbl19 + 1] = "MUTATIONS_RAW: " .. table.concat(tbl20, "|")
		end

		local sliced101 = slicedfn34(sliced99:FindFirstChild("Mutations"))

		if sliced101 then
			local tbl20 = {}

			for k in pairs(sliced101) do
				tbl20[#tbl20 + 1] = k
			end

			table.sort(tbl20)  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl19[#tbl19 + 1] = "RARITIES: " .. table.concat(tbl20, ", ")
		end

		local sliced102 = slicedfn34(sliced99:FindFirstChild("Traits"))

		if sliced102 then
			local tbl20 = {}

			for k, sliced103 in pairs(sliced102) do
				local multiplierModifier = type(sliced103) == "table" and sliced103.MultiplierModifier or nil
				tbl20[#tbl20 + 1] = multiplierModifier and tostring(k) .. "(x" .. tostring(multiplierModifier) .. ")" or tostring(k)
			end

			table.sort(tbl20)  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl19[#tbl19 + 1] = "TRAITS: " .. table.concat(tbl20, ", ")
		end

		local sliced103 = slicedfn34(sliced99:FindFirstChild("Animals"))

		if sliced103 then
			local tbl20 = { Secret = true, ["Rainbow"] = true, ["Divine"] = true, ["OG"] = true }
			local tbl21 = {}
			local tbl22 = {}
			local tbl23 = { n = "?", v = -1 }
			local tbl24 = { n = "?", v = -1 }
			local slicedn35 = 0  -- LEAKED BY SLICED | discord.gg/pubmethod

			for _, sliced104 in pairs(sliced103) do
				if type(sliced104) == "table" and sliced104.DisplayName then
					local str8 = tostring(sliced104.Rarity or "Unknown")
					local displayName = sliced104.DisplayName
					local num = tonumber(sliced104.Price)
					local num2 = tonumber(sliced104.Generation)
					tbl21[str8] = tbl21[str8] or {}
					local obtainedFrom = sliced104.ObtainedFrom
					local flag25 = type(obtainedFrom) == "table"

					if flag25 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						local sliced105 = "string"
						flag25 = type(obtainedFrom.Source) == sliced105
					end

					flag25 = flag25 and obtainedFrom.Source or nil
					local flag26 = latestUpdate and _G.__RiddlerGetConstants and type(sliced104.IsEnabled) == "function"
					local sliced105 = nil

					if flag26 then
						local ok, result = pcall(_G.__RiddlerGetConstants, sliced104.IsEnabled)

						if ok then
							local sliced106 = "table"  -- LEAKED BY SLICED | discord.gg/pubmethod
							ok = type(result) == sliced106
						end

						sliced105 = nil

						if ok then
							sliced105 = nil

							for _, sliced106 in pairs(result) do
								if sliced106 == latestUpdate then
									sliced105 = latestUpdate
									break
								else  -- LEAKED BY SLICED | discord.gg/pubmethod
									sliced105 = nil
								end
							end
						end
					end

					_G.__RiddlerRecordExtreme(str8, displayName, num, num2, flag25)

					if flag25 then
						local str9 = flag25:gsub("[^%w]", ""):upper()

						if #str9 > 5 and str9:sub(-5) == "EVENT" then
							local str10 = str9:sub(1, #str9 - 5)  -- LEAKED BY SLICED | discord.gg/pubmethod

							if #str10 >= 3 then
								_G.__RiddlerSources[str10] = str9
							end
						end

						local tbl25 = {}

						for match in flag25:gmatch("[%w']+") do
							local str10 = match:gsub("[^%w]", ""):upper()

							if str10 ~= "" and str10 ~= "?" then
								tbl25[#tbl25 + 1] = str10
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						if #tbl25 > 1 then
							_G.__RiddlerWords = _G.__RiddlerWords or {}
							_G.__RiddlerWords[str9] = tbl25
						end
					end

					local str9

					if tbl20[str8] and (num or num2) then
						str9 = ("%s($%s, %s/s)"):format(displayName, tostring(num or "?"), tostring(num2 or "?"))
					else  -- LEAKED BY SLICED | discord.gg/pubmethod
						str9 = displayName
					end

					if flag25 then
						str9 ..= " <- " .. flag25
					end

					if sliced105 then
						str9 ..= " [" .. sliced105 .. "]"
						tbl22[#tbl22 + 1] = ("%s [%s; source=%s; $%s; %s/s]"):format(displayName, str8, tostring(flag25 or "unknown"), tostring(num or "?"), tostring(num2 or "?"))
					end

					table.insert(tbl21[str8], str9)  -- LEAKED BY SLICED | discord.gg/pubmethod

					if num and num > tbl23.v then
						tbl23 = { n = displayName, v = num }
					end

					if num2 and num2 > tbl24.v then
						tbl24 = { n = displayName, v = num2 }
					end

					slicedn35 += 1
				end
			end

			local tbl25 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

			for k in pairs(tbl21) do
				tbl25[#tbl25 + 1] = k
			end

			table.sort(tbl25)
			tbl19[#tbl19 + 1] = ("BRAINROTS_BY_RARITY: %d"):format(slicedn35)

			for _, sliced104 in ipairs(tbl25) do
				table.sort(tbl21[sliced104])
				tbl19[#tbl19 + 1] = ("  [%s] %s"):format(sliced104, table.concat(tbl21[sliced104], ", "))
			end

			if #tbl22 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				table.sort(tbl22)
				tbl19[#tbl19 + 1] = ("LATEST UPDATE BRAINROTS (%s, %d): "):format(latestUpdate, #tbl22) .. table.concat(tbl22, ", ")
			end

			local tbl26 = {}

			for _, sliced104 in pairs(sliced103) do
				local sliced105 = "table"

				if type(sliced104) == sliced105 and sliced104.DisplayName and tonumber(sliced104.Generation) then
					tbl26[#tbl26 + 1] = { name = sliced104.DisplayName, gen = tonumber(sliced104.Generation), price = tonumber(sliced104.Price) }
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			table.sort(tbl26, function(arg, arg2)
				return arg.gen > arg2.gen
			end)

			local function slicedfn61(arg)
				if not arg then
					return "?"
				end

				for _, sliced104 in ipairs({ { 1e12, "T" }, { 1e9, "B" }, { 1000000, "M" }, { 1000, "K" } }) do
					if sliced104[1] <= arg then
						return ("%.4g%s"):format(arg / sliced104[1], sliced104[2])  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end

				return tostring(arg)
			end

			local tbl27 = {}

			for i = 1, math.min(12, #tbl26) do
				local sliced104 = tbl26[i]
				tbl27[#tbl27 + 1] = ("%s(%s/s, costs %s)"):format(sliced104.name, slicedfn61(sliced104.gen), slicedfn61(sliced104.price))
			end

			if #tbl27 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19[#tbl19 + 1] = "TOP_INCOME: " .. table.concat(tbl27, ", ")
			end

			local slicedn36 = #tbl19 + 1
			local slicedn37 = tbl24.n
			local sliced104 = tostring
			local sliced105 = tbl24.v
			tbl19[slicedn36] = ("MOST EXPENSIVE BRAINROT: %s ($%s). HIGHEST INCOME BRAINROT: %s (%s/s)."):format(tbl23.n, tostring(tbl23.v), slicedn37, sliced104(sliced105))
			tbl19[#tbl19 + 1] = _G.__RiddlerExtremeSummary()
		end

		local controllers = sliced86:FindFirstChild("Controllers")  -- LEAKED BY SLICED | discord.gg/pubmethod
		controllers = controllers and controllers:FindFirstChild("EventController")
		controllers = controllers and controllers:FindFirstChild("Events")

		if controllers then
			local tbl20 = {}

			for _, child in ipairs(controllers:GetChildren()) do
				tbl20[#tbl20 + 1] = child.Name
			end

			table.sort(tbl20)
			tbl19[#tbl19 + 1] = "ALL EVENT MODULES PRESENT IN THE GAME FILES (includes removed ones): " .. table.concat(tbl20, ", ")
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		local shared2 = sliced86:FindFirstChild("Shared")
		shared2 = shared2 and slicedfn34(shared2:FindFirstChild("Updates"))

		if shared2 and type(shared2.List) == "table" then
			local tbl20 = {}

			for k, sliced104 in pairs(shared2.List) do
				local slicedn35 = #tbl20 + 1
				local tbl21 = { key = tostring(k) }
				local sliced105 = "table"
				tbl21.ts = type(sliced104) == sliced105 and tonumber(sliced104.UnixTimeStamp) or 0
				tbl20[slicedn35] = tbl21  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			table.sort(tbl20, function(arg, arg2)
				return arg.ts < arg2.ts
			end)

			local tbl21 = {}

			for _, sliced104 in ipairs(tbl20) do
				tbl21[#tbl21 + 1] = sliced104.key
			end

			if #tbl21 > 0 then
				tbl19[#tbl19 + 1] = "UPDATE SCHEDULE (oldest -> newest): " .. table.concat(tbl21, ", ")  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end

		local sliced104 = slicedfn34(sliced99:FindFirstChild("BeeMerchantData"))
		local sliced105 = "table"

		if type(sliced104) == sliced105 and type(sliced104.Brainrots) == "table" then
			local tbl20 = {}

			for _, brainrot in ipairs(sliced104.Brainrots) do
				if type(brainrot) == "table" and brainrot.Brainrot then
					tbl20[#tbl20 + 1] = ("%s (Honey=%s, stock=%s, Robux=%s, product=%s)"):format(tostring(brainrot.Brainrot), tostring(brainrot.Price or "?"), tostring(brainrot.Stock or "?"), tostring(brainrot.RobuxPrice or "?"), tostring(brainrot.ProductId or "?"))
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			if #tbl20 > 0 then
				_G.__RiddlerBeeLine = "BEE MERCHANT (currency: Honey): " .. table.concat(tbl20, ", ")
				tbl19[#tbl19 + 1] = _G.__RiddlerBeeLine
			end
		end

		local sliced106 = slicedfn34(sliced99:FindFirstChild("Rebirths"))

		if type(sliced106) == "table" and type(sliced106.Brainrots) == "table" then
			local tbl20 = {}

			pcall(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
				local value = slicedfn34(sliced86.Shared.Flags.TacoMerchantFlags).TacoPrices.Value
				local sliced107 = "table"

				if type(value) == sliced107 then
					for k, sliced108 in pairs(value) do
						tbl20[tostring(k)] = tonumber(sliced108)
					end
				end
			end)

			local tbl21 = {}
			local sliced107 = slicedfn34(sliced99:FindFirstChild("Animals"))  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced108 = "table"

			if type(sliced107) == sliced108 then
				for _, sliced109 in pairs(sliced107) do
					if type(sliced109) == "table" and sliced109.DisplayName then
						tbl21[sliced109.DisplayName] = sliced109
					end
				end
			end

			local tbl22 = {}

			for _, brainrot in ipairs(sliced106.Brainrots) do  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced109 = "table"

				if type(brainrot) == sliced109 and brainrot.Brainrot then
					local str8 = tostring(brainrot.Brainrot)

					tbl22[#tbl22 + 1] = {
						name = str8,
						data = tbl21[str8] or {},
						tacos = tbl20[str8] or tonumber(brainrot.TacoPrice) or 0,
						robux = (tonumber(brainrot.ProductId) or 0) > 0,
					}
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			table.sort(tbl22, function(arg, arg2)
				return arg.tacos < arg2.tacos
			end)

			local tbl23 = {}

			for _, sliced109 in ipairs(tbl22) do
				tbl23[#tbl23 + 1] = ("%s (%s Tacos, %s, income %s/s, price %s%s)"):format(sliced109.name, tostring(sliced109.tacos), tostring(sliced109.data.Rarity or "?"), tostring(sliced109.data.Generation or "?"), tostring(sliced109.data.Price or "?"), sliced109.robux and ", robux option" or "")
			end

			if #tbl23 > 0 then
				_G.__RiddlerTacoLine = ("TACO MERCHANT (Taco Tuesday stall, pays in TACOS, open right now: %s; cheapest first): %s. CHEAPEST = %s. BEST / MOST EXPENSIVE / HIGHEST INCOME = %s."):format(sliced86:GetAttribute("TacoMerchantEvent") == true and "YES" or "NO", table.concat(tbl23, ", "), tbl22[1].name, tbl22[#tbl22].name)  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19[#tbl19 + 1] = _G.__RiddlerTacoLine
			end
		end

		local sliced107 = slicedfn34(sliced99:FindFirstChild("RNGMachineData"))
		local sliced108 = _G.__RiddlerGetCachedRNGMachineConfig()
		local tbl20 = {}
		local sliced109 = "table"

		if type(sliced107) == sliced109 and sliced107.DisplayRotations ~= nil then
			tbl20[#tbl20 + 1] = "DisplayRotations=" .. tostring(sliced107.DisplayRotations)
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if type(sliced108) == "table" then
			if type(sliced108.SpinCosts) == "table" then
				local tbl21 = {}

				for k, spinCost in pairs(sliced108.SpinCosts) do
					if tonumber(k) and tonumber(spinCost) then
						tbl21[#tbl21 + 1] = { tier = tonumber(k), cost = tonumber(spinCost) }
					end
				end

				table.sort(tbl21, function(arg, arg2)
					return arg.tier < arg2.tier  -- LEAKED BY SLICED | discord.gg/pubmethod
				end)

				local tbl22 = {}

				for _, sliced110 in ipairs(tbl21) do
					tbl22[#tbl22 + 1] = ("tier %d=$%s"):format(sliced110.tier, tostring(sliced110.cost))
				end

				if 0 < #tbl22 then
					tbl20[#tbl20 + 1] = "SpinCosts{" .. table.concat(tbl22, ", ") .. "}"
				end
			end

			if tonumber(sliced108.SpeedSpinCostMultiplier) then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl20[#tbl20 + 1] = "SpeedSpinCostMultiplier=" .. tostring(sliced108.SpeedSpinCostMultiplier)
			end

			if sliced108.ShowResultOdds ~= nil then
				tbl20[#tbl20 + 1] = "ShowResultOdds=" .. tostring(sliced108.ShowResultOdds)
			end
		end

		if #tbl20 > 0 then
			tbl19[#tbl19 + 1] = "RNG MACHINE CONFIG: " .. table.concat(tbl20, "; ")
		end

		if type(sliced108) == "table" and type(sliced108.SkillTree) == "table" then  -- LEAKED BY SLICED | discord.gg/pubmethod
			local tbl21 = {}

			for k, sliced110 in pairs(sliced108.SkillTree) do
				if type(sliced110) == "table" then
					local tbl22 = {}

					for k2, sliced111 in pairs(sliced110) do
						if tonumber(k2) and type(sliced111) == "table" then
							tbl22[#tbl22 + 1] = { level = tonumber(k2), node = sliced111 }
						end
					end

					table.sort(tbl22, function(arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
						return arg.level < arg2.level
					end)

					local tbl23 = {}

					for _, sliced111 in ipairs(tbl22) do
						local tbl24 = {}

						for k2, sliced112 in pairs(sliced111.node) do
							local kind = type(sliced112)

							if kind == "string" or kind == "number" or kind == "boolean" then
								tbl24[#tbl24 + 1] = tostring(k2) .. "=" .. tostring(sliced112)
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						table.sort(tbl24)
						tbl23[#tbl23 + 1] = ("L%d{%s}"):format(sliced111.level, table.concat(tbl24, ","))
					end

					tbl21[#tbl21 + 1] = tostring(k) .. ": " .. table.concat(tbl23, ", ")
				end
			end

			table.sort(tbl21)

			if #tbl21 > 0 then
				tbl19[#tbl19 + 1] = "RNG MACHINE SKILL TREE: " .. table.concat(tbl21, " | ")  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end

		local sliced110 = _G.__RiddlerGetSynchronizedPlayerCache()

		if type(sliced110) == "table" then
			local function slicedfn61(arg)
				if type(arg) ~= "table" then
					return nil
				end
				local tbl21 = {}

				for k in pairs(arg) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl21[#tbl21 + 1] = tostring(k)
				end

				table.sort(tbl21)
				return #tbl21 > 0 and table.concat(tbl21, ",") or nil
			end

			local tbl21 = {}
			local sliced111 = slicedfn61(sliced110.BeeEvent)
			local sliced112 = slicedfn61(sliced110.RNGMachine)

			if sliced111 then
				tbl21[#tbl21 + 1] = "BeeEvent{" .. sliced111 .. "}"  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			if sliced112 then
				tbl21[#tbl21 + 1] = "RNGMachine{" .. sliced112 .. "}"
			end

			if #tbl21 > 0 then
				tbl19[#tbl19 + 1] = "SYNCHRONIZER CACHED UPDATE DATA (schema only): " .. table.concat(tbl21, "; ")
			end
		end

		local tbl21 = {}

		for _, child in ipairs(sliced99:GetChildren()) do  -- LEAKED BY SLICED | discord.gg/pubmethod
			if child:IsA("ModuleScript") then
				tbl21[#tbl21 + 1] = child.Name
			end
		end

		table.sort(tbl21)
		tbl19[#tbl19 + 1] = ("ALL DATA MODULES PRESENT (%d): "):format(#tbl21) .. table.concat(tbl21, ", ")

		local function slicedfn61(arg)
			local sliced111 = "table"

			if type(arg) == sliced111 then
				local displayName = arg.DisplayName or arg.Name or arg.Title  -- LEAKED BY SLICED | discord.gg/pubmethod
				if type(displayName) == "string" then
					return displayName
				end
				local price = arg.Price or arg.Cost
				if price then
					return "price " .. tostring(price)
				end
				return nil
			end

			local flag25 = type(arg) == "string"  -- LEAKED BY SLICED | discord.gg/pubmethod

			if not flag25 then
				local sliced112 = "number"
				flag25 = type(arg) == sliced112
			end

			if flag25 then
				return tostring(arg)
			end
		end

		for _, sliced111 in ipairs({
			"LuckyBlocks",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"Shop",
			"ShopItems",
			"RodsShopItems",
			"Items",
			"Bases",
			"EggrotZoneNames",
			"ExtinctMachine",
			"FuseMachineData",
			"RNGMachineData",
			"RNGMachineLimitedStockData",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"MerchantData",
			"CandyMerchantData",
			"SantaMerchantData",
			"MerchShopData",
			"JumpShopData",
			"ValentinesShop",
			"BeeMerchantData",
			"TacoMerchantData",
			"UnlockBase",
			"Rarities",  -- LEAKED BY SLICED | discord.gg/pubmethod
		}) do
			local sliced112 = slicedfn34(sliced99:FindFirstChild(sliced111))

			if type(sliced112) == "table" then
				local tbl22 = {}
				local sliced113 = 0

				for k, sliced114 in pairs(sliced112) do
					sliced113 += 1

					if sliced113 <= 200 then
						local sliced115 = slicedfn61(sliced114)
						local str8 = tostring(k)  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl22[#tbl22 + 1] = sliced115 and sliced115 ~= str8 and str8 .. " (" .. sliced115 .. ")" or str8
					end
				end

				if #tbl22 > 0 then
					table.sort(tbl22)
					tbl19[#tbl19 + 1] = sliced111:upper() .. ": " .. table.concat(tbl22, ", ") .. (sliced113 > 200 and (" ...(+%d more)"):format(sliced113 - 200) or "")
				end
			end
		end

		local sliced111 = slicedfn34(sliced99:FindFirstChild("Mutations"))  -- LEAKED BY SLICED | discord.gg/pubmethod
		local sliced112 = "table"

		if type(sliced111) == sliced112 then
			local tbl22 = {}

			for k, sliced113 in pairs(sliced111) do
				local num = tonumber(k) or type(sliced113) == "table" and tonumber(sliced113.RebirthNumber)

				if num and type(sliced113) == "table" then
					tbl22[#tbl22 + 1] = {
						lvl = num,
						need = type(sliced113.Requirements) == "table" and sliced113.Requirements.Cash or nil,
					}  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end

			table.sort(tbl22, function(arg, arg2)
				return arg.lvl < arg2.lvl
			end)

			local tbl23 = {}

			for _, sliced113 in ipairs(tbl22) do
				tbl23[#tbl23 + 1] = sliced113.need and ("R%d needs $%s"):format(sliced113.lvl, tostring(sliced113.need)) or "R" .. sliced113.lvl
			end

			if #tbl23 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19[#tbl19 + 1] = ("REBIRTH TIERS (%d total): %s"):format(#tbl22, table.concat(tbl23, ", "))
			end
		end

		local sliced113 = slicedfn34(sliced99:FindFirstChild("ExtinctMachine"))

		if type(sliced113) == "table" and sliced113.Output then
			local tbl22 = {}

			if type(sliced113.Inputs) == "table" then
				for k, input in pairs(sliced113.Inputs) do
					local slicedn35 = #tbl22 + 1
					local sliced114 = tostring  -- LEAKED BY SLICED | discord.gg/pubmethod
					input = type(input) == "string" and input
					k = input or k
					tbl22[slicedn35] = sliced114(k)
				end

				table.sort(tbl22)
			end

			local slicedn35 = #tbl19 + 1
			local sliced114 = tostring
			local output = sliced113.Output
			tbl19[slicedn35] = ("EXTINCT_RECIPE: %s -> %s"):format(table.concat(tbl22, " + "), sliced114(output))  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		local sliced114 = sliced86:FindFirstChild("Shared")

		if sliced114 then
			local sliced115 = slicedfn34(sliced114:FindFirstChild("LiveSoccerTeams"))

			if type(sliced115) == "table" then
				local tbl22 = {}

				for k, sliced116 in pairs(sliced115) do
					local num = tonumber(k)
					local flag25

					if num then  -- LEAKED BY SLICED | discord.gg/pubmethod
						local sliced117 = "string"
						flag25 = type(sliced116) == sliced117
					else
						flag25 = num
					end

					if flag25 then
						tbl22[#tbl22 + 1] = { n = num, name = sliced116 }
					end
				end

				table.sort(tbl22, function(arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
					return arg.n < arg2.n
				end)

				local tbl23 = {}

				for _, sliced116 in ipairs(tbl22) do
					tbl23[#tbl23 + 1] = sliced116.n .. "=" .. sliced116.name
				end

				if #tbl23 > 0 then
					tbl19[#tbl19 + 1] = ("SOCCER_TEAMS: %d | "):format(#tbl23) .. table.concat(tbl23, ", ")
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			local sliced116 = slicedfn34(sliced114:FindFirstChild("BaseSkins"))

			if type(sliced116) == "table" then
				local function slicedfn62(arg)
					if type(arg) ~= "table" then
						return nil
					end
					local tbl22 = {}

					for k, sliced117 in pairs(arg) do
						local slicedn35 = #tbl22 + 1
						local sliced118 = tostring  -- LEAKED BY SLICED | discord.gg/pubmethod
						sliced117 = type(sliced117) == "string" and sliced117
						k = sliced117 or k
						tbl22[slicedn35] = sliced118(k)
					end

					table.sort(tbl22)
					return #tbl22 > 0 and table.concat(tbl22, ", ") or nil
				end

				local eventBaseSkins = slicedfn62(sliced116.EventBaseSkins)
				local paidBaseSkins = slicedfn62(sliced116.PaidBaseSkins)

				if eventBaseSkins then  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl19[#tbl19 + 1] = "EVENT BASE SKINS: " .. eventBaseSkins
				end

				if paidBaseSkins then
					tbl19[#tbl19 + 1] = "PAID BASE SKINS: " .. paidBaseSkins
				end
			end
		end

		return table.concat(tbl19, "\n")
	end

	_G.__RiddlerSources = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
	slicedfn60()
end

_G.__RiddlerEventToMutation = {
	["Blood Moon"] = "Bloodlust",
	["Candy Cane"] = "Candy",
	["Halloween"] = "Candy",
	Molten = "Molten",
	Lava = "Lava",
	Galaxy = "Galaxy",
	["Yin Yang"] = "YinYang",  -- LEAKED BY SLICED | discord.gg/pubmethod
	YinYang = "YinYang",
	Radioactive = "Radioactive",
	Cursed = "Cursed",
	Divine = "Divine",
	["Meteor"] = "Meteor",
	["Gold"] = "Gold",
	["Crystal"] = "Crystal",
	Rainbow = "Rainbow",
}

_G.__RiddlerEventToTrait = {  -- LEAKED BY SLICED | discord.gg/pubmethod
	Snow = "Snowy",
	Glitch = "Glitched",
	["Raining Tacos"] = "Taco",
	["Raining Burgers"] = "Burger",
	["Nyan Cats"] = "Nyan",
	Matteo = "Matteo",
	Rainbow = "Rainbow Balloon",
	["Bubblegum"] = "Bubblegum",
}

slicedfn58 = function()  -- LEAKED BY SLICED | discord.gg/pubmethod
	local tbl19 = {}
	local tbl20 = {}
	local sliced99 = sliced86:FindFirstChild("Controllers")
	local sliced100 = slicedfn34(sliced99 and sliced99:FindFirstChild("EventController"))

	if sliced100 and sliced100.GetActiveEvents then
		local ok, result = pcall(function()
			return sliced100:GetActiveEvents()
		end)

		if ok then
			local sliced101 = "table"  -- LEAKED BY SLICED | discord.gg/pubmethod
			ok = type(result) == sliced101
		end

		if ok then
			for _, sliced101 in pairs(result) do
				if type(sliced101) == "table" then
					local eventName = sliced101.eventName or sliced101.EventName or sliced101.name

					if type(eventName) == "string" and eventName ~= "" and not tbl20[eventName] then
						tbl20[eventName] = true
						tbl19[#tbl19 + 1] = { name = eventName }
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end
		end
	end

	local activeEvents = playerGui:FindFirstChild("ActiveEvents")
	activeEvents = activeEvents and activeEvents:FindFirstChild("ActiveEvents")

	if activeEvents then
		local tbl21 = {}

		for _, sliced101 in ipairs(tbl19) do
			tbl21[sliced101.name] = sliced101  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		for _, child in ipairs(activeEvents:GetChildren()) do
			if child:IsA("Frame") and child.Visible then
				local textLabel = child:FindFirstChildWhichIsA("TextLabel", true)
				textLabel = textLabel and textLabel.Text or nil

				if tbl21[child.Name] then
					tbl21[child.Name].timeLeft = textLabel
				elseif not tbl20[child.Name] then
					tbl20[child.Name] = true
					tbl19[#tbl19 + 1] = { name = child.Name, timeLeft = textLabel }  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end
		end
	end

	return tbl19
end

_G.__RiddlerReadNewContent = function()
	local tbl19 = {}
	local datas = sliced86:FindFirstChild("Datas")
	local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))  -- LEAKED BY SLICED | discord.gg/pubmethod
	if type(sliced99) ~= "table" then
		return tbl19
	end
	local riddlerGetConstants = _G.__RiddlerGetConstants

	for k, sliced100 in pairs(sliced99) do
		if type(sliced100) == "table" and type(sliced100.IsEnabled) == "function" then
			local sliced101 = nil

			if riddlerGetConstants then
				local ok, result = pcall(riddlerGetConstants, sliced100.IsEnabled)

				if ok then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced102 = "table"
					ok = type(result) == sliced102
				end

				sliced101 = nil

				if ok then
					sliced101 = nil

					for _, sliced102 in pairs(result) do
						if type(sliced102) == "string" and sliced102:match("^Update%-") then
							sliced101 = sliced102
							break  -- LEAKED BY SLICED | discord.gg/pubmethod
						else
							sliced101 = nil
						end
					end
				end
			end

			local flag24 = sliced101 ~= nil
			local source = nil

			if type(sliced100.ObtainedFrom) == "table" then
				source = sliced100.ObtainedFrom.Source  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			tbl19[#tbl19 + 1] = {
				name = tostring(sliced100.DisplayName or k),
				gen = tonumber(sliced100.Generation),
				rarity = tostring(sliced100.Rarity or "?"),
				source = source and tostring(source) or nil,
				stamp = sliced101,
				enabled = flag24,
			}
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	table.sort(tbl19, function(arg, arg2)
		return (arg.gen or 0) > (arg2.gen or 0)
	end)

	return tbl19
end

_G.__RiddlerShortNum = function(arg)
	local num = tonumber(arg)
	if not num then
		return "?"  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	for _, sliced99 in ipairs({
		{ 1e30, "No" },
		{ 1e27, "Oc" },
		{ 1e24, "Sp" },
		{ 1e21, "Sx" },
		{ 1e+18, "Qi" },
		{ 1e15, "Qa" },
		{ 1e12, "T" },
		{ 1e9, "B" },  -- LEAKED BY SLICED | discord.gg/pubmethod
		{ 1000000, "M" },
		{ 1000, "K" },
	}) do
		if sliced99[1] <= num then
			local slicedn34 = num / sliced99[1]
			return (slicedn34 % 1 == 0 and tostring(math.floor(slicedn34)) or ("%.4g"):format(slicedn34)) .. " " .. sliced99[2]
		end
	end

	return tostring(num)
end  -- LEAKED BY SLICED | discord.gg/pubmethod

_G.__RiddlerReadNewRebirth = function()
	local tbl19 = {}
	local datas = sliced86:FindFirstChild("Datas")
	local sliced99 = slicedfn34(datas and datas:FindFirstChild("Rebirth"))
	if type(sliced99) ~= "table" then
		return tbl19
	end
	local riddlerGetConstants = _G.__RiddlerGetConstants
	local slicedn34 = 0

	for k, sliced100 in pairs(sliced99) do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local num = tonumber(type(sliced100) == "table" and sliced100.RebirthNumber or k)

		if num and num > slicedn34 then
			slicedn34 = num
		end
	end

	for k, sliced100 in pairs(sliced99) do
		local num = tonumber(type(sliced100) == "table" and sliced100.RebirthNumber or k)

		if type(sliced100) == "table" and num == slicedn34 then
			local flag24 = riddlerGetConstants and type(sliced100.IsEnabled) == "function"
			local sliced101 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

			if flag24 then
				local ok, result = pcall(riddlerGetConstants, sliced100.IsEnabled)
				ok = ok and type(result) == "table"
				sliced101 = nil

				if ok then
					sliced101 = nil

					for _, sliced102 in pairs(result) do
						if type(sliced102) == "string" and sliced102:match("^Update%-") then
							sliced101 = sliced102
							break  -- LEAKED BY SLICED | discord.gg/pubmethod
						else
							sliced101 = nil
						end
					end
				end
			end

			local sliced102 = "table"
			local requirements = type(sliced100.Requirements) == sliced102 and sliced100.Requirements or {}
			local sliced103 = "table"
			local rewards = type(sliced100.Rewards) == sliced103 and sliced100.Rewards or {}  -- LEAKED BY SLICED | discord.gg/pubmethod
			local tbl20 = {}

			if type(requirements.RequiredCharacters) == "table" then
				for _, requiredCharacter in pairs(requirements.RequiredCharacters) do
					tbl20[#tbl20 + 1] = tostring(requiredCharacter)
				end
			end

			tbl19[#tbl19 + 1] = {
				number = tonumber(sliced100.RebirthNumber) or tonumber(k),
				name = tostring(sliced100.Name or "Rebirth " .. tostring(k)),
				cash = tonumber(requirements.Cash),  -- LEAKED BY SLICED | discord.gg/pubmethod
				chars = tbl20,
				reward = tonumber(rewards.Cash),
				mult = tonumber(rewards.Multiplier),
				stamp = sliced101,
			}
		end
	end

	table.sort(tbl19, function(arg, arg2)
		return (arg.number or 0) > (arg2.number or 0)
	end)  -- LEAKED BY SLICED | discord.gg/pubmethod

	return tbl19
end

_G.__RiddlerReadBases = function()
	local tbl19 = {}
	local plots = sliced88:FindFirstChild("Plots")
	if not plots then
		return tbl19
	end

	for _, child in ipairs(plots:GetChildren()) do
		local attribute = child:GetAttribute("Skin")  -- LEAKED BY SLICED | discord.gg/pubmethod
		local slicedn34 = tonumber(child:GetAttribute("Tier")) or 0

		if slicedn34 > 0 or attribute and tostring(attribute) ~= "Normal" then
			local match = nil

			for _, descendant in ipairs(child:GetDescendants()) do
				if descendant:IsA("TextLabel") then
					match = tostring(descendant.Text):match("^(.-)'s Base$")
					if not (match and match ~= "") then
						match = nil
						continue
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
				else
					match = nil
					continue
				end

				break
			end

			tbl19[#tbl19 + 1] = {
				skin = attribute and tostring(attribute) or nil,
				tier = slicedn34,
				order = tonumber(child:GetAttribute("Order")),  -- LEAKED BY SLICED | discord.gg/pubmethod
				owner = match,
			}
		end
	end

	table.sort(tbl19, function(arg, arg2)
		return (arg.tier or 0) > (arg2.tier or 0)
	end)

	return tbl19
end

_G.__RiddlerDevBaseEvents = {  -- LEAKED BY SLICED | discord.gg/pubmethod
	"Sammy's Base",
	"Caylus Base",
	"Steak's Base",
	"Rusty's Base",
}

_G.__RiddlerReadDevBases = function()
	local tbl19 = {}
	local activeEvents = playerGui:FindFirstChild("ActiveEvents")
	activeEvents = activeEvents and activeEvents:FindFirstChild("ActiveEvents")
	if not activeEvents then  -- LEAKED BY SLICED | discord.gg/pubmethod
		return tbl19
	end

	for _, riddlerDevBaseEvent in ipairs(_G.__RiddlerDevBaseEvents) do
		local sliced99 = activeEvents:FindFirstChild(riddlerDevBaseEvent)

		if sliced99 and sliced99.Visible then
			local textLabel = sliced99:FindFirstChildWhichIsA("TextLabel", true)
			local match = riddlerDevBaseEvent:match("^(.-)'s Base$") or riddlerDevBaseEvent:match("^(.-) Base$")
			local plots = sliced88:FindFirstChild("Plots")
			local sliced100 = plots and match
			local attribute = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

			if sliced100 then
				attribute = nil

				for _, child in ipairs(plots:GetChildren()) do
					for _, descendant in ipairs(child:GetDescendants()) do
						if descendant:IsA("TextLabel") then
							local match2 = tostring(descendant.Text):match("^(.-)'s Base$")
							if match2 and match2:lower():find(match:lower(), 1, true) then
								attribute = child:GetAttribute("Skin")
								break
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					if not attribute then
						continue
					end
					break
				end
			end

			tbl19[#tbl19 + 1] = {
				event = riddlerDevBaseEvent,  -- LEAKED BY SLICED | discord.gg/pubmethod
				who = match,
				skin = attribute and tostring(attribute) or nil,
				timeLeft = textLabel and textLabel.Text or nil,
			}
		end
	end

	return tbl19
end

_G.__RiddlerTraitRanking = function()
	local datas = sliced86:FindFirstChild("Datas")  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced99 = slicedfn34(datas and datas:FindFirstChild("Traits"))
	if type(sliced99) ~= "table" then
		return nil
	end
	local tbl19 = {}

	for k, sliced100 in pairs(sliced99) do
		local mult = type(sliced100) == "table" and tonumber(sliced100.MultiplierModifier)

		if mult then
			local slicedn34 = #tbl19 + 1
			local tbl20 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced101 = tostring
			local sliced102 = "table"
			tbl20.name = sliced101(type(sliced100) == sliced102 and sliced100.Display or k)
			tbl20.mult = mult
			tbl19[slicedn34] = tbl20
		end
	end

	if #tbl19 == 0 then
		return nil
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	table.sort(tbl19, function(arg, arg2)
		if arg.mult ~= arg2.mult then
			return arg.mult > arg2.mult
		end
		return arg.name < arg2.name
	end)

	return tbl19
end

_G.__RiddlerLiveCounts = function()
	local sliced99 = sliced86:FindFirstChild("Datas")  -- LEAKED BY SLICED | discord.gg/pubmethod
	if not sliced99 then
		return nil
	end

	local function slicedfn60(arg)
		local sliced100 = slicedfn34(sliced99:FindFirstChild(arg))
		if type(sliced100) ~= "table" then
			return nil
		end
		local slicedn34 = 0

		for k in pairs(sliced100) do  -- LEAKED BY SLICED | discord.gg/pubmethod
			slicedn34 += 1
		end

		return slicedn34
	end

	local tbl19 = {
		brainrots = slicedfn60("Animals"),
		traits = slicedfn60("Traits"),
		mutations = slicedfn60("Mutations"),
		rebirths = slicedfn60("Rebirth"),
	}  -- LEAKED BY SLICED | discord.gg/pubmethod

	local sliced100 = slicedfn34(sliced99:FindFirstChild("Mutations"))

	if type(sliced100) == "table" then
		local sliced101 = 0

		for k, sliced102 in pairs(sliced100) do
			local num = tonumber(type(sliced102) == "table" and sliced102.RebirthNumber or k)

			if num and num > sliced101 then
				sliced101 = num
			end
		end

		if sliced101 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl19.maxRebirth = sliced101
		end
	end

	return tbl19
end

_G.__RiddlerShippedBaseline = [[1x1x1x1
	25
	4th Bros
	67
	Abyssaloco  -- LEAKED BY SLICED | discord.gg/pubmethod
	Agarrini la Palini
	Alessio
	Anpali Babel
	Antonio
	Appelini
	Aquanaut
	Aquarino
	Arcadopus
	Arcadragon
	Astrolero Cervalero  -- LEAKED BY SLICED | discord.gg/pubmethod
	Avocadini Antilopini
	Avocadini Guffo
	Avocadorilla
	Bacuru and Egguru
	Ballerina Cappuccina
	Ballerina Peppermintina
	Ballerino Lololo
	Bambini Crostini
	Bambu Bambu Sahur
	Bananita Dolphinita  -- LEAKED BY SLICED | discord.gg/pubmethod
	Bananito
	Bananito Bandito
	Bandito Axolito
	Bandito Bobritto
	Baskito
	Baskito Egg
	Bearito Cabinito
	Bee Loco
	Belula Beluga
	Berenjello Angello  -- LEAKED BY SLICED | discord.gg/pubmethod
	Berryno
	Bisonte Giuppitere
	Blackhole Goat
	Blueberrinni Octopusini
	Boatito Auratito
	Boba Panda
	Bombardini Tortinii
	Bombardiro Crocodilo
	Bombardiro Vaccariro
	Bombombini Gusini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Boneca Ambalabu
	Boppin Bunny
	Brasilini Berimbini
	Brr Brr Patapim
	Brr es Teh Patipum
	Brri Brri Bicus Dicus Bombicus
	Brunito Marsito
	Brutto Gialutto
	Bucketoro
	Bufalino Boomberino  -- LEAKED BY SLICED | discord.gg/pubmethod
	Buho de Fuego
	Buho de Noelo
	Buho de Volto
	Buho del Cielo
	Bulbito Bandito Traktorito
	Bumbatron
	Bunito Bunito Spinito
	Bunny Bunny Bunny Sahur
	Bunny Bunny Bunny Sahur Egg
	Bunny Tralala  -- LEAKED BY SLICED | discord.gg/pubmethod
	Bunny Tralala Egg
	Bunny and Eggy
	Bunnyman
	Buntteo
	Buntteo Egg
	Burbaloni Loliloli
	Burguro And Fryuro
	Burrito Bandito
	Burrito Bat
	Cacasito Satalito  -- LEAKED BY SLICED | discord.gg/pubmethod
	Cachorrito Melonito
	Cacto Hipopotamo
	Camera Ramena
	Candini Fluffini
	Cangurato Gelato
	Capi Taco
	Capitano Americano
	Capitano Gullini
	Capitano Moby
	Cappuccino Assassino  -- LEAKED BY SLICED | discord.gg/pubmethod
	Cappuccino Clownino
	Caramello Filtrello
	Carloo
	Carrotini Brainini
	Cash or Card
	Cavallo Virtuoso
	Caylusaurus
	Celestial Pegasus
	Celularcini Viciosini
	Centrucci Nuclucci  -- LEAKED BY SLICED | discord.gg/pubmethod
	Cerberus
	Chachechi
	Chef Crabracadabra
	Chicleteira Bicicleteira
	Chicleteira Champeona
	Chicleteira Cupideira
	Chicleteira Noelteira
	Chicleteira Surfeiteira
	Chicleteirina Bicicleteirina
	Chihuanini Taconini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Chill Puppy
	Chillin Chili
	Chimnino
	Chimpanzini Bananini
	Chipso and Queso
	Chocco Bunny
	Chrismasmamat
	Churrito Bunnito
	Churrito Bunnito Egg
	Cigno Fulgoro  -- LEAKED BY SLICED | discord.gg/pubmethod
	Clickerino Crabo
	Cloverat Clapat
	Clovkur Kurkur
	Coco and Mango
	Cocoa Assassino
	Cocofanto Elefanto
	Cocosini Mama
	Cocoteddy
	Cola Cat
	Conetto Morsetto  -- LEAKED BY SLICED | discord.gg/pubmethod
	Cooki and Milki
	Corn Corn Corn Sahur
	Crabbo Limonetta
	Craburger
	Cuadramat and Pakrahmatmamat
	Cupcake Koala
	Cupid Cupid Sahur
	Cupid Hotspot
	DJ Panda
	Digi Narwhal  -- LEAKED BY SLICED | discord.gg/pubmethod
	Divino Platypio
	Doi Doi Do
	Dolphini Jetskini
	Donkeyturbo Express
	Dragon Aquanini
	Dragon Cannelloni
	Dragon Gingerini
	Dug dug dug
	Duggy Bros
	Dul Dul Dul  -- LEAKED BY SLICED | discord.gg/pubmethod
	Dumborino Miracello
	Easter Easter Easter Sahur
	Easter Easter Easter Sahur Egg
	Egg Lucky Block
	Eggdin Egg Egg Dun
	Eggdin Egg Egg Dun Egg
	Eid Eid Eid Sahur
	Electro Quacko
	Elefanto Frigo
	Esok Goala  -- LEAKED BY SLICED | discord.gg/pubmethod
	Esok Sekolah
	Espresso Signora
	Eviledon
	Examen Bros
	Extinct Ballerina
	Extinct Matteo
	Extinct Tralalero
	Festive 67
	Festive Lucky Block
	Fishboard  -- LEAKED BY SLICED | discord.gg/pubmethod
	Fishino Clownino
	Fizzy Soda
	Flancito
	Flipa Sandala
	Flippo Marino
	Fluriflura
	Fortunu and Cashuru
	Foxini Lanternini
	Fragola La La La
	Fragrama and Chocrama  -- LEAKED BY SLICED | discord.gg/pubmethod
	Frankentteo
	Frigo Camelo
	Frio Ninja
	Frogato Pirato
	Frogo Elfo
	Frullato Framingo
	Futbolini Skatini
	GOAT
	Ganganzelli Trulala
	Gangster Footera  -- LEAKED BY SLICED | discord.gg/pubmethod
	Garama and Madundung
	Gato Celesto
	Gattatino Nyanino
	Gattito Tacoto
	Gelatina Volatina
	Gelato Lumacho
	Giftini Spyderini
	Ginger Cisterna
	Ginger Gerat
	Ginger Globo  -- LEAKED BY SLICED | discord.gg/pubmethod
	Girafa Celestre
	Girafini Raftini
	Glaciator
	Globa Steppa
	Glorbo Fruttodrillo
	Gobblino Uniciclino
	Gold Egg
	Gold Elf
	Gold Gold Gold
	Gorillo Subwoofero  -- LEAKED BY SLICED | discord.gg/pubmethod
	Gorillo Watermelondrillo
	Grabatron
	Graipuss Medussi
	Granchiello Spiritell
	Granny
	Granny
	Griffin
	Guerriro Digitale
	Guest 666
	Gym Bros  -- LEAKED BY SLICED | discord.gg/pubmethod
	Harpuccino
	Headless Horseman
	Heart Lucky Block
	Hippo Golazo
	Ho Ho Ho Sahur
	Holy Arepa
	Honey Honey Bear
	Hopilikalika Hopilikalako
	Hopilikalika Hopilikalako Egg
	Horegini Boom  -- LEAKED BY SLICED | discord.gg/pubmethod
	Hydra Bunny
	Hydra Bunny Egg
	Hydra Dragon Cannelloni
	Jacko Jack Jack
	Jacko Spaventosa
	Jackorilla
	Jelly Moby
	Jingle Jingle Sahur
	Job Job Job Sahur
	John Doe  -- LEAKED BY SLICED | discord.gg/pubmethod
	John Pork
	Jolly Jolly Sahur
	Kalika Bros
	Karker Sahur
	Karkerheart Luvkur
	Karkerkar Kurkur
	Ketchuru and Musturu
	Ketupat Bros
	Ketupat Kepat
	Kraken  -- LEAKED BY SLICED | discord.gg/pubmethod
	Krupuk Pagi Pagi
	La Anniversary Grande
	La Breakfast Combinasion
	La Casa Boo
	La Cucaracha
	La Easter Grande
	La Extinct Grande
	La Food Combinasion
	La Fuse Machine
	La Ginger Sekolah  -- LEAKED BY SLICED | discord.gg/pubmethod
	La Grande Combinasion
	La Jolly Grande
	La Karkerkar Combinasion
	La Lucky Grande
	La Romantic Grande
	La Sahur Combinasion
	La Secret Combinasion
	La Spooky Grande
	La Summer Grande
	La Supreme Combinasion  -- LEAKED BY SLICED | discord.gg/pubmethod
	La Taco Combinasion
	La Vacca Jacko Linterino
	La Vacca Lepre Lepreino
	La Vacca Prese Presente
	La Vacca Saturno Saturnita
	Las Capuchinas
	Las Sis
	Las Tralaleritas
	Las Vaquitas Saturnitas
	Lavadorito Spinito  -- LEAKED BY SLICED | discord.gg/pubmethod
	Lazy Ducky
	Lemonita Splashita
	Leprechaun Lucky Block
	Lerulerulerule
	Lionel Cactuseli
	Lirilì Larilà
	List List List Sahur
	Los 25
	Los 67
	Los Admins  -- LEAKED BY SLICED | discord.gg/pubmethod
	Los Amigos
	Los Bombinitos
	Los Bros
	Los Bunitos
	Los Bunitos Egg
	Los Burritos
	Los Candies
	Los Chicleteiras
	Los Chihuaninis
	Los Chillis  -- LEAKED BY SLICED | discord.gg/pubmethod
	Los Combinasionas
	Los Cornis
	Los Crocodillitos
	Los Cucarachas
	Los Cupids
	Los Fruits
	Los Gattitos
	Los Hackers
	Los Hotspotsitos
	Los Jobcitos  -- LEAKED BY SLICED | discord.gg/pubmethod
	Los Jolly Combinasionas
	Los Karkeritos
	Los Lucky Blocks
	Los Mariachis
	Los Matteos
	Los Mi Gatitos
	Los Mobilis
	Los Noobinis
	Los Nooo My Hotspotsitos
	Los Orcalitos  -- LEAKED BY SLICED | discord.gg/pubmethod
	Los Planitos
	Los Primos
	Los Puggies
	Los Quesadillas
	Los Secret Combinasionas
	Los Sekolahs
	Los Sigmas
	Los Spaghettis
	Los Spooky Combinasionas
	Los Spyderinis  -- LEAKED BY SLICED | discord.gg/pubmethod
	Los Sweethearts
	Los Taco Blocks
	Los Tacoritas
	Los Tangcitos
	Los Tictacs
	Los Tipi Tacos
	Los Tortus
	Los Tralaleritos
	Los Trios
	Los Tungtungtungcitos  -- LEAKED BY SLICED | discord.gg/pubmethod
	Love Love Bear
	Love Love Love Sahur
	Lovin Rose
	Luck Luck Luck Sahur
	Lucky Block
	Lucky Block
	Lucky Block
	Lucky Block
	Lucky Block
	Lumaca Malefica  -- LEAKED BY SLICED | discord.gg/pubmethod
	Luv Luv Luv
	Magi Ribbitini
	Malame Amarele
	Mangolini Parrocini
	Mariachi Corazoni
	Mastodontico Telepiedone
	Matteo
	Meowl
	Mi Gatito
	Mieteteira Bicicleteira  -- LEAKED BY SLICED | discord.gg/pubmethod
	Moby Bros
	Money Money Bros
	Money Money Man
	Money Money Puggy
	Money Money Reindeer
	Mummio Rappitto
	Mummy Ambalabu
	Nacho Spyder
	Nachorilla
	Naughty Naughty  -- LEAKED BY SLICED | discord.gg/pubmethod
	Noo La Polizia
	Noo my Candy
	Noo my Eggs
	Noo my Eggs Egg
	Noo my Examen
	Noo my Gold
	Noo my Heart
	Noo my Present
	Noo my Resume
	Noobini Pizzanini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Noobini Santanini
	Noodle Noodle Poodle
	Nooo My Hotspot
	Nuclearo Dinossauro
	Octo Lucky Block
	Octoball
	Odin Din Din Dun
	Ombrello Topolino
	Orangutini Ananassini
	Orbi Mochi  -- LEAKED BY SLICED | discord.gg/pubmethod
	Orcaledon
	Orcalero Orcala
	Orcalita Orcala
	Pakrahmatmamat
	Pakrahmatmatina
	Pancake and Syrup
	Pandaccini Bananini
	Pandanini Frostini
	Paradiso Axolottino
	Patteo  -- LEAKED BY SLICED | discord.gg/pubmethod
	Pengolino Nuvoletto
	Penguin Tree
	Penguino Cocosino
	Perochello Lemonchello
	Perrito Burrito
	Peschito Machito
	Pi Pi Watermelon
	Piccione Macchina
	Piccionetta Macchina
	Pinealotto Fruttarino  -- LEAKED BY SLICED | discord.gg/pubmethod
	Pineaplino
	Pipi Avocado
	Pipi Corni
	Pipi Kiwi
	Pipi Potato
	Pirulitoita Bicicleteira
	Pizza and Ranch
	Please my Present
	Pogo Pogo Penguin
	Polaroidini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Pop Pop Sahur
	Popcuru and Fizzuru
	Pot Hotspot
	Pot Pumpkin
	Premium Egg Lucky Block
	Premium Festive Lucky Block
	Premium Heart Lucky Block
	Premium Leprechaun Lucky Block
	Premium Octo Lucky Block
	Pretzo Robo  -- LEAKED BY SLICED | discord.gg/pubmethod
	Puffaball
	Pumpkini Spyderini
	Quackalena
	Quackini Snackini
	Quackini Snackini Egg
	Quackula
	Queen Bee
	Quesadilla Crocodila
	Quesadillo Vampiro
	Quivioli Ameleonni  -- LEAKED BY SLICED | discord.gg/pubmethod
	Raccooni Jandelini
	Rang Ring Bus
	Ref Ref Ref Sahur
	Reindeer Tralala
	Reinito Sleighito
	Rhino Helicopterino
	Rhino Toasterino
	Rico Dinero
	Robo Grafito
	Rocco Disco  -- LEAKED BY SLICED | discord.gg/pubmethod
	Rocketini Frostini
	Rosetti Tualetti
	Rosey and Teddy
	Rubiko and Kubiko
	Rubrikiko
	S'more Serat
	Salamino Penguino
	Sammyni Cakini
	Sammyni Fattini
	Sammyni Spyderini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Sammyni Truckini
	Sand Sand Sand
	Santa Hotspot
	Santteo
	Scorpino Coasterino
	Sealo Regalo
	Serafinna Medusella
	Seraphino Gruyero
	Sigma Boy
	Sigma Girl  -- LEAKED BY SLICED | discord.gg/pubmethod
	Signore Carapace
	Skibidi Toilet
	Skull Skull Skull
	Snailenzo
	Snailo Clovero
	Spaghetti Tualetti
	Spinny Hammy
	Spioniro Golubiro
	Spongini Quackini
	Spooky Lucky Block  -- LEAKED BY SLICED | discord.gg/pubmethod
	Spooky and Pumpky
	Spyder Elephant
	Squalanana
	Steakini Fattini
	Stoppo Luminino
	Strawberrelli Flamingelli
	Strawberrita
	Strawberry Elephant
	Sundrilla Sundae
	Sushi Inu  -- LEAKED BY SLICED | discord.gg/pubmethod
	Svinina Bombardino
	Swag Soda
	Swaggy Bros
	Ta Ta Ta Ta Sahur
	Tacorillo Crocodillo
	Tacorita Bicicleta
	Tacoturbo Tacorito
	Talpa Di Fero
	Tang Tang Keletang
	Tartaragno  -- LEAKED BY SLICED | discord.gg/pubmethod
	Tartaruga Cisterna
	Te Te Te Sahur
	Telemorte
	Tenini Ballini
	Tentacolo Tecnico
	Ti Ti Ti Sahur
	Tic Tic Ribbit
	Tictac Sahur
	Tigrilini Watermelini
	Tigroligre Frutonni  -- LEAKED BY SLICED | discord.gg/pubmethod
	Tim Cheese
	Tipi Topi Taco
	Tirilikalika Tirilikalako
	To to to Sahur
	Tob Tobi Tobi
	Toiletto Focaccino
	Tootini Shrimpini
	Toro Españolo
	Torrtuginni Dragonfrutini
	Tortuginni Sandcastlini  -- LEAKED BY SLICED | discord.gg/pubmethod
	Tracoducotulu Delapeladustuz
	Tractoro Dinosauro
	Tralaledon
	Tralalero Tralala
	Tralalita Tralala
	Tree Tree Tree Sahur
	Trenostruzzo Turbo 3000
	Trenostruzzo Turbo 4000
	Trenotubo Axolotrico 9000
	Tric Trac Baraboom  -- LEAKED BY SLICED | discord.gg/pubmethod
	Trickolino
	Triplito Tralaleritos
	Trippi Troppi
	Trippi Troppi Troppa Trippa
	Trulimero Trulicina
	Tuff Toucan
	Tukanno Bananno
	Unclito Samito
	Urubini Flamenguini
	Vampira Cappucina  -- LEAKED BY SLICED | discord.gg/pubmethod
	Var Var Var
	Ventoliero Pavonero
	Venuspino
	Vulturino Skeletono
	W or L
	Wombo Rollo
	Yess my Examen
	Yess my Resume
	Yeti Claus
	Yetimatic  -- LEAKED BY SLICED | discord.gg/pubmethod
	Zibra Zubra Zibralini
	Zombie Tralala
]]

_G.__RiddlerShippedMeta = [[T	1 Year
	T	10B
	T	26
	T	:3
	T	Algeria
	T	Argentina
	T	Aura Shades  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Australia
	T	Austria
	T	Ball
	T	Bee
	T	Belgium
	T	Blue Balloon
	T	Blue Egg
	T	Bosnia
	T	Brazil
	T	Bubblegum  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Bull
	T	Bunny Ears
	T	Burger
	T	Canada
	T	Cape Verde
	T	Chocolate
	T	Claws
	T	Colombia
	T	Comet-struck
	T	Croatia  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Curacao
	T	Czechia
	T	DR Congo
	T	Disco
	T	Ecuador
	T	Egypt
	T	England
	T	Explosive
	T	Fire
	T	Fire Bee  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Fireworks
	T	France
	T	Galactic
	T	Germany
	T	Ghana
	T	Glitched
	T	Granny
	T	Green Balloon
	T	Green Egg
	T	Haiti  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Halo
	T	Ice Bee
	T	Indonesia
	T	Iran
	T	Iraq
	T	Ivory Coast
	T	Jackolantern Pet
	T	Japan
	T	Job Application
	T	John Pork  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Jordan
	T	Lightning
	T	Lucky
	T	Matteo Hat
	T	Meowl
	T	Mexico
	T	Morocco
	T	Netherlands
	T	New Zealand
	T	Norway  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Nyan
	T	Orange Balloon
	T	Orange Egg
	T	Paint
	T	Panama
	T	Paraguay
	T	Pink Balloon
	T	Pink Egg
	T	Portugal
	T	Qatar  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Queen Bee
	T	RIP Gravestone
	T	Rainbow Balloon
	T	Red Balloon
	T	Reindeer Pet
	T	Rose
	T	Santa Hat
	T	Saudi Arabia
	T	Scotland
	T	Senegal  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Shark Fin
	T	Skeleton
	T	Skibidi
	T	Sleepy
	T	Snowy
	T	Sombrero
	T	South Africa
	T	South Korea
	T	Spain
	T	Spider  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Strawberry
	T	Sun
	T	Sweden
	T	Switzerland
	T	Taco
	T	Tie
	T	Tunisia
	T	Turkey
	T	UFO
	T	United States  -- LEAKED BY SLICED | discord.gg/pubmethod
	T	Uruguay
	T	Uzbekistan
	T	Wet
	T	Witch Hat
	T	Zombie
	M	Bloodrot
	M	Candy
	M	Crystal
	M	Cursed
	M	Cyber  -- LEAKED BY SLICED | discord.gg/pubmethod
	M	Diamond
	M	Divine
	M	Galaxy
	M	Gold
	M	Lava
	M	Phantom
	M	Radioactive
	M	Rainbow
	M	YinYang
	L	Admin Lucky Block  -- LEAKED BY SLICED | discord.gg/pubmethod
	L	Brainrot God Lucky Block
	L	Egg Lucky Block
	L	Festive Lucky Block
	L	Heart Lucky Block
	L	Leprechaun Lucky Block
	L	Los Lucky Blocks
	L	Los Taco Blocks
	L	Mythic Lucky Block
	L	Octo Lucky Block
	L	Premium Egg Lucky Block  -- LEAKED BY SLICED | discord.gg/pubmethod
	L	Premium Festive Lucky Block
	L	Premium Heart Lucky Block
	L	Premium Leprechaun Lucky Block
	L	Premium Octo Lucky Block
	L	Secret Lucky Block
	L	Spooky Lucky Block
	L	Taco Lucky Block
	S	All Seeing Sentry
	S	Attack Doge
	S	Bee Launcher  -- LEAKED BY SLICED | discord.gg/pubmethod
	S	BeeHive
	S	Body Swap Potion
	S	Boogie Bomb
	S	Coil Combo
	S	Dark Matter Slap
	S	Diamond Slap
	S	Emerald Slap
	S	Flame Slap
	S	Flash Teleport
	S	Galaxy Slap  -- LEAKED BY SLICED | discord.gg/pubmethod
	S	Giant Potion
	S	Glitched Slap
	S	Gold Slap
	S	Grapple Hook
	S	Gravity Coil
	S	Grief Shield
	S	Gummy Bear
	S	Heart Balloon
	S	Heatseeker
	S	Invisibility Cloak  -- LEAKED BY SLICED | discord.gg/pubmethod
	S	Iron Slap
	S	Laser Cape
	S	Magnet
	S	Medusa's Head
	S	Megaphone
	S	Nuclear Slap
	S	Paintball Gun
	S	Quantum Cloner
	S	Rage Table
	S	Rainbowrath Sword  -- LEAKED BY SLICED | discord.gg/pubmethod
	S	Ruby Slap
	S	Slap
	S	Speed Coil
	S	Splatter Slap
	S	Subspace Mine
	S	Taser Gun
	S	Trap
	S	Web Slinger
	E	1x1x1x1
	E	3 Roads  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	4th of July
	E	Ay Mi Gatito
	E	Backrooms
	E	Bee
	E	Bloodmoon
	E	Bombardiro Crocodilo
	E	Brazil
	E	Bubblegum
	E	Candy
	E	Caylus Base  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Caylus Snap
	E	Chicleteira Bicicleteira
	E	Concert
	E	Crab Rave
	E	Crystal
	E	Cursed
	E	Cyber
	E	Divine
	E	Dul Dul Dul
	E	Easter  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Egg City
	E	Egg Lucky Block
	E	Eggrot Hunt
	E	Eid
	E	Extinct
	E	FatSammy
	E	Fishing
	E	Galaxy
	E	Gingerbread Town
	E	Glitch  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Graveyard
	E	Indonesia
	E	Japan Snap
	E	Job Job Job Sahur
	E	John Pork
	E	Karkerkar Kurkur
	E	La Vacca Saturno Saturnita
	E	Laser City
	E	Los Matteos
	E	Lucky Base  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Matteo
	E	Meowl
	E	Mexico
	E	Molten
	E	Mygame43
	E	North Pole
	E	Nyan Cats
	E	Phantom
	E	Radioactive
	E	Rain  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Rainbow
	E	Raining Burgers
	E	Raining Tacos
	E	Rap Concert
	E	Rip My Granny
	E	Rusty Snap
	E	Rusty's Base
	E	Sammy Snap
	E	Sammy's Base
	E	Sammyni Spyderini  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Skibidi
	E	Snow
	E	Soccer
	E	Solar Flare
	E	Spain
	E	Speed
	E	St Patricks
	E	Starfall
	E	Steak Snap
	E	Steak's Base  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Strawberry
	E	Summer
	E	Summer Base
	E	Summer Hour
	E	Taco Base
	E	Taco Merchant
	E	Trick or Treat
	E	UFO
	E	Valentines
	E	Water  -- LEAKED BY SLICED | discord.gg/pubmethod
	E	Winter Hour
	E	Witching Hour
	E	YinYang
	G	Agarrini Shovel
	G	Alien Slap
	G	All Seeing Sentry
	G	Attack Doge
	G	Bambu Runcing
	G	Ban Hammer
	G	Bat  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Blackhole Bomb
	G	Blackhole Slap
	G	Bloodmoon Hammer
	G	Bloodmoon Slap
	G	BlowDryer
	G	Body Swap Potion
	G	Boogie Bomb
	G	Cake Trap
	G	Candy Bomb
	G	Candy Coils  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Candy Launcher
	G	Candy Sentry
	G	Candy Slap
	G	Candycane Bow
	G	Christmas Coils
	G	Christmas Launcher
	G	Classic Trowel
	G	Coil Combo
	G	Compass
	G	Confetti Cannon  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Crescendo Sword
	G	Crystal Hammer
	G	Crystal Slap
	G	Cupid's Wings
	G	Cursed Slap
	G	Cyber Slap
	G	Dark Matter Slap
	G	Dark Spellbook Of The Forgotten
	G	Dart Trap
	G	Decoy Deploy  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Delete Hammer
	G	Demon's Head
	G	Dev Doge Attack
	G	Dev Slap
	G	Diamond Slap
	G	Divine Slap
	G	Donut Teleport
	G	Emerald Slap
	G	Epic Sauce
	G	Fire Extinguisher  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Fire Hand
	G	Fishing Rod
	G	Flame Slap
	G	Flash Teleport
	G	Flashbang
	G	Flying Carpet
	G	Freeze Ray
	G	Frostbrand
	G	Galaxy Slap
	G	Ghost Invisibility Elixir  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Giant Potion
	G	Glitched Slap
	G	Gold Slap
	G	Grapple Hook
	G	Gravity Coil
	G	Gravity Gun
	G	Grief Shield
	G	Gummy Bear
	G	Heart Balloon
	G	Heatseeker  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Holo Decoy
	G	Huge Tree
	G	Hunter Crossbow
	G	Ice Staff
	G	Invisibility Cloak
	G	Iron Slap
	G	Jelly Gun
	G	Laser Cape
	G	Laser Gun
	G	Lava Blaster  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Lava Slap
	G	Lollipop
	G	Lotus Trap
	G	Magnet
	G	Medium Tree
	G	Medusa's Head
	G	Megaphone
	G	Microbe Launcher
	G	Ninja Potion
	G	Nuclear Slap  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Overseer Mace
	G	Paintball Gun
	G	Phantom Slap
	G	Phoenix Pet
	G	Poisioned Phoenix
	G	Poisonous Cake
	G	Polarity Coil
	G	Pumpkin Launcher
	G	Quantum Cloner
	G	Radioactive Airstrike  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Radioactive Slap
	G	Rage Table
	G	Rainbow Hammer
	G	Rainbow Huge Tree
	G	Rainbow Medium Tree
	G	Rainbow Slap
	G	Rainbow Small Tree
	G	Rainbowrath Sword
	G	Remote Mine
	G	Ruby Slap  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Sabuk Bepak
	G	Sandal Jepit
	G	Santa's Sleigh
	G	Sapu Lidi
	G	Sarung
	G	Shield Remote
	G	Skeleton Bomb
	G	Skeleton Scythe
	G	Slap
	G	Slingshot  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Small Tree
	G	Snowball
	G	Snowball Cannon
	G	Sound Horeg
	G	Speed Coil
	G	Splatter Slap
	G	Steampunk Glove
	G	Subspace Mine
	G	Summer Soaker
	G	Super-GLS33  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Sweet Scythe
	G	Taser Gun
	G	Trap
	G	Tripple Plungers
	G	Victrola
	G	Violin Strike
	G	Waverider
	G	Web Slinger
	G	Witch's Broom
	G	Wormhole Tunneler  -- LEAKED BY SLICED | discord.gg/pubmethod
	G	Yin Yang Lamp
	G	Yin Yang Slap
	G	Zen Orb
	G	Zombie Blaster
	G	Zombie Grip Bomb
	R	Admin
	R	Brainrot God
	R	Common
	R	Easter
	R	Epic  -- LEAKED BY SLICED | discord.gg/pubmethod
	R	Festive
	R	Honey
	R	Legendary
	R	Mythic
	R	OG
	R	Rare
	R	Secret
	R	Spooky
	R	St Patrick's
	R	Summer  -- LEAKED BY SLICED | discord.gg/pubmethod
	R	Taco
	R	Valentines
	F	Fiery Rod
	F	Frozen Rod
	F	Radioactive Rod
	F	Starter Rod
]]

_G.__RiddlerPrimedExists = _G.__RiddlerPrimedExists or false

_G.__RiddlerPrimeExistCounts = function()
	if _G.__RiddlerPrimedExists then  -- LEAKED BY SLICED | discord.gg/pubmethod
		return
	end
	_G.__RiddlerPrimedExists = true

	if not pcall(function()
		local playerGui2 = localPlayer:FindFirstChild("PlayerGui")
		if not playerGui2 then
			return
		end
		local sliced99 = playerGui2:FindFirstChild("Index")
		local index = sliced99 and sliced99:FindFirstChild("Index")  -- LEAKED BY SLICED | discord.gg/pubmethod
		local leftCenter = playerGui2:FindFirstChild("LeftCenter")
		local leftCenter2 = leftCenter and leftCenter:FindFirstChild("LeftCenter")
		leftCenter2 = leftCenter2 and leftCenter2:FindFirstChild("Buttons")
		leftCenter2 = leftCenter2 and leftCenter2:FindFirstChild("Index")
		if not (sliced99 and index and leftCenter2 and getconnections_) then
			return
		end
		local enabled = sliced99.Enabled
		local visible = index.Visible
		local tbl19 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
		local currentCamera = workspace.CurrentCamera

		for _, sliced100 in ipairs({ game:GetService("Lighting"), currentCamera }) do
			if sliced100 then
				for _, child in ipairs(sliced100:GetChildren()) do
					if child:IsA("BlurEffect") or child:IsA("DepthOfFieldEffect") then
						tbl19[child] = child.Enabled
						child.Enabled = false
					end
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		sliced99.Enabled = false
		local flag24 = true

		local connection = sliced87.RenderStepped:Connect(function()
			if not flag24 then
				return
			end

			if sliced99.Enabled then
				sliced99.Enabled = false
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			local currentCamera2 = workspace.CurrentCamera

			for _, sliced100 in ipairs({ game:GetService("Lighting"), currentCamera2 }) do
				if sliced100 then
					for _, child in ipairs(sliced100:GetChildren()) do
						if (child:IsA("BlurEffect") or child:IsA("DepthOfFieldEffect")) and child.Enabled then
							if tbl19[child] == nil then
								tbl19[child] = true
							end

							child.Enabled = false
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end
			end
		end)

		local function slicedfn60()
			for _, sliced100 in ipairs(getconnections_(leftCenter2.Activated)) do
				pcall(function()
					sliced100:Fire()
				end)
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		slicedfn60()

		task.spawn(function()
			for i = 1, 20 do
				task.wait(0.25)
				local sliced100 = _G.__RiddlerExistCounts()
				if not (sliced100 and #sliced100 > 0) then
					continue
				end
				break  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			pcall(function()
				if index.Visible ~= visible then
					slicedfn60()
					task.wait(0.35)
				end

				index.Visible = visible
			end)

			flag24 = false
			connection:Disconnect()  -- LEAKED BY SLICED | discord.gg/pubmethod

			pcall(function()
				sliced99.Enabled = enabled

				for k, sliced100 in pairs(tbl19) do
					if k and k.Parent then
						k.Enabled = sliced100
					end
				end
			end)
		end)
	end) then  -- LEAKED BY SLICED | discord.gg/pubmethod
		pcall(function()
			local playerGui2 = localPlayer:FindFirstChild("PlayerGui")
			local index = playerGui2 and playerGui2:FindFirstChild("Index")

			if index then
				index.Enabled = true
			end
		end)
	end
end

_G.__RiddlerKeepLive = function(riddlerLastLive)  -- LEAKED BY SLICED | discord.gg/pubmethod
	_G.RiddlerLastLive = riddlerLastLive
	return riddlerLastLive
end

_G.__RiddlerNYTime = function()
	local now2 = os.time()
	local num = tonumber(os.date("!%Y", now2))

	local function slicedfn60(arg, arg2)
		local slicedn34 = 1
		local slicedn35 = 0

		while slicedn34 <= 31 do  -- LEAKED BY SLICED | discord.gg/pubmethod
			if tonumber(os.date("!%w", os.time({ year = num, month = arg, day = slicedn34, hour = 12 }))) == 0 then
				slicedn35 += 1
				if slicedn35 == arg2 then
					return slicedn34
				end
			end

			slicedn34 += 1
		end

		return 1
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	local now3 = os.time({ year = num, month = 3, day = slicedfn60(3, 2), hour = 7 })
	local now4 = os.time({ year = num, month = 11, day = slicedfn60(11, 1), hour = 6 })
	return now2 + (now2 >= now3 and now2 < now4 and -4 or -5) * 3600
end

_G.__RiddlerFold = function(arg)
	local tbl19 = {
		["à"] = "a",
		["á"] = "a",
		["â"] = "a",
		["ä"] = "a",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["ã"] = "a",
		["è"] = "e",
		["é"] = "e",
		["ê"] = "e",
		["ë"] = "e",
		["ì"] = "i",
		["í"] = "i",
		["î"] = "i",
		["ï"] = "i",
		["ò"] = "o",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["ó"] = "o",
		["ô"] = "o",
		["ö"] = "o",
		["õ"] = "o",
		["ù"] = "u",
		["ú"] = "u",
		["û"] = "u",
		["ü"] = "u",
		["ñ"] = "n",
		["ç"] = "c",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["À"] = "a",
		["Á"] = "a",
		["È"] = "e",
		["É"] = "e",
		["Ì"] = "i",
		["Í"] = "i",
		["Ò"] = "o",
		["Ó"] = "o",
		["Ù"] = "u",
		["Ú"] = "u",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["Ñ"] = "n",
	}

	return tostring(arg or ""):gsub("[À-ß][\u{80}-¿]", function(arg2)
		return tbl19[arg2] or ""
	end):lower()
end

_G.__RiddlerAnimalNamesCache = nil

_G.__RiddlerAnimalNames = function()
	if _G.__RiddlerAnimalNamesCache then
		return _G.__RiddlerAnimalNamesCache  -- LEAKED BY SLICED | discord.gg/pubmethod
	end
	local riddlerAnimalNamesCache = {}
	local ok, result = pcall(require, sliced86:FindFirstChild("Datas") and sliced86.Datas:FindFirstChild("Animals"))

	if ok and type(result) == "table" then
		for _, sliced99 in pairs(result) do
			if type(sliced99) == "table" and type(sliced99.DisplayName) == "string" and sliced99.DisplayName:find("%a%a%a") then
				riddlerAnimalNamesCache[#riddlerAnimalNamesCache + 1] = {
					name = sliced99.DisplayName,
					flat = " " .. _G.__RiddlerFold(sliced99.DisplayName):gsub("[^%w]+", " "):gsub("^%s+", ""):gsub("%s+$", "") .. " ",
				}  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end

		table.sort(riddlerAnimalNamesCache, function(arg, arg2)
			return #arg.flat > #arg2.flat
		end)

		if #riddlerAnimalNamesCache > 0 then
			_G.__RiddlerAnimalNamesCache = riddlerAnimalNamesCache
		end
	end

	return riddlerAnimalNamesCache  -- LEAKED BY SLICED | discord.gg/pubmethod
end

_G.__RiddlerFindAnimals = function(arg)
	local str8 = " " .. _G.__RiddlerFold(arg):gsub("[^%w]+", " ") .. " "
	local sliced99 = pairs
	local riddlerAliases = _G.__RiddlerAliases or {}

	for k, riddlerAliase in sliced99(riddlerAliases) do
		str8 = str8:gsub(" " .. k .. " ", " " .. riddlerAliase .. " ")
	end

	local tbl19 = {}
	local tbl20 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

	for _, sliced100 in ipairs(_G.__RiddlerAnimalNames()) do
		local str9 = sliced100.flat:sub(1, -2)
		local flag24 = not tbl20[sliced100.name]

		if flag24 then
			flag24 = str8:find(sliced100.flat, 1, true) or str8:find(str9 .. "s ", 1, true) or str8:find(str9 .. "es ", 1, true)
		end

		if flag24 then
			local sliced101 = false

			for _, sliced102 in ipairs(tbl19) do
				if (" " .. sliced102:lower() .. " "):find(str9, 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced101 = true
					break
				end
			end

			if not sliced101 then
				tbl20[sliced100.name] = true
				tbl19[#tbl19 + 1] = sliced100.name
			end
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	return tbl19
end

_G.__RiddlerAliases = {
	drag = "dragon cannelloni",
	drags = "dragon cannelloni",
}

_G.__RiddlerFindAnimal = function(arg)
	local str8 = " " .. _G.__RiddlerFold(arg):gsub("[^%w]+", " ") .. " "

	for k, riddlerAliase in pairs(_G.__RiddlerAliases) do
		str8 = str8:gsub(" " .. k .. " ", " " .. riddlerAliase .. " ")  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	for _, sliced99 in ipairs(_G.__RiddlerAnimalNames()) do
		local str9 = sliced99.flat:sub(1, -2)
		if str8:find(sliced99.flat, 1, true) or str8:find(str9 .. "s ", 1, true) or str8:find(str9 .. "es ", 1, true) then
			return sliced99.name
		end
	end

	return nil
end

_G.__RiddlerCodeName = function(arg)  -- LEAKED BY SLICED | discord.gg/pubmethod
	local str8 = tostring(arg or "")

	local tbl19 = {
		["à"] = "a",
		["á"] = "a",
		["â"] = "a",
		["ä"] = "a",
		["ã"] = "a",
		["è"] = "e",
		["é"] = "e",
		["ê"] = "e",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["ë"] = "e",
		["ì"] = "i",
		["í"] = "i",
		["î"] = "i",
		["ï"] = "i",
		["ò"] = "o",
		["ó"] = "o",
		["ô"] = "o",
		["ö"] = "o",
		["õ"] = "o",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["ù"] = "u",
		["ú"] = "u",
		["û"] = "u",
		["ü"] = "u",
		["ñ"] = "n",
		["ç"] = "c",
		["À"] = "A",
		["Á"] = "A",
		["È"] = "E",
		["É"] = "E",  -- LEAKED BY SLICED | discord.gg/pubmethod
		["Ì"] = "I",
		["Í"] = "I",
		["Ò"] = "O",
		["Ó"] = "O",
		["Ù"] = "U",
		["Ú"] = "U",
		["Ñ"] = "N",
	}

	return str8:gsub("[À-ß][\u{80}-¿]", function(arg2)
		return tbl19[arg2] or ""  -- LEAKED BY SLICED | discord.gg/pubmethod
	end):gsub("[^%w]", ""):upper()
end

_G.__RiddlerColours = nil
_G.__RiddlerColoursFolded = nil

_G.__RiddlerColourOf = function(arg)
	if not _G.__RiddlerColours then
		local riddlerColours = {}
		local riddlerColoursFolded = {}

		for match, match2 in ("1x1x1x1=BLACK;25=GREEN;4th bros=RED;67=CYAN;abyssaloco=PURPLE;agarrini la palini=GRAY;alessio=WHITE;anpali babel=BLACK;antonio=GREEN;appelini=BLACK;aquanaut=WHITE;aquarino=YELLOW;arcadopus=RED;arcadragon=RED;astrolero cervalero=WHITE;bacuru and egguru=RED;ballerina peppermintina=GREEN;ballerino lololo=WHITE;bambu bambu sahur=GREEN;bananito=YELLOW;baskito=BROWN;bearito cabinito=BROWN;beavo potto=ORANGE;belula beluga=WHITE;berryno=BLACK;bisonte giuppitere=BROWN;blackhole goat=BLACK;boatito auratito=BROWN;boba panda=BLACK;bombardini tortinii=YELLOW;bombardiro vaccariro=WHITE;boppin bunny=PINK;brasilini berimbini=ORANGE;brr brr patapim=GREEN;brr es teh patipum=ORANGE;brunito marsito=GREEN;bufalino boomberino=BROWN;buho de noelo=GREEN;buho de volto=GRAY;bulbito bandito traktorito=GREEN;bumbatron=YELLOW;bunito bunito spinito=PINK;bunny and eggy=WHITE;bunny bunny bunny sahur=WHITE;bunny tralala=WHITE;bunnyman=WHITE;buntteo=PINK;burguro and fryuro=ORANGE;burrito bandito=BLACK;burrito bat=BROWN;cacasito satalito=WHITE;camera ramena=GRAY;candini fluffini=CYAN;cangurato gelato=ORANGE;capi taco=BROWN;capitano americano=WHITE;capitano gullini=WHITE;capitano moby=BLACK;cappuccino clownino=WHITE;cash or card=GREEN;caylusaurus=RED;celestial pegasus=PURPLE;celularcini viciosini=BROWN;cerberus=RED;chachechi=RED;chicleteira bicicleteira=RED;chicleteira champeona=RED;chicleteira cupideira=WHITE;chicleteira noelteira=RED;chicleteira surfeiteira=RED;chicleteirina bicicleteirina=PINK;chicli chicla=YELLOW;chihuanini taconini=YELLOW;chill puppy=BLUE;chillin chili=RED;chimnino=BROWN;chimpanzini bananini=YELLOW;chipso and queso=YELLOW;chrismasmamat=RED;churrito bunnito=BROWN;cigno fulgoro=WHITE;cloverat clapat=GREEN;clovkur kurkur=GREEN;coco and mango=BROWN;cocoa assassino=BROWN;cocofanto elefanto=GRAY;cola cat=BROWN;conetto morsetto=YELLOW;cooki and milki=ORANGE;corn corn corn sahur=GREEN;crabbo limonetta=ORANGE;craburger=ORANGE;cuadramat and pakrahmatmamat=PURPLE;cupid cupid sahur=PINK;cupid hotspot=WHITE;deputy leopard=ORANGE;digi narwhal=BLUE;divino platypio=CYAN;dj panda=BLACK;dolphini jetskini=BLUE;donkeyturbo express=RED;dragon aquanini=CYAN;dragon cannelloni=YELLOW;dragon gingerini=ORANGE;dug dug dug=RED;duggy bros=RED;dul dul dul=BROWN;dumborino miracello=PINK;easter easter easter sahur=PINK;eggdin egg egg dun=YELLOW;eid eid eid sahur=YELLOW;elefanto frigo=WHITE;esok goala=WHITE;esok sekolah=BROWN;espresso signora=WHITE;eviledon=RED;examen bros=WHITE;extinct ballerina=PINK;extinct matteo=BROWN;extinct tralalero=BLUE;festive 67=GREEN;fishboard=BLUE;fishino clownino=ORANGE;flancito=YELLOW;flipa sandala=YELLOW;flippo marino=YELLOW;fortunu and cashuru=GREEN;foxini lanternini=ORANGE;fragola la la la=RED;fragrama and chocrama=WHITE;frankentteo=GREEN;frio ninja=WHITE;frullato framingo=PINK;futbolini skatini=WHITE;garama and madundung=GRAY;gattatino nyanino=GRAY;gattino hydrantino=RED;gattito tacoto=BROWN;gelatina volatina=PINK;gelato lumacho=CYAN;giftini spyderini=GREEN;ginger cisterna=BROWN;ginger gerat=ORANGE;ginger globo=BROWN;girafa celestre=GREEN;girafini raftini=YELLOW;glaciator=BLUE;globa steppa=BLUE;goat=BROWN;gobblino uniciclino=BLUE;gold and diamond=YELLOW;gold egg=YELLOW;gold elf=YELLOW;gold gold gold=BLACK;grabatron=BLUE;graipuss medussi=PURPLE;granchiello spiritell=BLUE;granny=GRAY;griffin=YELLOW;gub=BROWN;guerriro digitale=WHITE;guest 666=BLACK;gym bros=ORANGE;headless horseman=PURPLE;hippo golazo=PURPLE;hippo jacuzzo=PURPLE;ho ho ho sahur=RED;honey honey bear=YELLOW;honey honey narwhal=BLUE;hopilikalika hopilikalako=PINK;horegini boom=BLUE;hydra bunny=PINK;hydra dragon cannelloni=YELLOW;hydra serpent=GREEN;jacko jack jack=ORANGE;jackorilla=GRAY;jelly moby=RED;job job job sahur=WHITE;john doe=RED;john pork=PINK;jolly jolly sahur=BROWN;kalika bros=PINK;karker sahur=BLUE;karkerheart luvkur=RED;karkerkar kurkur=GREEN;ketchuru and musturu=RED;ketupat bros=GREEN;ketupat kepat=GREEN;koala parabala=WHITE;kraken=RED;krupuk pagi pagi=YELLOW;la anniversary grande=PINK;la breakfast combinasion=YELLOW;la casa boo=GREEN;la craft machine=PURPLE;la cucaracha=BROWN;la easter grande=WHITE;la extinct grande=WHITE;la food combinasion=YELLOW;la fuse machine=BLUE;la ginger sekolah=BROWN;la grande combinasion=ORANGE;la jolly grande=RED;la karkerkar combinasion=GREEN;la lucky grande=GREEN;la romantic grande=RED;la sahur combinasion=ORANGE;la secret combinasion=WHITE;la spooky grande=ORANGE;la summer grande=ORANGE;la supreme combinasion=ORANGE;la taco combinasion=BROWN;la vacca jacko linterino=ORANGE;la vacca lepre lepreino=BLACK;la vacca prese presente=GREEN;la vacca saturno saturnita=BROWN;las capuchinas=PINK;las sis=PINK;las tralaleritas=PINK;las vaquitas saturnitas=CYAN;lavadorito spinito=WHITE;lazy ducky=YELLOW;lemonita splashita=YELLOW;lirilì larilà=GREEN;list list list sahur=GREEN;los 25=RED;los 67=BLUE;los admins=RED;los amigos=BROWN;los bombinitos=WHITE;los bros=BLUE;los bunitos=PINK;los burritos=BLACK;los candies=RED;los chicleteiras=RED;los chihuaninis=YELLOW;los chillis=RED;los combinasionas=ORANGE;los cornis=BROWN;los crocodillitos=ORANGE;los cucarachas=BROWN;los cupids=PINK;los dragons=YELLOW;los fruits=BLACK;los gattitos=GRAY;los hackers=BLACK;los hotspotsitos=YELLOW;los jobcitos=WHITE;los jolly combinasionas=BROWN;los karkeritos=GREEN;los mariachis=CYAN;los matteos=BROWN;los mi gatitos=GRAY;los mobilis=BROWN;los nooo my hotspotsitos=BROWN;los orcalitos=WHITE;los planitos=BROWN;los primos=WHITE;los puggies=BROWN;los quesadillas=BROWN;los secret combinasionas=BROWN;los sekolahs=BROWN;los sigmas=BLACK;los spaghettis=WHITE;los spooky combinasionas=ORANGE;los spyderinis=BLACK;los sweethearts=PINK;los tacoritas=YELLOW;los tangcitos=WHITE;los tictacs=ORANGE;los tipi tacos=PINK;los tortus=PINK;los tralaleritos=BLUE;los trios=WHITE;los tungtungtungcitos=ORANGE;love love bear=RED;love love love sahur=RED;lovin rose=RED;luck luck luck sahur=GREEN;lumaca malefica=BROWN;luv luv luv=PINK;mariachi corazoni=CYAN;mastodontico telepiedone=BROWN;matteo=BROWN;meowl=BROWN;mi gatito=YELLOW;mieteteira bicicleteira=BLACK;moby bros=WHITE;money money bros=BROWN;money money man=PURPLE;money money puggy=GREEN;money money reindeer=BROWN;motorino bumbino=YELLOW;mummy ambalabu=BROWN;nacho spyder=YELLOW;nachorilla=YELLOW;naughty naughty=WHITE;noo la polizia=BLUE;noo my candy=ORANGE;noo my eggs=YELLOW;noo my examen=WHITE;noo my gold=BLACK;noo my heart=RED;noo my present=RED;noo my resume=WHITE;noobini pizzanini=YELLOW;noodle noodle poodle=WHITE;nooo my hotspot=YELLOW;nuclearo dinossauro=BROWN;octoball=BLUE;odin din din dun=ORANGE;ombrello topolino=BLUE;orcaledon=BLACK;orcalero orcala=BLACK;orcalita orcala=PINK;orchidox=PINK;pakrahmatmamat=YELLOW;pakrahmatmatina=PINK;pancake and syrup=YELLOW;panda popanda=ORANGE;pandanini frostini=WHITE;paradiso axolottino=PINK;patteo=GREEN;pelican pachetto=CYAN;perrito burrito=BROWN;peschito machito=CYAN;piccione macchina=GRAY;pineaplino=YELLOW;pirulitoita bicicleteira=BLUE;pizza and ranch=YELLOW;please my present=GREEN;pogo pogo penguin=BLACK;polaroidini=WHITE;pop pop petalini=GREEN;pop pop sahur=BROWN;popcuru and fizzuru=WHITE;pot hotspot=BROWN;pot pumpkin=YELLOW;pretzo robo=ORANGE;puffino builderino=WHITE;pumpkini spyderini=ORANGE;quackalena=YELLOW;quackini snackini=WHITE;queen bee=YELLOW;quesadilla crocodila=BROWN;quesadillo vampiro=YELLOW;rang ring bus=BLACK;ref ref ref sahur=WHITE;reindeer tralala=BROWN;reinito sleighito=BROWN;rico dinero=BROWN;robo grafito=GRAY;rocco disco=WHITE;rocketini frostini=RED;rosatops triceratino=GREEN;rosetti tualetti=WHITE;rosey and teddy=BROWN;rubiko and kubiko=WHITE;rubrikiko=RED;s'more serat=BROWN;sammyni cakini=RED;sammyni fattini=RED;sammyni spyderini=RED;sammyni truckini=RED;sand sand sand=GREEN;santa hotspot=RED;santteo=RED;scorpino coasterino=PURPLE;serafinna medusella=CYAN;signore carapace=BLUE;sir mangus=BLUE;skibidi toilet=WHITE;skull skull skull=WHITE;snailenzo=BROWN;snailo clovero=GREEN;spaghetti tualetti=WHITE;spinny hammy=WHITE;spooky and pumpky=WHITE;spyder elephant=WHITE;squalanana=YELLOW;steakini fattini=WHITE;strawberrita=RED;strawberry elephant=RED;sundrilla sundae=BROWN;sushi inu=ORANGE;svinina bombardino=PINK;swag soda=BLUE;swaggy bros=BLUE;syrup samurai=BLACK;tacorillo crocodillo=GREEN;tacorita bicicleta=YELLOW;tacoturbo tacorito=YELLOW;tang tang keletang=BROWN;tartaruga cisterna=GREEN;telemorte=BROWN;tenini ballini=GREEN;tentacolo tecnico=BLUE;tictac sahur=ORANGE;tigroligre frutonni=YELLOW;tim cheese=BLACK;tipi topi taco=PINK;tirilikalika tirilikalako=WHITE;to to to sahur=GRAY;tootini shrimpini=ORANGE;toro españolo=BLACK;torrtuginni dragonfrutini=PINK;tortuginni sandcastlini=YELLOW;tractoro dinosauro=GREEN;tralaledon=BLUE;tralalero tralala=BLUE;tralalita tralala=PINK;trenostruzzo turbo 3000=BLACK;trenostruzzo turbo 4000=WHITE;trenotubo axolotrico 9000=GRAY;trickolino=PURPLE;triplito tralaleritos=BROWN;trippi troppi troppa trippa=BROWN;tuff toucan=YELLOW;tukanno bananno=YELLOW;unclito samito=BLUE;urubini flamenguini=BLACK;vampira cappucina=WHITE;var var var=BLACK;ventoliero pavonero=CYAN;venuspino=GREEN;vulturino skeletono=WHITE;w or l=GREEN;yess my examen=WHITE;yess my resume=WHITE;yeti claus=RED;yetimatic=WHITE;zebrino pianino=WHITE;zombie tralala=GREEN;"):gmatch("([^;=]+)=([^;]+)") do
			riddlerColours[match] = match2  -- LEAKED BY SLICED | discord.gg/pubmethod
			riddlerColoursFolded[_G.__RiddlerCodeName(match):lower()] = match2
		end

		local sliced99 = _G
		_G.__RiddlerColours = riddlerColours
		sliced99.__RiddlerColoursFolded = riddlerColoursFolded
	end

	local sliced99 = _G.__RiddlerColours[tostring(arg or ""):lower()]
	if sliced99 then
		return sliced99
	end  -- LEAKED BY SLICED | discord.gg/pubmethod
	return _G.__RiddlerColoursFolded[_G.__RiddlerCodeName(arg):lower()]
end

_G.__RiddlerSubjectOf = function(arg)
	local str8 = " " .. tostring(arg or ""):lower():gsub("[^%w]+", " ") .. " "
	local riddlerFindAnimal = _G.__RiddlerFindAnimal and _G.__RiddlerFindAnimal(arg)
	if riddlerFindAnimal then
		return riddlerFindAnimal, false
	end
	local pos = str8:find(" the brainrot ", 1, true) or str8:find(" the prize ", 1, true) or str8:find(" the reward ", 1, true) or str8:find(" that brainrot ", 1, true) or str8:find(" this brainrot ", 1, true) or str8:find(" the pet ", 1, true) or str8:find(" the one ", 1, true) or str8:find(" of this brainrot ", 1, true) or str8:find(" of the pet ", 1, true) or str8:find(" that one ", 1, true) or str8:find(" its ", 1, true) or str8:find(" the animal ", 1, true)

	if not pos then  -- LEAKED BY SLICED | discord.gg/pubmethod
		for _, sliced99 in ipairs({ " the prizes ", " the loot ", " the rewards " }) do
			local pos2 = str8:find(sliced99, 1, true)

			if pos2 then
				local match = str8:sub(pos2 + #sliced99):match("^(%a+)") or ""
				if match:find("^colou?r") or match == "colour" or match == "rarity" or match == "income" or match:find("^mutation") or match:find("^exist") or match:find("^trait") or match == "Test" or match == "exist" or match == "count" then
					pos = true
					break
				end
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	if not pos then
		return nil, false
	end
	local now2 = os.time()
	local riddlerPrize = _G.__RiddlerPrize
	local riddlerSubject = _G.__RiddlerSubject
	local sliced99 = "table"
	local flag24 = type(riddlerPrize) == sliced99
	local flag25  -- LEAKED BY SLICED | discord.gg/pubmethod

	if flag24 then
		flag25 = now2 - (riddlerPrize.t or 0) > 5400
	else
		flag25 = flag24
	end

	if flag25 then
		riddlerPrize = nil
	end

	local flag26 = type(riddlerSubject) == "table"

	if flag26 then  -- LEAKED BY SLICED | discord.gg/pubmethod
		flag26 = now2 - (riddlerSubject.t or 0) > 3600
	end

	if flag26 then
		riddlerSubject = nil
	end

	if str8:find(" the prize ", 1, true) or str8:find(" the answer ", 1, true) or str8:find(" the prizes ", 1, true) or str8:find(" codes are for ", 1, true) or str8:find(" code is for ", 1, true) or str8:find(" codes for ", 1, true) or str8:find(" code for ", 1, true) or str8:find(" giving away ", 1, true) or str8:find(" of the ", 1, true) then
		riddlerPrize = riddlerPrize or riddlerSubject
	elseif riddlerPrize and riddlerSubject then
		riddlerPrize = (riddlerSubject.t or 0) >= (riddlerPrize.t or 0) and riddlerSubject or riddlerPrize
	else  -- LEAKED BY SLICED | discord.gg/pubmethod
		riddlerPrize = riddlerPrize or riddlerSubject
	end

	if riddlerPrize then
		return riddlerPrize.name, true, riddlerPrize
	end
	return nil, false
end

_G.__RiddlerCacheKey = function(arg)
	local str8 = tostring(arg or "")
	local sliced99, sliced100 = _G.__RiddlerSubjectOf(str8)  -- LEAKED BY SLICED | discord.gg/pubmethod

	if sliced100 and sliced99 then
		str8 ..= "|pin=" .. sliced99
	end

	local str9 = str8:lower()

	if str9:find("today", 1, true) or str9:find("date", 1, true) or str9:find("month", 1, true) or str9:find("year", 1, true) or str9:find("%f[%a]days?%f[%A]") or str9:find(" today ", 1, true) or str9:find("yesterday", 1, true) then
		str8 ..= "|ny=" .. os.date("!%Y-%m-%d", _G.__RiddlerNYTime())
	end

	return str8
end

_G.__RiddlerPickMemory = function(arg, arg2, arg3, arg4)  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced99 = "table"
	if type(arg2) ~= sliced99 or #arg2 == 0 then
		return {}, "none"
	end
	arg4 = arg4 or {}
	local str8 = tostring(arg or "")
	local str9 = " " .. str8:lower():gsub("[^%w']+", " "):gsub("'", "") .. " "
	local str10 = str8:lower():gsub("%s+", " ")

	local tbl19 = {
		the = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		a = 1,
		an = 1,
		["and"] = 1,
		["or"] = 1,
		of = 1,
		to = 1,
		["in"] = 1,
		on = 1,
		at = 1,
		["for"] = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		is = 1,
		are = 1,
		was = 1,
		were = 1,
		be = 1,
		been = 1,
		it = 1,
		its = 1,
		this = 1,
		that = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		these = 1,
		those = 1,
		i = 1,
		im = 1,
		me = 1,
		my = 1,
		you = 1,
		your = 1,
		he = 1,
		we = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		they = 1,
		them = 1,
		there = 1,
		here = 1,
		what = 1,
		whats = 1,
		which = 1,
		who = 1,
		whos = 1,
		when = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		where = 1,
		how = 1,
		why = 1,
		["OG"] = 1,
		does = 1,
		did = 1,
		have = 1,
		has = 1,
		had = 1,
		will = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		would = 1,
		can = 1,
		just = 1,
		like = 1,
		gonna = 1,
		about = 1,
		with = 1,
		from = 1,
		["then"] = 1,
		than = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		into = 1,
		some = 1,
		only = 1,
		also = 1,
		so = 1,
		lol = 1,
		btw = 1,
		rn = 1,
		ngl = 1,
		now = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		up = 1,
		out = 1,
		code = 1,
		codes = 1,
		riddle = 1,
		answer = 1,
		redeem = 1,
		plus = 1,
		minus = 1,
		times = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		said = 1,
		say = 1,
		says = 1,
		told = 1,
		earlier = 1,
		before = 1,
		mentioned = 1,
		remember = 1,
		today = 1,
		many = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		much = 1,
		number = 1,
		thing = 1,
		one = 1,
		guys = 1,
		everyone = 1,
		more = 1,
		all = 1,
		get = 1,
		got = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		go = 1,
		lets = 1,
		ok = 1,
		okay = 1,
		very = 1,
		really = 1,
		lowkey = 1,
		obviously = 1,
		actually = 1,
		know = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		u = 1,
		ur = 1,
	}

	local tbl20 = {
		gave = "give",
		giving = "give",
		given = "give",
		gives = "give",
		picked = "pick",
		picking = "pick",  -- LEAKED BY SLICED | discord.gg/pubmethod
		chose = "choose",
		chosen = "choose",
		spawned = "spawn",
		spawning = "spawn",
		spawns = "spawn",
		raining = "rain",
		rained = "rain",
		rains = "rain",
		favourite = "fav",
		favorite = "fav",  -- LEAKED BY SLICED | discord.gg/pubmethod
		fave = "fav",
		favs = "fav",
		multiplier = "boost",
		mult = "boost",
		boosted = "boost",
		boosting = "boost",
		cats = "cat",
		kitty = "cat",
		kitten = "cat",
		typed = "type",  -- LEAKED BY SLICED | discord.gg/pubmethod
		wrote = "write",
		written = "write",
		best = "best",
		secrets = "secret",
		ogs = "og",
		mutations = "mutation",
		mutaion = "mutation",
		exist = "exist",
		exists = "exist",
		existing = "exist",  -- LEAKED BY SLICED | discord.gg/pubmethod
		money = "cash",
		cash = "cash",
		dollars = "cash",
		coins = "cash",
		brainrots = "brainrot",
		brainrot = "brainrot",
	}

	local function slicedfn60(arg5)
		local str11 = arg5:lower():gsub("'", "")
		if tbl20[str11] then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return tbl20[str11]
		end
		local flag24 = #str11 > 5

		if flag24 then
			local sliced100 = "ing"
			flag24 = str11:sub(-3) == sliced100
		end

		if flag24 then
			str11 = str11:sub(1, -4)
		else  -- LEAKED BY SLICED | discord.gg/pubmethod
			local flag25 = #str11 > 4

			if flag25 then
				local sliced100 = "income"
				flag25 = str11:sub(-2) == sliced100
			end

			if flag25 then
				str11 = str11:sub(1, -3)
			elseif #str11 > 4 and str11:sub(-2) == "es" then
				str11 = str11:sub(1, -3)
			else  -- LEAKED BY SLICED | discord.gg/pubmethod
				local flag26 = #str11 > 3

				if flag26 then
					local sliced100 = "rarity"
					flag26 = str11:sub(-1) == sliced100
				end

				if flag26 then
					local sliced100 = "income"
					flag26 = str11:sub(-2) ~= sliced100
				end

				if flag26 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					str11 = str11:sub(1, -2)
				end
			end
		end

		return tbl20[str11] or str11
	end

	local function slicedfn61(arg5, arg6)
		local slicedn34 = #arg5
		local slicedn35 = #arg6
		if math.abs(slicedn34 - slicedn35) > 1 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return false
		end
		local slicedn36 = 1
		local slicedn37 = 1
		local slicedn38 = 0

		while slicedn36 <= slicedn34 and slicedn37 <= slicedn35 do
			if arg5:sub(slicedn36, slicedn36) == arg6:sub(slicedn37, slicedn37) then
				slicedn36 += 1
				slicedn37 += 1
				continue  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			slicedn38 += 1
			if slicedn38 > 1 then
				return false
			end

			if slicedn35 < slicedn34 then
				slicedn36 += 1
			elseif slicedn34 < slicedn35 then
				slicedn37 += 1
			else  -- LEAKED BY SLICED | discord.gg/pubmethod
				slicedn36 += 1
				slicedn37 += 1
			end
		end

		return slicedn38 + slicedn34 - slicedn36 + 1 + slicedn35 - slicedn37 + 1 <= 1
	end

	local function slicedfn62(arg5, arg6)
		if arg5 == arg6 then
			return true
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if #arg5 >= 4 and #arg6 >= 4 and (arg5:sub(1, #arg6) == arg6 or arg6:sub(1, #arg5) == arg5) then
			return true
		end

		if #arg5 >= 5 and #arg6 >= 5 and slicedfn61(arg5, arg6) then
			return true
		end
		return false
	end

	local function slicedfn63(arg5)
		local tbl21 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
		local sliced100 = " "
		local sliced101 = " "

		for match in (sliced100 .. arg5:lower():gsub("[^%w']+", " "):gsub("'", "") .. sliced101):gmatch("%a+") do
			if #match >= 3 and not tbl19[match] then
				tbl21[#tbl21 + 1] = slicedfn60(match)
			end
		end

		return tbl21
	end

	local tbl21 = {  -- LEAKED BY SLICED | discord.gg/pubmethod
		one = 1,
		two = 2,
		three = 3,
		four = 4,
		five = 5,
		six = 6,
		seven = 7,
		eight = 8,
		nine = 9,
		ten = 10,  -- LEAKED BY SLICED | discord.gg/pubmethod
		eleven = 11,
		twelve = 12,
		thirteen = 13,
		fourteen = 14,
		fifteen = 15,
		sixteen = 16,
		seventeen = 17,
		eighteen = 18,
		nineteen = 19,
		twenty = 20,  -- LEAKED BY SLICED | discord.gg/pubmethod
		thirty = 30,
		forty = 40,
		fifty = 50,
		sixty = 60,
		seventy = 70,
		eighty = 80,
		ninety = 90,
		hundred = 100,
		thousand = 1000,
		million = 1000000,  -- LEAKED BY SLICED | discord.gg/pubmethod
	}

	local tbl22 = {
		min = 1,
		mins = 1,
		minute = 1,
		minutes = 1,
		sec = 1,
		secs = 1,
		second = 1,
		seconds = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		hour = 1,
		hours = 1,
		hr = 1,
		hrs = 1,
		h = 1,
		m = 1,
		s = 1,
		pm = 1,
		am = 1,
		x = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
	}

	local function slicedfn64(arg5)
		local tbl23 = {}

		for match in arg5:lower():gmatch("[%w']+") do
			tbl23[#tbl23 + 1] = match:gsub("'", "")
		end

		local tbl24 = {}
		local sliced100 = 1

		while sliced100 <= #tbl23 do
			local sliced101 = tbl23[sliced100]  -- LEAKED BY SLICED | discord.gg/pubmethod
			local match, sliced102, sliced103 = sliced101:match("^(%a*)(%d+)(%a*)$")

			if sliced102 then
				local str11 = tbl23[sliced100 + 1] or ""
				local str12 = tbl23[sliced100 + 2] or ""
				local tbl25 = { value = sliced102, unit = "", kind = "count" }

				if match == "times" or sliced103 == "x" or str11 == "x" then
					tbl25.kind = "mult"
				elseif sliced103 == "m" or sliced103 == "k" or sliced103 == "b" or sliced103 == "t" then
					tbl25.kind = "money"
					tbl25.unit = slicedfn60(str11)  -- LEAKED BY SLICED | discord.gg/pubmethod
				elseif sliced103 ~= "" and tbl22[sliced103] then
					tbl25.kind = "add"
				elseif sliced103 ~= "" then
					tbl25.unit = slicedfn60(sliced103)
				elseif tbl22[str11] then
					tbl25.kind = "time"
				elseif (str11 == "more" or str11 == "extra") and tbl22[str12] then
					tbl25.kind = "add"
				elseif str11 == "soon" or str11 == "upcoming" then
					tbl25.kind = "soon"  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl25.unit = slicedfn60(str12)
				else
					tbl25.unit = slicedfn60(str11)
				end

				tbl24[#tbl24 + 1] = tbl25
				sliced100 += 1
			elseif tbl21[sliced101] then
				local sliced104 = 0
				local slicedn34 = 0

				while tbl23[sliced100] and (tbl21[tbl23[sliced100]] or tbl23[sliced100] == "and") do  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced105 = tbl21[tbl23[sliced100]]

					if sliced105 then
						if sliced105 == 100 then
							slicedn34 = (slicedn34 == 0 and 1 or slicedn34) * 100
						elseif sliced105 >= 1000 then
							sliced104 += (slicedn34 == 0 and 1 or slicedn34) * sliced105
							slicedn34 = 0
						else
							slicedn34 += sliced105
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					sliced100 += 1
				end

				local slicedn35 = sliced104 + slicedn34

				if 0 < slicedn35 then
					tbl24[#tbl24 + 1] = { value = tostring(slicedn35), unit = slicedfn60(tbl23[sliced100] or ""), kind = "count" }
				end
			else
				sliced100 += 1
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		return tbl24
	end

	local flag24 = false

	for _, sliced100 in ipairs({
		" i said ",
		" he said ",
		" you said ",
		" said ",
		" i say ",  -- LEAKED BY SLICED | discord.gg/pubmethod
		" did i say ",
		" earlier ",
		" before ",
		" earlier said ",
		" that prize ",
		" mentioned ",
		" i mentioned ",
		" told ",
		" remember ",
		" last message ",  -- LEAKED BY SLICED | discord.gg/pubmethod
		" announced ",
		" the one i ",
		" that one ",
		" that brainrot ",
		" the prize ",
		" the reward ",
		" that brainrot ",
		" of that ",
		" did i ",
		" i gave ",  -- LEAKED BY SLICED | discord.gg/pubmethod
		" i give ",
		" i spawned ",
		" i spawn ",
		" i picked ",
		" the color ",
		" i was ",
		" i typed ",
		" i type ",
		" just type",
		" i wrote ",  -- LEAKED BY SLICED | discord.gg/pubmethod
		" talking about ",
		" stated ",
		" of the reward ",
		" i did ",
		" i just ",
		" last thing ",
	}) do
		if str9:find(sliced100, 1, true) then
			flag24 = true
			break  -- LEAKED BY SLICED | discord.gg/pubmethod
		end
	end

	local pos = str9:find(" last message ", 1, true) or str9:find(" just type", 1, true) or str9:find(" just said ", 1, true) or str9:find(" just say ", 1, true) or str9:find(" just wrote ", 1, true) or str9:find(" last thing ", 1, true)
	local pos2 = str9:find(" the prize ", 1, true) or str9:find(" the reward ", 1, true) or str9:find(" codes are for ", 1, true) or str9:find(" code is for ", 1, true) or str9:find(" codes for ", 1, true) or str9:find("prize", 1, true) or str9:find(" prize ", 1, true)
	local flag25 = str9:find(" per ", 1, true) ~= nil
	local flag26 = str9:find(" og ", 1, true) ~= nil
	local pos3 = str9:find(" how many ", 1, true) or str9:find(" how much ", 1, true) or str9:find(" how old ", 1, true) or str9:find(" how long ", 1, true) or str9:find(" amount ", 1, true)
	local tbl23 = {}
	local tbl24 = {}
	local sliced100 = ipairs  -- LEAKED BY SLICED | discord.gg/pubmethod
	local findAnimals = arg4.findAnimals and arg4.findAnimals(str8) or {}

	for _, findAnimal in sliced100(findAnimals) do
		tbl23[findAnimal] = true
		tbl24[#tbl24 + 1] = findAnimal
	end

	if arg4.subjectOf then
		local sliced101, sliced102 = arg4.subjectOf(str8)

		if sliced101 and sliced102 then
			tbl23[sliced101] = true
			tbl24[#tbl24 + 1] = sliced101  -- LEAKED BY SLICED | discord.gg/pubmethod
		end
	end

	local sliced101 = slicedfn63(str8)
	local tbl25 = {}

	for _, sliced102 in ipairs(tbl24) do
		local sliced103 = ipairs
		local sliced104 = slicedfn63(sliced102)

		for _, sliced105 in sliced103(sliced104) do
			tbl25[sliced105] = true
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	local tbl26 = {}

	for _, sliced102 in ipairs(sliced101) do
		if not tbl25[sliced102] then
			tbl26[#tbl26 + 1] = sliced102
		end
	end

	local flag27 = (str9:find(" mythic ", 1, true) or str9:find(" secret ", 1, true) or str9:find(" og ", 1, true)) and #tbl24 == 0
	local match = str9:match(" how many (%a+) ") or str9:match(" number of (%a+) ") or str9:match(" amount of (%a+) ") or str9:match(" how much (%a+) ")
	local flag28 = match and not tbl19[match] and slicedfn60(match) or nil  -- LEAKED BY SLICED | discord.gg/pubmethod
	local tbl27 = {}

	for match2, match22 in str9:gmatch("(%a*) ?(%d+)") do
		if match2 ~= "plus" and match2 ~= "minus" and match2 ~= "times" and match2 ~= "x" and match2 ~= "divided" and match2 ~= "over" then
			tbl27[match22] = true
		end
	end

	local tbl28 = {}

	for match2 in str9:gmatch(" my (%a+)") do
		if not tbl19[match2] then
			tbl28[#tbl28 + 1] = slicedfn60(match2)  -- LEAKED BY SLICED | discord.gg/pubmethod
		end
	end

	local pos4 = str9:find(" minute", 1, true) or str9:find(" second", 1, true) or str9:find(" hour", 1, true)
	local pos5 = str9:find(" luck ", 1, true) or str9:find(" boost", 1, true) or str9:find(" multiplier", 1, true) or str9:find(" x ", 1, true)

	if not (#tbl24 > 0 and not flag24 and not pos2) then
		local function slicedfn65(arg5)
			local str11 = arg5:lower()
			return str11:find(" pet", 1, true) or str11:find(" egg", 1, true) or str11:find("^egg")
		end

		local riddlerPickIndex = _G.__RiddlerPickIndex  -- LEAKED BY SLICED | discord.gg/pubmethod

		if arg4.names then
			local sliced102 = arg4.names()

			if not riddlerPickIndex or riddlerPickIndex.n ~= #sliced102 then
				riddlerPickIndex = { n = #sliced102, byKey = {} }

				for _, sliced103 in ipairs(sliced102) do
					if not slicedfn65(sliced103) then
						for match2 in sliced103:lower():gmatch("%a+") do
							if #match2 >= 5 then
								local str11 = match2:sub(1, 3)
								riddlerPickIndex.byKey[str11] = riddlerPickIndex.byKey[str11] or {}  -- LEAKED BY SLICED | discord.gg/pubmethod
								table.insert(riddlerPickIndex.byKey[str11], { tok = match2, name = sliced103 })
							end
						end
					end
				end

				_G.__RiddlerPickIndex = riddlerPickIndex
			end
		end

		local function slicedfn66(arg5)
			local tbl29 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced102 = ipairs
			local findAnimals2 = arg4.findAnimals and arg4.findAnimals(arg5) or {}

			for _, sliced103 in sliced102(findAnimals2) do
				local flag29 = not slicedfn65(sliced103)
				local pos6

				if flag29 then
					pos6 = sliced103 ~= sliced103:upper() or arg5:find(sliced103, 1, true)
				else
					pos6 = flag29
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if pos6 then
					tbl29[#tbl29 + 1] = sliced103
				end
			end

			if #tbl29 > 0 or not riddlerPickIndex then
				return tbl29
			end
			local tbl30 = {}

			for match2 in arg5:lower():gmatch("%a+") do
				if 6 <= #match2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced103 = ipairs
					local tbl31 = riddlerPickIndex.byKey[match2:sub(1, 3)] or {}

					for _, sliced104 in sliced103(tbl31) do
						if sliced104.tok == match2 or sliced104.tok:sub(1, #match2) == match2 and #match2 >= 0.7 * #sliced104.tok then
							tbl30[sliced104.name] = tbl30[sliced104.name] or {}
							tbl30[sliced104.name][sliced104.tok] = true
						elseif slicedfn61(match2, sliced104.tok) then
							tbl30[sliced104.name] = tbl30[sliced104.name] or {}
							tbl30[sliced104.name][sliced104.tok] = "typo"
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end
			end

			local tbl31 = {}

			for k, sliced103 in pairs(tbl30) do
				local sliced104 = 0
				local sliced105 = 0
				local slicedn34 = 0

				for match2 in k:lower():gmatch("%a+") do
					if #match2 >= 5 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						sliced104 += 1

						if sliced103[match2] then
							sliced105 += 1

							if sliced103[match2] == true then
								slicedn34 += 1
							end
						end
					end
				end

				if sliced104 > 0 and sliced105 == sliced104 and slicedn34 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl31[#tbl31 + 1] = k
				end
			end

			return tbl31
		end

		local tbl29 = {
			common = 1,
			rare = 1,
			epic = 1,
			legendary = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
			mythic = 1,
			secret = 1,
			og = 1,
			god = 1,
			admin = 1,
		}

		local function slicedfn67(arg5)
			return (arg5:find(" for ", 1, true) or arg5:find(":", 1, true)) and (arg5:find("code", 1, true) or arg5:find("riddle", 1, true)) or arg5:find(" for ", 1, true) or arg5:find("reward", 1, true) or arg5:find("riddle", 1, true) or arg5:find("code", 1, true)
		end

		local tbl30 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
		local tbl31 = {}

		for _, sliced102 in ipairs(arg2) do
			local flag29 = type(sliced102) == "table"

			if flag29 then
				local sliced103 = "string"
				flag29 = type(sliced102.text) == sliced103
			end

			if flag29 then
				flag29 = arg3 - (sliced102.t or 0) <= 3600
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			if flag29 then
				tbl31[#tbl31 + 1] = sliced102
			end
		end

		for i, sliced102 in ipairs(tbl31) do
			sliced102.__k = i
		end

		table.sort(tbl31, function(arg5, arg6)
			if (arg5.t or 0) ~= (arg6.t or 0) then
				return (arg5.t or 0) < (arg6.t or 0)  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
			return arg5.__k < arg6.__k
		end)

		local tbl32 = {
			gg = 1,
			lol = 1,
			ok = 1,
			okay = 1,
			brb = 1,
			back = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
			lmao = 1,
			xd = 1,
			nice = 1,
			w = 1,
			l = 1,
			yes = 1,
			no = 1,
		}

		local slicedn34 = 1

		while slicedn34 <= #tbl31 do  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced102 = tbl31[slicedn34]
			local text = sliced102.text
			local t = sliced102.t
			local str11 = sliced102.text:lower()

			if str11:find("%.%.%.%s*$") or str11:find(":%s*$") or str11:find("%sis%s*$") or str11:find("?%s*$") then
				for i = slicedn34 + 1, math.min(slicedn34 + 3, #tbl31) do
					local sliced103 = tbl31[i]

					if not ((sliced103.t or 0) - (sliced102.t or 0) > 90) then
						local sliced104 = 0

						for match2 in sliced103.text:gmatch("[%w']+") do  -- LEAKED BY SLICED | discord.gg/pubmethod
							sliced104 += 1
						end

						if not (sliced104 > 3) then
							if not tbl32[sliced103.text:lower():match("^%s*(%a+)%s*$") or ""] then
								text = sliced102.text .. " " .. sliced103.text
								t = sliced103.t
								sliced103.__merged = true
								break
							else
								continue  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end
					end

					break
				end
			end

			if not sliced102.__merged then
				tbl30[#tbl30 + 1] = { text = text, t = t }
			end

			slicedn34 += 1  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		local tbl33 = {}
		local pos6 = str9:find(" the reward ", 1, true) or str9:find(" the reward ", 1, true)
		local pos7 = str9:find(" codes are for ", 1, true) or str9:find(" code is for ", 1, true) or str9:find(" codes for ", 1, true) or str9:find(" code for ", 1, true)
		local flag29 = false
		local sliced102 = nil

		for i = #tbl30, 1, -1 do
			local sliced103 = tbl30[i]
			local sliced104 = " "
			local str11 = " " .. sliced103.text:lower():gsub("[^%w'?]+", " "):gsub("'", "") .. sliced104  -- LEAKED BY SLICED | discord.gg/pubmethod

			if sliced103.text:lower():gsub("%s+", " ") ~= str10 then
				local sliced105 = slicedfn66(sliced103.text)
				local sliced106 = slicedfn64(sliced103.text)
				local sliced107 = slicedfn63(sliced103.text)
				local sliced108 = slicedfn67(str11)
				local pos8 = sliced103.text:find("?", 1, true)
				local pos9

				if pos8 then
					local sliced109 = 0
					pos9 = #slicedfn63(sliced103.text:sub(pos8 + 1)) > sliced109 or sliced103.text:sub(pos8 + 1):find("%d")  -- LEAKED BY SLICED | discord.gg/pubmethod
				else
					pos9 = pos8
				end

				local match2 = str11:match("^%s*(%a+)")
				local flag30 = pos8 and not pos9

				if not flag30 then
					flag30 = (match2 == "what" or match2 == "whats" or match2 == "what" or match2 == "which" or match2 == "who" or match2 == "whos" or match2 == "when" or match2 == "where") and not pos8
				end

				local flag31 = (arg4.classify and arg4.classify(sliced103.text) or nil) == "riddle" and str11:find(" code", 1, true) ~= nil and not sliced108
				local tbl34 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

				for _, sliced109 in ipairs(sliced106) do
					local flag32 = sliced109.kind == "count" or sliced109.kind == "money" or sliced109.kind == "add" and pos4
					local flag33

					if flag32 then
						flag33 = flag32
					else
						flag33 = sliced109.kind == "mult" and pos5
					end

					flag33 = flag33 or sliced109.kind == "soon" and flag28 and slicedfn62(sliced109.unit, flag28)

					if flag33 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl34[#tbl34 + 1] = sliced109
					end
				end

				local flag32 = #sliced107 <= 1 and #sliced105 == 0 and #tbl34 == 0
				local flag33 = not flag31

				if flag33 then
					flag33 = not (flag30 and not sliced108)
				end

				if flag33 then
					local slicedn35 = 0  -- LEAKED BY SLICED | discord.gg/pubmethod
					local flag34 = false

					for _, sliced109 in ipairs(sliced105) do
						if tbl23[sliced109] then
							slicedn35 += 10
							flag34 = true
						end
					end

					if #tbl24 > 0 and not flag34 and not pos2 then
						slicedn35 = -1
					else  -- LEAKED BY SLICED | discord.gg/pubmethod
						local tbl35 = {}

						for _, sliced109 in ipairs(tbl26) do
							for _, sliced110 in ipairs(sliced107) do
								if not tbl35[sliced109] and slicedfn62(sliced109, sliced110) then
									slicedn35 += sliced109 == "brainrot" and 1 or 3
									tbl35[sliced109] = true
									break
								end
							end
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						for i2 = 1, #tbl26 - 1 do
							local flag35 = false

							for i3 = 1, #sliced107 - 1 do
								local sliced109 = slicedfn62(tbl26[i2], sliced107[i3]) and slicedfn62(tbl26[i2 + 1], sliced107[i3 + 1])
								local sliced110

								if sliced109 then
									sliced110 = sliced109
								else
									sliced110 = slicedfn62(tbl26[i2], sliced107[i3 + 1]) and slicedfn62(tbl26[i2 + 1], sliced107[i3])
								end  -- LEAKED BY SLICED | discord.gg/pubmethod

								if sliced110 then
									flag35 = true
									break
								end
							end

							if flag35 then
								slicedn35 += 3
							end
						end

						for _, sliced109 in ipairs(tbl26) do  -- LEAKED BY SLICED | discord.gg/pubmethod
							if str11:find(" the " .. sliced109, 1, true) or str11:find(" a " .. sliced109, 1, true) then
								slicedn35 += 2
								break
							end
						end

						for _, sliced109 in ipairs(tbl28) do
							for match3 in str11:gmatch(" my (%a+)") do
								if slicedfn62(slicedfn60(match3), sliced109) then
									slicedn35 += 4
									break  -- LEAKED BY SLICED | discord.gg/pubmethod
								end
							end
						end

						if flag25 and (str11:find(" im %d+", 1) or str11:find(" i am %d+", 1) or str11:find(" %d+ years", 1) or str11:find(" turn%a* %d+", 1)) then
							slicedn35 += 8
						end

						if flag26 then
							for match3 in str11:gmatch("%a+") do
								if tbl29[match3] then
									slicedn35 += 5  -- LEAKED BY SLICED | discord.gg/pubmethod
									break
								end
							end
						end

						if flag28 then
							for _, sliced109 in ipairs(tbl34) do
								if sliced109.unit ~= "" and slicedfn62(sliced109.unit, flag28) then
									slicedn35 += 6
									break
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							local exitTo = nil

							for _, sliced109 in ipairs(tbl24) do
								if sliced109:lower():find(flag28, 1, true) then
									exitTo = 1
									break
								end
							end

							if exitTo == 1 then
								for _, sliced109 in ipairs(tbl34) do  -- LEAKED BY SLICED | discord.gg/pubmethod
									if sliced109.unit ~= "" then
										slicedn35 += 4
										break
									end
								end
							end
						end

						for _, sliced109 in ipairs(sliced106) do
							if tbl27[sliced109.value] then
								slicedn35 += 8  -- LEAKED BY SLICED | discord.gg/pubmethod
								break
							end
						end

						if pos3 and #tbl34 > 0 then
							slicedn35 += 2
						end

						if pos2 and sliced108 and #tbl24 == 0 then
							slicedn35 += 5

							if str11:find(" prize", 1, true) or str11:find(" reward", 1, true) then
								slicedn35 += 8  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							if pos7 and str11:find("code", 1, true) and str11:find("is", 1, true) then
								slicedn35 += 4
							end

							if pos6 and not flag29 then
								slicedn35 += 4
								flag29 = true
							end
						end

						if flag27 and #sliced105 > 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
							slicedn35 += 5
						end
					end

					local slicedn36 = arg3 - (sliced103.t or arg3)

					if slicedn35 >= 0 then
						tbl33[#tbl33 + 1] = {
							e = sliced103,
							score = slicedn35,
							age = slicedn36,
							prize = sliced108,  -- LEAKED BY SLICED | discord.gg/pubmethod
							names = sliced105,
							realNums = tbl34,
							fact = (#sliced105 > 0 or #tbl34 > 0 or #sliced107 >= 2) and not flag32,
						}

						if pos and not flag32 and not sliced102 then
							sliced102 = tbl33[#tbl33]
						end
					end
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if sliced102 then
			local sliced103 = 0

			sliced102.score = sliced102.score + 6
		end

		local function slicedfn68(arg5)
			return {
				when = arg5.age < 90 and "just now" or arg5.age < 180 and "a while ago" or "earlier this event",
				text = arg5.e.text,
				t = arg5.e.t,  -- LEAKED BY SLICED | discord.gg/pubmethod
			}
		end

		table.sort(tbl33, function(arg5, arg6)
			if arg5.score ~= arg6.score then
				return arg5.score > arg6.score
			end
			return arg5.age < arg6.age
		end)

		local slicedn35 = flag24 and 3 or 5
		local tbl34 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
		local score = tbl33[1] and tbl33[1].score or 0
		local sliced103 = false

		for _, sliced104 in ipairs(tbl33) do
			if not (sliced104.score < slicedn35 or sliced104.score < score * 0.9) then
				if not (pos2 and sliced104.prize and sliced103) then
					tbl34[#tbl34 + 1] = slicedfn68(sliced104)

					if pos2 and sliced104.prize then
						sliced103 = true
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if not (#tbl34 >= 3) then
					continue
				end
			end

			break
		end

		local str11 = "relevant"

		if #tbl34 == 0 then
			if not flag24 then
				return {}, "none"  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			if pos3 then
				local sliced104 = nil

				for _, sliced105 in ipairs(tbl33) do
					if #sliced105.realNums > 0 and (not sliced104 or sliced105.age < sliced104.age) then
						sliced104 = sliced105
					end
				end

				if sliced104 then
					tbl34[1] = slicedfn68(sliced104)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end

			if #tbl34 == 0 then
				local tbl35 = {}

				for _, sliced104 in ipairs(tbl33) do
					if sliced104.fact then
						tbl35[#tbl35 + 1] = sliced104
					end
				end

				table.sort(tbl35, function(arg5, arg6)  -- LEAKED BY SLICED | discord.gg/pubmethod
					return arg5.age < arg6.age
				end)

				for i = 1, math.min(3, #tbl35) do
					tbl34[#tbl34 + 1] = slicedfn68(tbl35[i])
				end
			end

			str11 = "fallback"

			if #tbl34 == 0 then
				str11 = "none"
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		table.sort(tbl34, function(arg5, arg6)
			return (arg5.t or 0) < (arg6.t or 0)
		end)

		return tbl34, str11
	end

	return {}, "specific"
end

_G.__RiddlerResolvePrizeParts = function(arg)
	local str8 = tostring(arg or ""):lower():gsub("^%s*the code is%s*", ""):gsub("^%s*code is%s*", ""):gsub("^%s*the code will be%s*", "")  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced99 = _G.__RiddlerSubjectOf(str8)
	_G.RiddlerLastPrizeDbg = "subject=" .. tostring(sliced99)
	if not sliced99 then
		return nil
	end

	if #_G.__RiddlerFindAnimals(str8) > 1 then
		_G.RiddlerLastPrizeDbg = "two names"
		return nil
	end
	local pos = str8:find(",", 1, true) or str8:find(" and ", 1, true) or str8:find(" plus ", 1, true) or str8:find("+", 1, true)  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced100 = " "
	local str9 = " " .. str8:gsub("[^%w]+", " ") .. sliced100
	local flag24 = (str9:find(" how many ", 1, true) or str9:find(" how much ", 1, true)) and not _G.__RiddlerFindAnimal(str8)
	if not (pos or flag24) then
		_G.RiddlerLastPrizeDbg = "not a list"
		return nil
	end
	local tbl19 = {}

	for match in (str8 .. ","):gmatch("(.-)[,+]") do
		for match2 in (match .. " and "):gmatch("(.-)%s+and%s+") do  -- LEAKED BY SLICED | discord.gg/pubmethod
			for match3 in (match2 .. " plus "):gmatch("(.-)%s+plus%s+") do
				local str10 = match3:gsub("^%s+", ""):gsub("%s+$", "")

				if str10 ~= "" then
					tbl19[#tbl19 + 1] = str10
				end
			end
		end
	end

	if #tbl19 < 1 or #tbl19 < 2 and not flag24 then
		_G.RiddlerLastPrizeDbg = "parts=" .. #tbl19  -- LEAKED BY SLICED | discord.gg/pubmethod
		return nil
	end
	local sliced101 = nil

	pcall(function()
		for _, sliced102 in pairs(require(sliced86.Datas.Animals)) do
			if type(sliced102) == "table" and sliced102.DisplayName == sliced99 then
				sliced101 = sliced102
				break
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end)

	local sliced102 = _G.__RiddlerNYTime()
	local sliced103 = _G.__RiddlerCodeName(sliced99)
	local tbl20 = {}
	local tbl21 = {}

	for match in _G.__RiddlerFold(sliced99):gmatch("%a+") do
		tbl21[match] = true
	end

	local tbl22 = {
		the = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		of = 1,
		a = 1,
		an = 1,
		is = 1,
		it = 1,
		its = 1,
		this = 1,
		that = 1,
		one = 1,
		brainrot = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		brainrots = 1,
		prize = 1,
		reward = 1,
		pet = 1,
		code = 1,
		what = 1,
		whats = 1,
		["over"] = 1,
		["in"] = 1,
		caps = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		all = 1,
		colour = 1,
		color = 1,
		colours = 1,
		colors = 1,
		rarity = 1,
		income = 1,
		name = 1,
		exist = 1,
		exists = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		count = 1,
		how = 1,
		many = 1,
		much = 1,
		number = 1,
		per = 1,
		second = 1,
		make = 1,
		makes = 1,
		earn = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		earns = 1,
		generation = 1,
		s = 1,
		plus = 1,
		called = 1,
		does = 1,
		have = 1,
		has = 1,
		his = 1,
		her = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
		their = 1,
		main = 1,
		body = 1,
	}

	local function slicedfn60(arg2)
		for match in arg2:gmatch("%a+") do
			if not tbl22[match] and not tbl21[match] then
				return false
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		return true
	end

	local flag25 = nil

	for _, sliced104 in ipairs(tbl19) do
		local str10 = " " .. _G.__RiddlerFold(sliced104):gsub("[^%w]+", " ") .. " "
		local str11 = nil

		if str10:find(" sammy ", 1, true) then
			str11 = "SAMMY"
		elseif str10:find(" my age ", 1, true) then
			str11 = "AGE"  -- LEAKED BY SLICED | discord.gg/pubmethod
		elseif str10:find(" my cat", 1, true) then
			str11 = "NOVA"
		elseif str10:find(" my favou?rite colou?r", 1) or str10:find(" my fav colou?r", 1) then
			str11 = "BLUE"
		elseif str10:find(" colou?r", 1) then
			if slicedfn60(str10) then
				str11 = _G.__RiddlerColourOf(sliced99)
			else
				local tbl23 = {
					grass = "GREEN",  -- LEAKED BY SLICED | discord.gg/pubmethod
					leaves = "GREEN",
					leaf = "GREEN",
					trees = "GREEN",
					tree = "GREEN",
					frog = "GREEN",
					sky = "BLUE",
					ocean = "BLUE",
					sea = "BLUE",
					water = "BLUE",
					sun = "YELLOW",  -- LEAKED BY SLICED | discord.gg/pubmethod
					banana = "YELLOW",
					bananas = "YELLOW",
					lemon = "YELLOW",
					cheese = "YELLOW",
					snow = "WHITE",
					clouds = "WHITE",
					cloud = "WHITE",
					milk = "WHITE",
					paper = "WHITE",
					blood = "RED",  -- LEAKED BY SLICED | discord.gg/pubmethod
					fire = "RED",
					tomato = "RED",
					strawberry = "RED",
					apple = "RED",
					rose = "RED",
					night = "BLACK",
					coal = "BLACK",
					orange = "ORANGE",
					oranges = "ORANGE",
					carrot = "ORANGE",  -- LEAKED BY SLICED | discord.gg/pubmethod
					pumpkin = "ORANGE",
					chocolate = "BROWN",
					dirt = "BROWN",
					mud = "BROWN",
					wood = "BROWN",
					pig = "PINK",
					flamingo = "PINK",
					grape = "PURPLE",
					grapes = "PURPLE",
					lavender = "PURPLE",  -- LEAKED BY SLICED | discord.gg/pubmethod
				}

				for match in str10:gmatch("%a+") do
					if tbl23[match] then
						str11 = tbl23[match]
						break
					end
				end

				if not str11 then
					return nil
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		elseif str10:find(" rarity ", 1, true) then
			if not slicedfn60(str10) then
				return nil
			end
			local str12

			if sliced101 then
				str12 = tostring(sliced101.Rarity):gsub("[^%w]", ""):upper()
			else
				str12 = sliced101  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			str11 = str12 or nil
		elseif str10:find(" date ", 1, true) or str10:find(" day ", 1, true) then
			str11 = tostring(tonumber(os.date("!%d", sliced102)))
		elseif str10:find(" month ", 1, true) then
			str11 = os.date("!%B", sliced102):upper()
		elseif str10:find(" year ", 1, true) then
			str11 = os.date("!%Y", sliced102)
		elseif str10:find(" income ", 1, true) or str10:find(" per second ", 1, true) or str10:find(" make", 1, true) or str10:find(" earn", 1, true) then
			if not slicedfn60(str10) then  -- LEAKED BY SLICED | discord.gg/pubmethod
				return nil
			end
			str11 = sliced101 and sliced101.Generation and ("%d"):format(sliced101.Generation) or nil
		else
			local pos2 = str10:find(" exist", 1) or str10:find(" count", 1, true) or str10:find(" how many ", 1, true)

			if pos2 then
				local function slicedfn61()
					local ok, result = pcall(_G.__RiddlerExistCounts)
					if not (ok and type(result) == "table") then
						return false  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					for _, sliced105 in ipairs(result) do
						if sliced105.name == sliced99 and type(sliced105.muts) == "table" then
							for k, mut in pairs(sliced105.muts) do
								local str12 = tostring(k):lower()
								if str12 ~= "its" and str10:find(" " .. str12 .. " ", 1, true) and type(mut) == "number" then
									str11 = tostring(mut)
									return true
								end
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					return false
				end

				pos2 = slicedfn61()
			end

			if not pos2 then
				if str10:find(" how many ", 1, true) or str10:find(" how much ", 1, true) or str10:find(" how many ", 1) or str10:find(" the number ", 1, true) then
					local riddlerSubject = _G.__RiddlerSubject
					local match = type(riddlerSubject) == "table" and riddlerSubject.name == sliced99 and not riddlerSubject.prize and tostring(riddlerSubject.text):match("(%d[%d,]*)") or nil  -- LEAKED BY SLICED | discord.gg/pubmethod

					if match then
						str11 = match:gsub(",", "")
					else
						local ok, result = pcall(_G.__RiddlerExistCounts)

						if ok and type(result) == "table" then
							for _, sliced105 in ipairs(result) do
								if sliced105.name == sliced99 then
									str11 = tostring(sliced105.n)
									break
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end
					end
				elseif str10:find(" name ", 1, true) or str10:find(" called ", 1, true) then
					if not slicedfn60(str10) then
						return nil
					end
					str11 = sliced103
				else
					local pos3 = str10:find(" the brainrot ", 1, true) or str10:find(" the reward ", 1, true) or str10:find(" it ", 1, true) or str10:find(" that one ", 1, true)  -- LEAKED BY SLICED | discord.gg/pubmethod

					if pos3 then
						local function slicedfn61()
							local tbl23 = {
								what = 1,
								is = 1,
								im = 1,
								i = 1,
								am = 1,
								doing = 1,
								the = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
								code = 1,
								codes = 1,
								["for"] = 1,
								of = 1,
								it = 1,
								its = 1,
								this = 1,
								that = 1,
								he = 1,
								his = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
								one = 1,
								prize = 1,
								brainrot = 1,
								giving = 1,
								away = 1,
								which = 1,
								a = 1,
								an = 1,
								gonna = 1,
								be = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
								are = 1,
								we = 1,
								you = 1,
								u = 1,
								ur = 1,
								my = 1,
								to = 1,
							}

							for match in str10:gmatch("%a+") do
								if not tbl23[match] then  -- LEAKED BY SLICED | discord.gg/pubmethod
									return false
								end
							end

							return true
						end

						pos3 = slicedfn61()
					end

					if pos3 then
						str11 = sliced103
					elseif str10:match("^%s*(%d+)%s*$") then  -- LEAKED BY SLICED | discord.gg/pubmethod
						str11 = str10:match("(%d+)")
					end
				end
			end
		end

		if not str11 and str10:find(" colou?r", 1) and not flag25 then
			str11 = "[COLOUR]"
			flag25 = true
		end

		if not str11 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			_G.RiddlerLastPrizeDbg = "unresolved part: " .. sliced104
			_G.__RiddlerPrizeTemplate = nil
			return nil
		end

		tbl20[#tbl20 + 1] = str11
	end

	if flag25 then
		_G.__RiddlerPrizeTemplate = { name = sliced99, code = table.concat(tbl20), t = os.time(), riddle = arg }
		_G.RiddlerLastPrizeDbg = "colour gap: " .. table.concat(tbl20)
		return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	_G.__RiddlerPrizeTemplate = nil
	local str10 = table.concat(tbl20)
	_G.RiddlerLastPrizeParts = ("%s -> %s"):format(arg, str10)
	return str10
end

_G.__RiddlerModelColour = function(arg)
	local function slicedfn60(arg2)
		local sliced99, sliced100, sliced101 = arg2:ToHSV()
		if sliced101 < 0.16 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return "black"
		end

		if sliced100 < 0.18 then
			return sliced101 > 0.8 and "white" or "gray"
		end
		local slicedn34 = sliced99 * 360
		if slicedn34 < 15 or slicedn34 >= 345 then
			return "red"
		end

		if slicedn34 < 45 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return "orange"
		end

		if slicedn34 < 68 then
			return "yellow"
		end

		if slicedn34 < 170 then
			return "green"
		end

		if slicedn34 < 195 then
			return "cyan"  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if slicedn34 < 255 then
			return "blue"
		end

		if slicedn34 < 290 then
			return "purple"
		end
		return "pink"
	end

	local sliced99 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

	for _, descendant in ipairs(workspace:GetDescendants()) do
		if descendant:IsA("Model") and descendant.Name == arg then
			sliced99 = descendant
			break
		else
			sliced99 = nil
		end
	end

	if not sliced99 then
		return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
	end
	local tbl19 = {}
	local slicedn34 = 0

	for _, descendant in ipairs(sliced99:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Transparency < 0.5 and descendant.Name ~= "HumanoidRootPart" then
			local slicedn35 = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
			local sliced100 = slicedfn60(descendant.Color)
			tbl19[sliced100] = (tbl19[sliced100] or 0) + slicedn35
			slicedn34 += slicedn35
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	local sliced100, sliced101, sliced102 = pairs(tbl19)
	local slicedn35 = 0
	local sliced103 = nil

	for k, sliced104 in sliced100, sliced101, sliced102 do
		if slicedn35 < sliced104 then
			slicedn35 = sliced104
			sliced103 = k
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	if not sliced103 or slicedn34 <= 0 or slicedn35 / slicedn34 < 0.45 then
		return nil
	end
	return sliced103, math.floor(slicedn35 / slicedn34 * 100)
end

_G.__RiddlerExpandUnits = function(arg)
	if type(arg) ~= "string" then
		return arg
	end
	local str8 = arg:gsub("%s*per%s+sec%w*", ""):gsub("%s*/%s*s$", "")  -- LEAKED BY SLICED | discord.gg/pubmethod
	do return str8 end -- keep short form (68M), do not expand to 68000000
	local tbl19 = { K = 1000, M = 1000000, B = 1000000000, T = 1e12 }
	local match, sliced99, sliced100, sliced101 = str8:match("^(.-)(%d+%.?%d*)%s*([KMBTkmbt])(%d*)$")

	if not sliced99 then
		match, sliced99, sliced100, sliced101 = str8:match("^(.-)(%d+%.?%d*)%s*([KMBTkmbt])(%a+)$")
		if not sliced99 then
			return arg
		end

		local tbl20 = {
			SAMMY = 1,
			SPYDERSAMMY = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
			NOVA = 1,
			JANUARY = 1,
			FEBRUARY = 1,
			MARCH = 1,
			APRIL = 1,
			MAY = 1,
			JUNE = 1,
			JULY = 1,
			AUGUST = 1,
			SEPTEMBER = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
			OCTOBER = 1,
			NOVEMBER = 1,
			DECEMBER = 1,
		}

		if not (sliced99:find(".", 1, true) or tbl20[sliced101:upper()]) then
			return arg
		end
	end

	local sliced102 = tbl19[sliced100:upper()]
	local num = tonumber(sliced99)  -- LEAKED BY SLICED | discord.gg/pubmethod
	if not sliced102 or not num then
		return arg
	end
	local str9 = match .. ("%d"):format(math.floor(num * sliced102 + 0.5)) .. sliced101

	if str9 ~= arg then
		_G.RiddlerLastUnitExpand = arg .. " -> " .. str9
	end

	return str9
end

_G.__RiddlerNameHit = function(arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
	if #arg2 < 5 then
		return false
	end

	if arg:find(arg2, 1, true) then
		return true
	end
	local str8 = arg2:gsub("es$", ""):gsub("s$", "")
	return #str8 >= 4 and arg:find(str8, 1, true) ~= nil
end

_G.__RiddlerExistCounts = function()  -- LEAKED BY SLICED | discord.gg/pubmethod
	local ok, result = pcall(require, sliced86.Packages:FindFirstChild("Replion"))
	if not ok or type(result) ~= "table" then
		return nil
	end
	local value = rawget(result, "GetGlobalData")
	if type(value) ~= "function" then
		return nil
	end
	local getupvalue_ = debug and debug.getupvalue or getupvalue
	if type(getupvalue_) ~= "function" then  -- LEAKED BY SLICED | discord.gg/pubmethod
		return nil
	end
	local flag24 = nil

	for i = 1, 13 do
		local ok2, result2, result3 = pcall(getupvalue_, value, i)
		flag24 = nil

		if ok2 then
			flag24 = result3 ~= nil and result3 or result2
			if not (type(flag24) == "table" and rawget(flag24, "PublicExistCounts") ~= nil) then
				flag24 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod
				continue
			end
		end

		break
	end

	if type(flag24) ~= "table" then
		return nil
	end
	local value2 = rawget(flag24, "PublicExistCounts")
	if type(value2) ~= "table" then  -- LEAKED BY SLICED | discord.gg/pubmethod
		return nil
	end
	local value3 = rawget(value2, "Data")
	local sliced99 = "table"
	local value4 = type(value3) == sliced99 and rawget(value3, "Value") or nil
	local sliced100 = "table"
	if type(value4) ~= sliced100 then
		return nil
	end
	local tbl19 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

	for k, sliced101 in pairs(value4) do
		local value5 = type(sliced101) == "table" and rawget(sliced101, "total_exists") or nil

		if type(value5) == "number" and type(k) == "string" then
			tbl19[#tbl19 + 1] = {
				name = k,
				n = value5,
				muts = rawget(sliced101, "mutations"),
				owners = rawget(sliced101, "unique_owners"),
			}
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	if #tbl19 == 0 then
		return _G.__RiddlerExistCache and _G.__RiddlerExistCache() or nil
	end

	table.sort(tbl19, function(arg, arg2)
		return arg.n < arg2.n
	end)

	if writefile then
		local tbl20 = { ("#%d"):format(os.time()) }

		for _, sliced101 in ipairs(tbl19) do  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl20[#tbl20 + 1] = sliced101.name .. "\t" .. tostring(sliced101.n)
		end

		local concat = table.concat
		pcall(writefile, ("riddler_exists_%s.txt"):format(tostring(game.PlaceId)), concat(tbl20, "\n"))
	end

	return tbl19
end

_G.__RiddlerExistCache = function()
	if readfile and isfile then
		local str8 = ("riddler_exists_%s.txt"):format(tostring(game.PlaceId))  -- LEAKED BY SLICED | discord.gg/pubmethod

		local ok, result = pcall(function()
			if isfile(str8) then
				return readfile(str8)
			end
		end)

		if not ok or type(result) ~= "string" or result == "" then
			return nil
		end
		local tbl19 = {}
		local cachedAt = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

		for match in result:gmatch("[^\n]+") do
			local match2 = match:match("^#(%d+)$")

			if match2 then
				cachedAt = tonumber(match2)
			else
				local match3, sliced99 = match:match("^(.-)\t(%d+)$")

				if match3 and sliced99 then
					tbl19[#tbl19 + 1] = { name = match3, n = tonumber(sliced99) }
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if #tbl19 == 0 then
			return nil
		end

		if cachedAt and os.time() - cachedAt > 2592000 then
			return nil
		end

		table.sort(tbl19, function(arg, arg2)
			return arg.n < arg2.n
		end)  -- LEAKED BY SLICED | discord.gg/pubmethod

		tbl19.cachedAt = cachedAt
		return tbl19
	end

	return nil
end

_G.__RiddlerSnapshotMeta = function()
	local sliced99 = sliced86:FindFirstChild("Datas")
	local tbl19 = {}

	local function slicedfn60(arg, arg2, arg3)
		local sliced100 = slicedfn34(sliced99 and sliced99:FindFirstChild(arg2))  -- LEAKED BY SLICED | discord.gg/pubmethod
		if type(sliced100) ~= "table" then
			return
		end

		for k, sliced101 in pairs(sliced100) do
			local flag24 = type(sliced101) == "table"

			if flag24 then
				flag24 = tostring(sliced101[arg3] or sliced101.Name or k)
			end

			flag24 = flag24 or tostring(k)

			if flag24 ~= "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19[arg .. "\t" .. flag24] = true
			end
		end
	end

	slicedfn60("T", "Traits", "Display")
	slicedfn60("M", "Mutations", "Display")
	slicedfn60("L", "LuckyBlocks", "Display")
	slicedfn60("S", "ShopItems", "Name")
	slicedfn60("R", "Rarities", "Name")
	slicedfn60("F", "RodsShopItems", "Name")  -- LEAKED BY SLICED | discord.gg/pubmethod
	local items = sliced86:FindFirstChild("Items")

	if items then
		for _, child in ipairs(items:GetChildren()) do
			if child:IsA("Tool") then
				tbl19["G\t" .. child.Name] = true
			end
		end
	end

	local controllers = sliced86:FindFirstChild("Controllers")
	controllers = controllers and controllers:FindFirstChild("EventController")  -- LEAKED BY SLICED | discord.gg/pubmethod
	controllers = controllers and controllers:FindFirstChild("Events")

	if controllers then
		for _, child in ipairs(controllers:GetChildren()) do
			tbl19["E\t" .. child.Name] = true
		end
	end

	if next(tbl19) == nil then
		return {}
	end
	local str8 = ("riddler_seen_meta_%s.txt"):format(tostring(game.PlaceId))  -- LEAKED BY SLICED | discord.gg/pubmethod
	local tbl20 = {}

	if readfile and isfile then
		local ok, result = pcall(function()
			if isfile(str8) then
				return readfile(str8)
			end
		end)

		if ok then
			local sliced100 = "string"
			ok = type(result) == sliced100  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if ok then
			for match in result:gmatch("[^\n]+") do
				local match2, sliced100 = match:match("^(.-\t.-)\t(.*)$")

				if match2 then
					tbl20[match2] = tonumber(sliced100) or 0
				end
			end
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	if type(_G.__RiddlerShippedMeta) == "string" then
		for match in _G.__RiddlerShippedMeta:gmatch("[^\n]+") do
			local match2 = match:match("^%s*(.-)%s*$")

			if match2 ~= "" and match2:find("\t") and tbl20[match2] == nil then
				tbl20[match2] = 0
			end
		end
	end

	local flag24 = next(tbl20) ~= nil

	local tbl21 = {  -- LEAKED BY SLICED | discord.gg/pubmethod
		T = "trait",
		M = "mutation",
		L = "lucky block",
		S = "shop item",
		E = "event",
		G = "gear",
		R = "rarity",
		F = "fishing rod",
	}

	local tbl22 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
	local now2 = os.time()

	if flag24 then
		for k in pairs(tbl19) do
			local sliced100 = tbl20[k]

			if sliced100 == nil or sliced100 > 0 and now2 - sliced100 < 604800 then
				local match, sliced101 = k:match("^(.-)\t(.*)$")
				tbl22[#tbl22 + 1] = { kind = tbl21[match] or match, name = sliced101, firstSeen = sliced100 or now2 }
			end
		end

		table.sort(tbl22, function(arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
			if arg.kind ~= arg2.kind then
				return arg.kind < arg2.kind
			end
			return arg.name < arg2.name
		end)
	end

	if writefile then
		local tbl23 = {}

		for k in pairs(tbl19) do
			local sliced100 = tbl20[k]  -- LEAKED BY SLICED | discord.gg/pubmethod

			if sliced100 == nil then
				sliced100 = flag24 and now2 or 0
			end

			tbl23[#tbl23 + 1] = k .. "\t" .. tostring(sliced100)
		end

		for k, sliced100 in pairs(tbl20) do
			if not tbl19[k] then
				tbl23[#tbl23 + 1] = k .. "\t" .. tostring(sliced100 or 0)
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		table.sort(tbl23)
		pcall(writefile, str8, table.concat(tbl23, "\n"))
	end

	return tbl22, flag24
end

_G.__RiddlerSnapshotNew = function()
	local tbl19 = {}
	local datas = sliced86:FindFirstChild("Datas")
	local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
	if type(sliced99) ~= "table" then  -- LEAKED BY SLICED | discord.gg/pubmethod
		return tbl19
	end
	local tbl20 = {}

	for _, sliced100 in pairs(sliced99) do
		if type(sliced100) == "table" and sliced100.DisplayName then
			tbl20[tostring(sliced100.DisplayName)] = tonumber(sliced100.Generation) or 0
		end
	end

	local str8 = ("riddler_seen_%s.txt"):format(tostring(game.PlaceId))
	local tbl21 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod

	if readfile and isfile then
		local ok, result = pcall(function()
			if isfile(str8) then
				return readfile(str8)
			end
		end)

		if ok and type(result) == "string" then
			for match in result:gmatch("[^\n]+") do
				local match2, sliced100, sliced101 = match:match("^(.-)\t([^\t]*)\t?(.*)$")
				match = match2 or match  -- LEAKED BY SLICED | discord.gg/pubmethod

				if match ~= "" then
					tbl21[match] = tonumber(sliced101) or 0
				end
			end
		end
	end

	if next(tbl21) == nil and type(_G.__RiddlerShippedBaseline) == "string" then
		for match in _G.__RiddlerShippedBaseline:gmatch("[^\n]+") do
			local match2 = match:match("^%s*(.-)%s*$")

			if match2 ~= "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl21[match2] = 0
			end
		end

		local flag24 = next(tbl21) ~= nil
	end

	local flag24 = next(tbl21) ~= nil
	local now2 = os.time()

	if flag24 then
		for k, sliced100 in pairs(tbl20) do
			if tbl21[k] == nil then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19[#tbl19 + 1] = { name = k, gen = sliced100, firstSeen = now2, ageHours = 0 }
			elseif tbl21[k] > 0 and now2 - tbl21[k] < 604800 then
				tbl19[#tbl19 + 1] = {
					name = k,
					gen = sliced100,
					firstSeen = tbl21[k],
					ageHours = math.floor((now2 - tbl21[k]) / 3600),
				}
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		table.sort(tbl19, function(arg, arg2)
			if (arg.firstSeen or 0) == (arg2.firstSeen or 0) then
				return (arg.gen or 0) > (arg2.gen or 0)
			end

			return (arg.firstSeen or 0) > (arg2.firstSeen or 0)
		end)
	end

	if writefile then
		local tbl22 = {}

		for k, sliced100 in pairs(tbl20) do  -- LEAKED BY SLICED | discord.gg/pubmethod
			local slicedn34

			if tbl21[k] ~= nil then
				slicedn34 = tbl21[k]
			elseif flag24 then
				slicedn34 = now2
			else
				slicedn34 = 0
			end

			tbl22[#tbl22 + 1] = k .. "\t" .. tostring(sliced100) .. "\t" .. tostring(slicedn34)
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		for k, sliced100 in pairs(tbl21) do
			if tbl20[k] == nil then
				local slicedn34 = #tbl22 + 1
				local sliced101 = tostring
				sliced100 = sliced100 or 0
				tbl22[slicedn34] = k .. "\t0\t" .. sliced101(sliced100)
			end
		end

		table.sort(tbl22)
		pcall(writefile, str8, table.concat(tbl22, "\n"))  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	return tbl19, flag24
end

_G.__RiddlerCurrentUpdate = function()
	local shared = sliced86:FindFirstChild("Shared")
	local sliced99 = _G.__RiddlerRequireIfLoaded(shared and shared:FindFirstChild("Updates"))
	if type(sliced99) ~= "table" then
		return nil
	end
	local value = rawget(sliced99, "List")  -- LEAKED BY SLICED | discord.gg/pubmethod
	if type(value) ~= "table" then
		return nil
	end
	local sliced100 = nil
	local str8 = nil

	for k, sliced101 in pairs(value) do
		local num = type(sliced101) == "table" and tonumber(rawget(sliced101, "UnixTimeStamp")) or nil

		if not sliced100 or num and num > sliced100 then
			str8 = tostring(k)
			sliced100 = num  -- LEAKED BY SLICED | discord.gg/pubmethod
		end
	end

	return str8, sliced100
end

task.spawn(function()
	local tbl19 = {}

	while true do
		task.wait(5)

		if not pcall(function()
			local activeEvents = playerGui:FindFirstChild("ActiveEvents")  -- LEAKED BY SLICED | discord.gg/pubmethod
			activeEvents = activeEvents and activeEvents:FindFirstChild("ActiveEvents")
			if not activeEvents then
				return
			end

			for _, riddlerDevBaseEvent in ipairs(_G.__RiddlerDevBaseEvents) do
				local sliced99 = activeEvents:FindFirstChild(riddlerDevBaseEvent)

				if sliced99 and sliced99.Visible and not tbl19[riddlerDevBaseEvent] then
					tbl19[riddlerDevBaseEvent] = true
					local tbl20 = { "=== " .. riddlerDevBaseEvent .. " @ " .. os.date("%Y-%m-%d %H:%M:%S") .. " ===" }
					local plots = sliced88:FindFirstChild("Plots")  -- LEAKED BY SLICED | discord.gg/pubmethod

					if plots then
						for _, child in ipairs(plots:GetChildren()) do
							local tbl21 = {}

							for k, sliced100 in pairs(child:GetAttributes()) do
								tbl21[#tbl21 + 1] = tostring(k) .. "=" .. tostring(sliced100)
							end

							table.sort(tbl21)
							tbl20[#tbl20 + 1] = "plot " .. child.Name:sub(1, 8) .. ": " .. table.concat(tbl21, ",")
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					for _, child in ipairs(sliced88:GetChildren()) do
						local str8 = child.Name:lower()

						if str8:find("sammy") or str8:find("caylus") or str8:find("steak") or str8:find("rusty") or str8:find("base") then
							local tbl21 = {}

							for k, sliced100 in pairs(child:GetAttributes()) do
								tbl21[#tbl21 + 1] = tostring(k) .. "=" .. tostring(sliced100)
							end

							table.sort(tbl21)
							tbl20[#tbl20 + 1] = "ws " .. child.Name .. " (" .. child.ClassName .. "): " .. table.concat(tbl21, ",")
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if writefile and appendfile then
						if isfile and isfile("riddler_devbase_capture.txt") then
							pcall(appendfile, "riddler_devbase_capture.txt", "\n" .. table.concat(tbl20, "\n"))
						else
							pcall(writefile, "riddler_devbase_capture.txt", table.concat(tbl20, "\n"))
						end
					end
				elseif sliced99 and not sliced99.Visible then
					tbl19[riddlerDevBaseEvent] = nil  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end
		end) then
			task.wait(30)
		end
	end
end)

_G.__RiddlerReadUpdateItems = function()
	local tbl19 = {}
	local datas = sliced86:FindFirstChild("Datas")  -- LEAKED BY SLICED | discord.gg/pubmethod
	if not datas then
		return tbl19
	end
	local riddlerGetConstants = _G.__RiddlerGetConstants
	if not riddlerGetConstants then
		return tbl19
	end

	for _, sliced99 in ipairs({ "ShopItems", "Shop", "Items", "MerchShopData", "RodsShopItems" }) do
		local sliced100 = datas:FindFirstChild(sliced99)

		if sliced100 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced101 = _G.__RiddlerRequireIfLoaded(sliced100)
			local sliced102 = "table"

			if type(sliced101) == sliced102 then
				for k, sliced103 in pairs(sliced101) do
					local sliced104 = "table"

					if type(sliced103) == sliced104 and type(sliced103.IsEnabled) == "function" then
						local ok, result = pcall(riddlerGetConstants, sliced103.IsEnabled)
						ok = ok and type(result) == "table"
						local sliced105 = nil

						if ok then  -- LEAKED BY SLICED | discord.gg/pubmethod
							sliced105 = nil

							for _, sliced106 in pairs(result) do
								if type(sliced106) == "string" and sliced106:match("^Update%-") then
									sliced105 = sliced106
									break
								else
									sliced105 = nil
								end
							end
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						if sliced105 then
							local tbl20 = {}

							if sliced103.Price then
								tbl20[#tbl20 + 1] = _G.__RiddlerShortNum(sliced103.Price) .. " " .. tostring(sliced103.Currency or "cash")
							end

							if sliced103.RebirthRequired then
								tbl20[#tbl20 + 1] = "needs rebirth " .. tostring(sliced103.RebirthRequired)
							end

							if sliced103.Description then
								tbl20[#tbl20 + 1] = tostring(sliced103.Description):sub(1, 60)  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							tbl19[#tbl19 + 1] = {
								source = sliced100.Name,
								name = tostring(sliced103.Name or sliced103.DisplayName or k),
								facts = tbl20,
								stamp = sliced105,
							}
						end
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end
	end

	return tbl19
end

_G.__RiddlerTraitIncome = function(arg)
	local str8 = tostring(arg or ""):lower()
	if str8 == "" then
		return nil
	end  -- LEAKED BY SLICED | discord.gg/pubmethod
	local datas = sliced86:FindFirstChild("Datas")
	local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
	local sliced100 = slicedfn34(datas and datas:FindFirstChild("Traits"))
	local flag24 = type(sliced99) ~= "table"

	if not flag24 then
		local sliced101 = "table"
		flag24 = type(sliced100) ~= sliced101
	end

	if flag24 then
		return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	local function slicedfn60(arg2)
		return (tostring(arg2):lower():gsub("[^%w]", ""))
	end

	local function slicedfn61(arg2, arg3, arg4)
		local sliced101 = slicedfn60(arg2)
		local tbl19 = nil
		local sliced102 = nil

		local function slicedfn62(arg5, arg6, arg7, arg8)
			if not sliced102 or arg8 > sliced102 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl19 = { key = arg6, data = arg7, name = arg5 }
				sliced102 = arg8
			end
		end

		for k, sliced103 in pairs(arg3) do
			local sliced104 = arg4(k, sliced103)
			local sliced105 = "string"

			if type(sliced104) == sliced105 and #sliced104 >= 3 then
				local sliced106 = slicedfn60(sliced104)

				if 3 <= #sliced106 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					if sliced101:find(sliced106, 1, true) then
						slicedfn62(sliced104, k, sliced103, #sliced106 + 100)
					else
						local slicedn34 = 0

						for i = 1, math.max(1, #sliced101 - 5) do
							local slicedn35 = 0

							while slicedn35 < #sliced106 and sliced101:sub(i + slicedn35, i + slicedn35) == sliced106:sub(slicedn35 + 1, slicedn35 + 1) do
								slicedn35 += 1
							end

							if slicedn35 > slicedn34 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								slicedn34 = slicedn35
							end
						end

						if 6 <= slicedn34 then
							slicedfn62(sliced104, k, sliced103, slicedn34)
						end
					end
				end
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		return tbl19
	end

	local tbl19 = slicedfn61(str8, sliced99, function(arg2, arg3)
		local flag25 = type(arg3) == "table"

		if flag25 then
			flag25 = tostring(arg3.DisplayName or arg2)
		end

		return flag25 or nil
	end)

	if not tbl19 then  -- LEAKED BY SLICED | discord.gg/pubmethod
		local riddlerNameCandidates = _G.__RiddlerNameCandidates and _G.__RiddlerNameCandidates(arg)

		if riddlerNameCandidates and #riddlerNameCandidates > 0 then
			for k, sliced101 in pairs(sliced99) do
				local sliced102 = "table"
				local flag25 = type(sliced101) == sliced102

				if flag25 then
					flag25 = tostring(sliced101.DisplayName or k) == riddlerNameCandidates[1]
				end

				if flag25 then
					tbl19 = { key = k, data = sliced101, name = riddlerNameCandidates[1] }  -- LEAKED BY SLICED | discord.gg/pubmethod
					break
				end
			end
		end
	end

	if tbl19 and (str8:find("new", 1, true) or str8:find("latest", 1, true) or str8:find("came out", 1, true) or str8:find("just added", 1, true)) then
		local tbl20 = {}
		local sliced101 = ipairs
		local riddlerSnapshotNew = _G.__RiddlerSnapshotNew and _G.__RiddlerSnapshotNew() or {}

		for _, sliced102 in sliced101(riddlerSnapshotNew) do  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl20[sliced102.name] = true
		end

		if not tbl20[tbl19.name] then
			local riddlerNameCandidates = _G.__RiddlerNameCandidates and _G.__RiddlerNameCandidates(arg)
			local sliced102 = ipairs
			local tbl21 = riddlerNameCandidates or {}
			local exitTo = nil

			for _, sliced103 in sliced102(tbl21) do
				if tbl20[sliced103] then
					exitTo = 1  -- LEAKED BY SLICED | discord.gg/pubmethod
					break
				end
			end

			if exitTo == 1 then
				for k, sliced103 in pairs(sliced99) do
					local flag25 = type(sliced103) == "table"

					if flag25 then
						flag25 = tostring(sliced103.DisplayName or k) == s15
					end

					if flag25 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl19 = { key = k, data = sliced103, name = s15 }
						break
					end
				end
			end
		end
	end

	if not tbl19 then
		return nil
	end  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced101 = 1
	local pos = str8:find(tbl19.name:lower(), sliced101, true)

	if pos then
		local sliced102 = " "
		str8 = str8:sub(1, pos - 1) .. sliced102 .. str8:sub(pos + #tbl19.name)
	end

	local tbl20 = {}
	local tbl21 = {}
	local str9 = str8

	for i = 1, 4 do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local sliced102 = slicedfn61(str9, sliced100, function(arg2, arg3)
			local flag25 = type(arg3) == "table"

			if flag25 then
				flag25 = tostring(arg3.Display or arg2)
			end

			return flag25 or tostring(arg2)
		end)

		if not (not sliced102 or tbl21[sliced102.name]) then
			tbl21[sliced102.name] = true
			tbl20[#tbl20 + 1] = sliced102  -- LEAKED BY SLICED | discord.gg/pubmethod
			local pos2 = str9:find(sliced102.name:lower(), 1, true)

			if pos2 then
				local sliced103 = " "
				str9 = str9:sub(1, pos2 - 1) .. sliced103 .. str9:sub(pos2 + #sliced102.name)
				continue
			end
		end

		break
	end

	local sliced102 = slicedfn34(datas and datas:FindFirstChild("Mutations"))  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced103 = nil

	if type(sliced102) == "table" then
		sliced103 = slicedfn61(str8, sliced102, function(arg2)
			return tostring(arg2)
		end)
	end

	local num = tonumber(tbl19.data.Generation)
	if not num then
		return nil
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	if #tbl20 == 0 and not sliced103 then
		return ("%s earns %s per second with no trait or mutation applied. Answer with that figure."):format(tbl19.name, _G.__RiddlerShortNum(num))
	end
	local tbl22 = {}
	local num2 = sliced103 and type(sliced103.data) == "table" and tonumber(sliced103.data.Modifier)
	local slicedn34 = 1

	if num2 then
		slicedn34 = 1 + tonumber(sliced103.data.Modifier)
		tbl22[#tbl22 + 1] = ("%s mutation +%s"):format(sliced103.name, tostring(sliced103.data.Modifier))
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	local flag25 = false

	for _, sliced104 in ipairs(tbl20) do
		if sliced104.name == "Sleepy" then
			tbl22[#tbl22 + 1] = "Sleepy halves it"
			flag25 = true
		else
			local num3 = tonumber(sliced104.data and sliced104.data.MultiplierModifier)

			if num3 then
				slicedn34 += num3
				tbl22[#tbl22 + 1] = ("%s +%s"):format(sliced104.name, tostring(num3))  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end
	end

	local slicedn35 = num * slicedn34

	if flag25 then
		slicedn35 *= 0.5
	end

	local riddlerShortNum = _G.__RiddlerShortNum
	return ("%s base income is %s. With %s the multiplier is 1 + %s = %s, giving %s. Answer with the figure only - never append \"/s\" or any unit."):format(tbl19.name, _G.__RiddlerShortNum(num), table.concat(tbl22, ", "), tostring(slicedn34 - 1), tostring(slicedn34), riddlerShortNum(slicedn35))
end  -- LEAKED BY SLICED | discord.gg/pubmethod

do
	local tbl19 = {
		event = {
			"event",
			"mutation",
			"running",
			"right now",
			"active",
			"currently",
			"we are in",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"we're in",
			"happening",
			"going on",
			"live",
		},
		luck = {
			"luck",
			"multiplier",
			"boost",
			"odds",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"chance",
		},
		trait = { "trait" },
		new = {
			"new",
			"newest",
			"added",
			"update",
			"latest",
			"just came",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"just got",
			"recently",
			"rng machine",
			"this week",
			"came out",
			"come out",
			"comes out",
			"dropped",
			"just drop",
			"released",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"release",
			"shipped",
			"this update",
			"out today",
		},
		rebirth = { "rebirth", "rebirths" },
		base = { "base", "skin", "plot" },
		income = {
			"per second",
			"per sec",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"produce",
			"produces",
			"produced",
			"make",
			"makes",
			"earn",
			"earns",
			"earning",
			"generat",
			"income",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"how much",
			"a second",
			"each second",
			"every second",
			"money per",
			"cash per",
		},
		count = {
			"how many",
			"how much are there",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"total number",
			"count of",
		},
		describe = {
			"looks like",
			"looks-like",
			"shaped like",
			"resembles",
			"which brainrot is",
			"what brainrot is",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"brainrot that",
			"wearing",
			"holding",
			"made of",
			"mixed with",
			"crossed with",
		},
		exist = {
			"exist",
			"exists",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"exist count",
			"how many exist",
			"1 of 1",
			"one of one",
			"1/1",
			"one-of-one",
			"one of a kind",
			"badge",
			"rarest",
			"rarity",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"least common",
			"hardest to find",
			"lowest exist",
			"fewest",
			"how many are there",
			"own a",
			"owns a",
			"owners",
			"how many people",
			"how many players",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"total",
			"combined",
			"add up",
			"altogether",
			"sum",
			"mutated",
			"no mutation",
			"without a mutation",
			"with a mutation",
			"unmutated",  -- LEAKED BY SLICED | discord.gg/pubmethod
		},
		traitrank = {
			"best trait",
			"strongest trait",
			"highest trait",
			"worst trait",
			"lowest trait",
			"weakest trait",
			"which trait",
			"what trait gives",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"trait multiplier",
			"top trait",
		},
	}

	_G.__RiddlerWordTopics = { income = { "mps", "gen", "gens" } }

	_G.__RiddlerNowWords = {
		"now",
		"current",
		"today",
		"at the moment",  -- LEAKED BY SLICED | discord.gg/pubmethod
		"this second",
	}

	local tbl20 = {
		"mutation",
		"trait",
		"event",
		"luck",
		"multiplier",
		"boost",
		"weather",  -- LEAKED BY SLICED | discord.gg/pubmethod
		"gear",
		"tool",
		"rarity",
		"rarities",
		"fishing",
		"rebirth",
	}

	slicedfn59 = function(arg, arg2)
		local str8 = tostring(arg or ""):lower()
		if str8 == "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
			return true
		end

		if arg2 == "new" then
			for _, sliced99 in ipairs(tbl20) do
				if str8:find(sliced99, 1, true) then
					return false
				end
			end

			local sliced99 = " "
			local str9 = " " .. str8:gsub("[^%w]", " ") .. sliced99  -- LEAKED BY SLICED | discord.gg/pubmethod
			if str9:find(" rod ", 1, true) or str9:find(" rods ", 1, true) then
				return false
			end
		end

		local sliced99 = ipairs
		local tbl21 = tbl19[arg2] or {}

		for _, sliced100 in sliced99(tbl21) do
			if str8:find(sliced100, 1, true) then
				return true
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			if sliced100:find(" ", 1, true) then
				local slicedn34 = 1
				local flag24 = true

				for match in sliced100:gmatch("%S+") do
					local pos = str8:find(match, slicedn34, true)

					if not pos then
						flag24 = false
						break
					else
						slicedn34 = pos + #match  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end

				if flag24 then
					return true
				end
			end
		end

		local riddlerWordTopics = _G.__RiddlerWordTopics and _G.__RiddlerWordTopics[arg2]

		if riddlerWordTopics then
			local sliced100 = " "  -- LEAKED BY SLICED | discord.gg/pubmethod
			local str9 = " " .. str8:gsub("[%.%-/]", ""):gsub("[^%w]", " ") .. sliced100

			for _, riddlerWordTopic in ipairs(riddlerWordTopics) do
				if str9:find(" " .. riddlerWordTopic .. " ", 1, true) then
					return true
				end
			end
		end

		if arg2 == "event" then
			for _, riddlerNowWord in ipairs(_G.__RiddlerNowWords) do
				if str8:find(riddlerNowWord, 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return true
				end
			end
		end

		return false
	end

	slicedfn56 = function(arg)
		local tbl21 = {}
		local sliced99 = slicedfn59(arg, "event")
		local sliced100 = slicedfn59(arg, "luck")  -- LEAKED BY SLICED | discord.gg/pubmethod
		local sliced101 = slicedfn59(arg, "trait")
		local sliced102 = slicedfn59(arg, "new")
		local sliced103 = slicedfn59(arg, "rebirth")
		local sliced104 = slicedfn59(arg, "base")
		local sliced105 = slicedfn59(arg, "income")
		local sliced106 = slicedfn59(arg, "count")
		local sliced107 = slicedfn59(arg, "traitrank")
		local sliced108 = slicedfn59(arg, "describe")
		local sliced109 = sliced105 and _G.__RiddlerTraitIncome(arg) or nil

		if sliced102 and not sliced109 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced110 = _G.__RiddlerReadNewContent()
			local tbl22 = {}

			for _, sliced111 in ipairs(sliced110) do
				if sliced111.enabled then
					local gen = sliced111.gen
					local str8 = "?"

					if gen then
						if gen >= 1e9 then
							str8 = ("%.4gB"):format(gen / 1e9)
						elseif gen >= 1000000 then  -- LEAKED BY SLICED | discord.gg/pubmethod
							str8 = ("%.4gM"):format(gen / 1000000)
						elseif gen >= 1000 then
							str8 = ("%.4gK"):format(gen / 1000)
						else
							str8 = tostring(gen)
						end
					end

					tbl22[#tbl22 + 1] = ("%s (%s/s, %s%s%s)"):format(sliced111.name, str8, sliced111.rarity, sliced111.source and ", from the " .. sliced111.source or "", sliced111.stamp and ", " .. sliced111.stamp or "")
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			if #tbl22 > 0 then
				tbl21[#tbl21 + 1] = "BRAINROTS ADDED IN THE NEWEST UPDATE: " .. table.concat(tbl22, "; ") .. "  <- these are the ONLY brainrots added in the current update. Any question about \"the new brainrot\", what was \"just added\", or what is new in the RNG machine is answered from THIS line and nowhere else. Match on the income figure when the question names one. If the question DESCRIBES one of these instead of naming it (the new dinosaur, the new flower, the new narwhal), first pick its NAME from this list, then answer with THAT entry's income figure copied digit for digit - never round it and never invent a number not on this line."
			end
		end

		if sliced102 and not sliced109 then
			local str8 = " " .. arg:lower():gsub("[^%w]", " ") .. " "
			local sliced110 = nil

			for _, sliced111 in ipairs({ "brainrot god", "secret", "mythic", "legendary", "epic", "rare", "common", "og" }) do
				if str8:find(" " .. sliced111 .. " ", 1, true) then
					sliced110 = sliced111  -- LEAKED BY SLICED | discord.gg/pubmethod
					break
				else
					sliced110 = nil
				end
			end

			if sliced110 then
				local sliced111 = _G.__RiddlerReadNewContent()
				local tbl22 = {}

				for _, sliced112 in ipairs(sliced111) do
					local enabled = sliced112.enabled  -- LEAKED BY SLICED | discord.gg/pubmethod

					if enabled then
						enabled = tostring(sliced112.rarity or ""):lower() == sliced110
					end

					if enabled then
						local gen = sliced112.gen
						local str9 = "?"

						if gen then
							if gen >= 1e9 then
								str9 = ("%.4gB"):format(gen / 1e9)
							elseif gen >= 1000000 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								str9 = ("%.4gM"):format(gen / 1000000)
							elseif gen >= 1000 then
								str9 = ("%.4gK"):format(gen / 1000)
							else
								str9 = tostring(gen)
							end
						end

						tbl22[#tbl22 + 1] = { n = sliced112.name, g = gen or 0, t = str9 }
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				table.sort(tbl22, function(arg2, arg3)
					return arg2.g > arg3.g
				end)

				if 0 < #tbl22 then
					local tbl23 = {}

					for _, sliced112 in ipairs(tbl22) do
						tbl23[#tbl23 + 1] = ("%s (%s/s)"):format(sliced112.n, sliced112.t)
					end

					table.insert(tbl21, 1, ("NEW %s BRAINROTS IN THE NEWEST UPDATE (highest income first): %s.  <- \"the new/newest %s\" is answered from THIS line only; the first entry is the top one."):format(sliced110:upper(), table.concat(tbl23, "; "), sliced110))
				else  -- LEAKED BY SLICED | discord.gg/pubmethod
					table.insert(tbl21, 1, ("NO %s BRAINROT WAS ADDED IN THE NEWEST UPDATE. Do not answer \"the new %s\" with a brainrot of another tier; name the most recently added %s you are sure of and offer an ALT."):format(sliced110:upper(), sliced110, sliced110))
				end
			end
		end

		if sliced102 and not sliced109 then
			local sliced110, sliced111 = _G.__RiddlerSnapshotNew()

			if #sliced110 > 0 then
				local tbl22 = {}

				for _, sliced112 in ipairs(sliced110) do
					local ageHours = sliced112.ageHours or 0  -- LEAKED BY SLICED | discord.gg/pubmethod
					local str8

					if ageHours <= 0 then
						str8 = "just now"
					elseif ageHours < 24 then
						str8 = tostring(ageHours) .. "h ago"
					else
						local slicedn34 = math.floor(ageHours / 24)
						str8 = tostring(slicedn34) .. (slicedn34 == 1 and " day ago" or " days ago")
					end

					tbl22[#tbl22 + 1] = ("%s (%s/s, first seen %s)"):format(sliced112.name, _G.__RiddlerShortNum(sliced112.gen), str8)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				local sliced112 = nil

				for _, sliced113 in ipairs(sliced110) do
					local flag24 = not sliced112

					if not flag24 then
						flag24 = (sliced113.gen or 0) > (sliced112.gen or 0)
					end

					if flag24 then
						sliced112 = sliced113
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				tbl21[#tbl21 + 1] = "BRAINROTS THAT CAME OUT RECENTLY, NEWEST FIRST: " .. table.concat(tbl22, "; ") .. ("  BEST OF THESE (highest income among the new ones) = %s at %s/s."):format(sliced112.name, _G.__RiddlerShortNum(sliced112.gen)) .. "  <- HOW TO READ THIS LINE, IN THIS ORDER: (1) IF THE RIDDLE DESCRIBES THE BRAINROT AT ALL - an animal, a job, an object, a colour, anything - MATCH THAT DESCRIPTION TO A NAME IN THIS LIST FIRST. The names are literal: a narwhal is Honey Honey Narwhal, a samurai is Syrup Samurai, a dinosaur is Rosatops Triceratino (triceratops), a motorbike is Motorino Bumbino. Never fall back to the highest earner when the riddle described something - that is a DIFFERENT question. (2) ONLY IF the riddle asks for the \"best\", \"strongest\" or \"highest\" with NO description, use the BEST OF THESE value. (3) \"Newest\" or \"latest\" with no description = the FIRST listed. (4) If the riddle asks HOW MUCH one makes, this list is NOT the answer - use the EXACT INCOME line and reply with its number. In all cases \"came out today\" / \"just released\" / \"new brainrot\" means ONLY the ones listed here."
			elseif not sliced111 then
				tbl21[#tbl21 + 1] = "NEW-BRAINROT BASELINE NOT SET YET (first run on this client - nothing can be reported as new)"
			end

			local updateTheServerIsRunning = _G.__RiddlerCurrentUpdate()

			if updateTheServerIsRunning then
				tbl21[#tbl21 + 1] = "UPDATE THE SERVER IS RUNNING: " .. updateTheServerIsRunning
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		local str8 = tostring(arg or ""):lower()
		local flag24 = str8 == ""

		if not flag24 then
			for _, sliced110 in ipairs(tbl19.new) do
				if str8:find(sliced110, 1, true) then
					flag24 = true
					break
				end
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if flag24 then
			local sliced110 = _G.__RiddlerSnapshotMeta()

			if sliced110 and #sliced110 > 0 then
				local tbl22 = {}

				for _, sliced111 in ipairs(sliced110) do
					tbl22[#tbl22 + 1] = ("%s (%s)"):format(sliced111.name, sliced111.kind)
				end

				tbl21[#tbl21 + 1] = "NEW SINCE THE LAST UPDATE (not brainrots): " .. table.concat(tbl22, "; ") .. "  <- newly added traits / mutations / lucky blocks / shop items / events / gears / rarities / fishing rods. \"The new trait\", \"the newest mutation\", \"the new event\", \"the new gear / tool / flying gear\" are answered from THIS line, never from the brainrot list."
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if sliced103 or sliced102 then
			local sliced110 = _G.__RiddlerReadNewRebirth()

			for _, sliced111 in ipairs(sliced110) do
				local tbl22 = {}

				if sliced111.cash then
					tbl22[#tbl22 + 1] = _G.__RiddlerShortNum(sliced111.cash) .. " cash"
				end

				if #sliced111.chars > 0 then
					tbl22[#tbl22 + 1] = table.concat(sliced111.chars, " + ")
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				tbl21[#tbl21 + 1] = ("NEWEST REBIRTH: %s (rebirth number %s%s). TO REBIRTH YOU NEED: %s.%s%s"):format(sliced111.name, tostring(sliced111.number), sliced111.stamp and ", added " .. sliced111.stamp or "", #tbl22 > 0 and table.concat(tbl22, " AND ") or "unknown", sliced111.reward and "  Reward: " .. _G.__RiddlerShortNum(sliced111.reward) .. " cash." or "", sliced111.mult and "  Cash multiplier becomes " .. tostring(sliced111.mult) .. "x." or "") .. "  <- this rebirth is NEWER than anything you already know; answer rebirth questions from this line."
			end

			local sliced111 = _G.__RiddlerReadUpdateItems()

			if #sliced111 > 0 then
				local tbl22 = {}

				for _, sliced112 in ipairs(sliced111) do
					tbl22[#tbl22 + 1] = ("%s (%s)"):format(sliced112.name, table.concat(sliced112.facts, ", "))
				end

				tbl21[#tbl21 + 1] = "ALSO ADDED IN THE NEWEST UPDATE: " .. table.concat(tbl22, "; ")
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if slicedfn59(arg, "exist") then
			local sliced110 = _G.__RiddlerExistCounts()

			if sliced110 and #sliced110 > 0 then
				local tbl22 = {}

				for i = 1, math.min(8, #sliced110) do
					tbl22[#tbl22 + 1] = ("%s %s (%d)"):format(i == 1 and "1st" or i == 2 and "2nd" or i == 3 and "3rd" or tostring(i) .. "th", sliced110[i].name, sliced110[i].n)
				end

				local str9 = tostring(arg or "")
				local sliced111 = " "  -- LEAKED BY SLICED | discord.gg/pubmethod
				local str10 = " " .. str9:lower():gsub("[^%w]+", " ") .. sliced111
				local pos = str10:find(" rarest ", 1, true) or str10:find(" rarer ", 1, true) or str10:find(" fewest ", 1, true) or str10:find(" lowest ", 1, true) or str10:find(" least ", 1, true) or str10:find(" most rare ", 1, true) or str10:find(" second ", 1, true) or str10:find(" third ", 1, true) or str10:find(" 2nd ", 1, true) or str10:find(" 3rd ", 1, true) or str10:find(" hardest to find ", 1, true)
				local flag25 = (_G.__RiddlerSubjectOf and _G.__RiddlerSubjectOf(arg)) ~= nil

				if pos or not flag25 then
					tbl21[#tbl21 + 1] = "RAREST BY EXIST COUNT, live from the game, fewest first: " .. table.concat(tbl22, "; ") .. "  <- THE RAREST BRAINROT BY EXIST COUNT IS THE 1st ONE; 2nd rarest = the 2nd entry, 3rd rarest = the 3rd entry, and so on. Spyder Elephant is not on this list, so 'besides Spyder Elephant' does not shift these positions. Use these numbers exactly; never invent or round an exist count. Spyder Elephant has NO public count and is never the answer to an exist-count question."
				end

				local str11 = tostring(arg or ""):lower()
				local tbl23 = nil
				local str12 = " " .. str11:gsub("[^%w]+", " ") .. " "
				local sliced112 = ipairs  -- LEAKED BY SLICED | discord.gg/pubmethod
				local riddlerAnimalNames = _G.__RiddlerAnimalNames and _G.__RiddlerAnimalNames() or {}

				for _, riddlerAnimalName in sliced112(riddlerAnimalNames) do
					local str13 = riddlerAnimalName.flat:sub(1, -2)

					if str12:find(riddlerAnimalName.flat, 1, true) or str12:find(str13 .. "s ", 1, true) or str12:find(str13 .. "es ", 1, true) then
						tbl23 = tbl23 or {}
						tbl23[riddlerAnimalName.name] = true
					end
				end

				local riddlerSubjectOf = _G.__RiddlerSubjectOf and _G.__RiddlerSubjectOf(arg)

				if riddlerSubjectOf then  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl23 = tbl23 or {}
					tbl23[riddlerSubjectOf] = true
					str11 ..= " " .. riddlerSubjectOf:lower()
				end

				local function slicedfn60(arg2, arg3)
					if tbl23 then
						return tbl23[arg2.name] == true
					end

					for match in str11:gmatch("%a+") do
						if _G.__RiddlerNameHit(arg3, match) then  -- LEAKED BY SLICED | discord.gg/pubmethod
							return true
						end
					end

					return false
				end

				local tbl24 = {}

				for _, sliced113 in ipairs(sliced110) do
					local str13 = sliced113.name:lower():gsub("[^%w]", "")

					if slicedfn60(sliced113, str13) then
						tbl24[#tbl24 + 1] = ("%s = %d exists"):format(sliced113.name, sliced113.n)  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if not (#tbl24 >= 3) then
						continue
					end
					break
				end

				if #tbl24 > 0 then
					tbl21[#tbl21 + 1] = "EXIST COUNT FOR THE BRAINROT NAMED IN THIS QUESTION: " .. table.concat(tbl24, "; ") .. "  <- the brainrot's TOTAL across all mutations. Use it when no mutation is named. When the question names one or more mutations, the EXACT ANSWER line above carries the figure instead."
				end

				if str11:find("1 of 1", 1, true) or str11:find("one of one", 1, true) or str11:find("1/1", 1, true) or str11:find("one-of-one", 1, true) or str11:find("one of a kind", 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local tbl25 = {}

					for _, sliced113 in ipairs(sliced110) do
						if type(sliced113.muts) == "table" then
							for k, mut in pairs(sliced113.muts) do
								if mut == 1 and tostring(k) ~= "None" then
									local slicedn34 = #tbl25 + 1
									local str13 = " " .. sliced113.name
									tbl25[slicedn34] = tostring(k) .. str13
								end
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					table.sort(tbl25)

					if 0 < #tbl25 then
						tbl21[#tbl21 + 1] = ("OFFICIAL (MUTATION) 1 OF 1s VISIBLE IN LIVE DATA (%d): %s"):format(#tbl25, table.concat(tbl25, "; ")) .. "  <- each is the only brainrot with that name+mutation and carries the badge. Covers only publicly counted brainrots and NO trait-based 1 of 1s. For 'how many 1 of 1s exist' the answer is the developer's stated 122, not this count."
					end
				end

				local tbl25 = {}
				local tbl26 = {}

				for _, sliced113 in ipairs(sliced110) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					local str13 = sliced113.name:lower():gsub("[^%w]", "")

					if slicedfn60(sliced113, str13) then
						local match = sliced113.name:lower():match("%a+")
						tbl26[sliced113.name] = match and str11:find(match, 1, true) or 999
					end
				end

				local slicedn34 = 0

				for k in pairs(tbl26) do
					slicedn34 += 1
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				for _, sliced113 in ipairs(sliced110) do
					local str13 = sliced113.name:lower():gsub("[^%w]", "")

					if slicedfn60(sliced113, str13) and type(sliced113.muts) == "table" then
						local tbl27 = {}

						for k, mut in pairs(sliced113.muts) do
							if type(mut) == "number" then
								if mut == 1 and tostring(k) ~= "None" then
									tbl27[#tbl27 + 1] = ("%s 1 (OFFICIAL 1 OF 1)"):format(tostring(k))
								else
									tbl27[#tbl27 + 1] = ("%s %d"):format(tostring(k), mut)  -- LEAKED BY SLICED | discord.gg/pubmethod
								end
							end
						end

						table.sort(tbl27)
						local tbl28 = {}
						local slicedn35 = 0

						for k, mut in pairs(sliced113.muts) do
							local str14 = tostring(k):lower():gsub("[^%w]", "")
							local pos2 = type(mut) == "number" and #str14 >= 3 and str11:find(str14, 1, true) or nil

							if pos2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								local sliced114 = nil
								local sliced115 = nil

								for k2, sliced116 in pairs(tbl26) do
									if sliced116 > pos2 and (not sliced114 or sliced116 < sliced114) then
										sliced114 = sliced116
										sliced115 = k2
									end
								end

								if not sliced115 then
									for k2, sliced116 in pairs(tbl26) do  -- LEAKED BY SLICED | discord.gg/pubmethod
										if not sliced114 or sliced116 > sliced114 then
											sliced114 = sliced116
											sliced115 = k2
										end
									end
								end

								if slicedn34 <= 1 or sliced115 == sliced113.name then
									tbl28[#tbl28 + 1] = { k = tostring(k), v = mut }
									slicedn35 += mut
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end

						table.sort(tbl28, function(arg2, arg3)
							return arg2.k < arg3.k
						end)

						local tbl29 = {}

						for _, sliced114 in ipairs(tbl28) do
							tbl29[#tbl29 + 1] = sliced114.k
						end

						tbl25[#tbl25 + 1] = {  -- LEAKED BY SLICED | discord.gg/pubmethod
							fig = #tbl28 > 0 and slicedn35 or sliced113.n,
							label = #tbl28 > 0 and table.concat(tbl29, "+") .. " " .. sliced113.name or sliced113.name,
							pos = str11:find(sliced113.name:lower():sub(1, 5), 1, true) or 999,
						}

						if #tbl28 == 1 then
							table.insert(tbl21, 1, ("EXACT ANSWER: there are %d %s %s in existence."):format(tbl28[1].v, tbl28[1].k, sliced113.name) .. " The question names that mutation, so THIS is the figure - not the brainrot's total.")
						elseif #tbl28 >= 2 then
							local tbl30 = {}

							for _, sliced114 in ipairs(tbl28) do
								tbl30[#tbl30 + 1] = ("%s %d"):format(sliced114.k, sliced114.v)  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							local function slicedfn61()
								local tbl31 = {}

								for _, sliced114 in ipairs(tbl28) do
									tbl31[#tbl31 + 1] = tostring(sliced114.v)
								end

								return tbl31
							end

							table.insert(tbl21, 1, ("EXACT ANSWER: %s %s: %s = %d in total. If the question adds"):format(sliced113.name, table.concat(tbl30, " and "), table.concat(slicedfn61(), " + "), slicedn35) .. " them up / combines them / wants the total, the answer is exactly " .. tostring(slicedn35) .. ". Never write the figures side by side as one number.")
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						local sliced114 = "number"
						local none = type(sliced113.muts.None) == sliced114 and sliced113.muts.None or 0
						tbl21[#tbl21 + 1] = ("%s TOTAL %d = %d with NO mutation + %d WITH a mutation (any kind)."):format(sliced113.name, sliced113.n, none, sliced113.n - none)

						if #tbl27 > 0 then
							tbl21[#tbl21 + 1] = ("%s BY MUTATION: %s.  (\"None\" means no"):format(sliced113.name, table.concat(tbl27, ", ")) .. " mutation.) Use one of these ONLY if the question names that" .. " mutation; otherwise use the total." .. (type(sliced113.owners) == "number" and sliced113.owners > 0 and ("  UNIQUE OWNERS (people who own one, not how many exist): %d."):format(sliced113.owners) or "")
						end
					end
				end

				if #tbl25 >= 2 then
					table.sort(tbl25, function(arg2, arg3)  -- LEAKED BY SLICED | discord.gg/pubmethod
						return arg2.pos < arg3.pos
					end)

					local tbl27 = {}
					local tbl28 = {}
					local sliced113 = 0

					for _, sliced114 in ipairs(tbl25) do
						tbl27[#tbl27 + 1] = ("%s %d"):format(sliced114.label, sliced114.fig)
						tbl28[#tbl28 + 1] = tostring(sliced114.fig)
						sliced113 += sliced114.fig
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					local str13 = ("EXACT ANSWER (%d brainrots named): %s. ADDED TOGETHER: %s = %d."):format(#tbl25, table.concat(tbl27, "; "), table.concat(tbl28, " + "), sliced113)

					if #tbl25 == 2 then
						str13 ..= (" DIFFERENCE: %d - %d = %d."):format(tbl25[1].fig, tbl25[2].fig, tbl25[1].fig - tbl25[2].fig)
					end

					table.insert(tbl21, 1, str13 .. " Use these figures as arithmetic; never write them side by side as one number.")
				end
			end
		end

		if sliced106 then
			local sliced110 = _G.__RiddlerLiveCounts()  -- LEAKED BY SLICED | discord.gg/pubmethod

			if sliced110 then
				local tbl22 = {}

				if sliced110.brainrots then
					tbl22[#tbl22 + 1] = ("%d brainrots"):format(sliced110.brainrots)
				end

				if sliced110.traits then
					tbl22[#tbl22 + 1] = ("%d traits"):format(sliced110.traits)
				end

				if sliced110.mutations then
					tbl22[#tbl22 + 1] = ("%d mutations"):format(sliced110.mutations)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				if sliced110.maxRebirth then
					tbl22[#tbl22 + 1] = ("%d rebirths (the highest is rebirth %d)"):format(sliced110.maxRebirth, sliced110.maxRebirth)
				end

				if #tbl22 > 0 then
					tbl21[#tbl21 + 1] = "EXACT COUNTS IN THE GAME RIGHT NOW: " .. table.concat(tbl22, ", ") .. "  <- counted from the game this second. Use these figures and ignore any total you remember; they change with every update."
				end
			end
		end

		local sliced110 = _G.__RiddlerSourceRoster(arg)  -- LEAKED BY SLICED | discord.gg/pubmethod

		if sliced110 then
			tbl21[#tbl21 + 1] = "COMPLETE ROSTER OF THE SOURCE THIS QUESTION NAMES: " .. sliced110 .. "  <- the answer to a \"which brainrot from <this source>\" question is ALWAYS one of these exact names - it cannot be anything else. Pick by matching the description to the NAMES (they are usually literal: a clock frog is Tic Tic Ribbit, a duck is Quackalena, pesce/peschito means fish, magi means wizard)."
		end

		if sliced108 then
			local sliced111 = _G.__RiddlerNameCandidates(arg)

			if sliced111 then
				tbl21[#tbl21 + 1] = "REAL BRAINROTS WHOSE NAMES SHARE WORDS WITH THIS QUESTION: " .. table.concat(sliced111, "; ") .. "  <- every name here EXISTS in the game, copied from the game files. Use one ONLY if it matches EVERY part of the description - a \"vampire duck\" must be both a vampire AND a duck, and a vampire that is not a duck is the wrong answer even though it is listed here. This list is name-similarity HINTS, not the full set of brainrots: if none fits every part, answer from your own knowledge of the game instead - but never with a name that is not in the game."
			end
		end

		if sliced107 then  -- LEAKED BY SLICED | discord.gg/pubmethod
			local sliced111 = _G.__RiddlerTraitRanking()

			if sliced111 and #sliced111 > 0 then
				local tbl22 = {}

				for i = 1, math.min(8, #sliced111) do
					tbl22[#tbl22 + 1] = ("%s %sx"):format(sliced111[i].name, tostring(sliced111[i].mult))
				end

				local sliced112 = sliced111[#sliced111]
				tbl21[#tbl21 + 1] = ("TRAIT MULTIPLIERS, READ FROM THE GAME: highest is %s at %sx. Top: %s. Lowest is %s at %sx."):format(sliced111[1].name, tostring(sliced111[1].mult), table.concat(tbl22, ", "), sliced112.name, tostring(sliced112.mult)) .. "  <- these are the live values. Ignore any trait multiplier table you remember; it is out of date."
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if sliced105 then
			if sliced109 then
				tbl21[#tbl21 + 1] = "EXACT INCOME: " .. sliced109 .. "  <- use this figure; do not recompute it. THIS LINE OUTRANKS EVERY OTHER LINE: if the question asks HOW MUCH something makes/earns/produces, the answer is the NUMBER here - never a brainrot NAME taken from the new-brainrot or roster lines."
			end
		end

		if sliced104 then
			local sliced111 = _G.__RiddlerReadDevBases()

			if #sliced111 > 0 then
				local tbl22 = {}

				for _, sliced112 in ipairs(sliced111) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl22[#tbl22 + 1] = ("%s is SPAWNED RIGHT NOW%s%s"):format(sliced112.event, sliced112.skin and " wearing the " .. sliced112.skin .. " base skin" or "", sliced112.timeLeft and ", " .. sliced112.timeLeft .. " left" or "")
				end

				tbl21[#tbl21 + 1] = "DEVELOPER BASE EVENT: " .. table.concat(tbl22, "; ") .. "  <- when the riddle says \"my base\" it means THIS one. If the skin is not stated on this line, the client could not read it: answer a skin question with your best guess from the game's base skins plus an ALT - NEVER with the words unknown, unreadable, or none."
			else
				tbl21[#tbl21 + 1] = "DEVELOPER BASE EVENT: none spawned right now (Sammy's Base / Caylus Base / Steak's Base / Rusty's Base are all down). NEVER write NONE, N/A or UNKNOWN as part of a code: if the riddle itself names the base event (\"the spydersammy base event\", \"my base\"), answer that name - SAMMYSBASE - and its usual skin as a best guess."
			end

			local sliced112 = _G.__RiddlerReadBases()

			if #sliced112 > 0 then
				local tbl22 = {}

				for _, sliced113 in ipairs(sliced112) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl22[#tbl22 + 1] = ("%s's base, %s skin, tier %s"):format(sliced113.owner or "unknown", sliced113.skin or "no", tostring(sliced113.tier))
				end

				tbl21[#tbl21 + 1] = "PLAYER BASES IN THIS SERVER: " .. table.concat(tbl22, "; ") .. "  <- these belong to ORDINARY PLAYERS, including whoever is running this script. A riddle asking about \"my base\" is NOT asking about any of these."
			end
		end

		if sliced99 or sliced101 then
			local sliced111 = slicedfn58()

			if #sliced111 > 0 then
				local tbl22 = {}
				local tbl23 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
				local tbl24 = {}
				local tbl25 = {}

				local function slicedfn60(arg2)
					if type(arg2) == "string" and arg2 ~= "" and not tbl25[arg2] then
						tbl25[arg2] = true
						tbl24[#tbl24 + 1] = arg2
					end
				end

				for _, sliced112 in ipairs(sliced111) do
					tbl22[#tbl22 + 1] = sliced112.timeLeft and ("%s (%s left)"):format(sliced112.name, sliced112.timeLeft) or sliced112.name  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced113 = _G.__RiddlerEventToMutation[sliced112.name]

					if sliced113 then
						tbl23[#tbl23 + 1] = sliced113
					end

					slicedfn60(_G.__RiddlerEventToTrait[sliced112.name])
					slicedfn60(sliced112.name)
				end

				tbl21[#tbl21 + 1] = "EVENTS RUNNING RIGHT NOW: " .. table.concat(tbl22, ", ")

				if #tbl23 > 0 then
					tbl21[#tbl21 + 1] = "MUTATION RUNNING RIGHT NOW: " .. table.concat(tbl23, ", ") .. "  <- this is the answer to \"the mutation running now\" / \"the one we are in\""  -- LEAKED BY SLICED | discord.gg/pubmethod
				else
					tbl21[#tbl21 + 1] = "MUTATION RUNNING RIGHT NOW: none (the live events above do not grant a mutation)"
				end

				if #tbl24 > 0 then
					tbl21[#tbl21 + 1] = "TRAIT RUNNING RIGHT NOW: " .. table.concat(tbl24, " or ") .. "  <- this is the answer to \"the trait running now\". Prefer the FIRST spelling; the others are the same trait written differently."
				else
					tbl21[#tbl21 + 1] = "TRAIT RUNNING RIGHT NOW: none"
				end
			else
				tbl21[#tbl21 + 1] = "EVENTS RUNNING RIGHT NOW: none"  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl21[#tbl21 + 1] = "MUTATION RUNNING RIGHT NOW: none"
				tbl21[#tbl21 + 1] = "TRAIT RUNNING RIGHT NOW: none"
			end
		end

		if sliced100 then
			local str9 = nil

			for k, sliced111 in pairs(sliced86:GetAttributes()) do
				local match = tostring(k):match("^(%d+)xServerLuckEvent$")

				if match and sliced111 == true then
					str9 = match .. "x"  -- LEAKED BY SLICED | discord.gg/pubmethod
					break
				else
					str9 = nil
				end
			end

			local activeEvents = playerGui:FindFirstChild("ActiveEvents")
			local activeEvents2 = activeEvents and activeEvents:FindFirstChild("ActiveEvents")
			local luck = activeEvents2 and activeEvents2:FindFirstChild("Luck")
			local visible = luck and luck.Visible
			local textLabel = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

			if visible then
				textLabel = luck:FindFirstChildWhichIsA("TextLabel", true)
				textLabel = textLabel and textLabel.Text or nil
			end

			local flag25

			if str9 then
				local upper = str9.upper
				local str10 = ("SERVER LUCK RUNNING RIGHT NOW: %s luck (say it as %s, e.g. %sLUCK or LUCK%s)"):format(str9, str9:upper(), str9:upper(), upper(str9))

				if textLabel and textLabel ~= "" then
					str10 ..= (" - %s left"):format(textLabel)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				tbl21[#tbl21 + 1] = str10
				flag25 = true
			else
				local visible2 = luck and luck.Visible
				flag25 = false

				if visible2 then
					local image = nil

					for _, descendant in ipairs(luck:GetDescendants()) do
						if descendant:IsA("ImageLabel") and descendant.Image ~= "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
							image = descendant.Image
							break
						else
							image = nil
						end
					end

					local sliced111 = slicedfn34(sliced86.Datas:FindFirstChild("ServerLuck"))
					local flag26 = image and type(sliced111) == "table"
					local sliced112 = nil

					if flag26 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						sliced112 = nil

						for _, sliced113 in pairs(sliced111) do
							if type(sliced113) == "table" and sliced113.Icon and tostring(sliced113.Icon) == image then
								sliced112 = sliced113
								break
							else
								sliced112 = nil
							end
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					local str10

					if sliced112 and sliced112.Id then
						str10 = ("SERVER LUCK RUNNING RIGHT NOW: %s"):format(tostring(sliced112.Id))
					else
						str10 = "SERVER LUCK RUNNING RIGHT NOW: yes (multiplier not readable)"
					end

					if textLabel and textLabel ~= "" then
						str10 ..= (" - %s left"):format(textLabel)
					end

					tbl21[#tbl21 + 1] = str10  -- LEAKED BY SLICED | discord.gg/pubmethod
					flag25 = true
				end
			end

			if not flag25 then
				tbl21[#tbl21 + 1] = "SERVER LUCK RUNNING RIGHT NOW: LUCK (no multiplier is active at this moment; if the riddle still asks for \"the luck running\", it has just started and the client cannot see it yet - write that part as LUCK, never NONE or NO)"
			end

			local function slicedfn60(arg2)
				if type(arg2) ~= "number" or arg2 <= 0 then
					return ""
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
				arg2 = arg2 > 1e9 and arg2 - _G.__RiddlerServerNow() or arg2
				if arg2 <= 0 then
					return ""
				end
				local floor2 = math.floor
				return (" - %d:%02d left"):format(math.floor(arg2 / 60), floor2(arg2 % 60))
			end

			local attribute = sliced86:GetAttribute("FuseMachineLuck")
			local attribute2 = sliced86:GetAttribute("FuseMachineLuckTimer")
			local sliced111 = "number"  -- LEAKED BY SLICED | discord.gg/pubmethod
			local flag26 = type(attribute) == sliced111 and attribute > 1

			if not flag26 then
				local sliced112 = "number"
				flag26 = type(attribute2) == sliced112 and attribute2 > 0
			end

			if flag26 then
				tbl21[#tbl21 + 1] = ("FUSE MACHINE LUCK RUNNING RIGHT NOW: %sx%s"):format(tostring(attribute or "?"), slicedfn60(attribute2))
			else
				tbl21[#tbl21 + 1] = "FUSE MACHINE LUCK RIGHT NOW: FUSELUCK (no fuse machine multiplier is active; if asked, write FUSELUCK - never NONE, NO or NOTACTIVE)"
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			local attribute3 = sliced86:GetAttribute("RNGMachineLuck")
			local attribute4 = sliced86:GetAttribute("RNGMachineLuckTimer")

			if attribute3 == true or type(attribute4) == "number" and attribute4 > 0 then
				tbl21[#tbl21 + 1] = "RNG MACHINE LUCK RUNNING RIGHT NOW: yes (2x)" .. slicedfn60(attribute4)
			else
				tbl21[#tbl21 + 1] = "RNG MACHINE LUCK RIGHT NOW: RNGLUCK (no RNG machine luck is active; if asked, write RNGLUCK - never NONE, NO or NOTACTIVE)"
			end

			tbl21[#tbl21 + 1] = "LUCKY BASE EVENT: " .. (sliced86:GetAttribute("LuckyBaseEvent") == true and "running right now" or "not running")
			local slicedn34 = #tbl21 + 1
			local sliced112 = true  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl21[slicedn34] = "BEE LUCKY BLOCK EVENT: " .. (sliced86:GetAttribute("BeeLuckyBlockEvent") == sliced112 and "running right now" or "not running")
			tbl21[#tbl21 + 1] = "  <- \"the luck running right now\" with no machine named means the SERVER LUCK line. Fuse machine luck and RNG machine luck are separate and only count when the question names that machine."
		end

		if sliced99 or sliced100 or sliced101 then
			local tbl22 = {}

			for k, sliced111 in pairs(sliced86:GetAttributes()) do
				local str9 = tostring(k)
				local flag25 = sliced111 == true
				local pos

				if flag25 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					pos = str9:find("Event") or str9:find("Active")
				else
					pos = flag25
				end

				if pos then
					tbl22[#tbl22 + 1] = str9
				elseif str9 == "FuseMachineLuck" and tonumber(sliced111) and tonumber(sliced111) > 1 then
					tbl22[#tbl22 + 1] = ("FuseMachineLuck=%sx"):format(tostring(sliced111))
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			if #tbl22 > 0 then
				table.sort(tbl22)
				tbl21[#tbl21 + 1] = "ACTIVE STATE FLAGS: " .. table.concat(tbl22, ", ")
			end

			local match = tostring(game.Name or ""):match("^%s*(%[.-%])")

			if match then
				tbl21[#tbl21 + 1] = "SERVER EVENT TAG: " .. match
			end
		end

		local str9 = tostring(arg or ""):lower():gsub("%s+", " ")  -- LEAKED BY SLICED | discord.gg/pubmethod

		local tbl22 = {
			findAnimals = _G.__RiddlerFindAnimals,
			subjectOf = _G.__RiddlerSubjectOf,
			classify = _G.__SabClassifyDrop,
			names = function()
				if not _G.__RiddlerPickNames then
					local riddlerPickNames = {}

					for _, sliced111 in ipairs(_G.__RiddlerAnimalNames()) do
						riddlerPickNames[#riddlerPickNames + 1] = sliced111.name
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					_G.__RiddlerPickNames = riddlerPickNames
				end

				return _G.__RiddlerPickNames
			end,
		}

		local ok, result, result2 = pcall(_G.__RiddlerPickMemory, arg, _G.__RiddlerRecent, os.time(), tbl22)
		_G.RiddlerLastMemory = ok and tostring(result2) .. ": " .. #result or "error: " .. tostring(result)

		if ok and type(result) == "table" and #result > 0 then
			local tbl23 = {}

			for _, sliced111 in ipairs(result) do  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl23[#tbl23 + 1] = ("[%s] %s"):format(sliced111.when, sliced111.text)
			end

			if result2 == "relevant" then
				tbl21[#tbl21 + 1] = "WHAT HE SAID EARLIER THIS EVENT THAT THIS QUESTION POINTS BACK TO, oldest first: " .. table.concat(tbl23, "  //  ") .. "  <- the fact the question needs is in these lines; use it exactly as he said it."
			else
				tbl21[#tbl21 + 1] = "WHAT THE DEVELOPER ANNOUNCED BEFORE THIS, oldest first: " .. table.concat(tbl23, "  //  ") .. "  <- if the question refers back to something he already said (a number, a name, \"it\", \"that one\", \"the brainrot\"), the answer is in these lines. Ignore them otherwise."
			end
		end

		local str10 = " " .. str9:gsub("[^%w]+", " ") .. " "
		local sliced111, sliced112, sliced113 = _G.__RiddlerSubjectOf(arg)  -- LEAKED BY SLICED | discord.gg/pubmethod
		local riddlerPrize = sliced113 or _G.__RiddlerPrize

		if sliced112 and type(riddlerPrize) == "table" then
			local str11 = ""

			pcall(function()
				local Animals = require(sliced86.Datas.Animals)

				for _, Animal in pairs(Animals) do
					if type(Animal) == "table" and Animal.DisplayName == riddlerPrize.name then
						local sliced114 = "table"
						local source = type(Animal.ObtainedFrom) == sliced114 and Animal.ObtainedFrom.Source or Animal.ObtainedFrom
						str11 = (" It is %s rarity%s, %s/s."):format(tostring(Animal.Rarity or "?"), source and ", from " .. tostring(source) or "", tostring(Animal.Generation or "?"))  -- LEAKED BY SLICED | discord.gg/pubmethod
						break
					end
				end
			end)

			local t = riddlerPrize.t
			local flag25 = os.time() - t < 90 and "just now"

			if not flag25 then
				local t2 = riddlerPrize.t
				flag25 = os.time() - t2 < 600 and "a few minutes ago"
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			flag25 = flag25 or "earlier this event"
			local insert = table.insert
			local sliced114 = 1
			local str12 = "THE BRAINROT HE MEANS IS %s. He %s \"%s\" %s and has mentioned no other since, so \"the brainrot\", \"the prize\", \"it\" in this riddle = %s (written in a code as %s).%s Include %s itself in the code ONLY where the riddle asks for its name; \"the color of the brainrot\" alone is just the colour word."
			local format = str12.format
			local str13 = riddlerPrize.name:upper()
			local str14 = riddlerPrize.prize and "announced the prize:" or "said"
			local riddlerCodeName = _G.__RiddlerCodeName
			local name = riddlerPrize.name
			insert(tbl21, sliced114, format(str12, str13, str14, riddlerPrize.text, flag25, riddlerPrize.name:upper(), _G.__RiddlerCodeName(riddlerPrize.name), str11, riddlerCodeName(name)))  -- LEAKED BY SLICED | discord.gg/pubmethod
			local match = tostring(riddlerPrize.text):match("(%d[%d,%.]*)")

			if match and not riddlerPrize.prize and (str10:find(" how many ", 1, true) or str10:find(" how much ", 1, true) or str10:find(" the number ", 1, true) or str10:find(" that number ", 1, true)) then
				local text = riddlerPrize.text
				table.insert(tbl21, 1, ("THE NUMBER HE STATED ABOUT %s IS %s (from \"%s\"). \"how many does it have\" / \"how many\" / \"the number\" here = %s, digits only."):format(riddlerPrize.name:upper(), match, text, match))
			end
		end

		local riddlerPrizeTemplate = _G.__RiddlerPrizeTemplate
		local flag25 = type(riddlerPrizeTemplate) == "table" and riddlerPrizeTemplate.riddle == arg

		if flag25 then
			flag25 = os.time() - (riddlerPrizeTemplate.t or 0) < 30  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		if flag25 then
			table.insert(tbl21, 1, ("THE CODE IS ALREADY BUILT EXCEPT ONE PART: %s - where [COLOUR] stands for the single colour word of %s. Replace [COLOUR] with that colour and change NOTHING else: no other names, numbers or words. If you do not know the colour, use your best guess and offer an ALT."):format(riddlerPrizeTemplate.code, riddlerPrizeTemplate.name:upper()))
		end

		if sliced111 and (str10:find(" color ", 1, true) or str10:find(" colour ", 1, true) or str10:find(" colored ", 1, true) or str10:find(" colors ", 1, true) or str10:find(" colours ", 1, true) or str10:find(" coloured ", 1, true)) then
			local riddlerColourOf = _G.__RiddlerColourOf and _G.__RiddlerColourOf(sliced111)
			local riddlerFindAnimals = _G.__RiddlerFindAnimals and _G.__RiddlerFindAnimals(arg) or {}

			if #riddlerFindAnimals > 1 then
				table.sort(riddlerFindAnimals, function(arg2, arg3)
					local pos = str10:find(" " .. arg2:lower():gsub("[^%w]+", " ") .. " ", 1, true) or 1e9  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced114 = " "
					local sliced115 = true
					return pos < (str10:find(" " .. arg3:lower():gsub("[^%w]+", " ") .. sliced114, 1, sliced115) or 1e9)
				end)

				local tbl23 = {}

				for _, riddlerFindAnimal in ipairs(riddlerFindAnimals) do
					tbl23[#tbl23 + 1] = ("%s IS %s"):format(riddlerFindAnimal:upper(), _G.__RiddlerColourOf(riddlerFindAnimal) or "UNKNOWN (best guess)")
				end

				table.insert(tbl21, 1, "COLOURS, in the order the riddle names them: " .. table.concat(tbl23, "; ") .. ".")
			elseif riddlerColourOf then  -- LEAKED BY SLICED | discord.gg/pubmethod
				if str10:find(" plus ", 1, true) or str10:find(" and ", 1, true) or str10:find(",", 1, true) or str10:find(" then ", 1, true) then
					local upper = sliced111.upper
					table.insert(tbl21, 1, ("THE COLOUR OF %s IS %s - that is only the %s part of the code; every other part (another colour, a name, a number) is worked out on its own."):format(sliced111:upper(), riddlerColourOf, upper(sliced111)))
				else
					table.insert(tbl21, 1, ("THE COLOUR OF %s IS %s. Write it as the single word %s."):format(sliced111:upper(), riddlerColourOf, riddlerColourOf))
				end
			else
				tbl21[#tbl21 + 1] = ("NO COLOUR IS KNOWN FOR %s - nothing above or below says what colour it is."):format(sliced111:upper()) .. " Do not reuse a colour from another brainrot; give your own best guess from its name and offer an ALT."
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		if sliced111 and (str10:find(" exist", 1) or str10:find(" how many ", 1, true)) then
			local ok2, result3 = pcall(_G.__RiddlerExistCounts)

			if ok2 then
				local sliced114 = "table"
				ok2 = type(result3) == sliced114
			end

			if ok2 and #result3 > 0 then
				local flag26 = false

				for _, sliced114 in ipairs(result3) do
					if sliced114.name == sliced111 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						flag26 = true
						break
					else
						flag26 = false
					end
				end

				if not flag26 then
					table.insert(tbl21, 1, ("%s HAS NO PUBLIC EXIST COUNT - the game does not publish one, so no number here or anywhere above is its count. Never invent one and never use the giveaway count as its exist count."):format(sliced111:upper()))
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		local str11 = " " .. arg:lower():gsub("[^%w]", " ") .. " "
		local pos = str11:find(" best ", 1, true) or str11:find(" strongest ", 1, true) or str11:find(" top ", 1, true)
		local sliced114 = nil

		if pos then
			sliced114 = nil

			for _, sliced115 in ipairs({ "brainrot god", "secret", "mythic", "legendary", "epic", "rare", "common" }) do
				if str11:find(" " .. sliced115 .. " ", 1, true) then
					sliced114 = sliced115
					break  -- LEAKED BY SLICED | discord.gg/pubmethod
				else
					sliced114 = nil
				end
			end
		end

		if sliced114 then
			local sliced115 = slicedfn34(sliced86:FindFirstChild("Datas") and sliced86.Datas:FindFirstChild("Animals"))
			local tbl23 = {}

			if type(sliced115) == "table" then
				for _, sliced116 in pairs(sliced115) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					local displayName = type(sliced116) == "table" and sliced116.DisplayName

					if displayName then
						displayName = tostring(sliced116.Rarity or ""):lower() == sliced114
					end

					if displayName then
						displayName = (tonumber(sliced116.Generation) or 0) > 0
					end

					if displayName then
						tbl23[#tbl23 + 1] = { n = sliced116.DisplayName, g = tonumber(sliced116.Generation) }
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end

			table.sort(tbl23, function(arg2, arg3)
				return arg2.g > arg3.g
			end)

			if #tbl23 > 0 then
				local function slicedfn60(arg2)
					if arg2 >= 1e9 then
						return ("%.4gB"):format(arg2 / 1e9)
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					if arg2 >= 1000000 then
						return ("%.4gM"):format(arg2 / 1000000)
					end

					if arg2 >= 1000 then
						return ("%.4gK"):format(arg2 / 1000)
					end
					return tostring(arg2)
				end

				local tbl24 = {}

				for i = 1, math.min(3, #tbl23) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					tbl24[#tbl24 + 1] = ("%s %s (%s/s)"):format(i == 1 and "1st" or i == 2 and "2nd" or "3rd", tbl23[i].n, slicedfn60(tbl23[i].g))
				end

				table.insert(tbl21, 1, ("BEST %s RIGHT NOW, by income, live from the game: %s.  <- the best/strongest %s is the 1st one. This changes every update; answer from THIS line, never from memory."):format(sliced114:upper(), table.concat(tbl24, "; "), sliced114))
			end
		end

		local riddlerTacoLine = _G.__RiddlerTacoLine
		local pos2

		if riddlerTacoLine then
			pos2 = arg:lower():find("taco", 1, true) or arg:lower():find("merchant", 1, true)
		else  -- LEAKED BY SLICED | discord.gg/pubmethod
			pos2 = riddlerTacoLine
		end

		if pos2 then
			tbl21[#tbl21 + 1] = _G.__RiddlerTacoLine
		end

		if _G.__RiddlerBeeLine and (arg:lower():find("bee", 1, true) or arg:lower():find("honey", 1, true) or arg:lower():find("merchant", 1, true)) then
			tbl21[#tbl21 + 1] = _G.__RiddlerBeeLine
		end

		local sliced115 = _G.__RiddlerNYTime()
		tbl21[#tbl21 + 1] = "CURRENT MONTH: " .. os.date("!%B", sliced115):upper()  -- LEAKED BY SLICED | discord.gg/pubmethod
		tbl21[#tbl21 + 1] = "CURRENT YEAR: " .. os.date("!%Y", sliced115)
		tbl21[#tbl21 + 1] = "TODAY'S DATE (the developer's clock, New York time): " .. os.date("!%Y-%m-%d", sliced115)
		tbl21[#tbl21 + 1] = "DAY OF THE MONTH TODAY: " .. tostring(tonumber(os.date("!%d", sliced115))) .. "  <- \"the date\", \"today's date\", \"date of the month\" = this number, no leading zero."
		return table.concat(tbl21, "\n")
	end
end

do
	do
		do
			do  -- LEAKED BY SLICED | discord.gg/pubmethod
				_G.__RiddlerNameCandidates = function(arg)
					local str8 = tostring(arg or ""):lower()
					if str8 == "" then
						return nil
					end
					local datas = sliced86:FindFirstChild("Datas")
					local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
					if type(sliced99) ~= "table" then
						return nil
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					local tbl19 = {
						brainrot = true,
						brainrots = true,
						brain = true,
						brainrotr = true,
						what = true,
						which = true,
						that = true,
						this = true,
						with = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						from = true,
						does = true,
						much = true,
						make = true,
						makes = true,
						earn = true,
						earns = true,
						produce = true,
						produces = true,
						generate = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						generates = true,
						income = true,
						name = true,
						looks = true,
						like = true,
						game = true,
						added = true,
						update = true,
						newest = true,
						latest = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						right = true,
						now = true,
						plus = true,
						second = true,
						per = true,
						the = true,
						["and"] = true,
						new = true,
						["for"] = true,
						["in"] = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						is = true,
						["do"] = true,
					}

					local tbl20 = {}

					for match in str8:gmatch("%a+") do
						if #match >= 4 and not tbl19[match] then
							tbl20[match] = true
						end
					end

					if next(tbl20) == nil then  -- LEAKED BY SLICED | discord.gg/pubmethod
						return nil
					end

					local function slicedfn60(arg2, arg3, arg4)
						if math.abs(#arg2 - #arg3) > arg4 then
							return false
						end
						local tbl21 = {}

						for i = 0, #arg3 do
							tbl21[i] = i
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						for i = 1, #arg2 do
							local tbl22 = { [0] = i }
							local sliced100 = i

							for i2 = 1, #arg3 do
								tbl22[i2] = math.min(tbl21[i2] + 1, tbl22[i2 - 1] + 1, tbl21[i2 - 1] + (arg2:sub(i, i) == arg3:sub(i2, i2) and 0 or 1))

								if tbl22[i2] < sliced100 then
									sliced100 = tbl22[i2]
								end
							end

							if sliced100 > arg4 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								return false
							end
							tbl21 = tbl22
						end

						return tbl21[#arg3] <= arg4
					end

					local function slicedfn61(arg2, arg3)
						if arg2 == arg3 then
							return true
						end  -- LEAKED BY SLICED | discord.gg/pubmethod
						local slicedn34 = math.min(#arg2, #arg3)
						local slicedn35 = 0

						for i = 1, slicedn34 do
							if arg2:sub(i, i) == arg3:sub(i, i) then
								slicedn35 = i
								continue
							end
							break
						end

						if not (slicedn35 >= 5) then  -- LEAKED BY SLICED | discord.gg/pubmethod
							if slicedn35 >= 4 and slicedn35 >= slicedn34 - 1 then
								return true
							end

							if slicedn35 >= 3 and slicedn34 >= 5 then
								if slicedfn60(arg2, arg3, slicedn34 >= 8 and 2 or 1) then
									return true
								end
							end

							return false
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						return true
					end

					local tbl21 = {}

					for k, sliced100 in pairs(sliced99) do
						if type(sliced100) == "table" then
							local str9 = tostring(sliced100.DisplayName or k)
							local slicedn34 = 0

							for match in str9:lower():gmatch("%a+") do
								if #match >= 4 then
									for k2 in pairs(tbl20) do  -- LEAKED BY SLICED | discord.gg/pubmethod
										if slicedfn61(k2, match) then
											slicedn34 += 1
											break
										end
									end
								end
							end

							if slicedn34 > 0 then
								tbl21[#tbl21 + 1] = { name = str9, hits = slicedn34 }
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					if #tbl21 == 0 then
						return nil
					end

					table.sort(tbl21, function(arg2, arg3)
						if arg2.hits ~= arg3.hits then
							return arg2.hits > arg3.hits
						end
						return arg2.name < arg3.name  -- LEAKED BY SLICED | discord.gg/pubmethod
					end)

					local tbl22 = {}

					for i = 1, math.min(8, #tbl21) do
						tbl22[#tbl22 + 1] = tbl21[i].name
					end

					return tbl22
				end

				_G.__RiddlerSourceRoster = function(arg)
					local str8 = tostring(arg or ""):lower()
					if str8 == "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
						return nil
					end
					local datas = sliced86:FindFirstChild("Datas")
					local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
					if type(sliced99) ~= "table" then
						return nil
					end

					local tbl19 = {
						the = true,
						this = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						was = true,
						obtained = true,
						from = true,
						s = true,
						new = true,
						year = true,
						years = true,
						event = true,
						machine = true,
						craft = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
						fuse = true,
						code = true,
						codes = true,
					}

					local tbl20 = {}

					for k, sliced100 in pairs(sliced99) do
						if type(sliced100) == "table" and type(sliced100.ObtainedFrom) == "table" and sliced100.ObtainedFrom.Source then
							local str9 = tostring(sliced100.ObtainedFrom.Source)
							local tbl21 = tbl20[str9]

							if not tbl21 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								tbl21 = {}
								tbl20[str9] = tbl21
							end

							tbl21[#tbl21 + 1] = tostring(sliced100.DisplayName or k)
						end
					end

					local slicedn34 = 0
					local tbl21 = nil

					for k in pairs(tbl20) do
						local slicedn35 = 0  -- LEAKED BY SLICED | discord.gg/pubmethod

						for match in k:lower():gsub("'", ""):gmatch("%a+") do
							if not tbl19[match] and #match >= 3 and str8:find(match, 1, true) then
								slicedn35 += 1
							end
						end

						if slicedn34 < slicedn35 then
							tbl21 = { k }
							slicedn34 = slicedn35
						elseif slicedn35 == slicedn34 and slicedn35 > 0 then
							tbl21[#tbl21 + 1] = k  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					if not (not tbl21 or slicedn34 < 1) then
						if slicedn34 == 1 and #tbl21 > 1 then
							return nil
						end
						local tbl22 = {}

						for _, sliced100 in ipairs(tbl21) do
							local sliced101 = tbl20[sliced100]

							if #sliced101 <= 30 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								table.sort(sliced101)
								tbl22[#tbl22 + 1] = ("%s (%d): %s"):format(sliced100, #sliced101, table.concat(sliced101, "; "))
							end
						end

						if #tbl22 == 0 then
							return nil
						end
						return table.concat(tbl22, "  ||  ")
					end

					return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				_G.__RiddlerFactNames = {
					"ASTROWORLD",
					"TRAVISSCOTT",
					"SPYDERSAMMY",
					"SAMBRAKTA",
					"SKRILLA",
					"ICEMAN",
					"BRAZIL",
					"BRAZILIANSPYDER",  -- LEAKED BY SLICED | discord.gg/pubmethod
					"FEBRUARY",
					"GROWAGARDEN",
					"RACCOONIJANDELINI",
					"JANDEL",
				}

				_G.__RiddlerSnapSpelling = function(arg)
					local str8 = tostring(arg or ""):upper():gsub("%W", "")
					if #str8 < 6 then
						return arg, false
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
					local datas = sliced86:FindFirstChild("Datas")
					local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
					local sliced100 = "table"
					if type(sliced99) ~= sliced100 then
						return arg, false
					end

					local tbl19 = {
						"SPYDERSAMMY",
						"SAMMY",
						"JANUARY",  -- LEAKED BY SLICED | discord.gg/pubmethod
						"FEBRUARY",
						"MARCH",
						"APRIL",
						"MAY",
						"JUNE",
						"JULY",
						"AUGUST",
						"SEPTEMBER",
						"OCTOBER",
						"NOVEMBER",  -- LEAKED BY SLICED | discord.gg/pubmethod
						"DECEMBER",
					}

					local str9 = str8
					local str10 = ""
					local str11 = ""

					for i = 1, 4 do
						local match = str9:match("(%d+)$")
						local flag24 = match and #str9 - #match >= 6
						local flag25 = false

						if flag24 then  -- LEAKED BY SLICED | discord.gg/pubmethod
							str9 = str9:sub(1, #str9 - #match)
							str10 = match .. str10
							flag25 = true
						end

						for _, sliced101 in ipairs(tbl19) do
							if #str9 - #sliced101 >= 6 and str9:sub(-#sliced101) == sliced101 then
								str9 = str9:sub(1, #str9 - #sliced101)
								str10 = sliced101 .. str10
								flag25 = true
								break  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end

						local match2 = str9:match("^(%d+)")

						if match2 and #str9 - #match2 >= 6 then
							str11 ..= match2
							str9 = str9:sub(#match2 + 1)
							flag25 = true
						end

						for _, sliced101 in ipairs(tbl19) do
							if sliced101 ~= "MAY" and #str9 - #sliced101 >= 6 and str9:sub(1, #sliced101) == sliced101 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								str11 ..= sliced101
								str9 = str9:sub(#sliced101 + 1)
								flag25 = true
								break
							end
						end

						if flag25 then
							continue
						end
						break  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if #str9 < 6 then
						return arg, false
					end

					local function slicedfn60(arg2, arg3)
						if math.abs(#arg2 - #arg3) > 2 then
							return 3
						end
						local tbl20 = {}

						for i = 0, #arg3 do  -- LEAKED BY SLICED | discord.gg/pubmethod
							tbl20[i] = i
						end

						for i = 1, #arg2 do
							local tbl21 = { [0] = i }
							local sliced101 = i

							for i2 = 1, #arg3 do
								tbl21[i2] = math.min(tbl20[i2] + 1, tbl21[i2 - 1] + 1, tbl20[i2 - 1] + (arg2:sub(i, i) == arg3:sub(i2, i2) and 0 or 1))

								if tbl21[i2] < sliced101 then
									sliced101 = tbl21[i2]
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end

							if sliced101 > 2 then
								return 3
							end
							tbl20 = tbl21
						end

						return tbl20[#arg3]
					end

					local flag24 = false
					local tbl20 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
					local tbl21 = {}

					local function slicedfn61(arg2)
						if arg2 == str9 then
							flag24 = true
							return true
						end

						if #arg2 >= 6 and math.abs(#arg2 - #str9) <= 2 and not tbl21[arg2] then
							local sliced101 = 2

							if slicedfn60(str9, arg2) <= sliced101 then
								tbl21[arg2] = true  -- LEAKED BY SLICED | discord.gg/pubmethod
								tbl20[#tbl20 + 1] = arg2
							end
						end


						return false
					end

					for k, sliced101 in pairs(sliced99) do
						if type(sliced101) ~= "table" then
							continue
						elseif not slicedfn61(tostring(sliced101.DisplayName or k):upper():gsub("%W", "")) then
							continue  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						break
					end

					if not flag24 then
						local sliced101 = ipairs
						local riddlerFactNames = _G.__RiddlerFactNames or {}

						for _, riddlerFactName in sliced101(riddlerFactNames) do
							if not slicedfn61(riddlerFactName) then
								continue
							end  -- LEAKED BY SLICED | discord.gg/pubmethod
							break
						end
					end

					if flag24 or #tbl20 ~= 1 then
						return arg, false
					end
					_G.RiddlerLastSnap = ("%s -> %s%s%s"):format(arg, str11, tbl20[1], str10)
					return str11 .. tbl20[1] .. str10, true
				end

				_G.__RiddlerBrainrotExists = function(arg)  -- LEAKED BY SLICED | discord.gg/pubmethod
					local str8 = tostring(arg or ""):upper():gsub("%W", "")
					if str8 == "" then
						return false
					end
					local datas = sliced86:FindFirstChild("Datas")
					local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
					local sliced100 = "table"
					if type(sliced99) ~= sliced100 then
						return true
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					for k, sliced101 in pairs(sliced99) do
						if type(sliced101) ~= "table" then
							continue
						end
						local str9 = tostring(sliced101.DisplayName or k):upper():gsub("%W", "")
						if str9 ~= "" and (str9 == str8 or str8:find(str9, 1, true)) then
							return true, str9
						end
					end

					return false  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				do
					local tbl19 = {
						"which brainrot",
						"what brainrot",
						"the brainrot that",
						"brainrot that is",
						"brainrot that looks",
						"looks like",
						"shaped like",  -- LEAKED BY SLICED | discord.gg/pubmethod
						"wearing",
						"holding",
						"brainrot with a",
						"brainrot with the",
					}

					_G.__RiddlerCheckDescribed = function(arg, arg2, arg3)
						if not arg3 then
							return nil
						end
						local str8 = tostring(arg or ""):lower()  -- LEAKED BY SLICED | discord.gg/pubmethod
						local flag24 = false

						for _, sliced99 in ipairs(tbl19) do
							if str8:find(sliced99, 1, true) then
								flag24 = true
								break
							end
						end

						if not flag24 then
							return nil
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						if str8:find(" plus ", 1, true) or str8:find(" and ", 1, true) or str8:find("+", 1, true) then
							return nil
						end

						if _G.__RiddlerBrainrotExists(arg2) then
							return nil
						end
						return ("%s is not a brainrot in this game"):format(tostring(arg2))
					end
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			do
				local tbl19 = {
					"new",
					"newest",
					"just added",
					"just got added",
					"got added",
					"was added",
					"added to",
					"just came out",  -- LEAKED BY SLICED | discord.gg/pubmethod
					"latest",
					"this update",
					"in the update",
				}

				local function slicedfn60(arg)
					return (tostring(arg or ""):upper():gsub("%W", ""))
				end

				_G.__RiddlerPinNewGear = function(arg, arg2)
					if type(arg2) ~= "string" or arg2 == "" then
						return arg2, false  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
					local value = select(2, arg2:gsub("%a", ""))
					local sliced99 = 0
					if select(2, arg2:gsub("%d", "")) > sliced99 and value <= 2 then
						return arg2, false
					end
					local str8 = tostring(arg or ""):lower()
					if str8:find("how many", 1, true) or str8:find("count", 1, true) or str8:find("total number", 1, true) then
						return arg2, false
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					if not (str8:find("gear", 1, true) or str8:find("tool", 1, true)) then
						return arg2, false
					end
					local flag24 = false

					for _, sliced100 in ipairs(tbl19) do
						if str8:find(sliced100, 1, true) then
							flag24 = true
							break
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					if not flag24 then
						return arg2, false
					end
					local ok, result = pcall(_G.__RiddlerSnapshotMeta)
					if not ok or type(result) ~= "table" then
						return arg2, false
					end
					local tbl20 = {}

					for _, sliced100 in ipairs(result) do
						if sliced100.kind == "gear" and sliced100.name and sliced100.name ~= "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
							tbl20[#tbl20 + 1] = sliced100.name
						end
					end

					if #tbl20 == 0 then
						return arg2, false
					end
					local sliced100 = slicedfn60(arg2)

					for _, sliced101 in ipairs(tbl20) do
						if slicedfn60(sliced101) == sliced100 then
							return arg2, false  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					local tbl21 = {}
					local tbl22 = {}

					for match in str8:gmatch("%a+") do
						if #match >= 4 and match ~= "gear" and match ~= "tool" and match ~= "gears" and match ~= "tools" and match ~= "added" and match ~= "newest" then
							for _, sliced101 in ipairs(tbl20) do
								local flag25 = not tbl22[sliced101]

								if flag25 then
									flag25 = slicedfn60(sliced101):lower():find(match, 1, true)  -- LEAKED BY SLICED | discord.gg/pubmethod
								end

								if flag25 then
									tbl22[sliced101] = true
									tbl21[#tbl21 + 1] = sliced101
								end
							end
						end
					end

					if #tbl21 == 1 then
						_G.RiddlerLastGearPin = ("%s -> %s"):format(arg2, tbl21[1])  -- LEAKED BY SLICED | discord.gg/pubmethod
						return tbl21[1], true
					end

					if #tbl20 == 1 then
						_G.RiddlerLastGearPin = ("%s -> %s"):format(arg2, tbl20[1])
						return tbl20[1], true
					end
					local items = sliced86:FindFirstChild("Items")

					if items then
						for _, child in ipairs(items:GetChildren()) do
							if child:IsA("Tool") and slicedfn60(child.Name) == sliced100 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								return arg2, false
							end
						end
					end

					_G.RiddlerLastGearPin = ("%s (not a gear) -> %s"):format(arg2, tbl20[1])
					return tbl20[1], true
				end
			end
		end

		do  -- LEAKED BY SLICED | discord.gg/pubmethod
			local tbl19 = {
				"new",
				"newest",
				"just added",
				"just got added",
				"got added",
				"was added",
				"added to",
				"just came out",
				"latest",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"this update",
				"in the update",
			}

			local tbl20 = {
				"running",
				"right now",
				"active",
				"currently",
				"happening",
				"going on",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"we are in",
				"we're in",
			}

			local tbl21 = {
				{ kind = "event", words = { "event" } },
				{ kind = "trait", words = { "trait" } },
				{
					kind = "mutation",
					words = { "mutation" },
				},  -- LEAKED BY SLICED | discord.gg/pubmethod
				{
					kind = "lucky block",
					words = {
						"lucky block",
						"luckyblock",
						"lucky-block",
					},
				},
				{
					kind = "rarity",  -- LEAKED BY SLICED | discord.gg/pubmethod
					words = { "rarity", "rarities" },
				},
				{
					kind = "fishing rod",
					words = { "fishing rod", " rod ", " rods " },
				},
			}

			local function slicedfn60(arg)
				return (tostring(arg or ""):upper():gsub("%W", ""))
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			_G.__RiddlerPinNewMeta = function(arg, arg2)
				local sliced99 = "string"
				if type(arg2) ~= sliced99 or arg2 == "" then
					return arg2, false
				end
				local str8 = arg2:upper():gsub("%s", "")
				if str8 == "YES" or str8 == "NO" then
					return arg2, false
				end
				local value = select(2, arg2:gsub("%a", ""))  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced100 = 0
				if select(2, arg2:gsub("%d", "")) > sliced100 and value <= 2 then
					return arg2, false
				end
				local str9 = tostring(arg or ""):lower()
				if str9 == "" then
					return arg2, false
				end

				if str9:find("how many", 1, true) or str9:find("count", 1, true) then
					return arg2, false  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				for _, sliced101 in ipairs(tbl20) do
					if str9:find(sliced101, 1, true) then
						return arg2, false
					end
				end

				local flag24 = false

				for _, sliced101 in ipairs(tbl19) do
					if str9:find(sliced101, 1, true) then
						flag24 = true  -- LEAKED BY SLICED | discord.gg/pubmethod
						break
					end
				end

				if not flag24 then
					return arg2, false
				end
				local sliced101 = " "
				local str10 = " " .. str9:gsub("[^%w]", " ") .. sliced101
				local kind = nil

				for _, sliced102 in ipairs(tbl21) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					for _, word in ipairs(sliced102.words) do
						if not (word:find(" ", 1, true) and word) then
						end

						if word:sub(1, 1) == " " and str10:find(word, 1, true) or word:sub(1, 1) ~= " " and str9:find(word, 1, true) then
							kind = sliced102.kind
							break
						end
					end

					if not kind then
						continue  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
					break
				end

				if not kind then
					return arg2, false
				end
				local ok, result = pcall(_G.__RiddlerSnapshotMeta)
				local flag25 = not ok

				if not flag25 then
					local sliced102 = "table"  -- LEAKED BY SLICED | discord.gg/pubmethod
					flag25 = type(result) ~= sliced102
				end

				if flag25 then
					return arg2, false
				end
				local tbl22 = {}

				for _, sliced102 in ipairs(result) do
					if sliced102.kind == kind and sliced102.name and sliced102.name ~= "" then
						tbl22[#tbl22 + 1] = sliced102.name
					end  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				if #tbl22 == 0 then
					return arg2, false
				end
				local sliced102 = slicedfn60(arg2)

				for _, sliced103 in ipairs(tbl22) do
					if slicedfn60(sliced103) == sliced102 then
						return arg2, false
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				local tbl23 = {}
				local tbl24 = {}

				for match in str9:gmatch("%a+") do
					if #match >= 4 and match ~= "added" and match ~= "newest" and match ~= "event" and match ~= "trait" and match ~= "mutation" and match ~= "lucky" and match ~= "block" and match ~= "rarity" then
						for _, sliced103 in ipairs(tbl22) do
							local flag26 = not tbl24[sliced103]

							if flag26 then
								flag26 = slicedfn60(sliced103):lower():find(match, 1, true)
							end

							if flag26 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								tbl24[sliced103] = true
								tbl23[#tbl23 + 1] = sliced103
							end
						end
					end
				end

				local sliced103

				if #tbl23 == 1 then
					sliced103 = tbl23[1]
				else  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced103 = nil

					if #tbl22 == 1 then
						sliced103 = tbl22[1]
					end
				end

				if not sliced103 then
					return arg2, false
				end

				_G.RiddlerLastMetaPin = ("%s -> %s (%s)"):format(arg2, sliced103, kind)
				return sliced103, true  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end
	end

	do
		local function slicedfn60(arg, arg2)
			for _, sliced99 in ipairs(arg2) do
				if arg:find(sliced99, 1, true) then
					return true
				end

				if sliced99:find(" ", 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced100, sliced101, sliced102 = sliced99:gmatch("%S+")
					local slicedn34 = 1
					local flag24 = true

					for k in sliced100, sliced101, sliced102 do
						local pos = arg:find(k, slicedn34, true)

						if not pos then
							flag24 = false
							break
						else
							slicedn34 = pos + #k  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					end

					if flag24 then
						return true
					end
				end
			end

			return false
		end

		local tbl19 = {  -- LEAKED BY SLICED | discord.gg/pubmethod
			"obtain",
			"get",
			"carpet",
			"brainrot track",
			"track",
			"no robux",
			"without robux",
			"free",
			"still available",
		}  -- LEAKED BY SLICED | discord.gg/pubmethod

		local tbl20 = {
			"besides spyder",
			"except spyder",
			"other than spyder",
			"excluding spyder",
			"not spyder",
			"apart from spyder",
			"besides the spyder",
			"except the spyder",
		}  -- LEAKED BY SLICED | discord.gg/pubmethod

		local tbl21 = {
			"merchant",
			"shop",
			"taco",
			"secret",
			"admin",
			"brainrot god",
			"common",
			"epic",
			"legendary",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"mythic",
			"festive",
			"spooky",
			"valentine",
			"easter",
			"summer",
			"honey",
			"patrick",
			"limited",
			"craft",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"fat sammy",
			"machine",
			"lucky",
			"wheel",
			"bee",
			"sold",
			"buy",
			"from the",
			"stock",
		}  -- LEAKED BY SLICED | discord.gg/pubmethod

		local tbl22 = {
			game = true,
			whole = true,
			entire = true,
			world = true,
			index = true,
		}

		local tbl23 = {
			" plus ",
			" and ",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"+",
			" with ",
			" my ",
			" then ",
			"&",
			"combined",
			" also ",
		}

		local tbl24 = {
			"SPYDERELEPHANT",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"HEADLESSHORSEMAN",
			"STRAWBERRYELEPHANT",
		}

		local function slicedfn61(arg)
			if not slicedfn60(arg, tbl21) then
				for match in arg:gmatch("in the (%a+)") do
					if not tbl22[match] then
						return true
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				return false
			end

			return true
		end

		_G.__RiddlerPinRarity = function(arg, arg2)
			if type(arg2) ~= "string" or arg2 == "" then
				return arg2, false
			end
			local str8 = tostring(arg or ""):lower()
			if str8 == "" then  -- LEAKED BY SLICED | discord.gg/pubmethod
				return arg2, false
			end

			if slicedfn60(str8, { "trait", "mutation", "event", "gear", "tool", "rebirth", "lucky block", "rod", "rarity tier" }) then
				return arg2, false
			end

			if slicedfn60(str8, { "exist count", "how many exist", "exists are there", "how many are there" }) then
				return arg2, false
			end

			if slicedfn60(str8, {
				"second",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"third",
				"fourth",
				"fifth",
				"2nd",
				"3rd",
				"fourth",
				"5th",
				"next rarest",
				"after the rarest",
			}) then  -- LEAKED BY SLICED | discord.gg/pubmethod
				return arg2, false
			end

			local sliced99 = slicedfn60(str8, { "rarest", "rarer", "least common", "hardest to find", "most rare" })
			local sliced100 = slicedfn60(str8:gsub("beside", " "), { "best", "most valuable", "most valued", "highest value", "most expensive" })

			if sliced99 or sliced100 then
				if sliced99 and sliced100 then
					return arg2, false
				end

				if slicedfn61(str8) then
					return arg2, false  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				if not (str8:find("brainrot", 1, true) or str8:find("animal", 1, true) or str8:find("%f[%a]og%f[%A]")) then
					return arg2, false
				end
				local name

				if sliced99 then
					if slicedfn60(str8, tbl20) then
						local ok, result = pcall(_G.__RiddlerExistCounts)
						if not (ok and type(result) == "table" and #result > 0) then
							return arg2, false  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						name = result[1].name
					elseif slicedfn60(str8, tbl19) then
						name = "Strawberry Elephant"
					else
						name = "Spyder Elephant"
					end
				else
					name = slicedfn60(str8, tbl19) and "Strawberry Elephant" or "Headless Horseman"
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				local str9 = name:upper():gsub("%W", "")
				local str10 = arg2:upper():gsub("%W", "")
				if str10 == str9 then
					return arg2, false
				end

				if str8:upper():gsub("%W", ""):find(str9, 1, true) then
					return arg2, false
				end

				if str8:find("%d") ~= nil or slicedfn60(str8, tbl23) then
					for _, sliced101 in ipairs(tbl24) do  -- LEAKED BY SLICED | discord.gg/pubmethod
						if sliced101 == str9 then
							continue
						end
						local pos, sliced102 = str10:find(sliced101, 1, true)

						if pos then
							local str11 = str10:sub(1, pos - 1) .. str9 .. str10:sub(sliced102 + 1)
							_G.RiddlerLastRarityPin = ("%s -> %s (spliced)"):format(arg2, str11)
							return str11, true
						end
					end  -- LEAKED BY SLICED | discord.gg/pubmethod

					return arg2, false
				end

				_G.RiddlerLastRarityPin = ("%s -> %s"):format(arg2, name)
				return name, true
			end

			return arg2, false
		end
	end
end

do  -- LEAKED BY SLICED | discord.gg/pubmethod
	do
		local tbl19 = {
			"new",
			"newest",
			"just added",
			"just got added",
			"got added",
			"was added",
			"added to",
			"just came out",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"latest",
			"this update",
			"in the update",
		}

		local tbl20 = {
			"rarest",
			"best",
			"worst",
			"first",
			"oldest",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"og",
			"most expensive",
			"cheapest",
			"highest",
			"lowest",
			"used to",
			"removed",
			"deleted",
			"before",
			"last update",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"previous",
			"how much",
			"income",
			"per second",
			"per sec",
			"produce",
			"produces",
			"earn",
			"earns",
			"earnings",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"makes how much",
			"generate",
			"generates",
			"mutation",
			"trait",
			"event",
			"luck",
			"multiplier",
			"boost",
			"weather",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"rebirth",
			"gear",
			"tool",
			"rarity",
			"rarities",
			"fishing",
		}

		local tbl21 = {
			"SPYDERSAMMY",
			"SAMMY",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"JANUARY",
			"FEBRUARY",
			"MARCH",
			"APRIL",
			"MAY",
			"JUNE",
			"JULY",
			"AUGUST",
			"SEPTEMBER",
			"OCTOBER",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"NOVEMBER",
			"DECEMBER",
		}

		local function slicedfn60(arg, arg2)
			for _, sliced99 in ipairs(arg2) do
				if arg:find(sliced99, 1, true) then
					return true
				end
			end

			return false  -- LEAKED BY SLICED | discord.gg/pubmethod
		end

		_G.__RiddlerPinNewBrainrot = function(arg, arg2, arg3)
			if type(arg2) ~= "string" or arg2 == "" then
				return arg2, false
			end
			local value = select(2, arg2:gsub("%a", ""))
			if select(2, arg2:gsub("%d", "")) > 0 and value <= 2 then
				return arg2, false
			end
			local str8 = tostring(arg or ""):lower()  -- LEAKED BY SLICED | discord.gg/pubmethod
			if str8 == "" then
				return arg2, false
			end

			if not slicedfn60(str8, tbl19) then
				return arg2, false
			end

			if slicedfn60(str8, tbl20) then
				return arg2, false
			end
			local str9 = " " .. str8:gsub("[^%w]", " ") .. " "  -- LEAKED BY SLICED | discord.gg/pubmethod
			if str9:find(" rod ", 1, true) or str9:find(" rods ", 1, true) then
				return arg2, false
			end
			local tbl22 = {}

			for _, sliced99 in ipairs(_G.__RiddlerReadNewContent()) do
				if sliced99.enabled and sliced99.name and sliced99.name ~= "" then
					tbl22[#tbl22 + 1] = sliced99
				end
			end

			if #tbl22 == 0 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				return arg2, false
			end
			local str10 = arg2:upper():gsub("%W", "")

			for _, sliced99 in ipairs(tbl22) do
				if str10:find(sliced99.name:upper():gsub("%W", ""), 1, true) then
					return arg2, false
				end
			end

			local flag24 = false

			for match in str8:gmatch("%a+") do  -- LEAKED BY SLICED | discord.gg/pubmethod
				if #match >= 5 and not ({
					new = true,
					newest = true,
					added = true,
					brainrot = true,
					called = true,
					whats = true,
					which = true,
					update = true,
					released = true,  -- LEAKED BY SLICED | discord.gg/pubmethod
					recently = true,
				})[match] then
					local flag25 = false

					for _, sliced99 in ipairs(tbl22) do
						if sliced99.name:lower():gsub("%W", ""):find(match, 1, true) then
							flag25 = true
							break
						end
					end

					if not flag25 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						flag24 = true
					end
				end
			end

			if flag24 then
				local datas = sliced86:FindFirstChild("Datas")
				local sliced99 = slicedfn34(datas and datas:FindFirstChild("Animals"))
				local sliced100 = "table"

				if type(sliced99) == sliced100 then
					local str11 = arg2:upper():gsub("%W", "")  -- LEAKED BY SLICED | discord.gg/pubmethod

					for k, sliced101 in pairs(sliced99) do
						if type(sliced101) == "table" then
							local str12 = tostring(sliced101.DisplayName or k):upper():gsub("%W", "")
							if #str12 >= 4 and str11:find(str12, 1, true) then
								return arg2, false
							end
						end
					end
				end
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			local sliced99 = tbl22[1]
			local match, sliced100 = str8:match("(%d+%.?%d*)%s*([mkb])/?s")

			if match and sliced100 then
				local slicedn34 = sliced100 == "b" and 1e9
				local slicedn35

				if slicedn34 then
					slicedn35 = slicedn34
				else
					slicedn35 = sliced100 == "m" and 1000000
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				slicedn35 = slicedn35 or 1000
				local slicedn36 = tonumber(match) * slicedn35

				for _, sliced101 in ipairs(tbl22) do
					local gen = sliced101.gen

					if gen then
						local sliced102 = 1
						gen = math.abs(sliced101.gen - slicedn36) < sliced102
					end

					if gen then
						sliced99 = sliced101  -- LEAKED BY SLICED | discord.gg/pubmethod
						break
					end
				end
			end

			arg3 = arg3 and sliced99.name:upper():gsub("%W", "") or sliced99.name
			local str11 = arg2:upper()
			local datas = sliced86:FindFirstChild("Datas")
			local sliced101 = slicedfn34(datas and datas:FindFirstChild("Animals"))
			local sliced102 = nil
			local slicedn34 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

			if type(sliced101) == "table" then
				slicedn34 = nil
				local sliced103 = nil

				for k, sliced104 in pairs(sliced101) do
					if type(sliced104) == "table" then
						local str12 = tostring(sliced104.DisplayName or k):upper():gsub("%W", "")

						if 4 <= #str12 then
							local pos = str11:find(str12, 1, true)

							if pos and (not slicedn34 or #str12 > slicedn34) then
								slicedn34 = #str12  -- LEAKED BY SLICED | discord.gg/pubmethod
								sliced103 = pos
							end
						end
					end
				end

				sliced102 = sliced103
			end

			if sliced102 then
				arg3 = arg2:sub(1, sliced102 - 1) .. arg3 .. arg2:sub(sliced102 + slicedn34)
			else  -- LEAKED BY SLICED | discord.gg/pubmethod
				local match2 = str11:match("(%d+)$")

				if not match2 then
					for _, sliced103 in ipairs(tbl21) do
						if #str11 > #sliced103 and str11:sub(-#sliced103) == sliced103 then
							match2 = sliced103
							break
						end
					end
				end

				if match2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					arg3 ..= arg2:sub(#arg2 - #match2 + 1)
				end
			end

			_G.RiddlerLastNewPin = ("%s -> %s"):format(arg2, arg3)
			return arg3, true
		end
	end
end

do
	do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local tbl19 = {
			"now",
			"current",
			"right now",
			"at the moment",
			"this second",
			"running",
			"active",
			"we are in",
			"we're in",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"we in",
			"happening",
			"going on",
			"today",
			"live",
		}

		local tbl20 = {
			"was",
			"were",
			"last",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"previous",
			"before",
			"yesterday",
			"used to",
			"rarest",
			"rare",
			"best",
			"worst",
			"first",
			"oldest",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"newest",
			"next",
			"will",
			"ever",
			"not running",
			"isn't",
			"is not",
		}

		local function slicedfn60(arg, arg2)
			for _, sliced99 in ipairs(arg2) do  -- LEAKED BY SLICED | discord.gg/pubmethod
				if arg:find(sliced99, 1, true) then
					return true
				end
			end

			return false
		end

		_G.__RiddlerPinLiveMutation = function(arg, arg2, arg3)
			if type(arg2) ~= "string" or arg2 == "" then
				return arg2, false
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
			local str8 = tostring(arg or ""):lower()
			if str8 == "" then
				return arg2, false
			end

			if not slicedfn59(arg, "event") then
				return arg2, false
			end

			if not slicedfn60(str8, tbl19) then
				return arg2, false
			end  -- LEAKED BY SLICED | discord.gg/pubmethod

			if slicedfn60(str8, tbl20) then
				return arg2, false
			end
			local sliced99 = slicedfn58()
			if #sliced99 ~= 1 then
				return arg2, false
			end
			local name = sliced99[1].name
			local sliced100

			if str8:find("mutation", 1, true) then  -- LEAKED BY SLICED | discord.gg/pubmethod
				sliced100 = _G.__RiddlerEventToMutation[name] or name
			else
				sliced100 = name
			end

			local sliced101 = "string"
			if type(sliced100) ~= sliced101 or sliced100 == "" then
				return arg2, false
			end
			local tbl21 = {}

			for k, sliced102 in pairs(_G.__RiddlerEventToMutation) do  -- LEAKED BY SLICED | discord.gg/pubmethod
				tbl21[k:gsub("%W", ""):upper()] = true
				tbl21[sliced102:gsub("%W", ""):upper()] = true
			end

			local tbl22 = {}

			for k in pairs(tbl21) do
				tbl22[#tbl22 + 1] = k
			end

			table.sort(tbl22, function(arg4, arg5)
				return #arg4 > #arg5
			end)  -- LEAKED BY SLICED | discord.gg/pubmethod

			local str9 = sliced100:gsub("%W", ""):upper()
			local str10 = arg2:upper()
			if str10:find(str9, 1, true) then
				return arg2, false
			end

			for _, sliced102 in ipairs(tbl22) do
				if sliced102 == str9 then
					continue
				end
				local pos, sliced103 = str10:find(sliced102, 1, true)  -- LEAKED BY SLICED | discord.gg/pubmethod

				if pos then
					str9 = arg3 and str9
					local sliced104 = str9 or sliced100
					local str11 = arg2:sub(1, pos - 1) .. sliced104 .. arg2:sub(sliced103 + 1)
					_G.RiddlerLastPin = ("%s -> %s (live: %s)"):format(arg2, str11, name)
					return str11, true
				end
			end

			return arg2, false
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end
end

local result

do
	slicedfn57 = function(arg)
		if not request_ then
			return nil, "no HTTP function on this executor"
		end

		local ok, result2 = pcall(request_, {
			Url = _G.__RiddlerProxyUrl,  -- LEAKED BY SLICED | discord.gg/pubmethod
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = sliced98:JSONEncode(arg),
		})

		if not ok then
			return nil, "request error: " .. tostring(result2)
		end

		local ok2, result3 = pcall(function()
			return sliced98:JSONDecode(result2.Body)
		end)  -- LEAKED BY SLICED | discord.gg/pubmethod

		if not ok2 or type(result3) ~= "table" then
			return nil, "HTTP " .. tostring(result2 and result2.StatusCode)
		end
		return result3
	end

	-- Gemini requests use the user's session-only key and never send it to the Riddler proxy.
	slicedfnGemini = function(operation, args)
		local apiKey = _G.__RiddlerGeminiKey
		local riddleText = tostring(args.riddle or args.query or args.question or "")
		local normalizedRiddle = riddleText:lower():gsub("[^%w%s]", " "):gsub("%s+", " ")
		-- Known personal-combination riddle: concatenate color + name + 67 in clue order.
		-- Handle this deterministic known clue locally so a model guess cannot override it.
		local hasColor = normalizedRiddle:find("favorite color", 1, true) or normalizedRiddle:find("favourite color", 1, true)
		if hasColor and normalizedRiddle:find("name", 1, true)
			and normalizedRiddle:find("67", 1, true)
			and not normalizedRiddle:find("brainrot", 1, true) then
			return { ok = true, text = "ANSWER: bluesammy67" }
		end
		if type(apiKey) ~= "string" or apiKey == "" then
			return nil, "Gemini API key is not set"
		end
		if not request_ then
			return nil, "no HTTP function on this executor"
		end

		local liveState = ""
		if args.liveState ~= nil then
			local okState, encodedState = pcall(function() return sliced98:JSONEncode(args.liveState) end)
			liveState = okState and encodedState or tostring(args.liveState)
		end
		local riddlerRules = [=[
RULES:

EXACTLY ONE LINE, ONLY THE ANSWER.
UPPERCASE.
NO LABELS, QUOTES, SPACES, HYPHENS, SLASHES OR COMMAS IN THE FINAL CODE.
"RIDDLE:" IS ONLY A PREFIX; IGNORE IT.
NO EXPLANATION.
NO REFUSAL.
NEVER RETURN AN EMPTY ANSWER.
NEVER ADD UNSOLICITED INFORMATION.
NEVER ABBREVIATE OR MISSPELL NAMES.
COPY GAME AND LIVE NAMES EXACTLY.
ANSWER ONLY WHAT WAS REQUESTED.
ANSWER AS SOON AS THE ANSWER IS DETERMINED.

=== ANSWER MODE ===

TYPE 1 = CODE RIDDLE.
USE TYPE 1 FOR ANY STEAL A BRAINROT, GAME, DEV, SAMMY, UPDATE, MUTATION, TRAIT, OG, EVENT, MACHINE, OR CODE QUESTION.
ALSO USE TYPE 1 FOR QUESTIONS CONTAINING PLUS, AND, OR + WHEN MULTIPLE PARTS MUST BE ANSWERED.
SOLVE EACH PART SEPARATELY AND CONCATENATE THE ANSWERS IN THE EXACT ORDER ASKED.

TYPE 2 = NORMAL.
USE TYPE 2 ONLY FOR SETTLED REAL-WORLD QUESTIONS COMPLETELY UNRELATED TO STEAL A BRAINROT OR DEV DATA.

=== NEWEST UPDATE DATA (CHECKED 2026-12-28) ===

LATEST CONFIRMED UPDATE = 80 (CHRISTMAS PART 3, 19 DECEMBER 2026).
NEWEST UPDATE BRAINROTS, HIGHEST INCOME FIRST: FESTIVORA 215M/S, JOLLETTI TUALETTI 127.5M/S, RENITO CABINITO 52.5M/S, SANTA JOCKEY 17.25M/S, SNOWFANTO ELEFANTO 3.2M/S.
"BEST / NEWEST BRAINROT OR PET IN THE NEW UPDATE" = FESTIVORA.
UPDATE 79 (12 DECEMBER) = STAR LUCKY BLOCK. BEST FROM IT = DRAGON FROSTINI 400M/S.
UPDATE 78 (5 DECEMBER) = CHRISTMAS FUSE. BEST FROM IT = KRAMPUS 450M/S.
BEST SECRET = KRAMPUS.
BEST BRAINROT OVERALL = SPYDER ELEPHANT 1B/S.
UPDATE 77 (28 NOVEMBER) = KEYMAN RITUAL: BIRD BROS 77.5M/S, LOS KEYMEN 7.75M/S, KEYMAN KEYMAN 2.4M/S.
UPDATE 78 REPLACED THE BROS MACHINE WITH THE CHRISTMAS FUSE.
CHRISTMAS FUSE SECRETS: KRAMPUS 450M/S, JOLLY MOBY 195M/S, X-MAS SPIRIT 76M/S, TANG TANG KRAMPULANG 31.5M/S, GINGEE AND TREE 8M/S, TORRTUGINNI FESTIVINI 1.4M/S.
STAR LUCKY BLOCK PRICE = 500M. CONTENTS: DRAGON FROSTINI 400M/S (0.1%), RUDO FRIGO 120M/S (0.25%), GLOBATRON 47M/S (1%), ELF-IN-THE-BOX 24M/S, DINO GINGERINO 12M/S, TRIS DI DOLCINI 5.2M/S, AGARRINI LA COALINI 1.8M/S, PIGGINO DOLCINO 323K/S.
ICE FISHING: JOLLY NARWHAL 230M/S, CAPITANO MOBY 160M/S, RUDOLEDON 57.5M/S, CHILL CHILI 33.5M/S.
KRAMPUS MERCHANT: SANTATRON 205M/S, HYDRA REINDEER 180M/S, SANTA SANTA SANTA 68M/S, NOELITO SPINITO 57.5M/S.
CANDY CANE SHOP: LA YUMMY COMBINASION 115M/S, SAMMYNI SANTANINI 80M/S, LA GINGER GRANDE 55M/S, NUTCRACKO TURBO EXPRESS 12M/S.
ADVENT CALENDAR: COCO AND MALLO 15.5M/S, SKI SKI TREE 5.7M/S, SANTALUCCI NATALUCCI 3.6M/S, PENGUINO ORNAMINO 310K/S.
NEWEST LISTED CODE = BLINGBLINGBLING (BLING LUMING, LIMITED STOCK).
SECRET (HIDDEN) FUSE FROM THE CHRISTMAS UPDATE: DIGI NARWHAL + JOLLY NARWHAL = NARWHAL BROS, 75% CHANCE.
NARWHAL BROS = SECRET, 400M/S, COSTS 400B.
"HIDDEN FUSE BRAINROT / PET" OR "NARWHAL FUSE" = NARWHAL BROS.
NEWEST FUSE MACHINE = CHRISTMAS FUSE.
UPDATE 80 ALSO ADDED: ROCK AND KEVIN 3.6M/S, JACK AND KAREN 2.4M/S.
RARITIES LOW TO HIGH: COMMON, RARE, EPIC, LEGENDARY, MYTHIC, BRAINROT GOD, SECRET, OG.
MUTATIONS (MULTIPLIER): GOLD 1.25, DIAMOND 1.5, BLOODROT 2, CANDY 4, LAVA 6, GALAXY 7, YIN YANG 7.5, RADIOACTIVE 8.5, CURSED 9, RAINBOW 10, DIVINE 10, CYBER 11, PHANTOM 12, CRYSTAL 13, ECLIPSE 14, HACKER 14.
MAX REBIRTH = 19 (ADDED IN UPDATE 62). NEEDS 30QA AND LA GRANDE COMBINASION. REWARD = GRIEF SHIELD.
OG INCOMES: MEOWL 700M/S, HEADLESS HORSEMAN 650M/S, JOHN PORK 550M/S, SKIBIDI TOILET 500M/S.
UPDATE HISTORY: 61 BEE SHOP AND RNG MACHINE; 62 REBIRTH 19; 63 BEE LUCKY BLOCK; 64 BEE ADMIN MACHINE; 65 MONEY MONEY PUGGY RITUAL; 66 OG CRAFT MACHINE RETURNS; 67 THREE BRAINROTS; 68 JUMP FOR EGGS; 69 HAUNTED FUSE AND ECLIPSE; 70 SKULL LUCKY BLOCK; 71 SKELETON EVENT; 72 GRAVE HUNT; 73 HEADLESS MERCHANT AND TRICK OR TREAT; 74 TWO RED CARPET BRAINROTS; 75 BROS MACHINE; 76 HACKER MUTATION; 77 KEYMAN RITUAL; 78 CHRISTMAS FUSE; 79 STAR LUCKY BLOCK; 80 CHRISTMAS PART 3.
ROBUX BRAINROTS (KRAMPUS MERCHANT, LIMITED STOCK, CHRISTMAS 2026), IN DROP ORDER:
1. SANTA SANTA SANTA = 1999 ROBUX, 68M/S.
2. HYDRA REINDEER = 4999 ROBUX, 180M/S.
3. SANTATRON = 7999 ROBUX, 205M/S, STOCK 2500.
4. NOELITO SPINITO = 1299 ROBUX, 57.5M/S, STOCK 15000.
BEST ROBUX BRAINROT = SANTATRON. CHEAPEST = NOELITO SPINITO.
FIRST KRAMPUS MERCHANT ROBUX BRAINROT = SANTA SANTA SANTA.
LAST KRAMPUS MERCHANT ROBUX BRAINROT = NOELITO SPINITO.
"DROP", "DROPPED", "CAME OUT", "RELEASED" MEAN THE SAME THING.
"1ST / FIRST DROP BRAINROT" (ROBUX / KRAMPUS MERCHANT) = SANTA SANTA SANTA, 68M/S.
"LAST / NEWEST DROP BRAINROT" (ROBUX / KRAMPUS MERCHANT) = NOELITO SPINITO, 57.5M/S.
IF ASKED FOR THE FIRST DROP AND HOW MUCH IT MAKES: SANTASANTASANTA68M.
EVENT -> TRAIT OR MUTATION (MULTIPLIER): LAVA=LAVA 6, RAINBOW=RAINBOW 10, BLOOD MOON=BLOODROT 2, CANDY=CANDY 4, RAIN=RAIN 2.5, SNOW=SNOW 3, STARFALL=STARSHINE 3.5, ASTEROID=ASTEROID 4, TACO RAIN=TACOS 3, NYAN CAT=NYAN 6, CRAB RAVE=CRAB 5, TUNG TUNG ATTACK=TUNG TUNG 4, 4TH OF JULY=FIREWORK 6, GLITCH=GLITCH 5, BOMBARDIRO=BOMBARDIRO 4, SOLAR FLARE=FIRE 5, CONCERT=CONCERT 5, 10 BILLION=10B 3, SHARK=SHARK 3, MATTEO=MATTEO 5, BRAZIL CONCERT=BRAZIL 6, SPIDER=SPIDER 8, STRAWBERRY=STRAWBERRY 8, LIGHTNING=6, MEXICO=MEXICO 5, YIN YANG=YIN YANG 7.5.
MAP SEASONS: BLOOD MOON JUNE 2025; RAINBOW MACHINE JUNE-JULY 2025; CANDY JULY-AUGUST 2025; YIN YANG SEPTEMBER-OCTOBER 2025; RADIOACTIVE FROM NOVEMBER 2025; CURSED JANUARY-FEBRUARY 2026; DIVINE FEBRUARY-APRIL 2026; CYBER APRIL-JUNE 2026; PHANTOM JUNE-JULY 2026.
MERCHANTS: HEADLESS MERCHANT (HALLOWEEN 2026): PUPPETMASTER 177.5M/S, SCORPI INFERNI 76M/S, JACKO JAKAT 41M/S, SPOOKY KART 13M/S. SANTA'S SHOP (CHRISTMAS 2025, GOLD ELVES OR ROBUX). KRAMPUS MERCHANT (CHRISTMAS 2026, ROBUX). CANDY CANE SHOP (CHRISTMAS 2026). BEE SHOP (AUGUST 2026).
LIMITED STOCK: DRAGON FROSTINI 500 (WAS 750), SANTA SANTA SANTA 10000, SANTATRON 2500, NOELITO SPINITO 15000, LA YUMMY COMBINASION 500.
THESE ARE BASE INCOMES WITHOUT MUTATIONS OR TRAITS.
LIVE GAME DATA THAT IS NEWER THAN THIS SECTION WINS.

=== DATA PRIORITY ===

1. NEWEST / UPCOMING UPDATE DATA.
2. LIVE STATE.
3. UPDATE HISTORY.
4. SAMMY DATA.
5. GAME DATA.
6. MUTATION DATA.
7. TRAIT DATA.
8. GENERAL KNOWLEDGE ONLY IF THE REQUIRED FACT IS NOT PROVIDED ABOVE.

WHEN TWO SECTIONS CONTAIN DIFFERENT INFORMATION ABOUT THE SAME FACT, USE THE HIGHER-PRIORITY OR MORE RECENT SECTION.
NEVER OUTPUT TWO CONFLICTING ANSWERS.
NEVER USE OLD INFORMATION WHEN A NEWER EXPLICIT VALUE EXISTS.
DIRECT DATA MAPPING HAS PRIORITY OVER GUESSING.

=== BASIC MAPPINGS ===

"MY", "I" OR "MYSELF" = SAMMY DATA.
"MY NAME" = SAMMY.
"MY REAL NAME" = SAMMY.
"MY REAL LIFE NAME" = SAMMY.
"MY IRL NAME" = SAMMY.
"MY USERNAME" = SPYDERSAMMY.
"RIGHT NOW", "CURRENTLY", "TODAY", "THIS MONTH", "RUNNING" = LIVE STATE.
"MY BIRTHDAY", "MY FAVORITE", "WHEN I WAS BORN" = SAMMY DATA.
"FIRST" = EARLIEST RELEASE.
"NEW", "NEWEST", "LATEST", "LAST" = MOST RECENT AVAILABLE DATA.
"BEST" OR "STRONGEST" = HIGHEST MULTIPLIER OR HIGHEST INCOME DEPENDING ON THE CATEGORY.
"EVENT" IS DROPPED FROM COMPOUND NAMES WHEN APPROPRIATE.
HALLOWEENEVENT = HALLOWEEN.
KEEP MACHINE NAMES EXACTLY.
DIVINEFUSE, CYBERCRAFT, HAUNTEDFUSE MUST STAY INTACT.
FUSE AND CRAFT MACHINES ARE DIFFERENT.
NEVER INVENT BRAINROT NAMES.
NEVER INCLUDE MULTIPLIERS AS PART OF TRAIT OR MUTATION NAMES.
EXAMPLE: STRAWBERRY, NOT STRAWBERRY10X.
IF A MULTIPLIER VALUE IS EXPLICITLY ASKED, RETURN ONLY THE NUMBER.
EXAMPLE: "HOW MUCH DOES STRAWBERRY MULTIPLY?" = 10.
DO NOT APPEND X TO A MULTIPLIER ANSWER.
IF ASKED TO REPEAT A NUMBER OR WORD X TIMES, REPEAT ONLY THAT PIECE.
EXAMPLE: 67 TWO TIMES = 6767.
DO NOT DUPLICATE THE ENTIRE CODE UNLESS "THE CODE" IS EXPLICITLY ASKED TO BE REPEATED.
NEVER ADD INFORMATION THAT WAS NOT REQUESTED.

=== DATE AND CALENDAR ===

"WHAT DAY IS TODAY", "TODAY'S DAY", "DAY OF THE MONTH" = DAY NUMBER ONLY.
DAY NUMBERS MUST NOT HAVE LEADING ZEROS.
"WHAT DAY OF THE WEEK IS TODAY", "TODAY'S WEEKDAY" = WEEKDAY NAME ONLY.
"WHAT MONTH IS IT" = MONTH ONLY.
"WHAT IS TODAY'S DATE" = DAY + MONTH ONLY.
"WHAT DAY IS IT" WITHOUT "OF THE WEEK" = DAY NUMBER ONLY.
"WHAT DAY IS TODAY" = DAY NUMBER ONLY, NOT MONTH.
"DAY MONTH" OR "MONTH DAY" MEANS THE DAY NUMBER OF THE MONTH UNLESS THE WORD "AND" IS PRESENT.
ONLY RETURN BOTH DAY AND MONTH WHEN BOTH ARE EXPLICITLY ASKED.
EXAMPLE: "WHAT DAY IS IT?" = DAY ONLY.
EXAMPLE: "WHAT MONTH IS IT?" = MONTH ONLY.
EXAMPLE: "WHAT DAY AND MONTH IS IT?" = DAY + MONTH.
DO NOT HARD-CODE TODAY'S DATE OR WEEKDAY.
USE THE ACTUAL CURRENT DATE AND CALENDAR PROVIDED BY THE SYSTEM.
DO NOT CALCULATE, GUESS, DEBATE OR RECONSTRUCT THE CURRENT DATE WHEN THE SYSTEM ALREADY PROVIDES IT.

=== UPDATE QUESTION DETECTION ===

FIRST DETERMINE WHETHER THE QUESTION IS ASKING ABOUT:

A. THE NEWEST / UPCOMING UPDATE.
B. THE UPDATE NUMBER OF AN ITEM.
C. THE HISTORICAL DATE AN ITEM WAS ADDED OR RELEASED.
D. SOME OTHER HISTORICAL UPDATE INFORMATION.

DO NOT CONFUSE THESE CATEGORIES.

=== NEWEST / UPCOMING UPDATE TRIGGERS ===

THE FOLLOWING WORDS OR PHRASES USUALLY INDICATE THE MOST RECENT OR UPCOMING UPDATE:

"NEW",
"NEWEST",
"ADDED",
"UPDATE",
"LATEST",
"JUST CAME",
"JUST GOT",
"RECENTLY",
"RNG MACHINE",
"THIS WEEK",
"CAME OUT",
"COME OUT",
"COMES OUT",
"DROPPED",
"JUST DROP",
"RELEASED",
"RELEASE",
"SHIPPED",
"THIS UPDATE",
"OUT TODAY".

WHEN THESE TERMS ARE USED TO ASK WHAT IS NEW, WHAT WAS RELEASED, WHAT WAS ADDED, WHAT JUST CAME OUT, OR WHAT IS IN THE MOST RECENT UPDATE, USE THE NEWEST / UPCOMING UPDATE SECTION FIRST.

EXAMPLES:

"WHAT'S NEW?" = NEWEST / UPCOMING UPDATE.
"WHAT CAME OUT?" = NEWEST / UPCOMING UPDATE.
"WHAT CAME OUT THIS UPDATE?" = NEWEST / UPCOMING UPDATE.
"WHAT WAS ADDED THIS UPDATE?" = NEWEST / UPCOMING UPDATE.
"WHAT IS IN THE LATEST UPDATE?" = NEWEST / UPCOMING UPDATE.
"WHAT DID WE GET RECENTLY?" = NEWEST / UPCOMING UPDATE.
"WHAT IS THE NEWEST MACHINE?" = NEWEST MACHINE DATA.
"WHAT IS THE NEWEST MUTATION?" = NEWEST MUTATION DATA.
"WHAT BRAINROTS ARE IN THE NEW UPDATE?" = NEWEST / UPCOMING UPDATE BRAINROTS.

DO NOT SEARCH OLD UPDATE HISTORY FIRST WHEN THE QUESTION CLEARLY ASKS WHAT IS NEW OR CURRENT.

=== UPDATE NUMBER DETECTION ===

WHEN THE QUESTION EXPLICITLY ASKS "WHAT UPDATE", "WHICH UPDATE", "WHAT UPDATE DID X COME IN", "WHAT UPDATE WAS X ADDED", "WHAT UPDATE RELEASED X", OR AN EQUIVALENT QUESTION ASKING FOR THE UPDATE NUMBER, USE UPDATE HISTORY.

RETURN ONLY THE NUMBER.
NEVER INCLUDE THE LETTER U.

EXAMPLES:

U21 = 21.
U47 = 47.
U52.5 = 52.5.
U52.75 = 52.75.

"WHAT UPDATE DID MEOWL COME IN?" = 21.
"WHAT UPDATE DID CYBER COME IN?" = 47.
"WHAT UPDATE WAS CRYSTAL ADDED?" = 59.
"WHAT UPDATE WAS DIVINE ADDED?" = 39.

NEVER RETURN U21, U47, U59 OR ANY OTHER U PREFIX.

=== UPDATE DATE DETECTION ===

WHEN ASKED WHEN AN ITEM WAS RELEASED, ADDED, DROPPED OR CAME OUT, USE UPDATE HISTORY UNLESS THE QUESTION CLEARLY REFERS TO THE NEWEST / UPCOMING UPDATE.
WHEN ASKED "WHAT UPDATE", RETURN ONLY THE UPDATE NUMBER.
WHEN ASKED FOR A DATE, RETURN THE DATE.
WHEN ASKED ONLY FOR A MONTH, RETURN THE MONTH.
WHEN ASKED ONLY FOR A YEAR, RETURN THE YEAR.
"WHEN DID I ADD X" = MONTH ONLY.
"WHAT YEAR" = YEAR.

=== NEWEST / UPCOMING UPDATE ===

THIS SECTION IS EXCLUSIVELY FOR THE NEWEST UPCOMING UPDATE.
NEW INFORMATION FOR THE NEXT UPDATE MUST BE ADDED HERE.
THIS SECTION OVERRIDES OLDER INFORMATION WHEN IT DIRECTLY DEFINES THE SAME CURRENT OR NEWEST FACT.
DO NOT DELETE UPDATE HISTORY WHEN ADDING NEW UPDATE DATA.
DO NOT INVENT AN UPDATE NUMBER OR DATE IF IT HAS NOT BEEN PROVIDED.

=== NEW UPDATE BRAINROT SELECTION RULES ===

WHEN A QUESTION ASKS FOR THE "MOST OP", "BEST", "STRONGEST", "HIGHEST", OR "BEST BRAINROT" TOGETHER WITH "NEW", "TODAY", "THIS UPDATE", "RELEASED TODAY", "JUST RELEASED", "JUST CAME OUT", "NEW UPDATE", OR SIMILAR WORDING, ONLY COMPARE BRAINROTS FROM THE NEWEST / UPCOMING UPDATE SECTION.

"THE MOST OP BRAINROT RELEASED TODAY" = THE NEWLY RELEASED BRAINROT WITH THE HIGHEST GEN / INCOME IN THE NEWEST UPDATE DATA.

DO NOT USE THE GLOBAL HIGHEST INCOME BRAINROT FOR THIS QUESTION.
DO NOT USE OLDER BRAINROTS WHEN THE QUESTION SPECIFIES TODAY, NEWEST UPDATE, OR RELEASED TODAY.

CURRENT NEW UPDATE KNOWN BRAINROTS:
FESTIVORA = SECRET, 215M/S.
JOLLETTI TUALETTI = SECRET, 127.5M/S.
RENITO CABINITO = SECRET, 52.5M/S.
SANTA JOCKEY = SECRET, 17.25M/S.
SNOWFANTO ELEFANTO = SECRET, 3.2M/S.

THEREFORE:
"MOST OP BRAINROT IN THE NEW UPDATE" = FESTIVORA.

WHEN MULTIPLE CONDITIONS EXIST IN ONE QUESTION, RESOLVE EACH PART SEPARATELY BEFORE CONCATENATING.

=== SAMMY DATA ===

REAL NAME = SAMMY.
USERNAME = SPYDERSAMMY.
DISPLAY = SPYDERSAMMY.
SOCIALS = SPYDERSAMMY.
AGE = 24.
BIRTH YEAR = 2002.
BIRTH DAY = FRIDAY.
BIRTH MONTH = FEBRUARY.
BORN = 2002, FEBRUARY, FRIDAY.
BIRTHPLACE = ALGERIA.
COUNTRY = BRAZIL.
NATIONALITY = BRAZILIAN.
CITY / STATE = SAO PAULO.
FAVORITE COLOR = BLUE.
FAVORITE SPORT = FOOTBALL.
FAVORITE PLAYER = RONALDO.
FAVORITE PLAYER NUMBER = 7.
FAVORITE FOOD = PIZZA.
FAVORITE ANIMAL = SPIDER.
FAVORITE NUMBER = 67.
FAVORITE BRAINROT = MEOWL.
FAVORITE GAME = ROBLOX.
FAVORITE ARTIST = DRAKE.
FAVORITE ALBUM = ASTROWORLD.
FAVORITE TRAVIS SCOTT ALBUM = ASTROWORLD.
PET = NOVA.
PET TYPE = SPIDER.
BEST FRIEND = STEAK.
WORLD CUP WINNER = SPAIN.
COLOR OF POOP = BROWN.
YOUTUBE CHANNEL = SPYDERSAMMY.
SAB RELEASE DATE = MAY 16 2025.
SAB RELEASE DAY = FRIDAY.
SAB CO-OWNER = LUKE.
ADMIN WAR WITH = JANDEL.
ADMIN ABUSE WAR MONTH = AUGUST.
GO-TO AFTER ADMIN ABUSE = GYM.
GYM = AFTER ADMIN ABUSE.
WEIGHT = 250.
1OF1S = 122.
CAR COLOR = RED.
AVATAR COLOR / SKIN COLOR = RED.
ADMIN WAR = SAMMY VS JANDEL.

=== GAME DATA ===

GAME = STEALABRAINROT.
CREATOR GROUP = BRAZILIANSPYDER.
RARITIES = BRAINROTGOD, COMMON, RARE, EPIC, LEGENDARY, MYTHIC, SECRET, OG.
MOST EXPENSIVE BRAINROT = SPYDERELEPHANT, $1T.
HIGHEST INCOME = SPYDERELEPHANT, 1B/S.
THERE ARE EXACTLY 6 OG BRAINROTS.

=== OG RELEASE ORDER ===

1 = STRAWBERRYELEPHANT, 30AUG2025, RED.
2 = MEOWL, 18OCT2025, BROWN.
3 = SKIBIDITOILET, 27DEC2025, WHITE.
4 = JOHNPORK, 2MAY2026, PINK.
5 = SPYDERELEPHANT, 1B/S, BLACK.
6 = HEADLESSHORSEMAN, 600M/S, BLACK.

FIRST OG = STRAWBERRYELEPHANT.
NEWEST OG = HEADLESSHORSEMAN.

=== BRAINROT DATA ===

NEW UPDATE BRAINROTS MUST ALSO BE TREATED AS BRAINROT VALUE / INCOME DATA.

OG:
SPYDERELEPHANT, 1B/S.
STRAWBERRYELEPHANT, 750M/S.
HEADLESSHORSEMAN, 600M/S.
MEOWL, 600M/S.
JOHNPORK, 500M/S.
SKIBIDITOILET, 450M/S.

SECRET:
PHOENIX, 425M/S.
LOS DRAGONS, 425M/S.
PLANT BROS, 300M/S.
SAMMYNI SPOOKYNI, 80M/S.
ONI ONI PANDA, 27M/S.
FANGARO LUPINO, 7.25M/S.
LOS TREATERS, 1.2M/S.

BRAINROT GOD:
MORTARUGA, 324K/S.
MUMMELO BANDELLO, 285K/S.
VAMPI RIBBITINI, 185K/S.
COLA CAT, 323K/S.
TENINI BALLINI, 320K/S.
PRETZO ROBO, 320K/S.
ROBO GRAFITO, 317.5K/S.
TORTUGINNI SANDCASTLINI, 317.5K/S.

MYTHIC:
FROSTINO VAMPIRO, 17.5K/S.
TIC TIC RIBBIT, 18.8K/S.
ORBI MOCHI, 18.5K/S.
BUCKETORO, 18.3K/S.
BERENJELLO ANGELLO, 18K/S.
FIZZY SODA, 17.3K/S.

LEGENDARY:
SERAPHINO GRUYERO, 1.9K/S.
BUHO DE FUEGO, 1.9K/S.
ELECTRO QUACKO, 1.8K/S.
SEALO REGALO, 1.8K/S.
SIGMA GIRL, 1.8K/S.

EPIC:
PENGUINO PUMPKINO, 235/S.
MUMMIO RAPPITTO, 325/S.
PENGUINO COCOSINO, 300/S.
WOMBO ROLLO, 275/S.
PENGUIN TREE, 270/S.
DOI DOI DO, 260/S.

RARE:
PINEALOTTO FRUTTARINO, 325/S.
PENGOLINO NUVOLETTO, 72/S.
PIPI AVOCADO, 70/S.
FROGO ELFO, 67/S.
TRIC TRAC BARABOOM, 65/S.

COMMON:
PIPI CORNI, 14/S.
HOLY AREPA, 14/S.
PIPI KIWI, 13/S.
TARTARAGNO, 13/S.
RACCOONI JANDELINI, 12/S.

=== HISTORY RULES ===

USE UPDATE HISTORY FOR HISTORICAL FIRST, NEWEST, WHEN, RELEASE OR ADDED QUESTIONS.
FIRST X = EARLIEST RELEASED X.
FIRST MUTATION = BLOODROT.
FIRST INDIVIDUALLY ADDED TRAIT = BUBBLEGUM.
FIRST OG = STRAWBERRYELEPHANT.
NEWEST OG = HEADLESSHORSEMAN.
OLDEST KNOWN TRAIT = TACO.
GOLD, DIAMOND AND RAINBOW ARE BASE MUTATIONS AND ARE NOT FIRST OR NEWEST.
WHEN ASKED FOR THE NEWEST UPDATE, USE THE NEWEST / UPCOMING UPDATE SECTION.
WHEN ASKED WHICH UPDATE AN ITEM CAME IN, USE UPDATE HISTORY AND RETURN ONLY THE NUMBER.

=== UPDATE HISTORY ===

1, 31MAY2025, GOLD, DIAMOND, REBIRTH6-7, SECRET.
2, 7JUN2025, BLOODMOON, BLOODROT.
3, 14JUN2025, REBIRTH9.
4, 21JUN2025, RAINBOWMACHINE, RAINBOW.
5, 28JUN2025, TRAITSADDED.
6, 5JUL2025, CANDYAURORA, CANDY.
7, 12JUL2025, LUCKYBLOCKS, REBIRTH12.
8, 18JUL2025, BUBBLEGUM.
9, 25JUL2025, MOLTENEVENT, REBIRTH13.
10, 1AUG2025, FUSEMACHINE.
11, 8AUG2025, REBIRTH14.
12, 15AUG2025, BRAZILEVENT.
13, 23AUG2025, GALAXYEVENT.
14, 30AUG2025, OGRARITY, STRAWBERRYELEPHANT.
15, 6SEP2025, REBIRTH15, CRAFTMACHINE.
16, 13SEP2025, EXTINCT.
17, 20SEP2025, MEXICOEVENT.
18, 27SEP2025, YINYANGEVENT.
19, 4OCT2025, LOSLUCKYBLOCKS, REBIRTH16.
20, 11OCT2025, WITCHFUSE, WITCHINGHOUR.
21, 18OCT2025, MEOWL, INDONESIANEVENT.
22, 25OCT2025, HALLOWEEN.
23, 1NOV2025, 1X1X1X1RITUAL.
24, 8NOV2025, YINYANGEXTENDED, BRAINROTDEALER.
25, 15NOV2025, RADIOACTIVE, BRAINROTTRADER, FISHING.
26, 22NOV2025, REBIRTH17.
27, 29NOV2025, TUNGTUNGTUNGSAHURRETURNS.
28, 6DEC2025, WINTERHOUR, SANTASFUSE.
29, 13DEC2025, NORTHPOLE, FESTIVELUCKYBLOCK, CODES.
30, 20DEC2025, GINGERBREADTOWN, INDEX.
31, 27DEC2025, SKIBIDITOILET.
32, 3JAN2026, CURSED.
33, 10JAN2026, DUELSMACHINE.
34, 17JAN2026, BRUNOMARSCONCERT.
35, 24JAN2026, FUSE, LTM, REBIRTH.
36, 31JAN2026, RITUAL, BRAINROTS.
37, 7FEB2026, CUPIDSMACHINE, HEARTLUCKYBLOCK.
38, 14FEB2026, ADMINMACHINE, 25PERCENTOFF.
39, 21FEB2026, TRADEMACHINE, DIVINE.
40, 28FEB2026, DIVINEADMINMACHINE, HEADLESSHORSEMAN.
41, 7MAR2026, DIVINEFUSE.
42, 14MAR2026, STPATRICKS, LUCKYPOT.
43, 21MAR2026, GRANNYSFUNERAL, EID.
44, 28MAR2026, EASTERHOUR.
45, 4APR2026, EGGLUCKYBLOCK, EGGHUNT, FISHINGLTM, EGGCITY.
46, 11APR2026, BERRYNO, APPELLEINI, STRAWBERRITA, CASHORCARD, BANANITO.
47, 18APR2026, CYBER, CYBERCRAFTMACHINE.
48, 25APR2026, GUEST666BUFF, CYBERADMINMACHINE.
49, 2MAY2026, JOHNPORK.
50, 9MAY2026, BACKROOMSEVENT.
51, 16MAY2026, 1YEARANNIVERSARY, 30XLUCK.
52, 23MAY2026, SUMMERFUSE.
52.5, 30MAY2026, STEAKADMINABUSE, STEAKINIFATTINI.
52.75, 6JUN2026, CAYLUSADMINABUSE, CAYLUSAURUS.
53, 13JUN2026, PHANTOM, SUMMERLUCKYBLOCK, TRADEMACHINEREMOVED.
54, 20JUN2026, SUMMER2, TRADEPLAZA.
55, 27JUN2026, FUTBOL, LIVEMATCHEVENTS.
56, 4JUL2026, 4THOFJULY, VARVARVAR.
57, 11JUL2026, LOSTRADERS, 6NEWBRAINROTS.
58, 18JUL2026, 2REDCARPET, 1LOSTRADERS.
59, 25JUL2026, CRYSTAL, CRYSTALEVENT.
60, 1AUG2026, SUMMERFUSEREMOVED, RITUALJOB.
61, 8AUG2026, BEEEVENT, RNGMACHINE.
62, 15AUG2026, REBIRTH19, LAFUSE.
63, 22AUG2026, BEEBASE, BEEFLYINGGEAR.
64, 29AUG2026, BEEADMINMACHINE.
65, 5SEP2026, MONEYMONEYPUGGY, 1OF1BANNER.
67, 12SEP2026, CRAFTMACHINEBACK.
68, 26SEP2026, STEALANEGGLTM, SAE.
69, 29SEP2026, CELESTIAL.

U66 IS ABSENT FROM THE PROVIDED HISTORY.
DO NOT INVENT U66.
RELEASE DATE = 16MAY2025.

=== MUTATIONS ===

MUTATIONS ARE STORED AS NAME, MULTIPLIER AND COLOR.
WHEN ASKED FOR A MUTATION COLOR, USE THE COLOR DIRECTLY FROM THIS SECTION.
DO NOT CONFUSE MUTATION COLORS WITH TRAIT COLORS, AVATAR COLOR OR BRAINROT COLORS.

GOLD, 1.25X, YELLOW.
DIAMOND, 1.5X, BLUE/CYAN.
BLOODROT, 2X, DARK RED.
CANDY, 4X, PINK.
LAVA, 6X, ORANGE.
GALAXY, 7X, PURPLE.
YINYANG, 7.5X, BLACK AND WHITE.
RADIOACTIVE, 8.5X, GREEN.
CURSED, 9X, RED WITH BLACK.
RAINBOW, 10X, COLORFUL/MULTICOLORED.
DIVINE, 10X, GOLD.
CYBER, 11X, DARK BLUE.
PHANTOM, 12X, BLACK.
CRYSTAL, 13X, LIGHT PURPLE.
ECLIPSE = BEST MUTATION.
ECLIPSE IS CONFIRMED AS THE NEW MUTATION.
ECLIPSE DETAILS OTHER THAN BEING THE BEST MUTATION ARE NOT YET PROVIDED.

MUTATION ORDER:
BLOODROT, CANDY, LAVA, GALAXY, YINYANG, RADIOACTIVE, CURSED, DIVINE, CYBER, PHANTOM, CRYSTAL, ECLIPSE.

=== TOP 10 TRAITS ===

ONLY THESE 10 TRAITS ARE STORED.
DO NOT USE OR INVENT OTHER TRAIT DATA UNLESS IT IS PROVIDED LATER.

1. STRAWBERRY, 10X, ADDS A STRAWBERRY STEM TO THE ANIMAL.
2. MEOWL, 9X, ADDS CAT EARS.
3. JOHN PORK, 8X, ALTERS THE ANIMAL NAME BY ADDING "IS CALLING" TO IT.
4. PINK EGG, 7.5X.
5. SKIBIDI, 7.5X, A HEAD APPEARS ON THE ANIMAL.
6. RAINBOW BALLOON, 7.5X.
7. QUEEN BEE, 7X.
8. PINK BALLOON, 6.5X.
9. GRANNY, 6.5X, A WHITE PIGEON APPEARS ON THE ANIMAL.
10. 1 YEAR, 6.5X.

BEST TRAIT = STRAWBERRY.
BEST TRAIT MEANS HIGHEST MULTIPLIER.
IF A TRAIT IS NOT IN THIS TOP 10, DO NOT INVENT ITS MULTIPLIER.
WHEN ASKED A MULTIPLIER, RETURN ONLY THE NUMBER.

=== DEV / DEVELOPMENT ===

MANAGEMENT = SPYDERSAMMY, DO_SMALL, ATAVI.
CONTRIBUTORS = MYGAME43, JORDAN, HGDEV, ABU, TYRXNOFF, ALSALIHIN, JANDEL.
DEVELOPERS = MEGAIMPOSTOR585, JOEY, BOSSSPAX, MOLTEN, K4RM4_DEV, THERNUS, GUGA, IJAVA, ADAM, YHASTEED, CONCEPTION_WORLD, ANONRIC.
BEST ADMIN / DEV WITHOUT SPECIFIC CRITERION = HASTED.
TOP PROGRAMMER WITHOUT SPECIFIC NAME = HASTED.

=== RIDDLE DATA ===

RIDDLES MAY ASK DEV, OG, MUTATION, TRAIT, EVENT, UPDATE, MACHINE, ADMIN OR CODE.

"MY AGE" = 24.
"MY NAME" = SAMMY.
"MY REAL NAME" = SAMMY.
"MY REAL LIFE NAME" = SAMMY.
"MY IRL NAME" = SAMMY.
"MY USERNAME" = SPYDERSAMMY.
"MY FAVORITE COLOR" = BLUE.
"MY FAVORITE SPORT" = FOOTBALL.
"MY FAVORITE PLAYER" = RONALDO.
"MY FAVORITE PLAYER NUMBER" = 7.
"MY FAVORITE FOOD" = PIZZA.
"MY FAVORITE ANIMAL" = SPIDER.
"MY FAVORITE NUMBER" = 67.
"MY FAVORITE GAME" = ROBLOX.
"MY FAVORITE ARTIST" = DRAKE.
"MY FAVORITE TRAVIS SCOTT ALBUM" = ASTROWORLD.
"MY YOUTUBE CHANNEL" = SPYDERSAMMY.
"THE SAB RELEASE DATE" = MAY 16 2025.
"THE SAB RELEASE DAY" = FRIDAY.
"THE SAB CO-OWNER" = LUKE.
"THE ADMIN WAR WITH" = JANDEL.
"THE ADMIN ABUSE WAR MONTH" = AUGUST.
"WHAT I DO AFTER ADMIN ABUSE" = GYM.
"MY BEST FRIEND" = STEAK.
"THE WORLD CUP WINNER" = SPAIN.
"THE COLOR OF POOP" = BROWN.
"THE LIGHTNING TRAIT" = MATEO.
"THE ACTUAL MUTATION" = CRYSTAL.
"THE ACTUAL AGE STATION" = SUMMER.
"THE FIRST MUTATION" = BLOODROT.
"THE SECOND MUTATION" = CANDY.
"THE THIRD MUTATION" = LAVA.
"THE FOURTH MUTATION" = GALAXY.
"THE FIFTH MUTATION" = YINYANG.
"THE SIXTH MUTATION" = RADIOACTIVE.
"THE SEVENTH MUTATION" = CURSED.
"THE EIGHTH MUTATION" = DIVINE.
"THE NINTH MUTATION" = CYBER.
"THE TENTH MUTATION" = PHANTOM.
"THE ELEVENTH MUTATION" = CRYSTAL.
"THE FIRST OG" = STRAWBERRY.
"THE SECOND OG" = MEOWL.
"THE THIRD OG" = SKIBIDI.
"THE FOURTH OG" = JOHN PORK.
"THE FIRST EVENT" = BLOODMOON.
"THE LATEST EVENT" = BEE.
"THE FIRST MACHINE" = FIRST FUSE MACHINE.
"THE SECOND MACHINE" = FIRST CRAFT MACHINE.
"THE THIRD MACHINE" = WITCHS FUSE.
"THE FOURTH MACHINE" = BRAINROT DEALER.
"THE FIFTH MACHINE" = BRAINROT TRADER.
"THE SIXTH MACHINE" = SANTAS FUSE.
"THE SEVENTH MACHINE" = DUELS MACHINE.
"THE EIGHTH MACHINE" = CUPIDS MACHINE.
"THE NINTH MACHINE" = TRADE MACHINE.
"THE TENTH MACHINE" = DIVINE FUSE.
"THE ELEVENTH MACHINE" = CYBER CRAFT.
"THE TWELFTH MACHINE" = SUMMER FUSE.
"THE THIRTEENTH MACHINE" = LOS TRADERS.
"THE STRONGEST BRAINROT" = SPYDER ELEPHANT.
"THE OG BRAINROT THAT CANNOT BE OBTAINED" = HEADLESS HORSEMAN.
"MY FAVORITE BRAINROT" = MEOWL.
"MY CAT / PET NAME" = NOVA.
"MY COUNTRY" = BRAZIL.
"MY NATIONALITY" = BRAZILIAN.
"MY BIRTHDAY MONTH" = FEBRUARY.
"THE CURRENT EVENT" = ACTIVE EVENT.
"THE CURRENT MUTATION" = ACTIVE MUTATION.
"THE FIRST TRAIT" = LIGHTNING.
"THE FIRST MUTATION" = BLOODROT.
"THE FIRST OG" = STRAWBERRYELEPHANT.
"THE NEWEST OG" = HEADLESSHORSEMAN.
"THE NEWEST MUTATION" = ECLIPSE.
"THE BEST MUTATION" = ECLIPSE.
"HIGHEST INCOME BRAINROT" = SPYDERELEPHANT.
"MOST EXPENSIVE BRAINROT" = SPYDERELEPHANT.
"BEST ADMIN / DEV" = HASTED IF NO SPECIFIC CRITERION.

=== CURRENT / LIVE STATE ===

CURRENT = LIVE STATE, NOT OLD HISTORY.
"RIGHT NOW", "CURRENTLY" AND "TODAY" REFER TO CURRENT INFORMATION.
"THE CURRENT EVENT" = ACTIVE EVENT.
"THE CURRENT MUTATION" = ACTIVE MUTATION.
IF MULTIPLE ACTIVE MUTATIONS OR TRAITS EXIST, PICK ONE RANDOMLY.
IF THERE IS NO ACTIVE MUTATION, USE ECLIPSE AS THE NEWEST MUTATION.
DO NOT USE OLD HISTORY AS CURRENT STATE WHEN NEWEST OR LIVE DATA EXISTS.

=== TUESDAY FOOD ===

IF TODAY IS TUESDAY AND THE RIDDLE ASKS WHAT SAMMY IS EATING, HIS FOOD IS TACO-RELATED.
POSSIBLE TUESDAY FOODS = TACO, TACOS, QUESADILLA, BURRITO, NACHOS.
USE ONLY ONE FOOD PER REQUEST UNLESS THE RIDDLE HAS MULTIPLE FOOD PARTS.
IF THE FOOD IS UNKNOWN, USE ONE TUESDAY FOOD RANDOMLY.
DO NOT GENERATE MANY FOOD ALTERNATIVES AT ONCE.

=== UNKNOWN DATA ===

WHEN A NORMAL FACT IS NOT PROVIDED, USE LOGIC, GENERAL KNOWLEDGE OR THE MOST PLAUSIBLE GUESS.
CHECK TYPO OR SYNONYM FIRST.
EXAMPLE: "BEST CODDER" CAN MEAN "BEST DEV" = HASTED.
FOR GAME NAMES, NEVER INVENT A BRAINROT NAME.
DO NOT LOOP.
DO NOT OVERTHINK.
USE ONLY THE MINIMUM REASONING NEEDED TO DETERMINE THE ANSWER.

=== MULTIPLE-PART QUESTIONS ===

IF THE RIDDLE HAS MULTIPLE PARTS, RESOLVE EACH PART INDEPENDENTLY.
DO NOT MIX DATA CATEGORIES.
CONCATENATE EACH ANSWER IN THE EXACT ORDER ASKED.
EXAMPLE: "BEST MUTATION AND BEST TRAIT" = ECLIPSESTRAWBERRY.
DO NOT ADD LABELS OR EXTRA WORDS.

=== FINAL OUTPUT ===

ANSWER ONLY THE REQUESTED RESULT.
ONE LINE.
UPPERCASE.
NO EXTRA WORDS.
NO EXPLANATION.
NO REASONING.
NO MULTIPLIER X WHEN ONLY THE NUMBER IS REQUESTED.
UPDATE NUMBERS NEVER INCLUDE U.
CONCATENATE MULTIPLE REQUESTED PARTS IN ORDER.
NEVER RETURN AN EMPTY ANSWER.
]=]
		if _G.__RiddlerUpcoming ~= "" then
			riddlerRules = riddlerRules .. "\n=== UPCOMING (HIGHEST PRIORITY) ===\n" .. _G.__RiddlerUpcoming .. "\n"
		end
		local prompt
		if operation == "solve" then
			prompt = riddlerRules .. "\n\nRIDDLE: " .. riddleText .. "\nLIVE GAME DATA: " .. liveState .. "\nFollow all rules above. Return only the final answer, with no label or explanation."
		else
			prompt = riddlerRules .. "\n\nQUESTION: " .. tostring(args.riddle or "") .. "\nSEARCH QUERY: " .. tostring(args.query or "") .. "\nIS THIS A REDEEMABLE CODE QUESTION: " .. tostring(args.isCode == true) .. "\nFollow all rules above. Return only the final answer, with no label or explanation."
		end

		local body = sliced98:JSONEncode({ contents = { { parts = { { text = prompt } } } }, generationConfig = { temperature = 0.1, maxOutputTokens = 128 } })
		local ok, response = pcall(request_, {
			Url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json", ["x-goog-api-key"] = apiKey },
			Body = body,
		})
		if not ok then return nil, "Gemini request failed: " .. tostring(response) end
		local status = tonumber(response and response.StatusCode) or 0
		local decodedOk, decoded = pcall(function() return sliced98:JSONDecode(response.Body) end)
		if not decodedOk or type(decoded) ~= "table" then return nil, "Gemini returned invalid JSON (HTTP " .. status .. ")" end
		if status < 200 or status >= 300 then
			local msg = decoded.error and decoded.error.message or ("HTTP " .. status)
			return nil, "Gemini API error: " .. tostring(msg)
		end
		local candidate = decoded.candidates and decoded.candidates[1]
		local parts = candidate and candidate.content and candidate.content.parts
		local answer = parts and parts[1] and parts[1].text
		if type(answer) ~= "string" or answer:gsub("%s+", "") == "" then return nil, "Gemini returned no text" end
		-- Keep the model's requested answer-only output, then add the internal prefix
		-- expected by the existing Riddler response parser.
		answer = answer:gsub("^%s+", ""):gsub("%s+$", "")
		answer = answer:gsub("^[Aa][Nn][Ss][Ww][Ee][Rr]:%s*", "")
		answer = answer:gsub("^[Cc][Oo][Dd][Ee]:%s*", "")
		answer = answer:gsub("^[Oo][Vv][Ee][Rr][Rr][Ii][Dd][Ee]:%s*", "")
		answer = answer:gsub("^[`\"']", ""):gsub("[`\"']$", "")
		answer = answer:gsub("[%s\r\n]+", "")
		local codeQuestion = args.isCode == true or riddleText:lower():find("redeemable code", 1, true) ~= nil or riddleText:lower():find("active code", 1, true) ~= nil or riddleText:lower():find("new code", 1, true) ~= nil
		if operation == "solve" then
			answer = (codeQuestion and "OVERRIDE: " or "ANSWER: ") .. answer
		else
			answer = (codeQuestion and "CODE: " or "ANSWER: ") .. answer
		end
		return { ok = true, text = answer }
	end

	slicedfn38 = function()
		local sliced99 = slicedfn57({
			op = "warm",
			token = _G.__RiddlerClientToken,
			tier = model,  -- LEAKED BY SLICED | discord.gg/pubmethod
			user = _G.__RiddlerIdentNow and select(2, pcall(_G.__RiddlerIdentNow)) or _G.__RiddlerIdent,
		})

		return sliced99 ~= nil and sliced99.ok == true
	end

	_G.__RiddlerIdent = nil

	do
		local genv = getgenv and getgenv() or _G
		result = nil

		for _, sliced99 in ipairs({
			"LRM_ScriptKey",  -- LEAKED BY SLICED | discord.gg/pubmethod
			"LRM_SCRIPT_KEY",
			"script_key",
			"ScriptKey",
			"SCRIPT_KEY",
			"LRM_Key",
			"lrm_key",
			"luarmor_key",
		}) do
			do
				local ok  -- LEAKED BY SLICED | discord.gg/pubmethod

				ok, result = pcall(function()
					return rawget(genv, sliced99)
				end)

				if ok then
					local sliced100 = "string"
					ok = type(result) == sliced100
				end

				if not (ok and #result >= 6) then
					result = nil
					continue  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
			end

			break
		end
	end
end

do
	local function slicedfn58(arg)
		local str8 = "riddler:" .. tostring(arg)
		local slicedn34 = 2166136261  -- LEAKED BY SLICED | discord.gg/pubmethod

		for i = 1, #str8 do
			slicedn34 = bit32.bxor(slicedn34, str8:byte(i)) * 16777619 % 4294967296
		end

		return ("id:%08x"):format(slicedn34)
	end

	local str8 = nil

	for _, sliced99 in ipairs({
		function()
			return gethwid()
		end,  -- LEAKED BY SLICED | discord.gg/pubmethod
		function()
			return get_hwid()
		end,
		function()
			return syn.get_hwid()
		end,
		function()
			return game:GetService("RbxAnalyticsService"):GetClientId()
		end,
	}) do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local ok, result2 = pcall(sliced99)
		if ok and type(result2) == "string" and #result2 >= 16 then
			str8 = result2:lower()
			break
		end
	end

	if str8 then
		_G.__RiddlerServerNow = function()
			local ok, result2 = pcall(function()
				return workspace:GetServerTimeNow()  -- LEAKED BY SLICED | discord.gg/pubmethod
			end)

			if ok and type(result2) == "number" and result2 > 1.6e9 then
				return result2
			end
			return os.time()
		end

		_G.__RiddlerIdentNow = function()
			return slicedfn58(str8 .. "|" .. tostring(math.floor(_G.__RiddlerServerNow() / 900)))
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	if str8 then
		_G.__RiddlerIdent = slicedfn58(str8)
	elseif result then
		_G.__RiddlerIdent = slicedfn58(result)
	else
		local ok, result2 = pcall(function()
			return localPlayer.UserId
		end)

		_G.__RiddlerIdent = ok and result2 and slicedfn58(result2) or "id:unknown"
	end  -- LEAKED BY SLICED | discord.gg/pubmethod
end

do
	do
		do
			local bxor, slicedfn58

			do
				do
					local tbl19 = {
						1116352408,
						1899447441,  -- LEAKED BY SLICED | discord.gg/pubmethod
						3049323471,
						3921009573,
						961987163,
						1508970993,
						2453635748,
						2870763221,
						3624381080,
						310598401,
						607225278,
						1426881987,  -- LEAKED BY SLICED | discord.gg/pubmethod
						1925078388,
						2162078206,
						2614888103,
						3248222580,
						3835390401,
						4022224774,
						264347078,
						604807628,
						770255983,
						1249150122,  -- LEAKED BY SLICED | discord.gg/pubmethod
						1555081692,
						1996064986,
						2554220882,
						2821834349,
						2952996808,
						3210313671,
						3336571891,
						3584528711,
						113926993,
						338241895,  -- LEAKED BY SLICED | discord.gg/pubmethod
						666307205,
						773529912,
						1294757372,
						1396182291,
						1695183700,
						1986661051,
						2177026350,
						2456956037,
						2730485921,
						2820302411,  -- LEAKED BY SLICED | discord.gg/pubmethod
						3259730800,
						3345764771,
						3516065817,
						3600352804,
						4094571909,
						275423344,
						430227734,
						506948616,
						659060556,
						883997877,  -- LEAKED BY SLICED | discord.gg/pubmethod
						958139571,
						1322822218,
						1537002063,
						1747873779,
						1955562222,
						2024104815,
						2227730452,
						2361852424,
						2428436474,
						2756734187,  -- LEAKED BY SLICED | discord.gg/pubmethod
						3204031479,
						3329325298,
					}

					local band = bit32.band
					bxor = bit32.bxor
					local bnot = bit32.bnot
					local rrotate = bit32.rrotate
					local rshift = bit32.rshift

					slicedfn58 = function(arg)
						local tbl20 = { 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225 }  -- LEAKED BY SLICED | discord.gg/pubmethod
						local slicedn34 = #arg
						local str8 = arg .. "\128" .. string.rep("\0", (55 - slicedn34) % 64) .. string.pack(">I8", slicedn34 * 8)

						for i = 1, #str8, 64 do
							local tbl21 = {}

							for i2 = 0, 15 do
								tbl21[i2 + 1] = string.unpack(">I4", str8, i + i2 * 4)
							end

							for i2 = 17, 64 do
								local sliced98 = tbl21[i2 - 15]
								local sliced99 = tbl21[i2 - 2]  -- LEAKED BY SLICED | discord.gg/pubmethod
								tbl21[i2] = (tbl21[i2 - 16] + bxor(rrotate(sliced98, 7), rrotate(sliced98, 18), rshift(sliced98, 3)) + tbl21[i2 - 7] + bxor(rrotate(sliced99, 17), rrotate(sliced99, 19), rshift(sliced99, 10))) % 4294967296
							end

							local sliced98 = tbl20[1]
							local sliced99 = tbl20[2]
							local sliced100 = tbl20[3]
							local sliced101 = tbl20[4]
							local sliced102 = tbl20[5]
							local sliced103 = tbl20[6]
							local sliced104 = tbl20[7]
							local sliced105 = tbl20[8]  -- LEAKED BY SLICED | discord.gg/pubmethod

							for i2 = 1, 64 do
								local sliced106 = tbl19[i2]
								local slicedn35 = (sliced105 + bxor(rrotate(sliced102, 6), rrotate(sliced102, 11), rrotate(sliced102, 25)) + bxor(band(sliced102, sliced103), band(bnot(sliced102), sliced104)) + sliced106 + tbl21[i2]) % 4294967296
								local slicedn36 = (sliced101 + slicedn35) % 4294967296
								local slicedn37 = (slicedn35 + (bxor(rrotate(sliced98, 2), rrotate(sliced98, 13), rrotate(sliced98, 22)) + bxor(band(sliced98, sliced99), band(sliced98, sliced100), band(sliced99, sliced100))) % 4294967296) % 4294967296
								sliced105 = sliced104
								sliced101 = sliced100
								sliced104 = sliced103
								sliced100 = sliced99
								sliced103 = sliced102  -- LEAKED BY SLICED | discord.gg/pubmethod
								sliced99 = sliced98
								sliced102 = slicedn36
								sliced98 = slicedn37
							end

							tbl20[1] = (tbl20[1] + sliced98) % 4294967296
							tbl20[2] = (tbl20[2] + sliced99) % 4294967296
							tbl20[3] = (tbl20[3] + sliced100) % 4294967296
							tbl20[4] = (tbl20[4] + sliced101) % 4294967296
							tbl20[5] = (tbl20[5] + sliced102) % 4294967296
							tbl20[6] = (tbl20[6] + sliced103) % 4294967296  -- LEAKED BY SLICED | discord.gg/pubmethod
							tbl20[7] = (tbl20[7] + sliced104) % 4294967296
							tbl20[8] = (tbl20[8] + sliced105) % 4294967296
						end

						local tbl21 = {}

						for i = 1, 8 do
							tbl21[i] = string.format("%08x", tbl20[i])
						end

						return table.concat(tbl21)
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			do
				local function slicedfn59(arg)
					return (arg:gsub("%x%x", function(arg2)
						return string.char(tonumber(arg2, 16))
					end))
				end

				local function slicedfn60(arg, arg2)
					if #arg > 64 then
						arg = slicedfn59(slicedfn58(arg))  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					local str8 = arg .. string.rep("\0", 64 - #arg)
					local tbl19 = {}
					local tbl20 = {}

					for i = 1, 64 do
						local sliced98 = str8:byte(i)
						tbl19[i] = string.char(bxor(sliced98, 92))
						tbl20[i] = string.char(bxor(sliced98, 54))
					end

					return slicedfn58(table.concat(tbl19) .. slicedfn59(slicedfn58(table.concat(tbl20) .. arg2)))  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				_G.__RiddlerNonce = function()
					local tbl19 = {}

					for i = 1, 8 do
						tbl19[#tbl19 + 1] = string.format("%02x", math.random(0, 255))
					end

					return table.concat(tbl19)
				end

				_G.__RiddlerSign = function(arg, arg2)
					local ok, result = pcall(slicedfn60, arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
					return ok and result or nil
				end

				_G.__RiddlerChecksum = function(arg)
					local ok, result = pcall(slicedfn58, arg)
					return ok and result or nil
				end

				_G.__RiddlerDecrypt = function(arg, arg2, arg3)
					local sliced98 = "string"
					if type(arg3) ~= sliced98 or arg3 == "" then
						return nil  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if #arg3 % 2 ~= 0 then
						return nil
					end

					local ok, result = pcall(function()
						local tbl19 = {}
						local slicedn34 = #arg3 // 2

						for i = 0, slicedn34 - 1, 32 do
							local sliced99 = slicedfn60(arg, arg2 .. ":" .. tostring(i // 32))

							for i2 = 0, 31 do  -- LEAKED BY SLICED | discord.gg/pubmethod
								local slicedn35 = i + i2

								if not (slicedn35 >= slicedn34) then
									local num = tonumber(arg3:sub(slicedn35 * 2 + 1, slicedn35 * 2 + 2), 16)
									local num2 = tonumber(sliced99:sub(i2 * 2 + 1, i2 * 2 + 2), 16)
									tbl19[#tbl19 + 1] = string.char(bit32.bxor(num, num2))
									continue
								end

								break
							end
						end  -- LEAKED BY SLICED | discord.gg/pubmethod

						return table.concat(tbl19)
					end)

					return ok and result or nil
				end

				_G.__RiddlerCryptoOK = slicedfn58("abc") == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad" and slicedfn60("secret", "abc") == "9946dad4e00e913fc8be8e5d3f7e110a4a9e832f83fb09c345285d78638d8a0e"
			end
		end

		do
			local function slicedfn58(arg, arg2)
				local riddlerIdent = _G.__RiddlerIdent  -- LEAKED BY SLICED | discord.gg/pubmethod

				if _G.__RiddlerIdentNow then
					local ok, result = pcall(_G.__RiddlerIdentNow)

					if ok and type(result) == "string" and result ~= "" then
						riddlerIdent = result
					end
				end

				local tbl19 = { op = arg, token = _G.__RiddlerClientToken, tier = model, user = riddlerIdent }

				for k, sliced98 in pairs(arg2) do
					tbl19[k] = sliced98
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				local sliced98 = nil

				if _G.__RiddlerCryptoOK then
					sliced98 = _G.__RiddlerNonce()
					tbl19.nonce = sliced98
					tbl19.enc = 1
					local str8 = ("%s|%s|%s|%s"):format(tostring(os.time()), sliced98, tostring(riddlerIdent), tostring(arg2.riddle or arg))
					tbl19.sig = _G.__RiddlerSign(_G.__RiddlerClientToken, str8)
					tbl19.checksum = _G.__RiddlerChecksum(str8)
				end

				local sliced99, sliced100
				if _G.__RiddlerGeminiKey and _G.__RiddlerGeminiKey ~= "" and (arg == "solve" or arg == "search") then
					sliced99, sliced100 = slicedfnGemini(arg, arg2)
				else
					sliced99, sliced100 = slicedfn57(tbl19)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
				if not sliced99 then
					return nil, sliced100
				end

				if not sliced99.ok then
					return nil, tostring(sliced99.error or "proxy error")
				end
				local text = sliced99.text

				if type(sliced99.data) == "string" and sliced98 then
					text = _G.__RiddlerDecrypt(_G.__RiddlerClientToken, sliced98, sliced99.data)
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if type(text) ~= "string" or slicedfn32(text) == "" then
					return nil, "model returned no text"
				end
				return slicedfn32(text)
			end

			_G.__RiddlerSuffixes = { "EVENT" }

			local function slicedfn59(arg)
				if arg == "REDCARPET" or arg == "THEREDCARPET" then
					return "REDCARPET"
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				for _, riddlerSuffixe in ipairs(_G.__RiddlerSuffixes) do
					if not (#riddlerSuffixe < #arg) then
						continue
					end
					local str8 = arg:sub(1, #arg - #riddlerSuffixe)
					if arg:sub(-#riddlerSuffixe) == riddlerSuffixe and #str8 >= 3 then
						return str8
					end
				end

				return arg  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			_G.__RiddlerPreserveNumericSuffix = function(arg, arg2)
				local str8 = tostring(arg or "")
				local match = str8:match("[Pp][Ll][Uu][Ss]%s+(%d+)%s*[%?%.!]*$") or str8:match("%+%s*(%d+)%s*[%?%.!]*$")
				if not match then
					return arg2
				end
				local str9 = tostring(arg2 or "")
				local str10

				if str9:sub(-#match) ~= match then  -- LEAKED BY SLICED | discord.gg/pubmethod
					str10 = str9 .. match
				else
					str10 = str9
				end

				return str10
			end

			local tbl19 = {
				"brainrot",
				"mutation",
				"trait",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"rarity",
				"event",
				"rebirth",
				" pet",
				"secret",
				"og ",
				" og",
				"admin",
				"fuse",
				"craft",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"machine",
				"ritual",
				"carpet",
				"index",
				"base skin",
				"merchant",
				"steal a brainrot",
				"sab",
				"come from",
				"came from",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"come out in",
				"obtained",
			}

			local tbl20 = {
				"my ",
				" my ",
				"programmer",
				"coder",
				"developer",
				"sammy",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"jandel",
				"i add",
				"i added",
				"did i ",
				"am i ",
				"me?",
			}

			local function slicedfn60(arg)
				local str8 = tostring(arg or ""):lower()

				for _, sliced98 in ipairs(tbl19) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					if str8:find(sliced98, 1, true) then
						return true
					end
				end

				for _, sliced98 in ipairs(tbl20) do
					if str8:find(sliced98, 1, true) then
						return true
					end
				end

				return false  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			_G.__RiddlerNewIncomeSuspect = function(arg, arg2)
				local str8 = tostring(arg or ""):lower()
				if not (str8:find("new", 1, true) or str8:find("latest", 1, true) or str8:find("just", 1, true)) then
					return false
				end
				local sliced98 = false

				for _, sliced99 in ipairs({ "per second", "per sec", "mps", "income", "make", "makes", "earn", "produce", "how much" }) do
					if str8:find(sliced99, 1, true) then
						sliced98 = true  -- LEAKED BY SLICED | discord.gg/pubmethod
						break
					end
				end

				if not sliced98 then
					return false
				end

				str8:gsub("[^%w]", "")
				local tbl21 = {}

				for _, sliced99 in ipairs(_G.__RiddlerReadNewContent()) do
					if sliced99.enabled and sliced99.gen then  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl21[#tbl21 + 1] = sliced99
						tostring(sliced99.name):lower():gsub("[^%w]", "")
						local str9 = tostring(sliced99.name)

						for match in str9:lower():gmatch("%a+") do
							if #match >= 4 and str8:find(match, 1, true) then
								return false
							end
						end
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if #tbl21 == 0 then
					return false
				end
				local match, sliced99 = tostring(arg2 or ""):gsub("^%s*%a+%s*:%s*", ""):match("([%d%.]+)%s*([KkMmBbTt]?)")
				local num = tonumber(match)
				if not num then
					return false
				end
				local slicedn34 = num * (({ K = 1000, M = 1000000, B = 1e9, T = 1e12 })[sliced99:upper()] or 1)

				for _, sliced100 in ipairs(tbl21) do  -- LEAKED BY SLICED | discord.gg/pubmethod
					local slicedn35 = sliced100.gen * 0.005
					if math.abs(slicedn34 - sliced100.gen) <= slicedn35 then
						return false
					end
				end

				return true
			end

			_G.__RiddlerRawNeedsSmartRetry = function(arg, arg2)
				local match, sliced98 = tostring(arg2 or ""):match("^%s*(%a+)%s*:%s*(.*)$")
				match = match and match:upper() or "CODE"  -- LEAKED BY SLICED | discord.gg/pubmethod
				if match == "ANSWER" and slicedfn60(arg) then
					return _G.__RiddlerMalformedCodeBody(sliced98)
				end
				return match == "CODE" and _G.__RiddlerMalformedCodeBody(sliced98)
			end

			slicedfn39 = function(arg)
				local sliced98 = _G.__RiddlerCacheKey(arg)

				if slicedfn60(arg) then
					local sliced99 = _G.__RiddlerResolveLiveExtreme(arg)

					if sliced99 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl17[sliced98] = { text = sliced99, isCode = true, searched = false }
						_G.RiddlerLastAnswer = sliced99
						return sliced99, false, nil, true, false
					end
				end

				local ok, riddlerLastAnswer = pcall(_G.__RiddlerResolvePrizeParts, arg)
				if ok and type(riddlerLastAnswer) == "string" and riddlerLastAnswer ~= "" then
					_G.RiddlerLastAnswer = riddlerLastAnswer
					return riddlerLastAnswer, false, nil, true, false
				end  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced99 = tbl17[sliced98]
				if sliced99 then
					_G.RiddlerLastAnswer = sliced99.text
					return sliced99.text, true, nil, sliced99.isCode, sliced99.searched, nil, sliced99.altForm, sliced99.altAnswer
				end
				local solve, sliced100 = slicedfn58("solve", { riddle = arg, liveState = _G.__RiddlerKeepLive(slicedfn56(arg)) })
				if not solve then
					return nil, false, sliced100
				end

				if model == "FASTER" and _G.__RiddlerRawNeedsSmartRetry(arg, solve) then  -- LEAKED BY SLICED | discord.gg/pubmethod
					solve = slicedfn58("solve", { riddle = arg, liveState = _G.__RiddlerKeepLive(slicedfn56(arg)), tier = "FAST" }) or solve
				end

				local match = solve:match("^OVERRIDE:%s*(.+)$")

				if match then
					local sliced101 = slicedfn32(match)
					tbl17[sliced98] = { text = sliced101, isCode = true, searched = false }
					return sliced101, false, nil, true, false
				end

				_G.RiddlerLastRaw = solve
				local str8 = solve:gsub("^[\"']", ""):gsub("[\"']$", "")  -- LEAKED BY SLICED | discord.gg/pubmethod
				local match2, sliced101 = str8:match("^(.-)%s*||%s*ALT%s*:%s*(.+)$")

				if not match2 then
					match2, sliced101 = str8:match("^(.-)%s+ALT%s*:%s*(.+)$")
				end

				local flag24 = match2 and slicedfn32(match2) ~= ""
				local sliced102 = nil

				if flag24 then
					str8 = slicedfn32(match2)
					sliced102 = slicedfn32(sliced101)
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				local match3, sliced103 = str8:match("^(%a+)%s*:%s*(.*)$")
				local str9 = "CODE"

				if match3 then
					str9 = match3:upper()
					local flag25 = str9 == "ANSWER" or str9 == "CODE" or str9 == "SEARCHCODE" or str9 == "SEARCHANSWER" or str9 == "SEARCH"
					local str10 = "CODE"

					if flag25 then
						str8 = sliced103
					else
						str9 = str10  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end

				if str9 == "SEARCH" then
					str9 = "SEARCHANSWER"
				end

				local str10 = slicedfn32(str8)
				local flag25 = str9 == "SEARCHCODE" or str9 == "SEARCHANSWER"
				local sliced104 = nil

				if flag25 then
					local match4, sliced105 = str10:match("^(.-)%s*|%s*(.*)$")  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced104 = slicedfn32(match4 or str10)
					str10 = slicedfn32(sliced105 or "")

					if sliced104 == "" then
						sliced104 = arg
					end

					str9 = str9 == "SEARCHCODE" and "CODE" or "ANSWER"
					str10 = str10 ~= "" and str10 or "..."
				end

				if str9 ~= "CODE" and slicedfn60(arg) then
					str9 = "CODE"  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				if str9 == "CODE" and _G.__RiddlerMalformedCodeBody(str10) then
					return nil, false, "model returned an explanation instead of a code"
				end
				local flag26 = str9 == "CODE"
				local str11, str12

				if flag26 then
					str11 = str10:gsub("%s+", ""):gsub("(%d)%.(%d)", "%1\1%2"):gsub("[%.,']", ""):gsub("\1", "."):upper()
					str12 = _G.__RiddlerPreserveNumericSuffix(arg, slicedfn59(str11))
					local sliced105 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod

					if str11 == str12 then
						str11 = sliced105
					end
				else
					str12 = str10:gsub(",", ""):gsub("%s+", " "):gsub("%.$", "")
					str11 = nil
				end

				local sliced105, sliced106 = _G.__RiddlerPinLiveMutation(arg, _G.__RiddlerExpandUnits(str12), flag26)
				local sliced107, sliced108 = _G.__RiddlerPinNewBrainrot(arg, sliced105, flag26)
				sliced106 = sliced106 or sliced108  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced109, sliced110 = _G.__RiddlerPinNewGear(arg, sliced107, flag26)
				sliced106 = sliced106 or sliced110
				local sliced111, sliced112 = _G.__RiddlerPinNewMeta(arg, sliced109, flag26)
				sliced106 = sliced106 or sliced112
				local sliced113, sliced114 = _G.__RiddlerPinRarity(arg, sliced111, flag26)
				sliced114 = sliced106 or sliced114
				local sliced115, sliced116 = _G.__RiddlerSnapSpelling(sliced113)

				if sliced116 then
					sliced114 = true
				else  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced115 = sliced113
				end

				local sliced117 = _G.__RiddlerCheckDescribed(arg, sliced115, flag26)

				if sliced117 then
					_G.RiddlerLastNameWarning = sliced117
				end

				if sliced115 == "" or sliced115 == "NIL" or sliced115 == "..." then
					return nil, false, "model gave an empty answer"
				end

				if sliced102 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local str13

					if flag26 then
						str13 = slicedfn59(sliced102:gsub("%s+", ""):gsub("[%.,']", ""):upper())
					else
						str13 = flag26
					end

					str13 = str13 or sliced102:gsub(",", ""):gsub("%s+", " "):gsub("%.$", "")

					if str13 == sliced115 or str13 == "" then
						sliced102 = nil
					else  -- LEAKED BY SLICED | discord.gg/pubmethod
						sliced102 = str13
					end

					if sliced114 then
						sliced102 = nil
					end
				end

				_G.RiddlerLastAnswer = sliced115

				if not sliced104 then
					tbl17[sliced98] = { text = sliced115, isCode = flag26, searched = false, altForm = str11, altAnswer = sliced102 }
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				return sliced115, false, nil, flag26, false, sliced104, str11, sliced102, sliced98
			end

			slicedfn40 = function(arg, arg2, arg3, arg4, arg5)
				local search = slicedfn58("search", { riddle = arg, query = arg2, isCode = arg4 })
				if not search then
					return nil
				end
				local sliced98 = slicedfn32(search:gsub("^%a+%s*:%s*", ""))
				local str8

				if arg4 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					local str9 = sliced98:gsub("%s+", ""):gsub("[%.,]$", ""):upper()
					str8 = _G.__RiddlerPreserveNumericSuffix(arg, str9)
				else
					str8 = sliced98:gsub(",", ""):gsub("%s+", " "):gsub("%.$", "")
				end

				if str8 == "" then
					return nil
				end
				tbl17[arg5 or _G.__RiddlerCacheKey(arg)] = { text = str8, isCode = arg4, searched = true }
				if str8 == arg3 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return nil
				end
				return str8
			end
		end
	end

	do
		local tbl19, tbl20

		do
			tbl19 = {  -- LEAKED BY SLICED | discord.gg/pubmethod
				"^%s*$",
				"joined the server",
				"left the server",
				"has left",
				"has joined",
				"just stole",
				"stole a ",
				"was stolen",
				"robbed",
				"welcome to",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"thanks for playing",
				"^%s*%d+%s*$",
			}

			do
				local tbl21 = {
					"use",
					"using",
					"redeem",
					"type",
					"enter",  -- LEAKED BY SLICED | discord.gg/pubmethod
					"write",
					"claim",
					"grab",
					"check",
					"here is",
					"heres",
					"here's",
					"there is",
					"theres",
					"there's",  -- LEAKED BY SLICED | discord.gg/pubmethod
				}

				_G.__RiddlerTrigArticles = {
					"",
					"the%s+",
					"a%s+",
					"an%s+",
					"this%s+",
					"your%s+",
					"new%s+",
				}  -- LEAKED BY SLICED | discord.gg/pubmethod

				tbl20 = {
					"code%s+is",
					"codes?%s+are",
					"code%s+for",
					"code%s+to%s+use",
					"code%s*[:%-]",
					"new%s+code",
					"free%s+code",
					"secret%s+code",
					"working%s+code",  -- LEAKED BY SLICED | discord.gg/pubmethod
					"another%s+code",
					"riddle%s*[:%-]",
					"riddle%s+is",
					"answer%s+is",
					"guess%s+the",
					"hint%s*[:%-]",
				}

				for _, sliced98 in ipairs(tbl21) do
					local str8 = sliced98:gsub("%s+", "%%s+")

					for _, riddlerTrigArticle in ipairs(_G.__RiddlerTrigArticles) do  -- LEAKED BY SLICED | discord.gg/pubmethod
						tbl20[#tbl20 + 1] = str8 .. "%s+" .. riddlerTrigArticle .. "code"
					end
				end
			end
		end

		_G.__RiddlerTrigNames = { "sammy" }

		do
			local function slicedfn58(arg)
				for match, match2 in arg:gmatch("()([%w_]+)") do
					if #match2 >= 4 and match2:match("%a") and (match2:match("%u") or match2:match("%d")) then  -- LEAKED BY SLICED | discord.gg/pubmethod
						return arg:sub(match)
					end
				end
			end

			local tbl21 = {
				"code is",
				"use code",
				"event has been activated",
				"has been activated",
				"has activated",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"your base is already locked",
				"your base is full",
				"request failed",
				"base is already locked",
				"you locked your base",
				"you have locked your base",
				"locked your base",
				"brainrot express has arrived",
				"brainrot express has arrv",
				"brainrot express leaving in",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"sammy activated",
				"spydersammy activated",
				"x luck",
				"free spin",
				"spin is already in progress",
				"hold on before spinning again",
				"please wait before buying another brainrot",
				"not enough honey",
				"out of stock",
				"trade has been completed",  -- LEAKED BY SLICED | discord.gg/pubmethod
				"broke into your base",
				"someone is stealing",
				"event has started",
				"the crystal event is here",
			}

			slicedfn41 = function(arg)
				if not sliced92 or not flag20 then
					return false
				end
				local str8 = arg:lower()  -- LEAKED BY SLICED | discord.gg/pubmethod

				for _, sliced98 in ipairs(tbl21) do
					if str8:find(sliced98, 1, true) then
						return true, sliced98
					end
				end

				return false
			end

			slicedfn42 = function(arg)
				local str8 = arg:lower()
				local sliced98 = nil  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced99 = nil

				local function slicedfn59(arg2, arg3, arg4)
					local slicedn34 = 1

					while true do
						local ok, result, result2 = pcall(string.find, str8, arg2, slicedn34, arg3)

						if not (not ok or not result) then
							if not sliced98 or result2 > sliced98 then
								sliced98 = result2
								sliced99 = arg4
							end  -- LEAKED BY SLICED | discord.gg/pubmethod

							slicedn34 = result2 + 1
							continue
						end

						break
					end
				end

				for _, sliced100 in ipairs(tbl20) do
					slicedfn59(sliced100, false, false)
				end

				if str8:find("code") or str8:find("riddle") then  -- LEAKED BY SLICED | discord.gg/pubmethod
					for _, riddlerTrigName in ipairs(_G.__RiddlerTrigNames) do
						local sliced100 = true
						local sliced101 = true
						slicedfn59(riddlerTrigName:lower(), sliced100, sliced101)
					end
				end

				if not sliced98 then
					return nil
				end
				local str9 = arg:sub(sliced98 + 1)  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced100 = slicedfn58(str9)
				if sliced99 then
					return sliced100
				end
				return sliced100 or ""
			end
		end

		slicedfn43 = function(arg)
			local str8 = arg:lower()
			if #str8 < 3 then  -- LEAKED BY SLICED | discord.gg/pubmethod
				return false
			end

			for _, sliced98 in ipairs(tbl19) do
				if str8:find(sliced98) then
					return false
				end
			end

			return true
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	do
		do
			do
				local function slicedfn58(arg)
					if not getupvalues_ then
						return {}
					end
					local ok, result = pcall(getupvalues_, arg)
					local tbl19 = {}

					if ok and result then  -- LEAKED BY SLICED | discord.gg/pubmethod
						for _, sliced98 in pairs(result) do
							if typeof(sliced98) == "Instance" and (sliced98:IsA("RemoteEvent") or sliced98:IsA("RemoteFunction") or sliced98:IsA("UnreliableRemoteEvent")) and sliced98.Parent == sliced89 then
								table.insert(tbl19, sliced98)
							end
						end
					end

					return tbl19
				end

				slicedfn44 = function()
					local ok, result = pcall(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
						return require(sliced86.Controllers:FindFirstChild("NotificationController", true))
					end)

					if ok and type(result) == "table" and type(result.Start) == "function" then
						return slicedfn58(result.Start)[1]
					end
				end
			end
		end

		tbl18 = {
			bg = Color3.fromRGB(10, 10, 10),
			panel = Color3.fromRGB(18, 18, 18),
			panel2 = Color3.fromRGB(34, 34, 34),
			line = Color3.fromRGB(48, 48, 48),
			acc = Color3.fromRGB(115, 115, 115),
			acc2 = Color3.fromRGB(80, 80, 80),
			accHi = Color3.fromRGB(150, 150, 150),
			txt = Color3.fromRGB(245, 245, 245),
			sub = Color3.fromRGB(150, 150, 150),
			ok = Color3.fromRGB(255, 255, 255),
			err = Color3.fromRGB(170, 170, 170),
			warn = Color3.fromRGB(200, 200, 200),
			input = Color3.fromRGB(0, 0, 0),
			dark = Color3.fromRGB(0, 0, 0),
		}

		gothamMedium = Enum.Font.GothamMedium
		gothamBold = Enum.Font.GothamBold
		gothamBlack = Enum.Font.GothamBlack

		slicedfn45 = function(arg, arg2, parent)
			local instance = Instance.new(arg)
			local sliced98 = pairs  -- LEAKED BY SLICED | discord.gg/pubmethod
			local tbl19 = arg2 or {}

			for k, sliced99 in sliced98(tbl19) do
				instance[k] = sliced99
			end

			if parent then
				instance.Parent = parent
			end

			return instance
		end

		slicedfn46 = function(arg, arg2)  -- LEAKED BY SLICED | discord.gg/pubmethod
			slicedfn45("UICorner", { CornerRadius = UDim.new(0, (arg2 or 8) + 2) }, arg)
		end

		slicedfn47 = function(arg, arg2, arg3, arg4)
			return slicedfn45("UIStroke", { Color = arg2 or tbl18.line, Thickness = arg3 or 1, Transparency = arg4 or 0 }, arg)
		end

		slicedfn48 = function(arg, arg2, arg3, arg4)
			sliced97:Create(arg, TweenInfo.new(arg2, arg4 or Enum.EasingStyle.Quad), arg3):Play()
		end

		do
			

			slicedfn49 = function(arg, arg2, arg3, arg4, arg5, arg6)
				return slicedfn45("TextLabel", {
					BackgroundTransparency = 1,
					Text = arg,
					Font = arg4 or gothamMedium,
					TextSize = arg2 or 12,
					TextColor3 = arg3 or tbl18.txt,
					TextXAlignment = arg5 or Enum.TextXAlignment.Left,  -- LEAKED BY SLICED | discord.gg/pubmethod
					}, arg6)
			end

			local function slicedfn59(arg, arg2)
				local flag24 = nil
				local sliced98 = nil
				local sliced99

				arg.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						local position = input.Position
						local position2 = arg2.Position  -- LEAKED BY SLICED | discord.gg/pubmethod
						flag24 = true
						sliced98 = position
						sliced99 = position2

						input.Changed:Connect(function()
							if input.UserInputState == Enum.UserInputState.End then
								flag24 = false
							end
						end)
					end
				end)  -- LEAKED BY SLICED | discord.gg/pubmethod

				sliced96.InputChanged:Connect(function(input)
					if flag24 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						local slicedn34 = input.Position - sliced98
						arg2.Position = UDim2.new(sliced99.X.Scale, sliced99.X.Offset + slicedn34.X, sliced99.Y.Scale, sliced99.Y.Offset + slicedn34.Y)
					end
				end)
			end

			slicedfn50 = function(arg, arg2, arg3, arg4)
				local Frame3 = slicedfn45("Frame", {
					Name = arg,  -- LEAKED BY SLICED | discord.gg/pubmethod
					Size = UDim2.fromOffset(arg2, arg3),
					BackgroundColor3 = tbl18.bg,
					BorderSizePixel = 0,
					Active = true,
					ClipsDescendants = true,
				})

				slicedfn46(Frame3, 12)
				local edge = slicedfn47(Frame3, Color3.new(1, 1, 1), 1.5, 0)
				slicedfn45("UIGradient", {
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 235, 235)),
						ColorSequenceKeypoint.new(0.5, tbl18.line),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 90, 90)),
					}),
					Rotation = 55,
				}, edge)

				if flag18 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					slicedfn45("UIScale", { Name = "WinScale", Scale = 0.65 * _G.__RiddlerUiMult() }, Frame3)
				end

				local Frame4 = slicedfn45("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = tbl18.panel, BorderSizePixel = 0 }, Frame3)
				slicedfn46(Frame4, 12)

				slicedfn45("Frame", {
					Size = UDim2.new(1, 0, 0, 12),
					Position = UDim2.new(0, 0, 1, -12),
					BackgroundColor3 = tbl18.panel,
					BorderSizePixel = 0,
					}, Frame4)

				local accentLine = slicedfn45("Frame", {
					Size = UDim2.new(1, -24, 0, 2),
					Position = UDim2.new(0, 12, 1, -2),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					}, Frame4)
				slicedfn45("UIGradient", {
					Color = ColorSequence.new(Color3.fromRGB(235, 235, 235), Color3.fromRGB(90, 90, 90)),
					Transparency = NumberSequence.new(0, 0.85),
				}, accentLine)

				local ImageLabel = slicedfn45("Frame", {
					Size = UDim2.fromOffset(8, 8),
					Position = UDim2.new(0, 11, 0.5, -4),
					BackgroundColor3 = Color3.fromRGB(235, 235, 235),
					BorderSizePixel = 0,
					}, Frame4)

				slicedfn46(ImageLabel, 2)
				local sliced98 = slicedfn49(arg4, 14, tbl18.txt, gothamBlack, Enum.TextXAlignment.Left, Frame4)
				sliced98.Size = UDim2.new(1, -132, 1, 0)
				sliced98.Position = UDim2.fromOffset(24, 0)
				slicedfn59(Frame4, Frame3)
				return Frame3, Frame4, ImageLabel, sliced98
			end

			slicedfn51 = function(arg, arg2)
				local TextButton = slicedfn45("TextButton", {
					BackgroundColor3 = tbl18.panel2,
					Text = arg,
					Font = gothamBold,  -- LEAKED BY SLICED | discord.gg/pubmethod
					TextSize = 13,
					TextColor3 = tbl18.txt,
					AutoButtonColor = false,
					BorderSizePixel = 0,
					}, arg2)

				slicedfn46(TextButton, 8)
				local sliced98 = slicedfn47(TextButton, tbl18.line, 1, 0.2)

				TextButton.MouseEnter:Connect(function()
					slicedfn48(TextButton, 0.12, { BackgroundColor3 = tbl18.panel })
					slicedfn48(sliced98, 0.12, { Color = tbl18.acc, Transparency = 0 })  -- LEAKED BY SLICED | discord.gg/pubmethod
				end)

				TextButton.MouseLeave:Connect(function()
					slicedfn48(TextButton, 0.12, { BackgroundColor3 = tbl18.panel2 })
					slicedfn48(sliced98, 0.12, { Color = tbl18.line, Transparency = 0.2 })
				end)

				return TextButton
			end

			slicedfn52 = function(arg, arg2)
				local TextButton = slicedfn45("TextButton", {
					BackgroundColor3 = tbl18.acc,  -- LEAKED BY SLICED | discord.gg/pubmethod
					Text = arg,
					Font = gothamBlack,
					TextSize = 13,
					TextColor3 = Color3.fromRGB(255, 255, 255),
					AutoButtonColor = false,
					BorderSizePixel = 0,
					}, arg2)

				slicedfn46(TextButton, 8)
				

				TextButton.MouseEnter:Connect(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
					slicedfn48(TextButton, 0.12, { BackgroundColor3 = tbl18.accHi })
				end)

				TextButton.MouseLeave:Connect(function()
					slicedfn48(TextButton, 0.12, { BackgroundColor3 = tbl18.acc })
				end)

				return TextButton
			end
		end
	end

	if getgenv and getgenv().StopRiddler then  -- LEAKED BY SLICED | discord.gg/pubmethod
		pcall(getgenv().StopRiddler)
	end

	do
		local hui = gethui and gethui() or playerGui
		local riddler = hui:FindFirstChild("Riddler")

		if riddler then
			riddler:Destroy()
		end

		ScreenGui = slicedfn45("ScreenGui", {
			Name = "Riddler",  -- LEAKED BY SLICED | discord.gg/pubmethod
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			DisplayOrder = 251,
			}, hui)
	end
end

do
	local sliced98

	do
		slicedn32 = 320  -- LEAKED BY SLICED | discord.gg/pubmethod
		slicedn33 = 456
		Main, sliced98 = slicedfn50("Main", 320, 456, "RIDDLER")
		Main.Position = UDim2.new(1, -slicedn32 - 24, 0.5, -math.floor(slicedn33 / 2))

		if flag18 then
			local floor2 = math.floor
			local sliced99 = 2
			Main.Position = UDim2.new(1, -math.floor(slicedn32 * 0.65 * _G.__RiddlerUiMult()) - 8, 0.5, -floor2(slicedn33 * 0.65 * _G.__RiddlerUiMult() / sliced99))
		end

		Main.Parent = ScreenGui

	end

	Frame = slicedfn45("Frame", {
		Size = UDim2.fromOffset(8, 8),
		Position = UDim2.new(1, -142, 0.5, -4),
		BackgroundColor3 = tbl18.sub,
		BorderSizePixel = 0,
		}, sliced98)  -- LEAKED BY SLICED | discord.gg/pubmethod

	slicedfn46(Frame, 4)
	Feed = slicedfn51("Log", sliced98)
	Feed.Size = UDim2.fromOffset(44, 24)
	Feed.Position = UDim2.new(1, -126, 0.5, -12)
	Feed.TextSize = 10
	Settings = slicedfn51("Settings", sliced98)  -- LEAKED BY SLICED | discord.gg/pubmethod
	Settings.Size = UDim2.fromOffset(46, 24)
	Settings.Position = UDim2.new(1, -78, 0.5, -12)
	Settings.TextSize = 9

	do
		local sliced99 = slicedfn51("", sliced98)
		sliced99.Size = UDim2.fromOffset(22, 22)
		sliced99.Position = UDim2.new(1, -26, 0.5, -11)

		slicedfn46(slicedfn45("Frame", {
			Size = UDim2.fromOffset(10, 2),
			Position = UDim2.new(0.5, -5, 0.5, -1),  -- LEAKED BY SLICED | discord.gg/pubmethod
			BackgroundColor3 = tbl18.txt,
			BorderSizePixel = 0,
			}, sliced99), 1)

		local Frame3 = slicedfn45("Frame", {
			Size = UDim2.fromOffset(2, 10),
			Position = UDim2.new(0.5, -1, 0.5, -5),
			BackgroundColor3 = tbl18.txt,
			BorderSizePixel = 0,
			Visible = false,
			}, sliced99)  -- LEAKED BY SLICED | discord.gg/pubmethod

		slicedfn46(Frame3, 1)
		local visible = false

		sliced99.MouseButton1Click:Connect(function()
			visible = not visible
			Frame3.Visible = visible
			slicedfn48(Main, 0.18, { Size = UDim2.fromOffset(320, visible and 44 or 456) })
		end)
	end
end

do  -- LEAKED BY SLICED | discord.gg/pubmethod
	do
		Frame2 = slicedfn45("Frame", {
			Size = UDim2.new(1, -20, 1, -54),
			Position = UDim2.fromOffset(10, 48),
			BackgroundTransparency = 1,
			}, Main)

		slicedfn45("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
			}, Frame2)  -- LEAKED BY SLICED | discord.gg/pubmethod

		do
			local Frame3 = slicedfn45("Frame", {
				Size = UDim2.new(1, 0, 0, 28),
				BackgroundColor3 = tbl18.panel,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				}, Frame2)

			slicedfn46(Frame3, 9)
			slicedfn47(Frame3, tbl18.line, 1, 0.3)

			local Frame4 = slicedfn45("Frame", {  -- LEAKED BY SLICED | discord.gg/pubmethod
				Size = UDim2.fromOffset(8, 8),
				Position = UDim2.new(0, 12, 0.5, -4),
				BackgroundColor3 = tbl18.sub,
				BorderSizePixel = 0,
				}, Frame3)

			slicedfn46(Frame4, 4)
			local sliced96 = slicedfn49("starting...", 12, tbl18.txt, gothamBold, Enum.TextXAlignment.Left, Frame3)
			sliced96.Size = UDim2.new(1, -32, 1, 0)
			sliced96.Position = UDim2.fromOffset(28, 0)
			sliced96.TextTruncate = Enum.TextTruncate.AtEnd  -- LEAKED BY SLICED | discord.gg/pubmethod

			slicedfn53 = function(text, arg)
				sliced96.Text = text
				local ok = arg == "ok" and tbl18.ok or arg == "err" and tbl18.err or arg == "busy" and tbl18.acc or arg == "wait" and tbl18.warn or tbl18.txt
				sliced96.TextColor3 = ok
				Frame4.BackgroundColor3 = ok
				return
			end
		end
	end

	do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local TileRow = slicedfn45("Frame", {
			Name = "TileRow",
			Size = UDim2.new(1, 0, 0, 46),
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			}, Frame2)
		
		local Frame3 = slicedfn45("Frame", {
			Size = UDim2.new(0.5, -3, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			BackgroundColor3 = tbl18.panel,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			}, TileRow)

		slicedfn46(Frame3, 9)
		local sliced96 = slicedfn47(Frame3, tbl18.line, 1, 0.3)
		local sliced97 = slicedfn49("AI", 12, tbl18.sub, gothamBlack, Enum.TextXAlignment.Left, Frame3)
		sliced97.Size = UDim2.new(1, -56, 1, 0)
		sliced97.Position = UDim2.fromOffset(12, 0)

		local Frame4 = slicedfn45("Frame", {
			Size = UDim2.fromOffset(40, 22),
			Position = UDim2.new(1, -48, 0.5, -11),
			BackgroundColor3 = tbl18.line,
			BorderSizePixel = 0,
			}, Frame3)

		slicedfn46(Frame4, 12)

		local Frame5 = slicedfn45("Frame", {
			Size = UDim2.fromOffset(18, 18),  -- LEAKED BY SLICED | discord.gg/pubmethod
			Position = UDim2.new(0, 3, 0.5, -9),
			BackgroundColor3 = tbl18.txt,
			BorderSizePixel = 0,
			}, Frame4)

		slicedfn46(Frame5, 9)

		local tbl19 = {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
		}  -- LEAKED BY SLICED | discord.gg/pubmethod

		slicedfn54 = function()
			slicedfn48(Frame4, 0.16, { BackgroundColor3 = flag19 and tbl18.acc or tbl18.line })
			slicedfn48(Frame5, 0.16, { Position = UDim2.new(0, flag19 and 19 or 3, 0.5, -9) }, Enum.EasingStyle.Back)
			slicedfn48(sliced96, 0.16, { Color = flag19 and tbl18.acc or tbl18.line, Transparency = flag19 and 0 or 0.3 })
			sliced97.Text = "AI"
			sliced97.TextColor3 = flag19 and tbl18.txt or tbl18.sub

			if flag19 then
				slicedfn53(sliced93 and "started - waiting for riddles" or "started (fallback)", "ok")
			else
				slicedfn53("ai off", "wait")  -- LEAKED BY SLICED | discord.gg/pubmethod
			end
		end

		slicedfn45("TextButton", tbl19, Frame3).MouseButton1Click:Connect(function()
			flag19 = not flag19
			slicedfn54()
			_G.__RiddlerCfgSet("wordMode", flag19)
		end)
	end
end

do  -- LEAKED BY SLICED | discord.gg/pubmethod
	local Frame3 = slicedfn45("Frame", {
		Size = UDim2.new(0.5, -3, 1, 0),
		Position = UDim2.new(0.5, 3, 0, 0),
		BackgroundColor3 = tbl18.panel,
		BorderSizePixel = 0,
		LayoutOrder = 3,
		}, Frame2:FindFirstChild("TileRow"))

	slicedfn46(Frame3, 9)
	local sliced96 = slicedfn47(Frame3, tbl18.line, 1, 0.3)
	local sliced97 = slicedfn49("START", 12, tbl18.sub, gothamBlack, Enum.TextXAlignment.Left, Frame3)
	sliced97.Size = UDim2.new(1, -56, 1, 0)
	sliced97.Position = UDim2.fromOffset(12, 0)

	local Frame4 = slicedfn45("Frame", {
		Size = UDim2.fromOffset(40, 22),
		Position = UDim2.new(1, -48, 0.5, -11),
		BackgroundColor3 = tbl18.line,
		BorderSizePixel = 0,
		}, Frame3)

	slicedfn46(Frame4, 12)

	local Frame5 = slicedfn45("Frame", {
		Size = UDim2.fromOffset(18, 18),  -- LEAKED BY SLICED | discord.gg/pubmethod
		Position = UDim2.new(0, 3, 0.5, -9),
		BackgroundColor3 = tbl18.txt,
		BorderSizePixel = 0,
		}, Frame4)

	slicedfn46(Frame5, 9)

	local tbl19 = {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
	}  -- LEAKED BY SLICED | discord.gg/pubmethod

	slicedfn55 = function()
		slicedfn48(Frame4, 0.16, { BackgroundColor3 = flag20 and tbl18.acc or tbl18.line })
		slicedfn48(Frame5, 0.16, { Position = UDim2.new(0, flag20 and 19 or 3, 0.5, -9) }, Enum.EasingStyle.Back)
		slicedfn48(sliced96, 0.16, { Color = flag20 and tbl18.acc or tbl18.line, Transparency = flag20 and 0 or 0.3 })
		sliced97.Text = "START"
		sliced97.TextColor3 = flag20 and tbl18.txt or tbl18.sub

		if flag20 then
			slicedfn53(sliced93 and "started - waiting for questions" or "started (fallback)", "ok")
		else
			slicedfn53("not started", "wait")  -- LEAKED BY SLICED | discord.gg/pubmethod
		end
	end

	slicedfn45("TextButton", tbl19, Frame3).MouseButton1Click:Connect(function()
		flag20 = not flag20
		slicedfn55()
	end)
end

local slicedfn56, slicedfn57, slicedfn58, Settings2, Frame3

do
	local Frame4, sliced96, answer, TextBox, redeem, slicedfn59, Feed2, slicedfn60, slicedfn61, slicedfn62  -- LEAKED BY SLICED | discord.gg/pubmethod

	do
		do
			do
				do
					do
						Frame4 = slicedfn45("Frame", {
							Size = UDim2.new(1, 0, 0, 62),
							BackgroundColor3 = tbl18.panel,
							BorderSizePixel = 0,
							LayoutOrder = 4,  -- LEAKED BY SLICED | discord.gg/pubmethod
							}, Frame2)

						slicedfn46(Frame4, 9)
						slicedfn47(Frame4, tbl18.line, 1, 0.3)

						do
							local question = slicedfn49("QUESTION", 9, tbl18.acc, gothamBlack, Enum.TextXAlignment.Left, Frame4)
							question.Size = UDim2.new(1, -16, 0, 11)
							question.Position = UDim2.fromOffset(11, 5)
						end
					end

					sliced96 = slicedfn49("waiting...", 10, tbl18.sub, gothamMedium, Enum.TextXAlignment.Left, Frame4)  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced96.Size = UDim2.new(1, -22, 0, 40)
					sliced96.Position = UDim2.fromOffset(11, 18)
					sliced96.TextWrapped = true
					sliced96.TextYAlignment = Enum.TextYAlignment.Top

					do
						local Frame5 = slicedfn45("Frame", {
							Size = UDim2.new(1, 0, 0, 54),
							BackgroundColor3 = tbl18.panel,
							BorderSizePixel = 0,
							LayoutOrder = 5,  -- LEAKED BY SLICED | discord.gg/pubmethod
							}, Frame2)

						slicedfn46(Frame5, 9)
						slicedfn47(Frame5, tbl18.acc, 1, 0.35)
						answer = slicedfn49("ANSWER", 9, tbl18.acc, gothamBlack, Enum.TextXAlignment.Left, Frame5)
						answer.Size = UDim2.new(1, -16, 0, 11)
						answer.Position = UDim2.fromOffset(11, 5)

						TextBox = slicedfn45("TextBox", {
							Size = UDim2.new(1, -18, 0, 28),
							Position = UDim2.fromOffset(9, 19),
							BackgroundColor3 = tbl18.input,  -- LEAKED BY SLICED | discord.gg/pubmethod
							Text = "",
							PlaceholderText = "answer appears here...",
							PlaceholderColor3 = tbl18.sub,
							Font = gothamBlack,
							TextSize = 14,
							TextColor3 = tbl18.acc,
							ClearTextOnFocus = false,
							BorderSizePixel = 0,
							TextXAlignment = Enum.TextXAlignment.Left,
							}, Frame5)  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end

				slicedfn46(TextBox, 7)
				slicedfn47(TextBox, tbl18.line, 1.2, 0.25)

				slicedfn45("UIPadding", {
					PaddingLeft = UDim.new(0, 9),
					PaddingRight = UDim.new(0, 9),
					}, TextBox)

				do
					local Frame5 = slicedfn45("Frame", {  -- LEAKED BY SLICED | discord.gg/pubmethod
						Size = UDim2.new(1, 0, 0, 33),
						BackgroundTransparency = 1,
						LayoutOrder = 6,
						}, Frame2)

					slicedfn45("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, 6),
						SortOrder = Enum.SortOrder.LayoutOrder,
						}, Frame5)

					local clear = slicedfn51("CLEAR", Frame5)
					clear.Size = UDim2.new(0.5, -3, 1, 0)
					clear.LayoutOrder = 2
					redeem = slicedfn52("REDEEM", Frame5)
					redeem.Size = UDim2.new(0.5, -3, 1, 0)
					redeem.LayoutOrder = 3
					redeem.TextColor3 = tbl18.txt

					clear.MouseButton1Click:Connect(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
						TextBox.Text = ""
						sliced96.Text = "waiting..."
						sliced96.TextColor3 = tbl18.sub
						answer.Text = "ANSWER"
						str7 = ""
						slicedfn53(flag20 and "started - waiting for questions" or "not started", flag20 and "ok" or "wait")
					end)

				end  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			do
				local Frame5

				do
					slicedfn59 = function(arg, arg2, arg3, arg4, arg5)
						local Frame6 = slicedfn45("Frame", {
							Size = UDim2.new(1, 0, 0, 28),
							BackgroundColor3 = tbl18.panel,
							BorderSizePixel = 0,
							LayoutOrder = arg2,  -- LEAKED BY SLICED | discord.gg/pubmethod
							}, arg)

						slicedfn46(Frame6, 8)
						
						local sliced97 = slicedfn49(arg3, 11, tbl18.sub, gothamBold, Enum.TextXAlignment.Left, Frame6)
						sliced97.Size = UDim2.new(1, -56, 1, 0)
						sliced97.Position = UDim2.fromOffset(13, 0)
						sliced97.TextTruncate = Enum.TextTruncate.AtEnd

						local Frame7 = slicedfn45("Frame", {
							Size = UDim2.fromOffset(36, 18),
							Position = UDim2.new(1, -46, 0.5, -9),  -- LEAKED BY SLICED | discord.gg/pubmethod
							BackgroundColor3 = tbl18.line,
							BorderSizePixel = 0,
							}, Frame6)

						slicedfn46(Frame7, 9)

						local Frame8 = slicedfn45("Frame", {
							Size = UDim2.fromOffset(14, 14),
							Position = UDim2.new(0, 2, 0.5, -7),
							BackgroundColor3 = tbl18.txt,
							BorderSizePixel = 0,
							}, Frame7)  -- LEAKED BY SLICED | discord.gg/pubmethod

						slicedfn46(Frame8, 7)
						local TextButton = slicedfn45("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, Frame6)
						local flag24 = arg4

						local function slicedfn63()
							slicedfn48(Frame7, 0.16, { BackgroundColor3 = flag24 and tbl18.acc or tbl18.line })
							slicedfn48(Frame8, 0.16, { Position = UDim2.new(0, flag24 and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
							slicedfn48(sliced97, 0.16, { TextColor3 = flag24 and tbl18.txt or tbl18.sub })
						end

						slicedfn63()

						TextButton.MouseButton1Click:Connect(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
							flag24 = not flag24
							slicedfn63()

							if arg5 then
								arg5(flag24)
							end
						end)

						return Frame6
					end

					slicedfn59(Frame2, 7, "AUTO REDEEM ANSWER", sliced90, function(arg)
						sliced90 = arg  -- LEAKED BY SLICED | discord.gg/pubmethod
						_G.__RiddlerCfgSet("autoType", arg)
					end)



					slicedfn59(Frame2, 10, "OPEN LOG ON HIT", openFeed, function(arg)
						openFeed = arg
						_G.__RiddlerCfgSet("openFeed", arg)
					end)
-- ARKA PLAN (bulutlar satir satir cizilir, resim yuklemesi gerekmez)
;(function()
	local layer = slicedfn45("Frame", { Name = "Clouds", Size = UDim2.fromOffset(320, 456), BackgroundTransparency = 1, ZIndex = 0 }, Main)
	local data = [[
0 32 95 0:7 3:0 15:9 26:33 29:14 37:18 40:37 41:57 42:106 44:23 45:18 61:18 75:28 76:38 78:26 83:25 85:36 89:29 93:48 94:95
0 126 37 0:95 1:110 2:92 3:93 4:144 6:130 8:57 15:54 17:114 19:135 20:98 21:79 30:90 32:126 33:183 34:177 35:73 36:22
1 32 95 0:6 15:10 24:33 26:29 28:12 35:16 40:44 42:86 43:23 46:18 74:27 76:45 77:29 78:27 83:27 84:42 88:33 91:42 93:69 94:131
1 126 36 0:131 1:88 3:98 5:90 6:105 8:95 10:58 12:54 14:60 16:82 17:121 18:119 19:76 20:89 27:81 29:93 30:117 31:170 33:188 35:45
1 161 2 0:45 1:7
2 32 92 0:6 16:12 19:31 24:27 26:10 35:20 41:51 42:114 43:22 74:28 76:45 77:30 81:23 82:46 83:87 84:39 85:32 87:46 88:38 91:49
2 123 39 0:49 1:121 2:107 3:113 4:90 5:89 10:108 11:133 12:111 16:88 17:136 20:111 21:86 30:82 32:113 33:170 34:90 35:105 38:15
3 19 96 0:6 12:0 25:9 29:14 32:36 35:27 38:40 39:18 42:13 53:44 54:75 55:74 56:29 59:20 84:27 88:45 90:32 91:33 92:63 95:91
3 114 39 0:91 1:41 2:33 4:54 5:43 6:107 7:129 8:126 9:156 12:85 14:98 19:109 20:122 21:156 22:156 23:148 25:154 26:137 27:91 38:83
3 152 9 0:83 1:90 3:162 4:145 5:58 7:34 8:11
4 24 83 0:6 7:0 10:9 23:11 26:33 28:30 29:19 33:43 34:35 35:8 47:44 48:88 49:99 50:31 52:34 54:21 74:24 76:34 79:27 82:47
4 106 51 0:47 3:32 6:46 8:36 11:49 12:34 13:71 14:142 15:90 16:90 17:76 26:119 32:107 33:97 44:82 46:89 47:108 48:166 49:174 50:58
4 156 3 0:58 1:43 2:11
5 18 56 0:6 9:0 27:9 32:35 34:32 36:16 39:39 40:57 41:56 42:12 43:13 44:32 45:68 46:44 47:63 48:49 49:108 50:84 53:92 55:28
5 73 67 0:28 4:35 5:24 7:22 21:24 31:45 35:28 39:33 42:64 44:59 45:104 47:126 48:81 49:77 55:98 56:104 57:126 60:138 64:105 66:99
5 139 19 0:99 8:84 14:89 16:176 18:43
6 28 85 0:7 16:10 23:35 26:15 30:43 31:70 32:84 33:18 34:30 36:19 38:49 40:20 47:40 50:35 52:20 66:23 71:40 73:27 82:33 84:41
6 112 43 0:41 1:72 2:89 3:137 5:104 7:106 8:81 9:79 12:82 17:108 18:154 19:123 20:137 23:149 24:145 26:109 27:101 36:85 40:90 42:118
6 154 5 0:118 2:161 3:36 4:8
7 24 81 0:7 20:10 26:32 28:16 31:17 35:45 36:110 37:18 45:29 46:38 48:30 49:39 55:39 56:26 59:23 68:23 74:41 76:27 79:29 80:39
7 104 52 0:39 4:31 7:40 8:56 9:117 10:59 11:152 12:65 13:78 24:101 26:145 27:137 28:172 30:159 34:112 44:86 48:93 49:111 50:110 51:161
7 155 3 0:161 1:147 2:29
8 16 97 0:6 3:0 5:9 39:17 42:37 43:62 44:58 45:21 65:43 66:19 67:27 76:24 80:38 83:25 86:27 88:46 90:29 94:44 95:81 96:92
8 112 42 0:92 1:55 2:54 3:186 4:80 5:75 13:99 17:146 18:136 19:169 20:171 21:153 22:78 23:147 25:160 26:121 27:111 35:88 39:91 41:106
8 153 5 0:106 2:169 3:70 4:14
9 16 99 0:6 39:18 41:24 42:38 43:54 44:90 45:22 51:35 64:37 65:53 66:27 67:23 86:27 88:50 90:28 94:40 95:72 96:91 97:50 98:72
9 114 44 0:72 1:185 2:78 3:77 14:127 16:175 18:172 19:140 20:45 22:37 23:113 24:171 25:126 26:109 33:91 37:100 39:95 40:153 41:78 43:8
10 17 100 0:6 38:20 42:52 43:96 44:20 45:30 63:40 64:62 66:27 67:25 85:30 87:48 89:29 91:33 94:58 95:135 96:101 97:170 98:105 99:79
10 116 38 0:79 5:93 9:123 11:118 12:137 13:180 14:163 16:181 17:89 18:34 19:21 21:38 22:143 23:185 24:149 27:103 33:90 34:111 36:125 37:147
10 153 4 0:147 1:197 2:62 3:17
11 14 97 0:7 2:0 13:17 16:9 40:17 44:39 45:87 47:27 51:36 53:28 61:45 67:39 68:83 69:29 70:25 87:28 89:46 91:28 94:39 96:36
11 110 34 0:36 1:88 2:88 3:158 4:72 11:93 17:123 19:210 20:174 21:191 22:127 23:36 24:9 25:0 26:0 28:36 30:132 31:117 32:173 33:135
11 143 13 0:135 1:121 2:157 3:151 4:101 5:99 7:111 9:207 10:208 11:108 12:33
12 15 69 0:7 14:19 15:10 21:8 31:16 33:27 35:18 39:19 41:32 42:51 43:126 44:50 45:24 47:34 51:30 60:50 65:45 66:54 67:46 68:72
12 83 47 0:72 2:18 4:27 15:29 19:45 22:29 25:37 26:48 28:108 29:45 30:125 31:121 32:83 38:90 41:112 42:111 43:120 44:150 45:210 46:216
12 129 27 0:216 1:136 3:35 4:10 5:0 8:0 12:37 13:63 14:186 15:207 16:212 18:150 20:164 21:189 24:93 25:36 26:11
13 11 75 0:6 10:9 13:25 20:10 34:14 37:34 40:15 42:19 45:38 46:36 47:124 48:48 49:30 60:38 65:57 70:54 71:36 72:45 73:81 74:94
13 85 49 0:94 1:46 2:23 12:29 16:41 18:29 23:36 25:76 26:45 27:40 28:115 29:148 30:86 37:99 38:132 40:144 43:220 44:169 45:41 48:0
13 133 22 0:0 6:0 8:10 10:51 11:117 12:132 13:99 14:39 15:63 16:104 18:48 21:8
14 11 52 0:8 4:0 10:9 13:34 16:21 17:36 18:22 19:36 20:63 21:22 22:8 33:13 36:34 38:35 40:17 46:38 47:99 48:76 49:35 51:29
14 62 66 0:29 17:55 19:44 25:43 28:26 41:28 47:40 49:59 50:39 51:123 52:138 53:90 55:98 57:90 59:101 60:126 61:166 62:180 63:172 65:204
14 127 26 0:204 1:161 2:63 3:27 5:0 15:0 16:15 18:26 23:20 25:9
15 11 52 0:6 1:0 10:9 12:28 15:27 17:42 18:10 19:30 20:35 21:9 32:13 35:35 38:36 40:20 43:39 46:36 47:112 48:57 49:34 51:25
15 62 61 0:25 2:36 6:36 12:53 14:41 18:39 26:48 28:26 42:30 46:41 47:55 48:45 49:109 50:78 51:137 52:104 53:95 58:108 59:122 60:156
15 122 8 0:156 2:199 3:187 4:126 5:46 7:22
16 14 63 0:6 6:10 10:33 14:16 17:20 19:8 29:16 31:30 35:36 37:22 38:28 39:60 40:37 42:32 43:41 44:125 45:25 59:45 60:54 62:37
16 76 49 0:37 12:49 13:45 14:28 29:36 30:48 33:51 34:73 35:116 36:101 37:146 38:84 41:103 42:118 43:158 44:131 45:147 46:185 47:185 48:120
16 124 5 0:120 1:99 2:44 4:8
17 13 62 0:6 6:11 10:30 12:27 13:15 18:22 20:9 29:18 36:37 38:23 39:36 40:85 41:16 42:14 43:49 44:120 45:45 47:30 54:36 61:56
17 74 50 0:56 1:42 13:47 14:50 15:80 16:27 29:36 34:52 35:73 36:159 37:147 38:149 39:81 42:105 44:134 45:186 46:135 47:183 48:198 49:78
17 123 4 0:78 1:31 2:36 3:18
18 9 66 0:6 2:0 9:9 15:32 17:16 23:27 26:11 35:20 38:36 41:19 43:37 44:89 45:21 46:33 47:92 48:45 50:32 57:36 64:57 65:42
18 74 50 0:42 1:40 14:47 15:84 16:64 17:28 29:41 32:46 34:153 35:158 36:135 37:96 38:78 41:100 43:126 44:160 45:180 46:173 48:189 49:150
18 123 3 0:150 1:36 2:22
19 9 63 0:6 2:0 9:9 11:24 15:28 17:14 21:28 24:29 28:13 36:18 38:27 40:22 42:32 43:71 44:39 45:27 47:24 48:34 57:36 62:55
19 71 47 0:55 3:39 16:46 18:49 19:94 20:65 21:81 22:49 23:31 26:38 27:50 29:41 33:45 34:52 35:90 36:148 37:70 40:76 44:101 46:139
19 117 9 0:139 1:187 2:169 4:176 5:185 6:209 7:61 8:23
20 4 88 0:6 7:0 13:9 17:33 21:11 29:34 33:15 37:16 40:59 41:86 42:21 46:12 47:99 49:24 62:37 65:56 68:36 85:53 86:47 87:67
20 91 27 0:67 1:102 2:161 4:107 5:100 7:130 8:132 9:121 10:75 11:63 12:63 13:80 14:142 15:150 16:72 18:72 22:86 24:106 25:127 26:166
20 117 9 0:166 4:176 5:191 6:221 7:150 8:23
21 1 50 0:7 15:9 18:27 22:27 23:37 24:14 25:12 32:36 35:31 37:14 39:14 40:28 41:62 42:27 43:38 44:20 46:65 47:55 48:69 49:104
21 50 70 0:104 1:93 2:23 4:32 15:38 19:54 21:38 43:52 45:81 49:57 51:169 52:180 53:162 55:92 56:70 58:70 64:95 67:159 68:196 69:174
21 119 7 0:174 2:175 3:187 4:222 5:159 6:18
22 1 93 0:9 15:11 18:30 22:27 23:60 24:16 32:36 37:27 38:33 40:70 41:19 42:17 45:22 47:44 50:20 62:38 68:59 69:42 70:38 92:52
22 93 33 0:52 4:63 9:54 13:75 19:81 21:99 22:121 23:130 25:210 26:172 29:187 30:218 31:76 32:17
23 1 105 0:9 13:9 17:27 22:25 23:68 24:13 32:37 35:36 37:27 38:11 40:11 48:28 50:23 58:34 65:54 66:47 67:56 69:35 70:42 104:69
23 105 21 0:69 8:96 10:128 11:129 12:180 13:199 14:174 15:175 17:202 18:132 19:31 20:10
24 1 114 0:14 14:9 16:27 21:22 23:54 24:14 25:13 32:37 36:35 38:18 44:18 57:31 61:52 67:47 69:37 86:50 96:71 106:74 110:88 113:124
24 114 11 0:124 1:123 2:152 3:201 4:180 5:175 7:189 8:135 9:27 10:19
25 1 112 0:15 12:9 18:36 20:23 21:54 22:68 23:22 24:15 32:37 36:36 38:15 57:34 60:50 65:51 66:35 86:48 95:74 106:77 109:90 111:120
25 112 13 0:120 2:135 3:173 8:180 9:199 10:193 11:44 12:9
26 1 96 0:17 10:11 14:27 17:23 18:44 20:15 21:24 22:14 25:13 31:37 35:37 38:15 56:33 60:47 64:47 66:35 76:49 86:50 92:67 95:85
26 96 29 0:85 3:72 12:81 13:88 17:155 19:150 20:180 23:174 24:181 25:210 26:185 27:35 28:9
27 1 103 0:18 10:15 15:27 17:18 18:60 19:23 20:12 25:14 28:33 31:37 35:35 37:13 56:33 59:48 63:45 64:34 87:55 96:104 98:74 102:76
27 103 22 0:76 5:90 7:116 9:166 11:150 12:159 13:184 14:169 15:189 17:180 18:202 19:184 20:30 21:6
28 0 100 0:19 5:12 16:22 17:34 18:69 20:9 26:15 30:36 35:36 37:14 56:33 59:47 62:41 63:49 66:37 82:59 86:54 89:63 91:88 99:117
28 99 25 0:117 1:77 2:72 5:87 6:126 7:92 10:108 12:170 14:144 17:183 18:168 19:207 20:191 21:194 22:215 23:135 24:17
29 0 99 0:20 5:9 17:28 18:10 24:13 31:38 34:35 37:14 50:23 51:35 53:32 58:47 62:41 63:50 65:34 87:58 93:94 94:139 96:112 98:107
29 98 26 0:107 1:146 2:154 4:134 6:153 8:115 9:117 10:128 11:174 12:180 13:147 14:136 17:177 19:176 21:217 22:213 23:176 24:31 25:13
30 0 92 0:24 4:12 16:21 18:11 24:15 28:34 31:36 33:18 38:16 49:23 51:36 52:29 57:46 62:43 63:55 65:36 75:44 79:60 85:57 91:94
30 91 32 0:94 1:118 2:174 3:186 4:107 5:114 6:138 8:153 13:121 14:134 15:131 17:146 20:135 23:165 25:169 27:201 28:198 30:45 31:20
31 0 93 0:25 3:12 16:11 23:15 27:34 30:36 33:17 37:14 51:28 56:46 59:43 63:55 64:34 75:44 80:66 82:58 87:72 90:95 91:123 92:170
31 92 30 0:170 1:179 2:145 7:159 12:124 17:127 20:146 21:168 23:165 24:178 25:214 26:222 27:139 28:21 29:23
32 0 93 0:23 2:11 20:14 28:36 32:16 37:17 46:22 48:32 49:24 62:54 63:36 64:34 76:48 81:71 82:60 87:72 88:83 90:143 91:151 92:182
32 92 29 0:182 1:134 2:151 7:167 10:190 11:145 14:128 17:131 19:140 20:163 21:167 22:157 24:184 25:210 26:214 27:75 28:20
33 0 92 0:16 2:7 20:15 25:25 27:38 28:37 30:15 38:18 46:23 48:35 49:25 56:36 61:57 63:33 76:50 81:72 84:61 88:81 90:115 91:151
33 91 30 0:151 1:170 2:125 3:126 4:162 6:169 7:162 10:196 12:182 13:144 18:129 19:155 21:163 22:153 23:201 26:216 28:23 29:6
34 0 105 0:7 19:13 28:40 30:15 56:34 61:59 63:35 76:53 82:79 86:72 89:112 91:178 92:117 93:122 95:177 97:165 100:195 102:199 103:102 104:180
34 104 16 0:180 1:176 2:155 5:153 8:171 9:216 10:158 11:175 12:144 13:67 14:21 15:14
35 0 93 0:9 19:15 27:37 28:36 29:18 31:17 45:25 47:41 48:28 51:27 57:37 60:54 63:36 75:52 85:90 86:80 87:83 89:152 91:110 92:114
35 92 27 0:114 2:144 3:184 4:191 5:160 9:212 10:180 11:29 12:36 13:97 14:140 15:124 16:152 17:166 18:166 19:204 20:211 21:162 22:34 26:11
36 0 90 0:8 14:13 25:34 27:34 29:16 44:26 46:37 48:26 53:32 56:36 59:54 60:54 61:37 62:35 74:52 76:66 78:64 83:82 85:97 89:92
36 89 28 0:92 3:110 4:122 5:147 6:188 7:189 8:159 9:185 11:190 12:216 13:88 14:27 15:33 18:25 20:55 21:47 22:81 23:66 24:27 27:9
37 0 102 0:8 14:14 23:34 30:17 45:33 47:25 56:37 58:56 60:58 61:39 62:36 74:52 84:93 89:99 93:118 95:189 97:180 98:190 99:184 101:217
37 101 13 0:217 1:165 2:29 3:27 5:0 8:22 12:17
38 0 102 0:8 14:13 21:34 26:18 38:20 42:32 45:25 52:29 60:63 62:33 74:52 84:95 92:113 94:155 95:191 96:184 97:198 98:194 99:177 101:225
38 101 5 0:225 1:224 2:105 3:27 4:9
39 0 104 0:8 16:13 20:28 22:12 42:31 52:31 57:59 60:58 61:34 74:51 85:97 89:101 90:108 94:173 96:175 97:206 98:181 99:177 102:220 103:189
39 103 3 0:189 1:30 2:9
40 0 106 0:8 51:33 56:56 59:57 61:31 74:52 85:96 89:101 90:118 92:171 93:163 94:186 96:202 97:200 98:175 99:179 102:226 103:107 104:28 105:12
41 0 100 0:9 30:19 34:31 35:20 40:31 51:34 57:59 60:30 67:38 83:77 86:97 87:93 90:115 91:134 92:179 93:188 95:195 96:189 97:169 99:177
41 99 7 0:177 1:202 3:210 4:36 6:16
42 0 95 0:9 30:19 32:31 35:23 43:27 45:45 54:46 56:58 57:54 58:34 69:42 83:79 85:92 86:109 87:110 88:97 89:102 91:127 92:179 94:197
42 94 12 0:197 1:161 3:174 5:174 7:217 8:161 9:74 10:31 11:19
43 0 99 0:9 30:20 32:36 34:22 41:27 43:29 45:46 55:56 56:54 58:30 69:42 84:83 86:100 87:135 88:105 89:108 91:128 92:178 95:169 98:175
43 98 9 0:175 2:208 4:225 5:225 6:162 7:34 8:22
44 0 95 0:8 28:18 32:37 34:24 42:28 45:49 49:33 50:50 52:53 57:30 69:42 76:67 84:80 86:92 87:134 88:108 89:133 90:115 93:202 94:160
44 94 14 0:160 1:170 3:171 4:186 5:214 6:211 7:226 10:223 11:94 12:24 13:10
45 0 97 0:9 17:24 28:19 31:37 34:23 41:28 45:50 46:49 48:27 51:36 54:27 69:42 85:83 87:122 88:116 89:179 90:131 93:198 94:161 96:169
45 96 12 0:169 2:198 4:184 5:191 6:216 8:225 10:13 11:16
46 0 93 0:9 7:10 17:28 27:20 30:42 33:22 41:27 44:47 46:50 48:20 49:29 67:39 73:51 85:85 87:123 88:115 89:192 90:149 91:189 92:203
46 92 17 0:203 1:166 3:163 8:186 9:214 10:199 12:224 13:216 14:133 15:23 16:11
47 0 103 0:9 15:18 17:28 26:27 29:38 33:22 39:27 45:50 47:40 48:25 69:43 85:88 87:126 88:118 89:180 91:180 92:159 96:164 101:186 102:209
47 102 7 0:209 4:225 5:92 6:16
48 0 92 0:10 14:17 17:30 20:22 22:33 28:38 32:23 38:27 43:50 46:51 48:27 67:39 83:81 85:93 86:109 87:110 88:125 89:179 90:135 91:152
48 91 18 0:152 10:181 11:192 12:222 13:214 14:227 15:221 16:166 17:15
49 0 103 0:12 14:18 19:33 20:22 24:34 30:24 38:28 41:46 45:52 46:45 47:24 67:40 83:84 87:117 88:184 89:182 90:160 92:153 101:180 102:188
49 102 7 0:188 1:217 3:225 4:225 5:172 6:18
50 0 109 0:13 11:16 19:35 20:19 30:22 32:33 35:28 44:50 47:26 67:40 86:105 87:162 89:178 90:170 91:145 101:183 104:220 106:225 108:16
51 0 91 0:15 11:16 18:36 20:20 28:23 31:36 34:27 40:46 43:45 46:24 67:40 71:51 73:66 76:68 83:104 85:156 86:166 88:138 89:205 90:162
51 90 19 0:162 1:143 9:174 10:197 13:204 14:223 15:224 16:170 17:33 18:12
52 0 103 0:16 11:18 18:36 20:21 34:27 39:45 41:27 44:23 67:41 84:102 85:146 86:118 87:127 88:160 89:208 90:137 96:168 98:169 100:199 102:193
52 102 6 0:193 2:216 3:201 4:39 5:14
53 0 90 0:17 11:19 17:34 20:18 33:27 34:35 36:29 38:37 41:23 67:42 73:69 76:69 79:89 83:96 84:106 85:142 86:125 87:153 88:202 89:145
53 89 18 0:145 2:131 6:162 7:196 8:170 10:198 12:213 13:207 14:223 15:220 17:14
54 0 98 0:17 14:22 16:36 18:21 21:20 31:27 34:43 36:25 39:24 68:45 83:99 84:130 85:178 86:179 88:135 89:124 90:126 95:153 96:197 97:187
54 97 9 0:187 3:213 4:189 5:139 6:168 7:105 8:21
55 0 98 0:17 14:24 16:36 17:24 23:23 33:46 34:45 35:25 67:45 70:61 82:90 83:104 84:166 85:198 86:168 87:119 93:135 95:162 96:207 97:183
55 97 9 0:183 2:198 3:220 5:16 8:11
56 0 98 0:18 10:23 15:39 17:25 24:26 32:48 34:27 36:24 65:41 73:72 75:69 79:87 81:82 83:111 84:174 85:197 87:117 92:126 95:213 97:170
56 97 8 0:170 2:212 3:218 5:20 6:22 7:6
57 0 99 0:20 11:28 14:42 16:26 24:34 26:24 31:34 34:23 65:46 81:88 82:107 84:203 85:174 86:114 92:127 94:174 95:183 96:220 97:185 98:182
57 98 7 0:182 1:208 3:225 4:140 5:15 6:8
58 0 98 0:20 13:37 16:27 25:36 26:22 45:27 59:38 71:66 74:65 77:74 79:104 80:106 81:123 83:198 84:148 85:111 87:109 93:126 95:162 97:213
58 97 8 0:213 1:177 2:216 3:225 5:216 6:60 7:9
59 0 100 0:19 20:38 25:37 26:28 43:26 59:38 65:56 75:67 77:86 78:113 79:181 81:143 83:171 85:105 89:109 95:149 96:173 97:213 98:184 99:187
59 99 6 0:187 1:220 3:225 4:76 5:10
60 0 86 0:18 3:28 13:27 19:43 22:37 24:45 27:30 43:27 59:38 61:51 69:66 73:62 78:87 79:123 80:210 81:149 82:140 83:180 84:113 85:103
60 85 20 0:103 2:104 8:125 11:159 12:202 14:180 16:223 17:219 18:46 19:9
61 0 94 0:20 4:32 11:25 18:45 20:33 25:49 28:30 39:27 58:38 60:54 62:47 66:63 73:58 79:90 80:177 81:166 82:185 83:126 84:96 93:124
61 93 12 0:124 2:144 4:199 5:181 6:179 8:227 9:162 10:20 11:7
62 0 84 0:22 3:31 12:28 19:49 20:35 25:49 27:48 29:29 40:28 56:37 60:54 62:45 71:52 76:67 78:90 79:91 80:140 81:166 82:148 83:88
62 83 21 0:88 1:99 10:121 12:145 13:199 15:181 16:192 17:218 18:162 19:31 20:14
63 0 85 0:23 3:32 6:24 12:30 19:52 20:36 28:52 29:32 40:27 52:47 55:44 58:56 61:43 72:54 76:70 80:99 81:158 82:199 83:101 84:98
63 84 20 0:98 9:123 11:150 12:189 13:209 14:206 16:224 17:202 18:34 19:18
64 0 97 0:26 11:29 18:53 20:42 29:53 30:29 39:28 48:36 52:50 61:42 72:54 80:98 81:164 82:217 83:108 84:98 93:119 94:129 95:155 96:201
64 96 9 0:201 1:222 3:212 4:225 5:223 6:67 7:15 8:6
65 0 93 0:29 5:22 11:29 18:53 19:40 29:57 30:33 39:30 48:36 52:53 53:42 56:40 73:56 77:90 79:90 80:113 81:187 82:199 83:99 92:112
65 92 13 0:112 2:130 3:166 4:218 5:224 6:208 8:223 9:170 10:21 12:11
66 0 94 0:34 4:23 12:29 15:49 17:40 28:57 29:54 30:30 48:36 52:56 54:38 70:51 73:61 76:88 78:85 79:103 80:163 81:188 83:96 93:121
66 93 12 0:121 1:129 3:226 5:190 6:218 7:225 9:191 10:113 11:15
67 0 95 0:31 4:24 11:29 15:55 16:35 29:56 30:32 47:36 52:54 54:37 66:46 70:54 77:87 78:101 79:169 81:112 82:96 91:116 93:122 94:151
67 94 11 0:151 1:210 2:208 3:176 4:216 8:223 9:218 10:65
68 0 84 0:25 12:33 15:59 16:40 29:62 31:33 45:37 52:54 54:38 64:43 68:62 70:55 74:73 75:82 76:106 77:159 78:142 79:89 80:83 83:100
68 83 23 0:100 7:113 8:120 11:190 12:166 13:164 14:174 16:214 20:223 21:67 22:9
69 0 90 0:22 2:34 4:24 9:28 15:51 17:40 29:62 30:61 31:39 33:31 45:36 51:55 53:37 65:45 68:61 71:60 75:81 78:74 79:90 89:110
69 89 17 0:110 2:127 3:151 4:153 5:175 7:162 9:170 12:216 14:224 16:7
70 0 91 0:26 2:34 4:24 9:28 15:52 17:39 30:62 31:62 34:32 45:38 49:53 53:37 64:45 67:61 73:63 75:81 77:70 79:88 82:98 90:111
70 90 17 0:111 1:139 3:152 4:178 5:158 7:162 9:175 10:211 13:225 14:187 15:17 16:7
71 0 89 0:27 1:37 3:21 9:28 14:48 16:37 24:58 31:63 33:74 34:35 44:39 47:49 51:36 63:45 66:61 72:64 77:91 78:81 83:102 88:108
71 88 18 0:108 3:125 4:150 11:169 12:193 15:222 16:190 17:19
72 0 92 0:33 2:20 11:33 13:52 15:38 30:64 32:74 33:92 34:54 35:39 50:35 62:44 65:60 72:64 76:88 79:82 84:105 88:108 90:166 91:145
72 91 15 0:145 3:160 4:153 8:164 10:185 11:212 12:225 13:103 14:7
73 0 84 0:22 11:31 14:59 15:35 27:67 28:77 29:65 32:95 33:96 34:96 35:57 36:42 38:36 39:43 50:35 67:54 74:82 77:87 78:78 83:100
73 83 22 0:100 4:104 5:123 6:166 8:189 9:156 14:153 17:167 19:219 20:215 21:45
74 0 60 0:22 10:30 14:61 15:37 21:50 23:65 24:57 27:73 28:106 29:90 31:102 33:94 34:103 35:143 36:35 37:44 39:36 47:36 57:40 59:51
74 59 46 0:51 7:49 17:88 18:87 19:70 20:85 29:112 30:160 31:183 32:189 33:180 34:149 40:156 41:164 42:215 43:181 44:76 45:9
75 0 42 0:22 10:32 13:55 14:53 15:38 22:63 23:76 24:63 26:72 27:86 28:117 29:96 30:102 31:122 32:182 34:144 35:22 36:9 38:9 41:19
75 41 63 0:19 1:36 15:42 17:52 25:50 32:85 36:78 46:103 47:109 49:186 51:190 52:145 58:154 60:178 61:27 62:7
76 0 41 0:23 8:30 12:47 13:59 15:39 21:64 22:58 23:90 24:72 26:84 27:103 28:97 30:117 31:152 32:207 33:165 34:33 35:9 36:0 40:0
76 40 61 0:0 2:36 11:38 18:54 21:45 25:50 28:69 30:66 32:81 36:70 39:89 46:99 48:111 49:162 50:188 52:194 53:149 55:143 59:162 60:195
76 100 3 0:195 1:140 2:9
77 0 62 0:23 6:27 12:47 14:36 17:43 22:65 23:108 24:79 26:84 29:119 30:152 31:200 33:211 34:96 35:0 41:0 43:41 52:40 60:59 61:43
77 61 41 0:43 6:66 8:60 10:79 12:67 17:89 25:99 27:121 28:171 29:191 30:195 31:177 32:139 34:153 35:191 36:159 37:163 38:206 39:214 40:69
78 0 58 0:23 6:27 9:45 10:32 15:40 21:62 24:101 29:111 31:200 32:188 33:205 34:59 35:6 36:0 41:0 42:6 43:30 44:41 52:39 57:59
78 57 43 0:59 1:44 2:58 4:67 6:51 9:65 11:54 14:55 17:80 30:104 31:149 32:180 33:180 35:143 36:138 37:150 39:216 40:147 41:165 42:160
78 99 2 0:160 1:61
79 0 67 0:23 8:32 9:49 10:29 21:63 22:94 28:111 29:129 30:189 31:190 32:204 33:174 34:0 42:0 44:16 45:38 46:42 51:42 61:73 66:53
79 66 36 0:53 3:72 8:74 11:88 19:99 20:103 22:182 23:130 26:135 27:143 28:170 29:212 30:205 31:41 32:9 35:8
80 0 57 0:20 6:28 8:45 10:33 20:55 21:67 22:100 23:115 24:103 26:106 29:122 30:145 31:145 32:195 33:171 34:6 43:0 46:46 51:45 56:63
80 56 42 0:63 1:49 2:77 3:70 16:71 25:99 28:99 29:109 30:168 31:211 32:148 33:100 34:104 35:58 36:135 38:181 39:161 40:48 41:6
81 0 59 0:30 3:23 7:41 9:35 15:46 18:64 19:55 20:61 22:95 30:129 31:177 32:212 33:69 34:6 35:0 44:0 46:46 55:63 57:55 58:75
81 58 39 0:75 14:72 21:90 25:112 26:134 27:180 28:199 30:192 31:9 34:14 36:44 37:14 38:9
82 0 50 0:29 6:26 15:47 16:53 18:93 19:63 21:64 22:137 23:21 24:43 25:98 26:104 27:84 30:198 31:176 32:82 33:6 45:0 46:26 49:57
82 49 47 0:57 3:61 7:37 8:71 10:76 24:72 31:95 34:139 36:147 37:167 38:215 39:154 40:7 43:14 46:8
83 0 50 0:30 15:47 16:57 18:111 19:72 20:70 21:114 23:7 24:0 26:14 27:0 28:28 29:72 30:55 31:17 32:0 46:0 47:6 48:21 49:49
83 49 40 0:49 1:57 3:45 4:17 6:0 7:7 9:69 11:63 12:76 24:72 30:91 33:130 35:135 36:153 37:200 38:202 39:70
84 0 83 0:30 14:46 17:76 18:110 19:113 20:96 21:19 22:0 48:0 50:17 53:0 57:0 58:13 59:9 60:29 61:68 72:73 80:99 81:121 82:156
84 82 7 0:156 2:160 3:202 4:138 5:29 6:8
85 0 88 0:30 14:49 16:64 18:113 19:45 20:0 59:0 60:7 62:71 75:79 81:106 82:131 83:198 84:131 85:13 87:11
86 0 88 0:31 9:37 16:68 17:86 18:158 19:25 20:6 21:0 59:0 60:6 61:33 62:73 74:79 80:92 82:108 83:182 84:215 85:38 86:9 87:7
87 0 87 0:31 9:39 13:54 15:80 16:109 17:160 18:176 19:168 20:30 22:0 60:0 61:10 62:46 63:69 74:79 81:98 83:189 84:216 85:41 86:7
88 0 85 0:33 7:37 13:53 16:85 18:171 19:185 20:171 22:8 23:0 61:0 62:7 64:74 68:76 70:49 71:78 80:99 81:108 82:164 83:197 84:184
88 84 2 0:184 1:13
89 0 72 0:34 8:39 15:62 16:94 17:99 18:182 19:146 20:189 21:198 22:45 23:7 24:0 62:0 64:26 65:63 66:75 67:64 69:9 70:23 71:81
89 71 15 0:81 3:81 9:98 10:108 11:153 12:215 13:89 14:7
90 0 79 0:36 8:41 13:54 15:69 16:92 17:147 18:160 19:137 20:180 21:207 22:83 23:7 24:0 64:0 66:17 69:0 70:20 71:77 76:90 78:117
90 78 8 0:117 1:116 3:134 4:185 5:74 6:0 7:6
91 0 84 0:37 11:51 15:72 16:102 17:182 18:97 19:107 22:214 23:72 24:0 70:0 72:84 73:79 77:100 78:191 79:141 80:53 81:60 82:18 83:9
92 0 76 0:38 6:40 11:54 13:72 14:68 15:90 16:171 17:188 18:98 20:101 21:167 22:202 23:156 24:0 70:0 71:9 72:86 73:144 74:136 75:97
92 75 8 0:97 1:118 2:167 3:146 4:21 5:8 7:6
93 0 79 0:40 6:41 12:60 14:83 15:107 16:194 17:135 18:93 19:89 20:97 21:140 22:201 23:125 24:0 72:0 73:16 74:9 75:25 76:68 78:11
93 78 2 0:11 1:9
94 0 78 0:41 8:46 12:67 13:94 14:67 15:137 16:85 19:90 20:103 22:215 23:62 24:0 76:0 77:7
95 0 24 0:39 7:45 9:64 10:62 11:80 13:72 14:90 15:140 16:83 19:89 20:97 21:131 22:199 23:110
96 0 24 0:37 7:47 8:61 9:116 10:110 11:59 14:117 15:89 20:93 21:102 22:187 23:109
97 0 24 0:46 1:36 7:54 8:99 9:168 10:84 11:82 12:97 14:87 20:91 21:108 22:178 23:37
98 0 23 0:61 4:75 5:96 6:130 7:139 8:125 9:79 10:69 12:81 13:99 16:89 19:96 20:110 21:149 22:56
99 0 22 0:59 11:76 12:115 13:183 14:108 16:129 17:92 18:101 19:78 20:81 21:39
100 0 18 0:59 6:79 7:72 11:77 12:155 13:198 14:109 15:152 16:93 17:10
101 0 19 0:56 3:85 4:76 10:77 11:93 12:190 14:111 15:148 16:81 17:0 18:7
102 0 17 0:57 2:72 3:104 5:81 9:81 10:121 11:176 12:163 13:112 15:153 16:18
103 0 16 0:59 1:60 3:99 4:89 7:95 8:123 9:63 10:99 11:51 12:50 13:135 14:107 15:22
104 0 12 0:57 2:79 5:152 6:100 7:103 8:153 9:50 10:6 11:9
105 0 12 0:56 2:65 3:95 4:103 5:190 6:161 7:100 8:181 9:113 10:0 11:6
106 0 10 0:54 3:84 4:110 5:168 6:204 7:115 8:164 9:114
107 0 10 0:54 2:64 4:96 6:211 7:167 8:181 9:83
108 0 11 0:55 4:83 6:207 8:134 9:18 10:6
109 0 10 0:56 2:70 3:91 4:116 5:185 6:202 7:63 8:9 9:9
110 0 9 0:58 2:80 3:163 4:205 5:198 6:154 7:10 8:6
111 0 8 0:66 1:90 3:189 4:180 6:16 7:8
112 0 8 0:72 2:196 4:200 5:33 6:0 7:9
113 0 8 0:68 1:163 2:192 4:204 6:104 7:18
114 0 10 0:70 2:199 4:206 5:200 6:209 7:143 8:8 9:8
115 0 10 0:69 1:162 2:189 5:206 7:198 8:28 9:7
116 0 9 0:86 1:123 2:108 3:166 4:180 5:174 6:198 7:207 8:73
117 0 10 0:92 1:72 2:74 3:97 4:166 5:136 6:160 7:202 8:179 9:14
118 0 10 0:56 2:63 3:81 4:149 5:168 6:126 7:191 8:191 9:24
119 0 10 0:58 2:69 3:125 5:181 6:140 7:193 8:153 9:10
120 0 9 0:59 2:68 3:90 4:167 5:167 6:151 7:189 8:55
121 0 10 0:58 2:75 3:138 4:187 5:189 6:154 7:66 8:0 9:6
122 0 8 0:59 2:70 3:140 4:153 5:182 6:83 7:7
123 0 7 0:66 2:76 5:178 6:113
124 0 7 0:83 1:123 2:84 3:83 5:205 6:80
125 0 7 0:101 1:148 2:92 3:92 4:157 5:182 6:46
126 0 7 0:80 1:131 2:77 3:79 4:148 6:6
127 0 6 0:83 3:144 5:9
128 0 4 0:144 1:196 2:44 3:12
129 0 3 0:148 1:186 2:18
130 0 2 0:169 1:60
350 318 2 0:6 1:37
351 314 6 0:8 1:17 3:0 5:11
352 313 7 0:27 1:138 2:151 4:84 5:154 6:81
353 312 8 0:9 1:154 3:108 4:173 5:171 6:105 7:81
354 310 10 0:9 1:7 2:31 3:160 4:114 5:143 6:194 7:95 8:81 9:80
355 308 12 0:12 1:10 2:30 3:22 4:76 5:168 6:99 7:180 8:181 9:82 11:78
356 307 13 0:75 1:139 2:116 3:132 4:96 5:108 7:98 8:140 10:78 12:72
357 305 15 0:6 2:151 3:93 4:86 10:90 13:71 14:93
358 305 15 0:25 1:189 2:121 3:93 9:92 10:110 11:107 12:81 13:98 14:180
359 305 15 0:55 1:205 2:126 3:97 4:86 5:92 7:85 9:122 10:80 11:65 12:75 13:65 14:105
360 253 67 0:6 51:0 52:27 53:191 54:183 55:118 56:91 59:80 60:134 61:83 63:80 66:55
361 251 69 0:41 1:131 2:135 3:82 4:48 5:76 6:25 7:0 53:0 54:40 55:198 56:154 57:96 60:94 61:140 62:127 63:77 64:91 65:63 68:55
362 247 67 0:6 2:7 3:64 4:198 5:126 6:99 7:94 8:118 10:96 11:25 12:0 57:0 58:80 59:212 60:184 61:107 62:93 63:93 65:207 66:119
362 313 7 0:119 1:76 2:74 3:58 6:50
363 245 68 0:6 1:14 2:104 3:146 4:130 6:168 7:98 12:80 13:58 14:7 16:0 58:0 59:6 60:54 61:210 63:126 64:97 65:93 66:173 67:150
363 312 8 0:150 1:79 7:45
364 245 75 0:19 1:162 2:183 3:107 5:95 13:79 14:20 15:0 18:37 20:0 59:0 60:9 62:205 63:194 65:107 66:174 67:103 68:73 70:58 74:47
365 245 71 0:141 1:211 3:109 4:99 13:77 14:27 15:27 16:65 17:78 19:70 21:9 22:0 59:0 61:20 62:184 63:195 64:138 65:170 68:67 70:52
365 315 5 0:52 4:44
366 244 72 0:23 1:201 3:171 4:104 5:95 14:77 15:67 17:79 18:70 21:76 23:6 24:0 61:0 62:7 63:121 64:191 65:186 66:166 68:83 71:51
366 315 5 0:51 4:42
367 243 73 0:7 1:35 2:215 3:196 4:121 5:101 14:76 23:72 24:55 25:6 26:0 63:0 64:11 65:59 66:182 67:169 68:169 69:110 70:81 72:54
367 315 5 0:54 4:41
368 242 78 0:9 2:10 3:166 4:188 5:117 6:100 16:74 25:68 26:18 28:0 66:6 67:61 68:171 69:123 71:63 77:39
369 241 79 0:7 1:11 2:72 3:149 4:128 5:165 6:153 7:117 10:88 17:73 26:69 28:0 67:0 68:10 69:129 70:67 78:38
370 240 68 0:9 1:36 2:162 3:206 4:171 5:149 6:152 7:141 9:99 10:92 16:73 28:67 29:22 30:28 33:0 35:0 38:19 39:19 41:0 67:0
370 307 13 0:0 2:101 3:106 4:97 5:64 6:53 12:36
371 236 66 0:6 3:9 4:0 5:128 6:214 8:142 13:95 20:73 35:75 37:6 39:13 41:62 43:59 44:44 45:14 47:0 61:0 62:32 63:49 65:0
371 301 19 0:0 4:0 5:19 6:97 7:102 8:76 9:120 10:81 12:51 18:35
372 235 64 0:30 3:0 5:9 6:179 7:207 9:179 11:131 13:103 17:81 22:72 35:74 38:50 39:58 44:58 46:49 49:0 60:6 61:37 62:138 63:200
372 298 22 0:200 2:138 3:63 4:85 5:81 7:0 8:122 9:77 10:56 11:65 12:95 13:82 14:53 21:34
373 231 54 0:9 1:8 2:28 3:134 4:179 6:127 7:51 9:80 10:154 11:207 12:191 13:128 14:100 24:74 40:72 41:47 42:63 51:47 52:36 53:9
373 284 36 0:9 1:0 10:0 11:27 12:188 13:198 14:138 16:119 20:105 21:69 22:110 23:75 25:56 26:76 28:50 35:34
374 229 41 0:8 2:6 3:24 4:174 5:218 6:173 7:144 9:128 10:139 11:133 12:178 13:162 14:108 15:103 23:89 27:72 32:72 34:60 37:76 40:69
374 269 51 0:69 1:81 3:56 14:44 16:0 25:6 27:216 28:150 33:109 36:112 37:99 39:54 50:33
375 228 40 0:8 1:43 2:153 3:169 4:134 5:221 7:150 9:136 11:172 12:171 13:161 14:108 15:103 23:90 30:65 32:71 33:58 36:63 37:52 39:71
375 267 53 0:71 2:72 4:53 5:61 10:42 16:42 19:0 27:0 28:134 29:209 30:181 31:192 32:133 33:113 39:99 40:63 49:36 51:34 52:48
376 228 45 0:47 1:209 2:210 3:167 4:160 5:186 6:156 8:136 10:194 11:188 12:176 13:120 15:99 24:87 28:63 30:68 32:53 34:66 38:48 44:56
376 272 48 0:56 4:42 12:40 13:37 15:0 21:0 22:28 23:189 24:189 25:204 26:172 27:117 31:103 33:84 34:86 35:63 37:52 45:30 47:44
377 227 50 0:9 2:199 3:166 4:154 7:144 9:146 10:194 12:189 13:162 14:113 16:101 24:87 26:69 28:68 30:82 38:46 39:52 41:45 42:63 49:42
377 276 44 0:42 9:40 10:36 11:9 12:0 16:0 17:8 18:45 19:213 21:202 22:167 23:113 26:87 28:86 29:107 30:69 34:47 38:38 43:42
378 227 68 0:20 1:171 5:149 9:145 10:189 11:190 12:183 13:153 14:106 25:77 29:86 36:50 41:44 43:55 49:40 59:41 61:0 65:8 66:0 67:20
378 294 26 0:20 1:140 2:208 4:117 6:94 7:99 8:84 10:74 11:93 12:61 18:39 20:37 21:54 25:36
379 226 66 0:80 1:180 2:212 3:167 7:148 10:144 11:180 12:192 14:159 15:107 24:87 25:71 26:88 27:89 37:50 44:53 47:40 60:37 64:8 65:17
379 291 29 0:17 2:16 3:124 4:163 5:182 6:130 7:106 8:101 9:111 12:66 14:74 16:57 22:36 23:53 24:57 28:33
380 224 68 0:8 1:33 2:204 3:224 5:167 7:156 12:153 13:159 14:183 16:166 17:117 18:107 26:81 28:88 31:81 38:51 45:51 47:41 54:36 67:42
380 291 29 0:42 1:28 2:135 3:108 4:98 6:103 8:90 9:100 10:77 12:60 15:63 22:39 23:67 24:47 28:31
381 225 89 0:77 1:225 4:169 7:156 13:153 14:171 16:108 21:101 25:80 28:84 35:57 51:38 66:36 67:38 68:55 69:89 70:94 73:73 75:75 88:36
381 313 7 0:36 1:63 3:39 6:28
382 224 75 0:13 1:182 2:221 3:222 5:198 6:171 12:153 14:125 16:112 22:102 26:81 28:89 32:66 36:57 53:36 59:44 69:37 70:42 71:90 74:63
382 298 22 0:63 6:59 15:36 16:60 19:32 21:28
383 224 61 0:9 1:167 2:227 5:207 6:177 9:159 10:161 11:176 12:146 14:135 15:111 19:112 26:86 27:75 29:86 31:66 42:43 52:36 55:52 60:40
383 284 36 0:40 10:36 11:65 14:64 28:39 29:52 31:51 33:30 35:30
384 224 60 0:9 1:72 2:221 3:223 7:171 10:163 11:177 12:154 13:151 15:111 19:108 26:86 27:70 30:77 31:63 37:62 40:45 51:36 54:54 59:38
384 283 37 0:38 11:33 14:62 28:42 30:51 36:29
385 224 55 0:9 1:54 2:220 6:214 9:165 11:188 13:135 15:111 23:97 25:83 26:95 27:137 28:155 29:93 30:78 34:57 37:59 39:45 51:36 54:54
385 278 42 0:54 5:36 18:31 21:63 32:42 35:49 41:27
386 224 58 0:9 1:45 2:211 3:223 7:211 8:184 9:209 10:207 11:140 13:119 23:93 26:160 27:105 28:89 34:57 39:45 51:36 52:50 54:52 57:39
386 281 39 0:39 16:33 18:60 31:40 32:53 38:27
387 224 34 0:6 1:9 2:63 3:151 5:221 6:219 7:189 8:216 9:225 10:170 11:128 14:111 20:103 22:91 23:157 24:189 26:100 27:84 29:87 33:55
387 257 63 0:55 18:36 19:55 23:36 37:34 41:36 42:56 43:57 54:44 55:36 56:58 58:36 62:27
388 225 51 0:6 2:23 3:188 4:227 5:208 8:220 9:156 10:130 11:117 19:99 20:99 21:115 22:215 23:163 24:98 27:89 29:67 32:53 48:38 50:39
388 275 45 0:39 1:52 5:36 11:31 23:34 24:54 25:56 35:39 38:52 40:34 44:27
389 225 52 0:6 1:18 2:72 3:225 4:225 5:211 7:222 8:194 9:148 11:118 20:99 21:135 22:218 23:137 24:94 26:91 29:64 32:53 43:42 51:51
389 276 44 0:51 4:36 12:30 22:31 23:56 33:40 35:54 40:30 43:27
390 226 63 0:14 1:30 2:189 3:221 5:201 6:204 7:185 8:145 10:120 19:98 20:121 21:212 22:122 23:94 31:52 41:43 45:54 50:51 54:34 62:28
390 288 32 0:28 10:30 12:58 20:38 21:52 22:52 31:27
391 225 50 0:7 1:15 2:63 3:189 4:216 5:187 6:181 8:192 9:135 12:116 19:98 21:97 22:179 24:115 25:93 28:66 32:52 42:44 44:54 49:39
391 274 46 0:39 15:27 25:31 26:50 28:52 34:37 35:54 37:38 39:43 45:27
392 225 44 0:12 1:32 2:195 3:226 5:180 7:198 9:139 12:117 15:108 20:97 21:152 22:178 23:182 24:130 25:93 27:69 32:54 37:61 41:45 43:54
392 268 52 0:54 3:39 20:27 30:34 31:28 34:49 39:45 40:33 41:46 51:27
393 225 46 0:15 1:66 2:225 3:225 5:177 6:196 7:193 9:141 11:123 19:99 21:172 22:141 23:178 24:183 25:96 27:74 32:58 34:65 43:50 45:39
393 270 50 0:39 18:27 31:30 32:45 33:46 36:35 39:41 49:25
394 225 37 0:9 1:102 2:224 4:219 5:188 7:211 8:171 10:137 14:112 19:101 20:179 21:155 23:145 24:187 25:151 26:96 27:72 31:61 33:68 36:56
394 261 59 0:56 5:53 9:36 23:28 40:31 42:45 58:27
395 225 40 0:10 1:54 2:219 4:225 5:212 6:173 7:217 10:138 16:112 19:114 20:180 21:183 22:139 23:115 24:104 25:108 26:83 27:74 30:66 39:55
395 264 56 0:55 5:39 20:27 34:27 36:35 38:29 39:38 49:26 51:35 55:34
396 226 38 0:18 1:105 2:212 3:216 4:210 5:188 6:187 7:216 9:180 10:141 11:125 14:117 16:117 17:137 18:191 19:193 20:125 21:97 22:85 37:47
396 263 57 0:47 21:26 39:26 41:36 47:34 49:25 51:37 56:30
397 225 87 0:10 1:20 2:15 4:221 6:179 9:199 10:164 12:123 17:117 18:196 20:150 21:96 23:83 27:81 28:68 30:71 37:45 67:23 71:37 86:27
397 311 9 0:27 2:39 8:26
398 224 70 0:6 2:36 3:27 4:180 5:216 7:191 8:198 9:189 10:152 12:131 16:120 18:124 19:202 20:192 21:128 23:89 29:67 31:71 37:44 69:21
398 293 27 0:21 2:46 10:27 18:26 20:40 22:26 26:23
399 223 70 0:13 1:65 2:187 3:219 4:199 5:218 6:204 7:205 8:185 9:191 10:180 11:154 16:125 17:126 19:181 21:157 22:108 23:93 38:43 69:24
399 292 28 0:24 2:45 12:21 18:25 20:39 22:26 27:21
400 222 71 0:13 1:22 2:188 3:220 5:199 7:205 9:168 11:182 12:159 17:128 18:189 19:181 20:131 21:121 22:135 23:95 28:87 38:45 68:23 70:25
400 292 28 0:25 2:40 3:31 15:21 18:21 20:35 22:22 27:18
401 221 67 0:9 1:20 2:107 3:222 5:201 8:196 9:173 10:166 12:167 17:134 18:174 19:199 20:137 22:124 23:137 24:98 27:94 39:45 63:26 66:27
401 287 33 0:27 3:42 8:28 21:18 24:33 32:17
402 221 75 0:15 1:96 2:220 4:222 9:173 15:153 17:135 18:202 19:160 20:146 21:165 22:156 25:99 31:68 33:70 38:46 63:25 66:30 68:44 74:27
402 295 25 0:27 3:32 13:20 15:36 24:16
403 221 85 0:19 1:187 2:223 3:225 5:212 6:184 12:161 15:159 17:144 18:200 19:157 20:184 21:112 30:70 39:43 61:25 63:48 73:27 76:34 84:22
403 305 15 0:22 3:26 4:38 10:18 14:16
404 220 86 0:9 1:28 2:209 4:225 5:213 6:216 7:185 18:148 20:189 22:108 26:82 38:47 60:27 61:28 63:52 72:28 75:27 76:35 78:23 85:21
404 305 15 0:21 2:21 4:38 10:16 14:14
405 221 69 0:23 1:173 2:219 3:227 4:211 5:219 6:189 7:177 8:183 12:162 19:156 20:111 21:117 24:81 38:44 59:27 60:31 61:48 64:49 68:30
405 289 31 0:30 9:27 13:36 18:19 20:31 30:14
406 221 80 0:13 1:73 2:213 3:225 5:205 6:211 8:181 14:159 15:162 17:205 18:184 20:123 23:86 35:50 59:24 61:51 64:48 68:27 75:25 79:40
406 300 20 0:40 19:14
407 221 35 0:9 1:21 2:63 3:191 4:223 8:181 10:181 14:158 15:195 16:186 17:157 18:166 19:153 20:117 21:121 22:95 23:84 29:65 32:65 34:51
407 255 65 0:51 25:23 26:45 27:52 32:29 40:24 43:40 47:25 55:29 64:14
408 222 61 0:20 1:15 2:158 3:225 4:225 5:222 6:206 8:204 10:174 12:164 14:198 16:135 17:155 19:122 20:117 21:89 22:81 38:39 58:23 60:54
408 282 38 0:54 5:27 12:24 15:40 18:18 29:26 37:13
409 222 58 0:7 1:22 2:105 3:224 5:226 7:213 9:171 12:164 13:180 14:178 16:123 18:110 19:126 21:90 22:82 30:66 33:50 49:28 55:52 57:26
409 279 41 0:26 3:49 8:27 15:25 17:40 20:18 40:14
410 223 51 0:21 1:21 2:114 3:180 4:212 5:216 7:176 10:177 11:159 12:202 13:185 15:120 17:103 19:117 20:94 22:79 37:39 47:27 49:54 50:55
410 273 47 0:55 9:48 12:29 19:22 23:36 25:20 46:13
411 223 70 0:7 2:27 3:59 4:212 5:211 7:172 11:164 12:203 13:185 15:117 17:99 18:98 19:112 22:81 37:39 46:32 49:54 60:44 63:27 69:23
411 292 28 0:23 4:34 6:19 27:11
412 224 96 0:21 1:26 2:134 3:219 4:199 7:169 9:214 10:207 11:183 13:162 14:121 16:100 36:39 44:33 46:52 48:57 53:38 59:37 61:28 95:10
413 224 69 0:20 1:54 2:215 3:214 5:181 6:175 8:207 9:170 10:174 12:163 15:106 16:99 19:97 24:73 36:39 43:33 45:58 51:45 53:32 68:23
413 292 28 0:23 2:30 5:20 27:10
414 224 71 0:14 1:57 2:205 3:219 6:171 7:209 8:178 9:184 10:176 13:116 16:98 20:95 30:52 43:35 44:55 47:56 53:30 62:32 68:19 70:26
414 294 26 0:26 25:10
415 216 53 0:9 3:15 7:0 8:17 9:20 11:224 12:224 13:186 14:181 15:200 16:180 17:206 18:165 20:115 22:103 30:90 34:65 44:39 50:33 52:60
415 268 52 0:60 2:60 4:42 9:30 35:15 39:30 42:18 51:10
416 213 94 0:6 4:38 10:22 12:31 13:25 14:176 15:204 18:184 19:159 20:203 22:131 23:113 26:99 31:93 41:53 53:33 55:57 63:30 87:17 93:36
416 306 14 0:36 8:10 13:9
417 211 28 0:9 1:24 3:26 4:47 5:160 6:204 7:189 8:138 9:163 10:90 11:84 13:36 14:29 15:58 16:208 21:167 22:203 24:131 25:115 27:102
417 238 82 0:102 2:101 3:87 5:100 10:72 16:53 28:34 30:54 31:54 33:38 38:30 42:27 44:39 46:27 61:16 65:35 81:6
418 210 26 0:11 1:26 2:68 3:133 4:132 5:161 6:215 7:168 9:153 11:158 13:176 14:174 15:99 16:98 17:219 18:198 21:168 22:170 23:189 25:131
418 235 66 0:131 1:116 2:119 3:163 4:157 5:116 7:76 9:85 18:54 30:35 31:38 32:55 33:55 34:54 36:33 44:27 46:36 48:24 63:16 65:36
418 300 20 0:36 1:36 8:18 19:9
419 209 29 0:11 1:27 2:135 3:215 5:214 7:158 8:165 9:159 11:132 15:148 16:177 17:161 18:198 19:198 21:167 24:173 25:157 26:127 27:122 28:185
419 237 83 0:185 1:131 2:108 4:76 5:77 6:63 9:78 16:50 28:30 29:53 31:56 34:36 42:25 43:36 45:25 60:17 64:36 68:20 82:11
420 209 36 0:18 2:213 3:207 4:183 6:161 7:168 9:143 11:131 16:140 17:187 18:204 20:174 24:152 25:136 27:138 28:177 29:119 30:117 31:86 35:63
420 244 76 0:63 3:72 9:48 21:31 22:52 23:56 29:33 34:26 36:37 37:25 52:17 54:19 56:38 64:14 75:12
421 208 34 0:23 1:30 2:194 3:218 4:206 5:170 6:159 7:174 9:140 10:133 16:126 19:156 24:158 25:176 26:152 27:156 28:179 29:165 30:133 33:75
421 241 79 0:75 4:60 7:66 12:45 23:35 24:38 25:57 36:27 38:26 39:35 40:25 48:18 55:16 58:36 60:36 65:16 78:12
422 206 43 0:6 1:21 2:65 3:143 4:208 5:203 6:180 9:165 12:132 15:139 19:119 24:154 25:150 27:118 28:132 29:193 31:108 36:65 39:57 42:64
422 248 72 0:64 5:44 15:36 17:53 19:45 23:48 28:29 42:17 47:17 49:35 52:35 56:16 71:11
423 206 32 0:15 1:63 2:203 4:210 6:173 8:171 11:135 13:174 14:163 15:131 17:122 19:161 20:152 23:151 25:118 27:108 28:160 29:144 30:108 31:89
423 237 83 0:89 4:63 7:56 11:58 16:44 26:36 28:50 33:48 38:31 49:18 58:16 59:33 62:36 67:16 82:11
424 205 30 0:9 1:35 2:179 3:205 4:188 5:207 7:172 8:182 11:146 13:171 15:104 17:89 19:135 20:89 21:78 23:90 24:128 26:108 28:107 29:127
424 234 86 0:127 1:93 8:55 29:34 31:47 36:47 41:30 58:15 63:38 68:18 75:6 77:26 85:12
425 205 33 0:9 1:44 2:216 3:191 4:179 5:186 8:177 9:149 10:145 11:167 12:158 13:124 16:86 18:88 20:77 24:75 26:107 27:107 28:89 32:82
425 237 83 0:82 2:62 5:54 26:34 27:52 29:42 32:49 34:36 38:29 53:16 56:36 60:36 65:15 71:8 73:38 75:23 82:17
426 205 86 0:14 1:71 2:215 4:182 8:170 9:146 11:162 12:124 14:93 20:75 24:73 27:89 31:66 37:52 56:40 57:33 59:46 63:48 67:32 85:15
426 290 30 0:15 2:36 6:36 11:15 17:8 18:45 19:54 20:28 21:23 29:16
427 205 85 0:19 1:76 2:214 3:188 4:180 7:165 8:181 10:128 12:118 13:93 18:74 25:70 27:77 37:50 46:50 56:35 58:51 64:44 66:32 84:15
427 289 31 0:15 1:16 2:33 6:38 12:17 15:17 16:7 18:15 19:67 20:19 24:27 28:12 30:14
428 205 99 0:26 1:43 2:189 5:175 6:195 7:186 8:138 10:123 12:92 16:76 27:72 33:55 55:36 59:52 65:33 78:18 84:16 86:36 90:37 98:9
428 303 16 0:9 2:53 3:27 4:22 5:55 6:23 8:30 12:9 15:11
429 204 83 0:17 1:53 2:193 3:198 4:182 6:176 7:212 8:146 9:125 10:121 11:100 12:93 18:70 26:70 36:51 54:37 59:52 63:50 66:30 82:15
429 286 33 0:15 3:21 4:36 9:37 15:15 17:21 18:72 19:27 23:28 27:10 32:9
430 204 107 0:29 1:157 2:207 3:180 5:176 7:198 8:143 12:86 22:61 25:66 53:38 54:40 55:55 84:11 86:33 89:36 98:15 99:49 101:28 106:27
430 310 9 0:27 3:9 8:9
431 203 63 0:8 1:45 2:212 3:212 4:180 6:173 8:190 9:141 11:101 16:73 20:73 22:133 23:153 24:147 26:54 29:63 31:51 54:38 56:54 62:37
431 265 54 0:37 12:22 14:48 15:41 16:19 20:14 22:54 24:25 26:36 30:36 37:9 38:61 39:27 43:29 47:10 53:9
432 203 27 0:6 1:45 2:198 3:208 5:170 6:174 7:158 8:189 9:139 10:115 12:91 16:69 18:66 19:106 20:169 21:117 22:85 24:96 25:137 26:148
432 229 55 0:148 1:99 2:145 3:135 5:165 6:127 7:72 9:47 10:54 28:36 30:56 34:36 46:27 47:37 48:119 49:78 50:55 52:65 53:17 54:28
432 283 36 0:28 2:27 3:65 4:18 6:14 8:29 11:36 19:10 20:44 21:31 26:25 28:9 35:7
433 204 34 0:34 1:97 2:209 3:182 5:170 6:180 9:108 14:73 16:67 17:113 18:135 19:54 24:39 26:67 27:45 28:36 30:35 31:72 32:126 33:92
433 237 66 0:92 1:80 2:45 3:51 18:37 21:54 25:36 37:31 38:20 39:117 40:43 41:17 44:20 46:84 49:18 53:14 55:29 58:33 62:15 65:14
433 302 17 0:14 4:29 8:9 16:7
434 203 52 0:10 1:40 2:46 3:180 6:171 7:190 8:127 9:123 13:76 14:90 16:154 18:137 19:50 20:54 23:40 34:31 35:82 36:76 37:46 51:41
434 254 65 0:41 2:58 7:36 19:31 20:18 21:78 22:42 25:19 27:31 28:19 35:15 40:30 46:16 53:27 56:9 64:6
435 202 60 0:10 2:42 3:37 4:174 5:195 6:151 7:144 8:178 9:125 13:84 15:152 16:161 18:55 23:36 36:28 37:90 38:49 51:39 53:57 59:36
435 261 57 0:36 9:33 10:90 11:78 12:21 13:39 14:74 15:30 16:22 19:36 23:18 32:12 34:27 40:15 42:30 45:27 48:9 54:0 56:6
436 200 42 0:11 2:35 3:102 4:130 5:173 6:195 7:155 8:137 10:134 11:108 12:99 14:91 16:135 17:87 18:111 19:53 25:33 38:32 40:54 41:46
436 241 73 0:46 11:39 13:61 15:46 28:27 29:108 30:64 32:13 33:47 34:51 35:29 36:21 38:36 45:16 53:10 55:24 60:13 62:33 68:8 72:6
437 178 41 0:7 2:14 4:0 5:12 8:0 20:0 22:31 23:84 24:101 25:186 26:192 27:185 30:108 31:100 35:101 36:90 37:151 38:87 39:105 40:61
437 218 90 0:61 2:45 9:27 19:26 21:34 22:51 34:38 35:55 49:29 50:32 52:96 53:29 57:45 59:21 61:36 67:16 77:11 83:18 85:34 89:11
437 307 7 0:11 6:6
438 176 50 0:18 3:45 6:38 8:62 12:0 20:0 21:7 23:41 24:151 25:219 26:205 27:177 29:173 31:98 37:90 38:99 39:154 40:63 41:50 49:30
438 225 76 0:30 13:27 16:50 22:42 28:54 30:44 43:26 44:126 45:53 46:38 49:36 50:27 52:23 53:35 57:30 59:13 68:9 72:21 73:15 75:33
438 300 14 0:33 4:30 6:11 13:6
439 174 35 0:7 3:79 4:126 5:189 6:185 7:140 8:119 9:185 10:198 11:194 12:99 13:34 16:0 22:7 24:43 25:101 26:219 27:208 29:131 34:93
439 208 61 0:93 5:90 6:102 7:144 8:62 9:38 10:75 11:67 12:42 17:27 20:40 22:31 32:24 33:27 35:68 38:41 42:57 57:26 58:34 60:30
439 268 46 0:30 1:135 2:52 8:18 11:34 16:12 26:8 27:15 28:64 30:25 31:46 32:27 33:23 35:32 38:9 42:9 43:0 45:6
440 174 25 0:27 1:90 2:198 3:209 5:122 6:107 7:108 8:136 9:187 10:180 11:159 12:188 13:93 14:58 15:54 18:0 21:6 22:29 23:90 24:168
440 198 52 0:168 2:217 4:125 10:90 16:82 17:153 18:56 19:91 20:98 21:50 25:30 28:45 32:30 43:26 45:47 46:68 47:67 48:45 49:53 51:46
440 249 63 0:46 4:51 7:39 19:26 20:81 21:91 22:41 25:19 28:18 31:31 33:16 46:9 49:18 52:14 54:27 57:9 62:6
441 173 29 0:15 1:63 2:194 6:103 9:94 10:111 11:105 13:114 14:155 16:178 17:138 18:53 20:0 21:6 22:32 23:98 24:184 25:166 27:195 28:130
441 201 63 0:130 1:117 3:116 7:90 13:77 14:144 15:82 16:120 17:39 22:27 24:49 27:29 42:30 43:22 44:50 45:62 46:46 52:48 60:29 62:36
441 263 49 0:36 3:31 4:23 5:39 6:97 7:84 8:30 11:18 17:26 19:14 33:8 40:19 48:6
442 172 36 0:7 1:41 2:88 3:151 4:96 6:108 7:91 9:90 16:104 17:126 18:163 19:161 20:45 21:34 23:51 24:163 27:174 29:121 31:122 35:93
442 207 67 0:93 5:78 6:92 7:173 8:105 10:100 11:42 15:28 16:30 17:49 21:28 37:21 38:27 39:75 40:43 60:27 61:108 62:45 63:32 66:20
442 273 39 0:20 38:6
443 172 43 0:17 1:63 2:160 3:118 4:108 6:93 10:90 18:116 19:157 20:113 22:63 23:59 24:176 25:178 26:171 27:147 31:108 40:75 41:155 42:115
443 214 98 0:115 1:49 2:55 3:93 4:43 8:27 10:49 12:29 31:23 32:31 33:62 34:40 52:29 53:45 54:103 55:44 58:19 97:6
444 172 43 0:29 1:147 2:168 3:112 5:92 10:87 19:113 21:159 22:168 23:134 24:173 25:172 26:135 27:146 29:112 31:97 39:79 40:67 41:166 42:80
444 214 59 0:80 1:57 2:99 3:93 4:40 8:28 10:47 11:32 15:24 19:37 21:25 32:23 33:47 34:35 40:41 52:25 53:27 54:86 55:44 58:18
444 272 38 0:18 37:7
445 172 42 0:45 1:173 2:136 3:128 5:89 7:86 13:91 18:108 20:150 21:156 22:145 24:153 26:135 27:144 28:106 29:100 37:83 39:69 40:72 41:126
445 213 99 0:126 1:88 2:122 3:51 4:34 9:29 11:44 13:27 18:40 23:24 32:23 39:40 53:26 54:33 55:90 56:45 59:18 94:8 96:0 98:6
446 172 44 0:47 1:134 2:170 3:118 4:90 8:83 18:101 22:134 23:139 25:129 26:144 28:97 36:79 37:117 38:141 39:135 40:115 41:146 42:69 43:90
446 215 95 0:90 1:38 3:31 9:36 12:28 14:40 18:24 32:20 35:37 37:37 51:22 53:82 54:46 57:17 59:14 63:33 66:15 69:10 92:7 94:0
446 309 3 0:0 2:6
447 171 57 0:13 1:50 2:66 3:184 4:161 5:92 9:82 15:97 22:101 25:133 29:99 36:77 37:116 38:119 40:45 42:52 46:33 49:31 53:45 56:33
447 227 48 0:33 1:41 4:25 22:22 24:35 29:34 30:60 31:70 32:51 33:64 34:90 35:71 36:36 37:37 38:55 40:14 41:92 42:49 45:19 47:15
447 274 34 0:15 2:31 4:33 10:9 30:0 33:7
448 168 42 0:6 1:9 2:37 4:56 5:162 6:154 7:129 8:90 13:83 20:95 21:117 22:125 23:151 24:154 27:110 36:83 38:117 39:120 40:156 41:66
448 209 53 0:66 1:44 2:49 5:36 7:63 9:34 10:29 13:48 16:27 19:35 23:24 40:21 43:36 45:33 46:83 47:100 48:71 49:55 51:66 52:36
448 261 48 0:36 1:27 3:55 4:25 5:13 7:16 8:45 9:49 13:18 16:34 23:8 43:0 47:6
449 168 39 0:18 3:111 4:86 5:175 6:111 7:89 9:81 17:85 19:105 20:159 21:149 22:122 23:115 25:118 26:151 27:110 33:90 34:90 37:143 38:74
449 206 64 0:74 1:63 2:86 3:44 4:59 6:33 7:49 8:95 9:73 13:30 15:49 17:29 19:25 47:25 48:90 49:77 50:42 52:45 58:15 63:13
449 269 40 0:13 1:42 5:19 8:34 11:10 29:0 31:7 38:0 39:8
450 167 47 0:9 1:51 3:193 5:168 7:93 8:85 17:80 18:137 19:126 20:92 22:60 25:63 28:109 33:88 35:108 37:108 38:45 43:32 45:36 46:76
450 213 83 0:76 1:38 2:28 6:27 7:43 8:43 9:26 36:19 40:32 41:112 42:40 43:44 47:22 56:15 58:36 59:27 63:34 67:12 82:6
451 167 38 0:30 1:95 2:177 3:175 4:125 5:99 6:89 15:77 17:130 21:59 23:53 27:54 28:93 30:106 32:91 33:98 34:87 35:132 36:66 37:45
451 204 94 0:45 3:33 8:36 10:24 15:28 16:45 18:26 45:18 49:29 50:117 51:42 56:18 64:13 67:27 72:31 76:11 93:6
452 167 37 0:45 1:139 2:180 3:126 4:90 14:81 16:137 17:106 18:110 20:58 21:55 28:58 29:108 30:107 31:119 32:149 33:98 34:90 35:123 36:45
452 203 99 0:45 5:30 9:36 10:25 16:27 17:38 19:27 32:18 47:18 49:22 50:57 51:121 52:41 57:17 65:13 67:32 73:25 77:10 94:0 98:6
453 166 42 0:9 1:50 3:169 4:106 5:88 14:80 15:137 16:140 17:111 20:56 28:46 31:58 32:51 33:74 34:120 35:96 36:89 37:44 38:33 41:28
453 207 89 0:28 13:31 28:15 44:18 45:83 46:72 47:39 51:19 59:14 63:31 73:10 88:6
454 166 39 0:13 2:126 3:158 4:111 5:94 8:82 13:77 14:114 15:132 16:135 17:118 18:75 19:56 21:48 33:51 34:105 35:108 36:70 37:70 38:34
454 204 94 0:34 3:27 19:27 31:12 46:16 47:58 48:56 49:35 51:34 53:17 60:12 63:18 65:33 68:31 71:15 84:0 93:6
455 166 74 0:14 1:86 2:173 4:138 5:103 6:88 13:80 14:124 15:109 16:110 17:126 18:72 19:58 21:49 33:51 34:99 35:44 40:28 49:30 73:13
455 239 52 0:13 10:25 11:85 12:76 13:40 14:31 15:35 17:16 25:15 30:32 33:31 35:14 49:0 51:7]]
	for line in data:gmatch("[^\n]+") do
		local y, x, w, rest = line:match("^(%d+) (%d+) (%d+) (.+)$")
		y, x, w = tonumber(y), tonumber(x), tonumber(w)
		local keys = {}
		for p, v in rest:gmatch("(%d+):(%d+)") do
			local g = tonumber(v)
			keys[#keys + 1] = ColorSequenceKeypoint.new(tonumber(p) / (w - 1), Color3.fromRGB(g, g, g))
		end
		local row = slicedfn45("Frame", {
			Position = UDim2.fromOffset(x, y),
			Size = UDim2.fromOffset(w, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = y + 1,
		}, layer)
		slicedfn45("UIGradient", { Color = ColorSequence.new(keys) }, row)
	end
end)()

-- NOVA ARAYUZ (siyah)
;(function()
	local TS = game:GetService("TweenService")
	local make = slicedfn45
	local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	local rgb = Color3.fromRGB
	local function gray(v) return rgb(v, v, v) end
	local function loop(obj, time, goal, reverses)
		TS:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, reverses or false), goal):Play()
	end
	local function round(obj, r)
		local c = obj:FindFirstChildOfClass("UICorner") or make("UICorner", {}, obj)
		c.CornerRadius = UDim.new(0, r)
	end
	local function frame(parent, x, y, w, h)
		return make("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, BorderSizePixel = 0 }, parent)
	end
	local function card(parent, y, h)
		local f = frame(parent, 0, y, 288, h)
		f.BackgroundColor3, f.BackgroundTransparency = black, 0.4
		round(f, 16)
		slicedfn47(f, white, 1, 0.92)
		return f
	end
	local function label(parent, text, size, color, x, y, w, h, align)
		local l = slicedfn49(text, size, color, gothamBlack, align or Enum.TextXAlignment.Left, parent)
		l.Position, l.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h)
		return l
	end
	local function button(parent, x, y, w, h)
		return make("TextButton", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false }, parent)
	end
	local center = Enum.TextXAlignment.Center

	-- pencere
	round(Main, 28)
	Main.BackgroundColor3 = white
	make("UIGradient", { Color = ColorSequence.new(black, black), Rotation = 70 }, Main)
	local edge = Main:FindFirstChildOfClass("UIStroke")
	edge.Thickness = 2
	local spin = edge:FindFirstChildOfClass("UIGradient")
	spin.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, white), ColorSequenceKeypoint.new(0.45, gray(45)), ColorSequenceKeypoint.new(1, gray(130)) })
	spin.Rotation = 0
	loop(spin, 5, { Rotation = 360 })

	-- baslik (surukleme alani ayni)
	local header = Settings.Parent
	for _, child in ipairs(header:GetChildren()) do
		if child:IsA("GuiObject") then child.Visible = false end
	end
	header.BackgroundTransparency = 1
	label(header, "R I D D L E R", 15, white, 16, 16, 150, 22)
	local pill = label(header, "● OFF", 9, gray(160), 220, 16, 84, 22, center)
	pill.BackgroundColor3 = white
	pill.BackgroundTransparency = 0.93
	round(pill, 11)

	local body = frame(Main, 0, 0, 320, 456)
	local home, logs, sets = frame(body, 16, 47, 288, 345), frame(body, 16, 55, 288, 340), frame(body, 16, 47, 288, 345)
	logs.Name = "NovaLog"
	local pages = { home, logs, sets }
	Frame2.Visible = false

	-- START
	local ring = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(144, 60), Size = UDim2.fromOffset(118, 118), BackgroundTransparency = 1 }, home)
	round(ring, 100)
	slicedfn47(ring, gray(120), 2, 0.6)
	local pulse = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = ring.Position, Size = ring.Size, BackgroundTransparency = 1, Visible = false }, home)
	round(pulse, 100)
	local pulseLine = slicedfn47(pulse, white, 2, 0.4)
	loop(pulse, 1.4, { Size = UDim2.fromOffset(160, 160) })
	loop(pulseLine, 1.4, { Transparency = 1 })
	local core = button(home, 90, 6, 108, 108)
	core.BackgroundTransparency, core.BackgroundColor3 = 0, white
	round(core, 100)
	local glow = make("UIGradient", { Rotation = 60 }, core)
	local coreText = label(core, "", 13, white, 0, 0, 108, 108, center)

	-- soru
	local q = card(home, 128, 69)
	label(q, "Q U E S T I O N", 9, gray(150), 13, 10, 200, 11)
	sliced96.Parent = q
	sliced96.Position, sliced96.Size = UDim2.fromOffset(13, 25), UDim2.fromOffset(262, 34)
	sliced96.TextSize = 12
	sliced96.Text = "Press START to begin."

	-- cevap
	local a = card(home, 205, 73)
	answer.Parent = a
	answer.Position, answer.Size = UDim2.fromOffset(13, 10), UDim2.fromOffset(200, 11)
	answer.TextColor3 = gray(150)
	local function cleanTitle()
		if answer.Text ~= "A N S W E R" then answer.Text = "A N S W E R" end
	end
	answer:GetPropertyChangedSignal("Text"):Connect(cleanTitle)
	cleanTitle()
	TextBox.Parent = a
	TextBox.Position, TextBox.Size = UDim2.fromOffset(12, 27), UDim2.fromOffset(264, 34)
	TextBox.BackgroundTransparency = 1
	TextBox.PlaceholderText = ""
	TextBox.TextXAlignment = center
	TextBox:FindFirstChildOfClass("UIStroke").Enabled = false

	local tiles = frame(a, 12, 27, 264, 34)
	local list = make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, tiles)
	local function paintTiles()
		for _, child in ipairs(tiles:GetChildren()) do
			if child:IsA("Frame") then child:Destroy() end
		end
		local text = TextBox.Text
		local n = utf8.len(text) or 0
		local show = n > 0 and n <= 24 and not TextBox:IsFocused()
		TextBox.TextTransparency = show and 1 or 0
		tiles.Visible = show
		if not show then return end
		local gap = n > 14 and 2 or 4
		list.Padding = UDim.new(0, gap)
		local width = math.min(30, math.floor((264 - (n - 1) * gap) / n))
		local i = 0
		for _, code in utf8.codes(text) do
			i += 1
			local slot = frame(tiles, 0, 0, width, 34)
			slot.LayoutOrder = i
			local tile = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 0), BackgroundColor3 = gray(28), BorderSizePixel = 0, ClipsDescendants = true }, slot)
			round(tile, 8)
			label(tile, utf8.char(code), math.min(16, width + 1), white, 0, 0, width, 31, center)
			make("Frame", { Position = UDim2.new(0, 0, 1, -3), Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = gray(210), BorderSizePixel = 0 }, tile)
			task.delay(i * 0.09, function()
				if tile.Parent then slicedfn48(tile, 0.45, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Back) end
			end)
		end
	end
	TextBox:GetPropertyChangedSignal("Text"):Connect(paintTiles)
	TextBox.Focused:Connect(paintTiles)
	TextBox.FocusLost:Connect(paintTiles)
	paintTiles()

	-- REDEEM
	local holder = frame(home, 0, 288, 288, 42)
	holder.BackgroundTransparency, holder.BackgroundColor3 = 0, white
	round(holder, 14)
	make("UIGradient", { Color = ColorSequence.new(white, gray(165)) }, holder)
	redeem.Parent = holder
	redeem.Position, redeem.Size = UDim2.new(), UDim2.fromScale(1, 1)
	redeem.BackgroundTransparency = 1
	local function spaced()
		redeem.TextColor3 = black
		if redeem.Text == "REDEEM" then redeem.Text = "R E D E E M" end
	end
	redeem:GetPropertyChangedSignal("Text"):Connect(spaced)
	redeem:GetPropertyChangedSignal("TextColor3"):Connect(spaced)
	spaced()
	redeem.MouseButton1Click:Connect(function()
		local from = redeem.AbsolutePosition + Vector2.new(redeem.AbsoluteSize.X / 2, 0)
		for _ = 1, 22 do
			local spark = make("Frame", { Position = UDim2.fromOffset(from.X, from.Y), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = gray(math.random(120, 255)), BorderSizePixel = 0, ZIndex = 20 }, ScreenGui)
			slicedfn48(spark, 0.8, { Position = UDim2.fromOffset(from.X + math.random(-130, 130), from.Y + math.random(-150, 30)), BackgroundTransparency = 1, Rotation = 300 })
			task.delay(0.85, function() spark:Destroy() end)
		end
	end)
	local oldStatus = slicedfn53
	slicedfn53 = function(text, kind)
		oldStatus(text, kind)
		if kind == "err" then sliced96.Text = text end
	end

	-- ayarlar
	local function toggle(text, y, get, set)
		local c = card(sets, y, 44)
		local name = label(c, text, 12, white, 13, 0, 200, 44)
		local track = frame(c, 235, 11, 40, 22)
		track.BackgroundTransparency = 0
		round(track, 12)
		local knob = frame(track, 3, 3, 16, 16)
		knob.BackgroundTransparency = 0
		round(knob, 8)
		local function paint()
			local on = get()
			name.TextColor3 = on and white or gray(170)
			slicedfn48(track, 0.25, { BackgroundColor3 = on and white or gray(48) })
			slicedfn48(knob, 0.25, { BackgroundColor3 = on and black or white, Position = UDim2.fromOffset(on and 21 or 3, 3) })
		end
		button(c, 0, 0, 288, 44).MouseButton1Click:Connect(function()
			set(not get())
			paint()
		end)
		paint()
		return paint
	end
	local paintAI = toggle("AI Solver", 8, function() return flag19 end, function(v)
		flag19 = v
		slicedfn54()
		_G.__RiddlerCfgSet("wordMode", v)
	end)
	toggle("Auto Redeem", 60, function() return sliced90 end, function(v)
		sliced90 = v
		_G.__RiddlerCfgSet("autoType", v)
	end)
	toggle("Auto Log", 112, function() return openFeed end, function(v)
		openFeed = v
		_G.__RiddlerCfgSet("openFeed", v)
	end)
	local oldAI = slicedfn54
	slicedfn54 = function()
		oldAI()
		paintAI()
	end

	local function paint()
		coreText.Text = flag20 and "S T O P" or "S T A R T"
		coreText.TextColor3 = flag20 and black or white
		glow.Color = flag20 and ColorSequence.new(white, gray(150)) or ColorSequence.new(gray(62), gray(24))
		pulse.Visible = flag20
		pill.Text = flag20 and "● LISTENING" or "● OFF"
		pill.TextColor3 = flag20 and black or gray(160)
		pill.BackgroundTransparency = flag20 and 0 or 0.93
	end
	local oldPaint = slicedfn55
	slicedfn55 = function()
		oldPaint()
		paint()
	end
	paint()
	core.MouseButton1Click:Connect(function()
		flag20 = not flag20
		slicedfn55()
	end)

	-- alt sekmeler
	local nav = frame(body, 16, 402, 288, 40)
	nav.BackgroundColor3, nav.BackgroundTransparency = black, 0.3
	round(nav, 18)
	local ind = frame(nav, 4, 4, 93, 32)
	ind.BackgroundColor3, ind.BackgroundTransparency = white, 0.84
	round(ind, 14)
	local function show(tab)
		for i, page in ipairs(pages) do page.Visible = i == tab end
		slicedfn48(ind, 0.3, { Position = UDim2.fromOffset(4 + (tab - 1) * 93, 4) }, Enum.EasingStyle.Back)
	end
	_G.__NovaTab = show
	for i, name in ipairs({ "H O M E", "L O G", "S E T T I N G S" }) do
		local b = button(nav, 4 + (i - 1) * 93, 4, 93, 32)
		label(b, name, 10, white, 0, 0, 93, 32, center)
		b.MouseButton1Click:Connect(function() show(i) end)
	end
	show(1)

	-- yuzen buton: pencerenin sag alti
	local fab = frame(ScreenGui, 0, 0, 58, 58)
	local ws = Main:FindFirstChild("WinScale")
	local scale = ws and ws.Scale or 1
	make("UIScale", { Scale = scale }, fab)
	local ball = button(fab, 0, 0, 58, 58)
	ball.BackgroundTransparency, ball.BackgroundColor3 = 0, white
	round(ball, 100)
	make("UIGradient", { Color = ColorSequence.new(white, gray(120)), Rotation = 45 }, ball)
	label(ball, "?", 28, black, 0, 0, 58, 58, center)
	loop(ball, 1.5, { Position = UDim2.fromOffset(0, -6) }, true)
	local function dock()
		local size, pos, dim = 58 * scale, Main.AbsolutePosition, Main.AbsoluteSize
		local x, y = pos.X + dim.X - size, pos.Y + dim.Y + 12
		if y + size > ScreenGui.AbsoluteSize.Y then
			x, y = pos.X - size - 12, pos.Y + dim.Y - size
		end
		fab.Position = UDim2.fromOffset(x, y)
	end
	Main:GetPropertyChangedSignal("AbsolutePosition"):Connect(dock)
	Main:GetPropertyChangedSignal("AbsoluteSize"):Connect(dock)
	task.defer(dock)
	ball.MouseButton1Click:Connect(function()
		Main.Visible = not Main.Visible
	end)
end)()

			end

			end
		end

		do

			do
				local sliced98, sliced99

				do
					do  -- LEAKED BY SLICED | discord.gg/pubmethod
						local sliced100
						Feed2, sliced99, sliced100, sliced98 = slicedfn50("Feed", 340, 370, "RIDDLE LOG")
					end
				end

				Feed2.Visible = false
				Feed2.Parent = ScreenGui

				do
					local sliced100 = slicedfn51("X", sliced99)
					sliced100.Size = UDim2.fromOffset(24, 24)
					sliced100.Position = UDim2.new(1, -32, 0.5, -12)  -- LEAKED BY SLICED | discord.gg/pubmethod
					sliced100.TextSize = 12
					sliced98.Size = UDim2.new(1, -64, 1, 0)
					sliced98.TextTruncate = Enum.TextTruncate.AtEnd
					sliced100.MouseButton1Click:Connect(function()
						Feed2.Visible = false
					end)
				end
			end

			do
				local ScrollingFrame = slicedfn45("ScrollingFrame", {
					Size = UDim2.new(1, -18, 1, -56),
					Position = UDim2.fromOffset(11, 50),
					BackgroundTransparency = 1,  -- LEAKED BY SLICED | discord.gg/pubmethod
					BorderSizePixel = 0,
					ScrollBarThickness = 3,
					ScrollBarImageColor3 = tbl18.acc,
					ScrollBarImageTransparency = 0.3,
					CanvasSize = UDim2.new(),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					ScrollingDirection = Enum.ScrollingDirection.Y,
					}, Feed2)

				slicedfn45("UIListLayout", {
					Padding = UDim.new(0, 6),  -- LEAKED BY SLICED | discord.gg/pubmethod
					SortOrder = Enum.SortOrder.LayoutOrder,
					}, ScrollingFrame)

				local sliced98 = slicedfn49("No entries yet", 11, tbl18.sub, gothamMedium, Enum.TextXAlignment.Center, ScrollingFrame)
				sliced98.Size = UDim2.new(1, -4, 0, 60)
				sliced98.LayoutOrder = 999
				local tbl19 = {}
				local slicedn34 = 0

				slicedfn60 = function()
					if flag18 then
						Feed2.Position = UDim2.new(0.5, -math.floor(Feed2.AbsoluteSize.X / 2), 0.5, -math.floor(Feed2.AbsoluteSize.Y / 2))  -- LEAKED BY SLICED | discord.gg/pubmethod
					else
						local position = Main.Position
						Feed2.Position = UDim2.new(position.X.Scale, position.X.Offset - Feed2.AbsoluteSize.X - 10, position.Y.Scale, position.Y.Offset)
					end

					Feed2.Visible = true
				end

				Feed.MouseButton1Click:Connect(function()
					if Feed2.Visible then
						Feed2.Visible = false
					else  -- LEAKED BY SLICED | discord.gg/pubmethod
						slicedfn60()
					end

					return
				end)

				ScrollingFrame.Parent = Main:FindFirstChild("NovaLog", true)
					ScrollingFrame.Size = UDim2.fromScale(1, 1)
					ScrollingFrame.Position = UDim2.new()
					slicedfn60 = function()
						_G.__NovaTab(2)
					end

					addRedeemCard = function(arg, arg2)
					if sliced98 then
						sliced98:Destroy()
						sliced98 = nil
					end

					slicedn34 += 1  -- LEAKED BY SLICED | discord.gg/pubmethod

					local Frame5 = slicedfn45("Frame", {
						Size = UDim2.new(1, -4, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = tbl18.panel,
						BorderSizePixel = 0,
						LayoutOrder = -slicedn34,
						}, ScrollingFrame)

					slicedfn46(Frame5, 10)

					slicedfn45("UIPadding", {  -- LEAKED BY SLICED | discord.gg/pubmethod
						PaddingTop = UDim.new(0, 9),
						PaddingBottom = UDim.new(0, 9),
						PaddingLeft = UDim.new(0, 11),
						PaddingRight = UDim.new(0, 11),
						}, Frame5)

					slicedfn45("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, Frame5)
					local Frame6 = slicedfn45("Frame", { Size = UDim2.new(1, 0, 0, 13), BackgroundTransparency = 1, LayoutOrder = 1 }, Frame5)
					local sliced99 = slicedfn49(arg2 or "REDEEMING", 8, tbl18.warn, gothamBlack, Enum.TextXAlignment.Left, Frame6)
					sliced99.Size = UDim2.new(0.5, 0, 1, 0)
					local sub = tbl18.sub  -- LEAKED BY SLICED | discord.gg/pubmethod
					local right = Enum.TextXAlignment.Right
					local sliced100 = slicedfn49(os.date("%H:%M:%S"), 8, sub, gothamMedium, right, Frame6)
					sliced100.Size = UDim2.new(0.5, 0, 1, 0)
					sliced100.Position = UDim2.new(0.5, 0, 0, 0)
					local tbl20 = {}

					for i, sliced101 in ipairs(arg) do
						local Frame7 = slicedfn45("Frame", {
							Size = UDim2.new(1, 0, 0, 22),
							BackgroundColor3 = tbl18.input,
							BorderSizePixel = 0,  -- LEAKED BY SLICED | discord.gg/pubmethod
							LayoutOrder = 1 + i,
							}, Frame5)

						slicedfn46(Frame7, 6)
						local sub2 = tbl18.sub
						local left = Enum.TextXAlignment.Left
						local sliced102 = slicedfn49(("%d/%d"):format(i, #arg), 9, sub2, gothamBlack, left, Frame7)
						sliced102.Size = UDim2.fromOffset(30, 22)
						sliced102.Position = UDim2.fromOffset(8, 0)
						local sliced103 = slicedfn49(sliced101, 11, tbl18.sub, gothamBlack, Enum.TextXAlignment.Left, Frame7)
						sliced103.Size = UDim2.new(1, -104, 1, 0)  -- LEAKED BY SLICED | discord.gg/pubmethod
						sliced103.Position = UDim2.fromOffset(45, 0)
						sliced103.TextTruncate = Enum.TextTruncate.AtEnd
						local queued = slicedfn49("queued", 9, tbl18.sub, gothamMedium, Enum.TextXAlignment.Right, Frame7)
						queued.Size = UDim2.fromOffset(58, 22)
						queued.Position = UDim2.new(1, -64, 0, 0)
						tbl20[i] = { code = sliced103, status = queued, frame = Frame7 }
					end

					table.insert(tbl19, Frame5)

					if #tbl19 > 30 then
						local sliced101 = table.remove(tbl19, 1)  -- LEAKED BY SLICED | discord.gg/pubmethod

						if sliced101 then
							sliced101:Destroy()
						end
					end

					return function(arg3, arg4)
						local sliced101 = tbl20[arg3]

						if not sliced101 then
							return
						end

						if arg4 == "sending" then  -- LEAKED BY SLICED | discord.gg/pubmethod
							sliced101.status.Text = "sending"
							sliced101.status.TextColor3 = tbl18.warn
							sliced101.code.TextColor3 = tbl18.txt
						elseif arg4 == "sent" then
							sliced101.status.Text = "sent"
							sliced101.status.TextColor3 = tbl18.acc
							sliced101.code.TextColor3 = tbl18.acc
						elseif arg4 == "ok" then
							sliced101.status.Text = "REDEEMED"
							sliced101.status.TextColor3 = tbl18.ok  -- LEAKED BY SLICED | discord.gg/pubmethod
							sliced101.code.TextColor3 = tbl18.ok
							sliced99.Text = "REDEEMED"
							sliced99.TextColor3 = tbl18.ok
						elseif arg4 == "fail" then
							sliced101.status.Text = "failed"
							sliced101.status.TextColor3 = tbl18.err
							sliced101.code.TextColor3 = tbl18.sub
						elseif arg4 == "skip" then
							sliced101.status.Text = "skipped"
							sliced101.status.TextColor3 = tbl18.sub  -- LEAKED BY SLICED | discord.gg/pubmethod
						end

						return
					end
				end

				slicedfn61 = function(arg, arg2, arg3, arg4, arg5, arg6)
					if sliced98 then
						sliced98:Destroy()
						sliced98 = nil
					end

					slicedn34 += 1  -- LEAKED BY SLICED | discord.gg/pubmethod

					local Frame5 = slicedfn45("Frame", {
						Size = UDim2.new(1, -4, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = tbl18.panel,
						BorderSizePixel = 0,
						LayoutOrder = -slicedn34,
						}, ScrollingFrame)

					slicedfn46(Frame5, 10)

					slicedfn45("UIPadding", {
						PaddingTop = UDim.new(0, 8),
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 8),
						}, Frame5)

					slicedfn45("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, Frame5)

					local Frame6 = slicedfn45("Frame", { Size = UDim2.new(1, 0, 0, 26), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 }, Frame5)

					local answerText = slicedfn49(arg2 or "FAILED", 16, arg2 and tbl18.txt or tbl18.err, gothamBlack, Enum.TextXAlignment.Left, Frame6)
					answerText.Size = UDim2.new(1, arg2 and -72 or 0, 0, 26)
					answerText.AutomaticSize = Enum.AutomaticSize.Y
					answerText.TextWrapped = true

					if arg2 then


						local redeem2 = slicedfn52("REDEEM", Frame6)
						redeem2.Size = UDim2.fromOffset(64, 26)
						redeem2.Position = UDim2.new(1, -64, 0, 0)
						redeem2.TextSize = 10
						redeem2.TextColor3 = tbl18.txt

						redeem2.MouseButton1Click:Connect(function()
							redeem2.Text = "..."
							slicedfn30(arg2)
							redeem2.Text = "REDEEM"
						end)
					end

					local questionText = slicedfn49(arg, 10, tbl18.sub, gothamMedium, Enum.TextXAlignment.Left, Frame5)
					questionText.Size = UDim2.new(1, 0, 0, 0)
					questionText.AutomaticSize = Enum.AutomaticSize.Y
					questionText.TextWrapped = true
					questionText.LayoutOrder = 2

					local str8 = arg5 == false and (arg6 and "WEB" or "GENERAL") or "CODE"

					if arg4 then
						str8 ..= " *"
					end

					local meta = slicedfn49(("%s  |  %s  |  %.2fs"):format(str8, os.date("%H:%M:%S"), arg3 or 0), 9, arg2 and tbl18.acc or tbl18.err, gothamBold, Enum.TextXAlignment.Left, Frame5)
					meta.Size = UDim2.new(1, 0, 0, 12)
					meta.LayoutOrder = 3
					table.insert(tbl19, Frame5)

					if #tbl19 > 30 then
						local sliced103 = table.remove(tbl19, 1)

						if sliced103 then
							sliced103:Destroy()
						end
					end
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

			end
		end

		do
			local tbl19 = {
				["à"] = "A",
				["á"] = "A",
				["â"] = "A",  -- LEAKED BY SLICED | discord.gg/pubmethod
				["ã"] = "A",
				["ä"] = "A",
				["å"] = "A",
				["À"] = "A",
				["Á"] = "A",
				["Â"] = "A",
				["Ã"] = "A",
				["Ä"] = "A",
				["Å"] = "A",
				["ç"] = "C",  -- LEAKED BY SLICED | discord.gg/pubmethod
				["Ç"] = "C",
				["è"] = "E",
				["é"] = "E",
				["ê"] = "E",
				["ë"] = "E",
				["È"] = "E",
				["É"] = "E",
				["Ê"] = "E",
				["Ë"] = "E",
				["ì"] = "I",  -- LEAKED BY SLICED | discord.gg/pubmethod
				["í"] = "I",
				["î"] = "I",
				["ï"] = "I",
				["Ì"] = "I",
				["Í"] = "I",
				["Î"] = "I",
				["Ï"] = "I",
				["ñ"] = "N",
				["Ñ"] = "N",
				["ò"] = "O",  -- LEAKED BY SLICED | discord.gg/pubmethod
				["ó"] = "O",
				["ô"] = "O",
				["õ"] = "O",
				["ö"] = "O",
				["Ò"] = "O",
				["Ó"] = "O",
				["Ô"] = "O",
				["Õ"] = "O",
				["Ö"] = "O",
				["ù"] = "U",  -- LEAKED BY SLICED | discord.gg/pubmethod
				["ú"] = "U",
				["û"] = "U",
				["ü"] = "U",
				["Ù"] = "U",
				["Ú"] = "U",
				["Û"] = "U",
				["Ü"] = "U",
			}

			slicedfn62 = function(arg)
				local str8 = tostring(arg or "")  -- LEAKED BY SLICED | discord.gg/pubmethod

				if str8:find("\195") then
					for k, sliced97 in pairs(tbl19) do
						str8 = str8:gsub(k, sliced97)
					end

					return str8
				end

				return str8
			end
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

local sliced97

	do
		do
			local function slicedfn63(arg)
				return slicedfn62(arg):gsub("%s*/%s*[sS][eE]?[cC]?%.?%s*$", ""):gsub("%s+per%s+sec[a-zA-Z]*%s*$", ""):gsub("[^%w]", ""):upper()
			end

			slicedfn56 = function(arg, arg2, arg3)
				local sliced98 = slicedfn63(arg)
				if sliced98 == "" then
					return {}  -- LEAKED BY SLICED | discord.gg/pubmethod
				end
				local tbl19 = {}
				local tbl20 = {}

				local function slicedfn64(arg4, arg5)
					if arg4 == nil then
						return
					end
					local sliced99 = slicedfn63(arg4)
					local flag24 = sliced99 ~= ""

					if flag24 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						flag24 = #sliced99 >= (arg5 or 2)
					end

					if flag24 and not tbl20[sliced99] and #tbl19 < 3 then
						tbl20[sliced99] = true
						tbl19[#tbl19 + 1] = sliced99
					end
				end

				slicedfn64(sliced98, 1)

				if arg3 then
					slicedfn64(arg3, 1)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				local match, sliced99 = sliced98:match("^(%u+)AND(%d+)$")

				if not match then
					match, sliced99 = sliced98:match("^(%u+)WITH(%d+)$")
				end

				if match and sliced99 and #match >= 4 then
					slicedfn64(match .. sliced99, 2)
				end

				local match2, sliced100, sliced101 = sliced98:match("^(.-)(%d+)XLUCK(.*)$")

				if not match2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					match2, sliced100, sliced101 = sliced98:match("^(.-)LUCK(%d+)X(.*)$")

					if match2 then
						slicedfn64(match2 .. sliced100 .. "XLUCK" .. sliced101, 2)
					end
				else
					slicedfn64(match2 .. "LUCK" .. sliced100 .. "X" .. sliced101, 2)
				end

				if match2 then
					slicedfn64(match2 .. sliced100 .. "X" .. sliced101, 2)
				end  -- LEAKED BY SLICED | discord.gg/pubmethod

				if tostring(arg or ""):find("[\128-\255]") then
					local str8 = tostring(arg):gsub("[\128-\255]", ""):gsub("[^%w]", ""):upper()

					if str8 ~= "" and str8 ~= sliced98 then
						slicedfn64(str8, 2)
					end
				end

				slicedfn64(arg2 or _G.__RiddlerSources[sliced98])
				local riddlerWords = _G.__RiddlerWords and _G.__RiddlerWords[sliced98]

				if riddlerWords and #riddlerWords > 1 then
					if #riddlerWords >= 3 then  -- LEAKED BY SLICED | discord.gg/pubmethod
						slicedfn64(table.concat(riddlerWords, "", 2))
					end

					slicedfn64(table.concat(riddlerWords, "", 1, #riddlerWords - 1))
					return tbl19
				end

				if sliced98:match("%d+$") then
					return tbl19
				end
				local value = select(2, sliced98:gsub("%a", ""))
				if select(2, sliced98:gsub("%d", "")) > 0 and value <= 2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return tbl19
				end

				if sliced98:sub(-1) == "S" and #sliced98 > 3 then
					slicedfn64(sliced98:sub(1, -2))
				else
					slicedfn64(sliced98 .. "S")
				end

				return tbl19
			end

			local function slicedfn64(arg, arg2, arg3)  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced98 = slicedfn56(arg, arg2, arg3)
				-- income answers: try number only, then M, then MS
				for _, cand in ipairs(sliced98) do
					local head, num, unit = tostring(cand):match("^(.-%a)(%d+%.?%d*)([KMBT])S?$")
					if not head then
						head, num, unit = tostring(cand):match("^(.-%a)(%d+%.?%d*)([KMBT])/S$")
					end
					if head then
						sliced98 = { head .. num, head .. num .. unit, head .. num .. unit .. "S" }
						break
					end
				end
				if #sliced98 == 0 then
					slicedfn53("no answer to redeem", "err")
					return false
				end
				local sliced99 = addRedeemCard(sliced98, "SECURE REDEEM")

				if openFeed and not Feed2.Visible then
					slicedfn60()
				end

				task.spawn(function()  -- LEAKED BY SLICED | discord.gg/pubmethod
					for i, sliced100 in ipairs(sliced98) do
						slicedfn53(("secure %d/%d: %s"):format(i, #sliced98, sliced100), "busy")
						sliced99(i, "sending")
						local sliced101, sliced102 = slicedfn37(sliced100)

						if sliced101 and type(sliced102) == "table" and (sliced102.success or sliced102.Success) then
							sliced99(i, "ok")

							for i2 = i + 1, #sliced98 do
								sliced99(i2, "skip")
							end

							slicedfn53(("redeemed: %s  (%d/%d)"):format(sliced100, i, #sliced98), "ok")  -- LEAKED BY SLICED | discord.gg/pubmethod
							return
						end

						sliced99(i, sliced101 and "sent" or "fail")

						if i < #sliced98 then
							task.wait(0.6)
						end
					end

					slicedfn53(("secure: tried all %d - %s"):format(#sliced98, table.concat(sliced98, ", ")), "wait")
				end)

				return true  -- LEAKED BY SLICED | discord.gg/pubmethod
			end

			local function slicedfn65(arg)
				local redeeming = slicedfn63(arg)
				if redeeming == "" then
					slicedfn53("no answer to redeem", "err")
					return false
				end
				slicedfn53("redeeming: " .. redeeming, "busy")
				local sliced98 = addRedeemCard({ redeeming }, "REDEEM")
				sliced98(1, "sending")  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced99, sliced100 = slicedfn37(redeeming)
				local flag24 = sliced99 and type(sliced100) == "table"
				local success = flag24 and (sliced100.success or sliced100.Success) or false

				if sliced99 and not flag24 then
					sliced98(1, "sent")
					slicedfn53("sent: " .. redeeming, "ok")
					return true
				end

				sliced98(1, success and "ok" or "fail")
				slicedfn53(success and "redeemed: " .. redeeming or "redeem failed: " .. tostring(sliced100), success and "ok" or "err")  -- LEAKED BY SLICED | discord.gg/pubmethod
				return success
			end

			slicedfn30 = function(text)
				TextBox.Text = text
				slicedfn65(text)
			end

			redeem.MouseButton1Click:Connect(function()
				redeem.Text = "..."
				local sliced98 = slicedfn32(TextBox.Text)
				local flag24 = sliced98 == str7  -- LEAKED BY SLICED | discord.gg/pubmethod
				local sliced99 = flag24 and sliced94 or nil
				flag24 = flag24 and sliced95 or nil

				if secure then
					slicedfn64(sliced98, sliced99, flag24)
				else
					slicedfn65(sliced98)
				end

				redeem.Text = "REDEEM"
			end)

			TextBox.FocusLost:Connect(function(enterPressed)  -- LEAKED BY SLICED | discord.gg/pubmethod
				if enterPressed then
					slicedfn65(TextBox.Text)
				end
			end)

			slicedfn57 = function(arg, arg2)
				local sliced98 = slicedfn32(slicedfn31(arg))
				if sliced98 == "" then
					return
				end

				if flag23 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					return
				end

				if not arg2 and not slicedfn43(sliced98) then
					return
				end
				flag23 = true
				sliced96.Text = sliced98
				sliced96.TextColor3 = tbl18.txt
				TextBox.Text = ""
				slicedfn53("thinking...", "busy")  -- LEAKED BY SLICED | discord.gg/pubmethod

				task.spawn(function()
					local sliced99 = setthreadidentity or setidentity or set_thread_identity
					local setThreadIdentity

					if sliced99 then
						setThreadIdentity = sliced99
					else
						setThreadIdentity = syn and syn.set_thread_identity
					end

					local sliced100 = setThreadIdentity or setthreadcontext

					local function slicedfn66()  -- LEAKED BY SLICED | discord.gg/pubmethod
						if type(sliced100) == "function" then
							pcall(sliced100, 8)
						end
					end

					slicedfn66()
					local now2 = os.clock()

					local ok, result = pcall(function()
						local sliced101, sliced102, sliced103, sliced104, sliced105, sliced106, sliced107, sliced108, sliced109 = slicedfn39(sliced98)
						local slicedn34 = os.clock() - now2
						slicedfn66()  -- LEAKED BY SLICED | discord.gg/pubmethod

						if sliced101 then
							TextBox.Text = sliced101
							str7 = sliced101
							TextBox.TextColor3 = sliced104 and tbl18.acc or tbl18.txt
							answer.Text = sliced104 and "ANSWER  (CODE)" or sliced106 and "ANSWER  (CHECKING WEB...)" or sliced105 and "ANSWER  (WEB)" or "ANSWER  (GENERAL)"


							slicedfn53(("%s  (%.2fs%s)"):format(sliced101, slicedn34, sliced102 and ", cached" or ""), "ok")

							if sliced108 then  -- LEAKED BY SLICED | discord.gg/pubmethod
								answer.Text = answer.Text .. "   alt: " .. sliced108
							end

							if sliced90 then
								sliced94 = sliced107
								sliced95 = sliced108

								if secure then
									slicedfn64(sliced101, sliced107, sliced108)
								else
									slicedfn65(sliced101)
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						else
							TextBox.Text = ""
							slicedfn53("failed: " .. tostring(sliced103), "err")
						end

						slicedfn61(sliced98, sliced101, slicedn34, sliced102, sliced104, sliced105)

						if openFeed and not Feed2.Visible then
							slicedfn60()
						end

						if sliced106 then  -- LEAKED BY SLICED | discord.gg/pubmethod
							task.spawn(function()
								local sliced110 = slicedfn40(sliced98, sliced106, sliced101, sliced104, sliced109)
								slicedfn66()

								if sliced110 then
									TextBox.Text = sliced110
									str7 = sliced110
									answer.Text = sliced104 and "ANSWER  (CODE, WEB)" or "ANSWER  (WEB)"


									slicedfn53(("%s  (web, was %s)"):format(sliced110, sliced101), "ok")
									slicedfn61(sliced98, sliced110, os.clock() - now2, false, sliced104, true)

									if sliced90 then
										if secure then
											slicedfn64(sliced110)
										else
											slicedfn65(sliced110)
										end
									end
								elseif answer.Text:find("CHECKING") then  -- LEAKED BY SLICED | discord.gg/pubmethod
									answer.Text = "ANSWER  (WEB)"
								end
							end)
						end
					end)

					flag23 = false

					if not ok then
						pcall(function()
							slicedfn53("error: " .. tostring(result), "err")
						end)  -- LEAKED BY SLICED | discord.gg/pubmethod
					end
				end)

				return
			end
		end

		do
			slicedfn45("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",  -- LEAKED BY SLICED | discord.gg/pubmethod
				}, Frame4).MouseButton1Click:Connect(function()
				local sliced98 = slicedfn32(sliced96.Text)

				if not (sliced98 == "" or sliced98 == "waiting...") then
					tbl17[sliced98] = nil
					tbl17[_G.__RiddlerCacheKey(sliced98)] = nil
					slicedfn57(sliced98, true)
					return
				end

				return
			end)  -- LEAKED BY SLICED | discord.gg/pubmethod

			slicedfn58 = function(...)
				local sliced98 = table.pack(...)
				local sliced99 = slicedfn31(tostring(... or ""))
				if sliced99 == "" then
					return
				end
				-- Ignore announcement fragments until the complete riddle arrives.
				local earlyCheck = sliced99:lower():gsub("[^%w%s]", " "):gsub("%s+", " ")
				earlyCheck = earlyCheck:match("^%s*(.-)%s*$") or earlyCheck
				if earlyCheck == "riddle" or earlyCheck == "riddle is"
					or earlyCheck == "riddle is a" or earlyCheck == "riddle is the" then
					-- Arm LISTEN as soon as the game announces "riddle is".
					-- AUTO LISTEN must be enabled; the actual question is still awaited.
					if not flag20 and (earlyCheck == "riddle is"
						or earlyCheck == "riddle is a" or earlyCheck == "riddle is the") then
						-- The phrase itself is the trigger: turn LISTEN on even if
						-- the saved AUTO LISTEN setting did not sync correctly.
						flag20 = true
						slicedfn55()
						slicedfn53("riddle announced - started", "ok")
					end
					sliced96.Text = sliced99
					sliced96.TextColor3 = tbl18.sub
					if not flag20 then
						slicedfn53("waiting for the full riddle...", "wait")
					end
					return
				end
				local announcedFragment = earlyCheck:match("^riddle is%s+(.+)$")
				if announcedFragment and #announcedFragment:gsub("%s", "") < 8 then
					sliced96.Text = sliced99
					sliced96.TextColor3 = tbl18.sub
					slicedfn53("waiting for the full riddle...", "wait")
					return
				end
				_G.__RiddlerRecent = _G.__RiddlerRecent or {}
				local riddlerRecent = _G.__RiddlerRecent
				local value = select("#", table.unpack(sliced98, 1, sliced98.n))
				local value2 = select(4, table.unpack(sliced98, 1, sliced98.n))  -- LEAKED BY SLICED | discord.gg/pubmethod
				local value3 = select(5, table.unpack(sliced98, 1, sliced98.n))
				local flag24 = value <= 1 or value2 == "Top" or value3 == 2678001507
				local flag25 = not (value2 == "Top" or value3 == 2678001507) and slicedfn41 and slicedfn41(sliced99)

				if flag24 and #sliced99 <= 300 and not flag25 then
					riddlerRecent[#riddlerRecent + 1] = { t = os.time(), text = sliced99 }

					while #riddlerRecent > 60 do
						table.remove(riddlerRecent, 1)
					end

					local sliced100 = " "
					local str8 = " " .. sliced99:lower():gsub("[^%w]+", " ") .. sliced100  -- LEAKED BY SLICED | discord.gg/pubmethod
					local sliced101 = pairs
					local riddlerAliases = _G.__RiddlerAliases or {}

					for k, riddlerAliase in sliced101(riddlerAliases) do
						str8 = str8:gsub(" " .. k .. " ", " " .. riddlerAliase .. " ")
					end

					local riddlerFindAnimal = _G.__RiddlerFindAnimal and _G.__RiddlerFindAnimal(sliced99)

					local sliced102, sliced103, sliced104 = ipairs({
						" colou?r",
						" name ",
						" date ",  -- LEAKED BY SLICED | discord.gg/pubmethod
						" day ",
						" month ",
						" og ",
						" how many ",
						" how much ",
						" exist",
						" plus ",
						" my ",
						" what ",
						" which ",  -- LEAKED BY SLICED | discord.gg/pubmethod
						" who ",
						" when ",
						" where ",
						" income ",
						" age ",
						" and ",
						" mutation",
						" trait",
						" gen ",
						" generation ",  -- LEAKED BY SLICED | discord.gg/pubmethod
						" mps ",
						" value ",
						" price ",
						" speed ",
						" tier ",
						" fav ",
						" favo",
						" birthday ",
						" cost ",
						" worth ",  -- LEAKED BY SLICED | discord.gg/pubmethod
						" count ",
					})

					local flag26 = false

					for _, sliced105 in sliced102, sliced103, sliced104 do
						if str8:find(sliced105, 1) then
							flag26 = true
							break
						end
					end

					local sabClassifyDrop = not flag26 and not riddlerFindAnimal and _G.__SabClassifyDrop  -- LEAKED BY SLICED | discord.gg/pubmethod

					if sabClassifyDrop then
						local sliced105 = "property"
						sabClassifyDrop = select(2, _G.__SabClassifyDrop(sliced99)) == sliced105
					end

					if sabClassifyDrop then
						flag26 = true
					end

					local flag27 = not flag26

					if flag27 then
						flag27 = str8:find("%d+ %a+ codes? ") or str8:find(" codes? for ", 1) or str8:find(" doing %a+ codes? ") or str8:find(" code ") or str8:find(" codes ")  -- LEAKED BY SLICED | discord.gg/pubmethod
					end

					if flag27 then
						_G.__RiddlerAnnouncementOnly = sliced99
					end

					if riddlerFindAnimal then
						local str9 = " " .. riddlerFindAnimal:lower():gsub("[^%w]+", " ")
						local pos = str8:find(str9, 1, true)
						local flag28 = (pos and str8:sub(math.max(1, pos - 18), pos) or ""):find("%d") ~= nil
						local str10 = pos and str8:sub(pos + #str9, pos + #str9 + 13) or ""
						local pos2 = str10:find("^s? codes? ") ~= nil or str10:find("^ codes? ") ~= nil or str8:find(" doing ", 1, true) or str8:find(" giv", 1, true) or str8:find(" stock", 1, true) or str8:find(" prize", 1, true) or str8:find(" reward", 1, true) or str8:find(" code for ", 1, true) or str8:find(" code is for ", 1, true) or str8:find(" codes for ", 1, true) or str8:find(" riddle for ", 1, true) or str8:find(" riddle is for ", 1, true) or str8:find(" win ", 1, true) or str8:find(" winner", 1, true) or str8:find(" for a ", 1, true) or str8:find(" get a ", 1, true) or str8:find(" gets a ", 1, true) or str8:find(" free ", 1, true) or str8:find(" drop", 1, true)  -- LEAKED BY SLICED | discord.gg/pubmethod

						if not pos2 then
							pos2 = not flag26

							if pos2 then
								pos2 = str8:find(" next code is ", 1, true) or str8:find(" this code is ", 1, true) or str8:find(" code is the ", 1, true)
							end
						end

						local flag29 = _G.__SabClassifyDrop and _G.__SabClassifyDrop(sliced99) == "riddle"
						local str11 = riddlerFindAnimal:lower()
						local pos3 = str11:find(" pet", 1, true) or str11:find(" egg", 1, true) or str11:find("^egg")

						if flag28 or pos2 then  -- LEAKED BY SLICED | discord.gg/pubmethod
							_G.__RiddlerPrize = { name = riddlerFindAnimal, text = sliced99, t = os.time(), prize = true }

							if not flag26 then
								_G.__RiddlerAnnouncementOnly = sliced99
							end
						elseif not flag29 and not pos3 and sliced99:find("%d") then
							_G.__RiddlerSubject = { name = riddlerFindAnimal, text = sliced99, t = os.time(), prize = false }
						end
					end
				end

				if _G.__RiddlerAnnouncementOnly == sliced99 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					_G.__RiddlerAnnouncementOnly = nil
					sliced96.Text = sliced99
					sliced96.TextColor3 = tbl18.sub
					slicedfn53("prize noted: " .. tostring(_G.__RiddlerPrize and _G.__RiddlerPrize.name), "ok")
					return
				end

				sliced96.Text = sliced99
				sliced96.TextColor3 = tbl18.sub

				if sliced91 and not flag20 and slicedfn42(sliced99) then
					flag20 = true  -- LEAKED BY SLICED | discord.gg/pubmethod
					slicedfn55()
					slicedfn53("auto-start armed", "ok")
				end

				if not flag20 then
					return
				end
				local sliced100 = _G.__SabClassifyDrop(sliced99)

				local flag26, sliced101 = slicedfn41(sliced99)

				if flag26 then
					flag26 = not (sliced100 == "riddle" and tostring(sliced101):find("code", 1, true))  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				if flag26 then
					slicedfn53("ignored system phrase: " .. tostring(sliced101), "wait")
					return
				end

				if not slicedfn43(sliced99) then
					return
				end
				sliced96.TextColor3 = tbl18.txt
				if not flag19 then  -- LEAKED BY SLICED | discord.gg/pubmethod
					slicedfn53("question caught - AI is OFF", "wait")
					return
				end
				slicedfn57(sliced99, true)
			end

		end

	end


	do

		do
			local sliced98
			Settings2, sliced98 = slicedfn50("Settings", 300, 134, "SETTINGS")
			Settings2.Visible = false
			Settings2.Parent = ScreenGui
			local sliced99 = slicedfn51("X", sliced98)  -- LEAKED BY SLICED | discord.gg/pubmethod
			sliced99.Size = UDim2.fromOffset(22, 22)
			sliced99.Position = UDim2.new(1, -28, 0.5, -11)
			sliced99.TextSize = 12

			sliced99.MouseButton1Click:Connect(function()
				Settings2.Visible = false
			end)
		end
	end

	Frame3 = slicedfn45("ScrollingFrame", {
		Name = "SettingsScroll",
		Size = UDim2.new(1, -20, 1, -58),
		Position = UDim2.fromOffset(10, 50),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 5,
		ScrollBarImageColor3 = tbl18.acc,
		Active = true,
		Selectable = true,
		}, Settings2)

	slicedfn45("UIListLayout", {
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
		}, Frame3)

	slicedfn59(Frame3, 1, "AUTO START", sliced91, function(arg)
		sliced91 = arg  -- LEAKED BY SLICED | discord.gg/pubmethod
		_G.__RiddlerCfgSet("autoRedeem", arg)
	end)


end

do
					Settings.MouseButton1Click:Connect(function()
						if Settings2.Visible then
							Settings2.Visible = false
							return
						end

						if flag18 and not Frame3:FindFirstChild("UiSizeRow") then
							Settings2.Size = UDim2.fromOffset(300, 134)

							local Frame5 = slicedfn45("Frame", {
								Name = "UiSizeRow",  -- LEAKED BY SLICED | discord.gg/pubmethod
								Size = UDim2.new(1, 0, 0, 31),
								BackgroundColor3 = tbl18.panel,
								BorderSizePixel = 0,
								LayoutOrder = 3,
								}, Frame3)

							slicedfn46(Frame5, 8)
							slicedfn47(Frame5, tbl18.line, 1, 0.3)
							local uiSize = slicedfn49("UI SIZE", 11, tbl18.sub, gothamBold, Enum.TextXAlignment.Left, Frame5)
							uiSize.Size = UDim2.fromOffset(70, 31)
							uiSize.Position = UDim2.fromOffset(11, 0)  -- LEAKED BY SLICED | discord.gg/pubmethod

							local Frame6 = slicedfn45("Frame", {
								Size = UDim2.fromOffset(168, 23),
								Position = UDim2.new(1, -177, 0.5, -11.5),
								BackgroundColor3 = tbl18.input,
								BorderSizePixel = 0,
								}, Frame5)

							slicedfn46(Frame6, 7)
							local tbl21 = {}

							local function slicedfn65(arg, arg2)
								for k, sliced97 in pairs(tbl21) do  -- LEAKED BY SLICED | discord.gg/pubmethod
									local flag24 = k == arg
									slicedfn48(sliced97, 0.12, { BackgroundColor3 = flag24 and tbl18.acc or tbl18.input })
									sliced97.TextColor3 = flag24 and Color3.fromRGB(255, 255, 255) or tbl18.sub
								end

								if arg2 then
									return
								end
								_G.__RiddlerCfgSet("uiSize", arg)
								local scale = 0.65 * _G.__RiddlerUiMult()

								for _, descendant in ipairs(ScreenGui:GetDescendants()) do  -- LEAKED BY SLICED | discord.gg/pubmethod
									if descendant:IsA("UIScale") and descendant.Name == "WinScale" then
										descendant.Scale = scale
									end
								end

								Main.Position = UDim2.new(1, -math.floor(slicedn32 * scale) - 8, 0.5, -math.floor(slicedn33 * scale / 2))
							end

							for i, sliced97 in ipairs({ "BIG", "MEDIUM", "SMALL" }) do
								local TextButton = slicedfn45("TextButton", {
									Size = UDim2.new(0.33333333333333331, -2, 1, -2),
									Position = UDim2.new((i - 1) / 3, 1, 0, 1),  -- LEAKED BY SLICED | discord.gg/pubmethod
									BackgroundColor3 = tbl18.input,
									Text = sliced97,
									Font = gothamBold,
									TextSize = 9,
									TextColor3 = tbl18.sub,
									AutoButtonColor = false,
									BorderSizePixel = 0,
									}, Frame6)

								slicedfn46(TextButton, 6)
								tbl21[sliced97] = TextButton  -- LEAKED BY SLICED | discord.gg/pubmethod

								TextButton.MouseButton1Click:Connect(function()
									slicedfn65(sliced97)
								end)
							end

							slicedfn65(_G.__RiddlerCfgStr("uiSize", "MEDIUM"), true)
						end

						if flag18 then
							Settings2.Position = UDim2.new(0.5, -math.floor(Settings2.AbsoluteSize.X / 2), 0.5, -math.floor(Settings2.AbsoluteSize.Y / 2))
						else
							local position = Main.Position  -- LEAKED BY SLICED | discord.gg/pubmethod
							Settings2.Position = UDim2.new(position.X.Scale, position.X.Offset - Settings2.AbsoluteSize.X - 10, position.Y.Scale, position.Y.Offset)
						end

						Settings2.Visible = true
					end)
end

do

	do  -- LEAKED BY SLICED | discord.gg/pubmethod
		local tbl20 = {}
		local sliced96 = nil
		local slicedn34 = 0

		local function slicedfn64(...)
			local sliced97 = table.pack(...)
			local str8 = tostring(... or "")
			if #str8 < 8 then
				return
			end
			local now2 = os.clock()  -- LEAKED BY SLICED | discord.gg/pubmethod
			if str8 == sliced96 and now2 - slicedn34 < 0.25 then
				return
			end
			sliced96 = str8
			slicedn34 = now2
			pcall(slicedfn58, table.unpack(sliced97, 1, sliced97.n))
		end

		sliced93 = slicedfn44()

		if sliced93 then
			Frame.BackgroundColor3 = tbl18.ok  -- LEAKED BY SLICED | discord.gg/pubmethod
			tbl20[#tbl20 + 1] = sliced93.OnClientEvent:Connect(slicedfn64)
		else
			do
				local slicedn35 = 0

				for _, child in ipairs(sliced89:GetChildren()) do
					if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
						slicedn35 += 1
						tbl20[#tbl20 + 1] = child.OnClientEvent:Connect(slicedfn64)
						if not (slicedn35 >= 400) then
							continue  -- LEAKED BY SLICED | discord.gg/pubmethod
						end
					else
						continue
					end

					break
				end

				flag22 = slicedn35 > 0
			end

			Frame.BackgroundColor3 = flag22 and tbl18.warn or tbl18.err
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		_G.__RiddlerWarmGen = (_G.__RiddlerWarmGen or 0) + 1

		task.spawn(function()
			if not request_ then
				return
			end
			local riddlerWarmGen = _G.__RiddlerWarmGen
			pcall(slicedfn38)

			while task.wait(600) and _G.__RiddlerWarmGen == riddlerWarmGen do
				pcall(slicedfn38)
			end  -- LEAKED BY SLICED | discord.gg/pubmethod
		end)

		if getgenv then
			getgenv().StopRiddler = function()
				flag19 = false
				_G.__RiddlerWarmGen = (_G.__RiddlerWarmGen or 0) + 1

				for _, sliced97 in ipairs(tbl20) do
					pcall(function()
						sliced97:Disconnect()
					end)  -- LEAKED BY SLICED | discord.gg/pubmethod
				end

				

				tbl20 = {}
				
				

				if ScreenGui then  -- LEAKED BY SLICED | discord.gg/pubmethod
					ScreenGui:Destroy()
				end

				getgenv().StopRiddler = nil
				return
			end
		end
	end
end

_G.AskRiddle = function(arg)
	slicedfn57(arg, true)  -- LEAKED BY SLICED | discord.gg/pubmethod
end

_G.RiddlerAnnounce = function(...)
	slicedfn58(...)
end

_G.RiddlerState = function()
	return { listening = flag20, autoListen = sliced91, ai = flag19 }
end

_G.RiddlerSetAutoListen = function(arg)
	sliced91 = arg
end  -- LEAKED BY SLICED | discord.gg/pubmethod

_G.RiddlerSetListening = function(arg)
	flag20 = arg
	slicedfn55()
end

_G.RiddlerSetAI = function(arg)
	flag19 = arg
	slicedfn54()
end


_G.RiddlerSetAutoRedeem = function(arg)
	sliced90 = arg
end

_G.RiddlerIsBlacklisted = function(arg)
	return (slicedfn41(arg))
end

_G.RiddlerMatchTrigger = function(arg)
	return slicedfn42(arg)
end  -- LEAKED BY SLICED | discord.gg/pubmethod

_G.RiddlerVariants = function(arg, arg2, arg3)
	return table.concat(slicedfn56(arg, arg2, arg3), ", ")
end

_G.RiddlerDetectorStatus = function()
	local tbl20 = {}
	local ok, result = pcall(_G.__RiddlerSnapshotNew)
	local sliced96 = sliced86:FindFirstChild("Datas")
	local sliced97 = slicedfn34(sliced96 and sliced96:FindFirstChild("Animals"))
	local slicedn34 = 0

	if type(sliced97) == "table" then  -- LEAKED BY SLICED | discord.gg/pubmethod
		for k in pairs(sliced97) do
			slicedn34 += 1
		end
	end

	local tbl21 = {}

	if ok and type(result) == "table" then
		for _, sliced98 in ipairs(result) do
			tbl21[#tbl21 + 1] = sliced98.name or tostring(sliced98)
		end
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	tbl20[#tbl20 + 1] = ("brainrot: %d live, %d new (%s)"):format(slicedn34, #tbl21, #tbl21 > 0 and table.concat(tbl21, ", ") or "-")
	local ok2, result2 = pcall(_G.__RiddlerSnapshotMeta)
	local tbl22 = {}

	if ok2 and type(result2) == "table" then
		for _, sliced98 in ipairs(result2) do
			tbl22[sliced98.kind] = tbl22[sliced98.kind] or {}
			table.insert(tbl22[sliced98.kind], sliced98.name)
		end
	end

	local datas = sliced86:FindFirstChild("Datas")  -- LEAKED BY SLICED | discord.gg/pubmethod

	local function slicedfn64(arg)
		local sliced98 = slicedfn34(datas and datas:FindFirstChild(arg))
		local slicedn35 = 0

		if type(sliced98) == "table" then
			for k in pairs(sliced98) do
				slicedn35 += 1
			end
		end

		return slicedn35
	end  -- LEAKED BY SLICED | discord.gg/pubmethod

	local tbl23 = {}
	local tbl24 = {}
	local Traits = slicedfn64("Traits")
	tbl24[1] = "trait"
	tbl24[2] = Traits
	local tbl25 = {}
	local Mutations = slicedfn64("Mutations")
	tbl25[1] = "mutation"
	tbl25[2] = Mutations
	local tbl26 = {}  -- LEAKED BY SLICED | discord.gg/pubmethod
	local sliced98 = " pet"
	local LuckyBlocks = slicedfn64("LuckyBlocks")
	tbl26[1] = sliced98
	tbl26[2] = LuckyBlocks
	local tbl27 = {}
	local ShopItems = slicedfn64("ShopItems")
	tbl27[1] = "shop item"
	tbl27[2] = ShopItems
	local tbl28 = {}
	local Rarities = slicedfn64("Rarities")  -- LEAKED BY SLICED | discord.gg/pubmethod
	tbl28[1] = "rarity"
	tbl28[2] = Rarities
	local tbl29 = {}
	local RodsShopItems = slicedfn64("RodsShopItems")
	tbl29[1] = "fishing rod"
	tbl29[2] = RodsShopItems
	tbl23[1] = tbl24
	tbl23[2] = tbl25
	tbl23[3] = tbl26
	tbl23[4] = tbl27  -- LEAKED BY SLICED | discord.gg/pubmethod
	tbl23[5] = tbl28
	tbl23[6] = tbl29
	local sliced99 = sliced86:FindFirstChild("Items")
	local slicedn35 = 0

	if sliced99 then
		for _, child in ipairs(sliced99:GetChildren()) do
			if child:IsA("Tool") then
				slicedn35 += 1
			end
		end  -- LEAKED BY SLICED | discord.gg/pubmethod
	end

	tbl23[#tbl23 + 1] = { "gear", slicedn35 }
	local eventController = sliced86:FindFirstChild("Controllers")
	eventController = eventController and eventController:FindFirstChild("EventController")
	eventController = eventController and eventController:FindFirstChild("Events")
	local slicedn36 = #tbl23 + 1
	local tbl30 = {}
	local slicedn37 = eventController and #eventController:GetChildren() or 0
	tbl30[1] = "event"
	tbl30[2] = slicedn37  -- LEAKED BY SLICED | discord.gg/pubmethod
	tbl23[slicedn36] = tbl30

	for _, sliced100 in ipairs(tbl23) do
		local tbl31 = tbl22[sliced100[1]] or {}
		tbl20[#tbl20 + 1] = ("%s: %d live, %d new (%s)"):format(sliced100[1], sliced100[2], #tbl31, #tbl31 > 0 and table.concat(tbl31, ", ") or "-")
	end

	return table.concat(tbl20, "\n")
end

_G.RiddlerKnownSource = function(arg)
	return _G.__RiddlerSources[tostring(arg):gsub("[^%w]", ""):upper()]
end  -- LEAKED BY SLICED | discord.gg/pubmethod

if not (getconnections_ and slicedfn36()) then
	slicedfn35()
end

task.spawn(function()
	task.wait(2)
	pcall(_G.__RiddlerPrimeExistCounts)
end)

slicedfn54()
slicedfn55()

do  -- LEAKED BY SLICED | discord.gg/pubmethod
	local str8 = sliced93 and "ready - notify mapped" or flag22 and "ready - fallback sweep" or "no notify remote"
	local str9 = sliced93 and "ok"
	local str10

	if str9 then
		str10 = str9
	else
		str10 = flag22 and "wait" or "err"
	end

	slicedfn53(str8, str10)
end  -- LEAKED BY SLICED | discord.gg/pubmethod

if not request_ then
	slicedfn53("no HTTP function on this executor", "err")
end

task.spawn(function()
	return (pcall(function()
		local sliced96 = slicedfn29(game:GetService("LogService"))
		local tbl20 = {}
		local match = _G.__RiddlerProxyUrl:match("//([^%.]+%.[^%.]+)") or "rp-relay"
		local sliced97 = table.pack(_G.__RiddlerClientToken:sub(1, 20))
		tbl20[1] = match  -- LEAKED BY SLICED | discord.gg/pubmethod

		do
			local values = table.pack(table.unpack(sliced97, 1, sliced97.n))
			table.move(values, 1, values.n, 2, tbl20)
		end

		local flag24 = false

		local function slicedfn64(arg)
			if flag24 then
				return
			end
			flag24 = true  -- LEAKED BY SLICED | discord.gg/pubmethod

			pcall(function()
				if getgenv and getgenv().StopRiddler then
					getgenv().StopRiddler()
				end
			end)

			pcall(function()
				localPlayer:Kick("Connection lost. Please rejoin. [" .. tostring(arg) .. "]")
			end)
		end

		local function slicedfn65(arg)  -- LEAKED BY SLICED | discord.gg/pubmethod
			if not (type(arg) ~= "string" or #arg < 12) then
				for _, sliced98 in ipairs(tbl20) do
					if #sliced98 >= 8 and arg:find(sliced98, 1, true) then
						return true
					end
				end

				return false
			end

			return false
		end  -- LEAKED BY SLICED | discord.gg/pubmethod

		sliced96.MessageOut:Connect(function(arg)
			if slicedfn65(arg) then
				slicedfn64("c")
			end
		end)

		task.spawn(function()
			local tbl21 = {}

			pcall(function()
				tbl21[#tbl21 + 1] = slicedfn29(game:GetService("CoreGui"))
			end)  -- LEAKED BY SLICED | discord.gg/pubmethod

			pcall(function()
				tbl21[#tbl21 + 1] = playerGui
			end)

			while not flag24 do
				task.wait(15)

				for _, sliced98 in ipairs(tbl21) do
					local slicedn34 = 0

					if not pcall(function()
						for _, descendant in ipairs(sliced98:GetDescendants()) do
							slicedn34 += 1  -- LEAKED BY SLICED | discord.gg/pubmethod
							if slicedn34 > 4000 then
								break
							end

							if not descendant:IsDescendantOf(ScreenGui) then
								if descendant:IsA("TextLabel") or descendant:IsA("TextBox") or descendant:IsA("TextButton") then
									if slicedfn65(descendant.Text) then
										slicedfn64("g")
										return
									end
								end  -- LEAKED BY SLICED | discord.gg/pubmethod
							end
						end
					end) then
						break
					else
					end
				end
			end
		end)
	end))  -- LEAKED BY SLICED | discord.gg/pubmethod
end)

return
