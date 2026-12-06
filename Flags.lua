local _, ns = ...
local Flags = {}
ns.Flags = Flags

-- Your PvP flag left of the HP gauge, as Blizzard's player frame shows it by its portrait: your faction's
-- badge (the free-for-all one where everyone fights everyone), and under it the time left before the flag
-- drops once it's counting down. Shown as a sample while the bar is unlocked, so it can be placed. The
-- Zzz (Rest.lua) moves out past it while both show.

local Icons, Safe = FrogLib.Icons, FrogLib.Safe

ns.defaults.flags = {
    pvp = true,
    pvpTimer = true, -- the countdown under it
    size = 22,
    x = 0, y = 0,    -- nudge from its place left of the HP gauge
}

local function Settings() return ns.db.flags end

function Flags:Init(parent, gauge)
    self.badge = parent:CreateTexture(nil, "OVERLAY")
    self.badge:Hide()
    local timer = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    timer:SetShadowOffset(1, -1)
    timer:SetPoint("TOP", self.badge, "BOTTOM", 0, 1)
    timer:Hide()
    self.timer, self.gauge = timer, gauge

    local events = CreateFrame("Frame")
    events:RegisterEvent("PLAYER_ENTERING_WORLD")
    events:RegisterUnitEvent("UNIT_FACTION", "player")
    pcall(events.RegisterEvent, events, "PLAYER_PVP_FLAG_CHANGED")
    pcall(events.RegisterUnitEvent, events, "PVP_TIMER_UPDATE", "player")
    events:SetScript("OnEvent", function() self:Update() end)
end

function Flags:Apply()
    local badge = self.badge
    if not badge then return end
    local db, settings = ns.db, Settings()
    badge:SetSize(settings.size, settings.size)
    badge:ClearAllPoints()
    badge:SetPoint("RIGHT", self.gauge.bar, "LEFT", -4 + settings.x, settings.y)
    ns.Media:SetFont(self.timer, db.font, db.labelSize, db.outline)
    self:Update()
end

-- While the badge shows, how far left of the HP gauge its left edge is (the Zzz moves out past it), else nil.
function Flags:Left()
    if not self.shown then return nil end
    local settings = Settings()
    return settings.x - 4 - settings.size
end

function Flags:Update()
    local badge = self.badge
    if not badge then return end
    local settings, unlocked = Settings(), not ns.db.locked
    local preview = Icons.PREVIEW.pvp -- (FrogLib 1.25.0's)
    local shown = settings.pvp and (Icons.SHOW.pvp(badge, "player") or unlocked and preview and preview(badge)) or false
    badge:SetShown(shown)
    -- No countdown under the free-for-all badge, as Blizzard has it: that one doesn't wear off.
    local freeForAll = Safe(UnitIsPVPFreeForAll("player"))
    self:UpdateTimer(shown and settings.pvpTimer and not freeForAll, unlocked)
    if shown ~= self.shown then
        self.shown = shown
        ns.Rest:Anchor()
    end
end

-- The countdown: read once from the game, then counted down here once a second.
function Flags:UpdateTimer(wanted, unlocked)
    local running = wanted and IsPVPTimerRunning and Safe(IsPVPTimerRunning())
    local ms = running and Safe(GetPVPTimer())
    if type(ms) == "number" and ms > 0 then
        self.endsAt = GetTime() + ms / 1000
        self.ticker = self.ticker or C_Timer.NewTicker(1, function() self:Tick() end)
        self:Tick()
        return
    end
    self:StopTimer()
    if wanted and unlocked then
        self.timer:SetText("4:59")
        self.timer:Show()
    end
end

function Flags:Tick()
    local left = math.floor((self.endsAt or 0) - GetTime())
    if left <= 0 then
        self:StopTimer()
        return
    end
    self.timer:SetFormattedText("%d:%02d", math.floor(left / 60), left % 60)
    self.timer:Show()
end

function Flags:StopTimer()
    if self.ticker then
        self.ticker:Cancel()
        self.ticker = nil
    end
    self.timer:Hide()
end

-- Its settings, on the Status page (place: that page's placer).
function Flags.BuildSettings(page, place)
    local UI, settings = ns.UI, Settings()
    place(UI.Label(page, "PvP flag"), 22)
    place(UI.Checkbox(page, "Show my PvP flag (my faction's badge, or the free-for-all one)", settings, "pvp"), 28)
    place(UI.Checkbox(page, "Show the time left before it drops", settings, "pvpTimer"), 28)
    place(UI.Stepper(page, "Size", 12, 48, 1, settings, "size"), 26)
    place(UI.Pair(page, "Nudge", { "x", -300, 300, settings, "x" }, { "y", -100, 100, settings, "y" }), 30)
    place(UI.Help(page, "It sits left of the HP gauge, the Zzz past it while both show; unlock the bar (Layout) "
        .. "to see it while you nudge it.", 400), 40)
end
