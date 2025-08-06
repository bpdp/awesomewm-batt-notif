-- battery notification
-- created by bpdp

local function trim(s)
	return s:find("^%s*$") and "" or s:match("^%s*(.*%S)")
end

local function bat_notification()
	local f_capacity = assert(io.open("/sys/class/power_supply/BAT1/capacity", "r"))
	local f_status = assert(io.open("/sys/class/power_supply/BAT1/status", "r"))

	local bat_capacity = tonumber(f_capacity:read("*all"))
	local bat_status = trim(f_status:read("*all"))

	if bat_capacity <= 15 and bat_status == "Discharging" then
		naughty.notify({
			title = "Battery Warning",
			text = "Battery low! " .. bat_capacity .. "%" .. " left!",
			fg = "#ff0000",
			bg = "#deb887",
			font = "Sans 18",
			timeout = 15,
			position = "top_middle",
		})
	elseif bat_capacity >= 95 and bat_status == "Charging" then
		naughty.notify({
			title = "Battery Information",
			text = "Battery almost full (" .. bat_capacity .. "%" .. ")",
			bg = "#001122",
			fg = "#98EBBB",
			font = "Sans 18",
			timeout = 15,
			position = "top_middle",
		})
	end
end

battimer = gears.timer({ timeout = 60 })
battimer:connect_signal("timeout", bat_notification)
battimer:start()

-- end here for battery warning
