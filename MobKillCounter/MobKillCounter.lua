MobKillCounterDB = MobKillCounterDB or {}

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("CHAT_MSG_COMBAT_HOSTILE_DEATH")
f:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
f:RegisterEvent("PLAYER_TARGET_CHANGED")

local targetKillsText

f:SetScript("OnEvent", function()
    if event == "PLAYER_LOGIN" then
        if not MobKillCounterDB then MobKillCounterDB = {} end

        if TargetFrame and not targetKillsText then
            targetKillsText = TargetFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            if TargetFrameName then
                targetKillsText:SetPoint("TOPLEFT", TargetFrameName, "BOTTOMLEFT", 0, -2)
            else
                targetKillsText:SetPoint("TOPLEFT", TargetFrame, "BOTTOMLEFT", 16, -6)
            end
            targetKillsText:SetText("")
        end
        return
    end

    ---------------------------------------------------------
    -- KILL DETECTION
    ---------------------------------------------------------
    if event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
        local msg = arg1 or ""


        local mob = nil

        if string.match then
            mob = string.match(msg, "slain (.+)!")
            if not mob then mob = string.match(msg, "You have slain (.+)!") end
            if not mob then mob = string.match(msg, "(.+) dies") end
        end


        if not mob and string.find then

            local s,e,c1 = string.find(msg, "slain (.+)!")
            mob = c1 or mob
            if not mob then
                local s2,e2,c2 = string.find(msg, "You have slain (.+)!")
                mob = c2 or mob
            end
            if not mob then
                local s3,e3,c3 = string.find(msg, "(.+) dies")
                mob = c3 or mob
            end
        end

        if mob then
            MobKillCounterDB[mob] = (MobKillCounterDB[mob] or 0) + 1
            -- DEFAULT_CHAT_FRAME:AddMessage("|cff00ff00[KILL] " .. mob .. ": " .. MobKillCounterDB[mob] .. "|r")
        end
        return
    end

    ---------------------------------------------------------
    -- TOOLTIP
    ---------------------------------------------------------
	if event == "UPDATE_MOUSEOVER_UNIT" then
		local name = UnitName("mouseover")
		if not name then return end

		local kills = MobKillCounterDB[name]
		if kills and GameTooltip and GameTooltip:IsShown() then
			GameTooltip:AddLine("Kills: " .. kills)
			GameTooltip:Show()
		end
		return
	end

    ---------------------------------------------------------
    -- TARGETFRAME
    ---------------------------------------------------------
    if event == "PLAYER_TARGET_CHANGED" then
        local name = UnitName("target")
        if not name then
            if targetKillsText then targetKillsText:SetText("") end
            return
        end

        local kills = MobKillCounterDB[name]
        if kills then
            if targetKillsText then targetKillsText:SetText("Kills: " .. kills) end
        else
            if targetKillsText then targetKillsText:SetText("") end
        end
        return
    end
end)
