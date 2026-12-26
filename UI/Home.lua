local addonName, MSC = ...
local L = MSC.L

-- =============================================================
-- HOME PAGE (3.12.0)
-- =============================================================
-- The window's first tab: one screen with a card from every installed Sharpie's addon. Each card is a block:
--   MSC.AddHomeBlock({ key = "talents", title = "...", color = "Purple", order = 30, update = function(card) ... end })
-- update fills the card with card:Line(left, right, color, link), card:Text(text, color) and
-- card:Button(label, onClick), card:Bar(label, value, max, right, extra) (3.12.0: a progress bar in the card's colour;
-- extra is a lighter piece after the fill, such as rested XP) and card:Icon(texture) (3.12.0: the icon by the title,
-- or block.icon), and returns false to leave the card out (nothing to show). It runs in a pcall
-- each time the page redraws: when it opens, every 5 s while it's open, and after gear, bag or talent changes.
-- The core adds Your Gear, Sharpie's Leveling Guide and Loot Tracker (through their read-only APIs) and the
-- Sharpie's Addons list; Talents, Roadmap and XP Bar add their own cards.
-- Cards go in two columns, each in the shorter column, in order.

local VIEW_KEY = "ViewHome"
local PAD, GAP, SCROLLBAR_W, HEADER_H = 14, 12, 26, 84
local BAR_H, BAR_ROW_H = 6, 30
local COL_W = math.floor((830 - SCROLLBAR_W - PAD * 2 - GAP) / 2)
local INNER_W = COL_W - 24
local ROW_H = 18
local REFRESH_SECONDS = 5

local function C(key) return MSC.Theme[key] end
local MUTED = { 0.6, 0.6, 0.62 }
local GREEN = { 0.3, 1, 0.3 }
local ORANGE = { 1, 0.62, 0.2 }
local UPGRADE_ICON = "|TInterface\\AddOns\\SharpiesGearJudge\\Textures\\Upgrade.png:0|t"

MSC.HomeBlocks = MSC.HomeBlocks or {}
function MSC.AddHomeBlock(block)
    if type(block) ~= "table" or not block.key or type(block.update) ~= "function" then return end
    local replaced = false
    for i, b in ipairs(MSC.HomeBlocks) do
        if b.key == block.key then MSC.HomeBlocks[i] = block; replaced = true; break end
    end
    if not replaced then table.insert(MSC.HomeBlocks, block) end
    table.sort(MSC.HomeBlocks, function(a, b) return (a.order or 50) < (b.order or 50) end)
    if MSC.UpdateHomeView then MSC.UpdateHomeView() end
end

-- =============================================================
-- CARDS
-- =============================================================
local Card = {}

function Card:Line(left, right, color, link)
    self.items[#self.items + 1] = { kind = "line", left = left or "", right = right or "", color = color, link = link }
end
function Card:Text(text, color)
    self.items[#self.items + 1] = { kind = "text", left = text or "", color = color }
end
function Card:Button(label, onClick)
    self.buttonDefs[#self.buttonDefs + 1] = { label = label, onClick = onClick }
end
function Card:Bar(label, value, max, right, extra)
    self.items[#self.items + 1] = { kind = "bar", left = label or "", right = right or "", value = tonumber(value) or 0, max = tonumber(max) or 0, extra = tonumber(extra) or 0 }
end
function Card:Icon(texture)
    self.iconTex = texture
end
-- 3.12.0: a web link in a box to copy from (WoW can't open links)
function Card:Link(url)
    self.items[#self.items + 1] = { kind = "link", left = url or "" }
end

-- Fill textures fade from a darker to the full colour, left to right (a flat fill where gradients aren't there)
local function Gradient(tex, r, g, b, a)
    tex:SetColorTexture(1, 1, 1, 1)
    if tex.SetGradient and CreateColor and pcall(tex.SetGradient, tex, "HORIZONTAL", CreateColor(r * 0.55, g * 0.55, b * 0.55, a), CreateColor(r, g, b, a)) then return end
    tex:SetColorTexture(r, g, b, a)
end

local function RowOnEnter(self)
    if not self.link then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetHyperlink(self.link)
    GameTooltip:Show()
end
local function RowOnClick(self)
    if self.link and IsModifiedClick and IsModifiedClick() and HandleModifiedItemClick then HandleModifiedItemClick(self.link) end
end

local function GetRow(card, i)
    local r = card.rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, card)
    r.Left = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.Left:SetJustifyH("LEFT"); r.Left:SetJustifyV("TOP")
    r.Right = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.Right:SetJustifyH("RIGHT")
    -- 3.12.0: the item's icon in front of a row that names an item
    r.Icon = r:CreateTexture(nil, "ARTWORK"); r.Icon:SetSize(14, 14); r.Icon:SetPoint("LEFT", 0, 0)
    r.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92); r.Icon:Hide()
    r.Right:SetPoint("RIGHT", 0, 0)
    -- 3.12.0: progress bar (track, fill, lighter extra piece) for card:Bar rows
    r.Track = r:CreateTexture(nil, "BACKGROUND"); r.Track:SetColorTexture(1, 1, 1, 0.07); r.Track:SetHeight(BAR_H)
    r.Track:SetPoint("BOTTOMLEFT", 0, 4); r.Track:SetPoint("BOTTOMRIGHT", 0, 4)
    r.Fill = r:CreateTexture(nil, "ARTWORK"); r.Fill:SetHeight(BAR_H); r.Fill:SetPoint("LEFT", r.Track, "LEFT", 0, 0)
    r.Extra = r:CreateTexture(nil, "ARTWORK"); r.Extra:SetHeight(BAR_H); r.Extra:SetPoint("LEFT", r.Fill, "RIGHT", 0, 0)
    r.Track:Hide(); r.Fill:Hide(); r.Extra:Hide()
    r:SetScript("OnEnter", RowOnEnter)
    r:SetScript("OnLeave", GameTooltip_Hide)
    r:SetScript("OnClick", RowOnClick)
    card.rows[i] = r
    return r
end

local function GetButton(card, i)
    local b = card.buttons[i]
    if b then return b end
    b = CreateFrame("Button", nil, card, "UIPanelButtonTemplate")
    b:SetHeight(22)
    b:SetScript("OnClick", function(self) if self.onClick then pcall(self.onClick) end end)
    card.buttons[i] = b
    return b
end

local function NewCard(parent)
    local c = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    c:SetWidth(COL_W)
    c.cardW, c.innerW = COL_W, INNER_W
    MSC.ApplyPanelSkin(c)
    -- 3.12.0: a top edge in the card's colour with a soft glow of it fading down, an icon by the title, and the
    -- edge lighting up on hover
    c.TopEdge = c:CreateTexture(nil, "ARTWORK", nil, 2); c.TopEdge:SetHeight(2)
    c.TopEdge:SetPoint("TOPLEFT", 1, -1); c.TopEdge:SetPoint("TOPRIGHT", -1, -1)
    c.Glow = c:CreateTexture(nil, "BACKGROUND", nil, 2); c.Glow:SetHeight(44)
    c.Glow:SetPoint("TOPLEFT", 1, -1); c.Glow:SetPoint("TOPRIGHT", -1, -1)
    c.IconTex = c:CreateTexture(nil, "ARTWORK"); c.IconTex:SetSize(16, 16); c.IconTex:SetPoint("TOPLEFT", 12, -9)
    c.IconTex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    c.Title = c:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    c.Title:SetPoint("TOPLEFT", 12, -10)
    c.Underline = c:CreateTexture(nil, "ARTWORK")
    c.Underline:SetHeight(1)
    c.Underline:SetPoint("TOPLEFT", c, "TOPLEFT", 12, -29)
    c:EnableMouse(false)
    c:SetScript("OnUpdate", function(self)
        local over = self:IsMouseOver()
        if over ~= self.over then
            self.over = over
            local e = MSC.Theme.Edge
            if over and self.sc then self:SetBackdropBorderColor(self.sc[1], self.sc[2], self.sc[3], 0.45)
            elseif e then self:SetBackdropBorderColor(e[1], e[2], e[3], e[4]) end
        end
    end)
    c.rows, c.buttons, c.items, c.buttonDefs = {}, {}, {}, {}
    for k, v in pairs(Card) do c[k] = v end
    return c
end

-- Lays out what update put in the card; returns its height
local function LayoutCard(c, block)
    local INNER_W = c.innerW or INNER_W
    local CARD_W = c.cardW or COL_W
    local sc = MSC.Theme.Section[block.color or "Gold"] or MSC.Theme.Section.Gold
    c.sc = sc; c.over = nil
    c.Title:SetText(tostring(block.title or ""):upper()); c.Title:SetTextColor(sc[1], sc[2], sc[3])
    c.Underline:SetColorTexture(sc[1], sc[2], sc[3], 0.35); c.Underline:SetWidth(c.innerW)
    c.TopEdge:SetColorTexture(sc[1], sc[2], sc[3], 0.9)
    c.Glow:SetColorTexture(1, 1, 1, 1)
    if not (c.Glow.SetGradient and CreateColor and pcall(c.Glow.SetGradient, c.Glow, "VERTICAL", CreateColor(sc[1], sc[2], sc[3], 0), CreateColor(sc[1], sc[2], sc[3], 0.12))) then
        c.Glow:SetColorTexture(sc[1], sc[2], sc[3], 0.05)
    end
    local icon = c.iconTex or block.icon
    c.Title:ClearAllPoints()
    if icon then
        c.IconTex:SetTexture(icon); c.IconTex:Show()
        c.Title:SetPoint("LEFT", c.IconTex, "RIGHT", 6, 0)
    else
        c.IconTex:Hide()
        c.Title:SetPoint("TOPLEFT", 12, -12)
    end

    local y = -36
    for i, it in ipairs(c.items) do
        local r = GetRow(c, i)
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", c, "TOPLEFT", 12, y); r:SetWidth(INNER_W)
        r.link = it.link
        r.Left:ClearAllPoints(); r.Right:ClearAllPoints()
        r.Track:Hide(); r.Fill:Hide(); r.Extra:Hide(); r.Icon:Hide()
        if r.Box and it.kind ~= "link" then r.Box:Hide() end
        local h
        if it.kind == "bar" then
            -- label and number on top, the bar under them
            r.Right:Show(); r.Right:SetText(it.right); r.Right:SetPoint("TOPRIGHT", 0, 0)
            local vc = C("Value"); r.Right:SetTextColor(vc[1], vc[2], vc[3])
            r.Left:SetPoint("TOPLEFT", 0, 0); r.Left:SetPoint("RIGHT", r.Right, "LEFT", -8, 0); r.Left:SetWordWrap(false)
            r.Left:SetText(it.left)
            local lc = C("Text"); r.Left:SetTextColor(lc[1], lc[2], lc[3])
            local frac = (it.max > 0) and math.max(0, math.min(1, it.value / it.max)) or 0
            local extra = (it.max > 0) and math.max(0, math.min(1 - frac, it.extra / it.max)) or 0
            r.Track:Show()
            if frac > 0 then
                r.Fill:SetWidth(math.max(1, INNER_W * frac)); Gradient(r.Fill, sc[1], sc[2], sc[3], 0.95); r.Fill:Show()
                r.Extra:ClearAllPoints(); r.Extra:SetPoint("LEFT", r.Fill, "RIGHT", 0, 0)
            else
                r.Extra:ClearAllPoints(); r.Extra:SetPoint("LEFT", r.Track, "LEFT", 0, 0)
            end
            if extra > 0 then
                r.Extra:SetWidth(math.max(1, INNER_W * extra)); r.Extra:SetColorTexture(sc[1], sc[2], sc[3], 0.35); r.Extra:Show()
            end
            h = BAR_ROW_H
        elseif it.kind == "link" then
            r.Right:Hide(); r.Left:SetText("")
            if not r.Box then
                local eb = CreateFrame("EditBox", nil, r, "InputBoxTemplate")
                eb:SetHeight(20); eb:SetPoint("LEFT", 6, 0); eb:SetAutoFocus(false)
                eb:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
                eb:SetScript("OnMouseUp", function(self) self:SetFocus(); self:HighlightText() end)
                eb:SetScript("OnTextChanged", function(self, userInput)
                    if userInput then self:SetText(self.url or ""); self:HighlightText() end -- read-only
                end)
                eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
                eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
                r.Box = eb
            end
            r.Box.url = it.left; r.Box:SetWidth(math.min(INNER_W - 6, 320)); r.Box:SetText(it.left); r.Box:SetCursorPosition(0); r.Box:Show()
            h = 26
        elseif it.kind == "text" then
            r.Right:Hide()
            r.Left:SetPoint("TOPLEFT", 0, 0); r.Left:SetWidth(INNER_W); r.Left:SetWordWrap(true)
            r.Left:SetText(it.left)
            local col = it.color or C("Text"); r.Left:SetTextColor(col[1], col[2], col[3])
            h = math.max(ROW_H - 4, math.ceil(r.Left:GetStringHeight()) + 4)
        else
            r.Right:Show(); r.Right:SetText(it.right); r.Right:SetPoint("RIGHT", 0, 0)
            local rc = it.color or C("Value"); r.Right:SetTextColor(rc[1], rc[2], rc[3])
            local icon = it.link and it.left == it.link and GetItemInfoInstant and select(5, GetItemInfoInstant(it.link))
            if icon then r.Icon:SetTexture(icon); r.Icon:Show() end
            r.Left:SetPoint("LEFT", icon and 18 or 0, 0); r.Left:SetPoint("RIGHT", r.Right, "LEFT", -8, 0); r.Left:SetWordWrap(false)
            r.Left:SetText(it.left)
            local lc = C("Text"); r.Left:SetTextColor(lc[1], lc[2], lc[3])
            h = ROW_H
        end
        r:SetHeight(h); r:Show()
        y = y - h
    end
    for i = #c.items + 1, #c.rows do c.rows[i]:Hide(); c.rows[i].link = nil end

    if #c.buttonDefs > 0 then
        y = y - 6
        local x = 12
        for i, def in ipairs(c.buttonDefs) do
            local b = GetButton(c, i)
            b:SetText(def.label or "")
            b:SetWidth(math.min(INNER_W, (b:GetFontString() and b:GetFontString():GetStringWidth() or 80) + 24))
            if x + b:GetWidth() > CARD_W - 12 and i > 1 then x = 12; y = y - 26 end
            b:ClearAllPoints(); b:SetPoint("TOPLEFT", c, "TOPLEFT", x, y)
            b.onClick = def.onClick; b:Show()
            x = x + b:GetWidth() + 6
        end
        y = y - 22
    end
    for i = #c.buttonDefs + 1, #c.buttons do c.buttons[i]:Hide() end

    local height = -y + 12
    c:SetHeight(height)
    return height
end

-- =============================================================
-- THE PAGE
-- =============================================================
local view, child, cards = nil, nil, {}

local function UpdateHeader()
    local name = UnitName("player") or ""
    local _, class = UnitClass("player")
    local cc = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    view.Name:SetText(name)
    if cc then view.Name:SetTextColor(cc.r, cc.g, cc.b) end
    local className = UnitClass("player") or ""
    view.Sub:SetText(string.format(TOOLTIP_UNIT_LEVEL_CLASS or "Level %s %s", tostring(UnitLevel("player") or ""), className))
    local score = MSC.GetWornScore and MSC.GetWornScore()
    -- 3.12.0: the score counts up to its new value, from 0 each time the page opens (OnShow below)
    if score and view.ShownScore ~= score then
        view.CountFrom = view.CountShown or 0
        view.ShownScore, view.CountTime = score, 0
        view.Banner:SetScript("OnUpdate", function(self, dt)
            view.CountTime = view.CountTime + dt
            -- 1.6 s, easing out gently (a steep ease-out over 0.7 s was over before you noticed it)
            local t = math.min(1, view.CountTime / 1.6)
            local eased = 1 - (1 - t) ^ 2
            view.CountShown = view.CountFrom + (view.ShownScore - view.CountFrom) * eased
            view.Score:SetText(string.format("%.1f", view.CountShown))
            if t >= 1 then self:SetScript("OnUpdate", nil) end
        end)
    elseif not score then
        view.Score:SetText(""); view.ShownScore, view.CountShown = nil, nil
    end
    view.ScoreLabel:SetShown(score ~= nil)
    if view.Portrait and SetPortraitTexture then SetPortraitTexture(view.Portrait, "player") end
    -- the same list as the Your Gear card (wearable now: level reached, weapon skill trained), so the two agree
    local list = MSC.ListBagUpgrades and MSC.ListBagUpgrades()
    local n = list and #list
    if n and n > 0 then
        view.Upgrades:SetText(UPGRADE_ICON .. " " .. string.format(n == 1 and L["%d upgrade in your bags"] or L["%d upgrades in your bags"], n)); view.Upgrades:Show()
        if view.Pulse and not view.Pulse:IsPlaying() then view.Pulse:Play() end -- 3.12.0: a gentle pulse while there are some
    else
        view.Upgrades:Hide()
        if view.Pulse then view.Pulse:Stop() end
    end
end

local function Render()
    if not (view and view:IsShown()) then return end
    UpdateHeader()
    local colH = { 0, 0 }
    local used, wide = {}, {}
    for _, block in ipairs(MSC.HomeBlocks) do
        local c = cards[block.key]
        if not c then c = NewCard(child); cards[block.key] = c end
        -- wide = true (3.12.0): the card spans both columns, below them (What's New)
        if block.wide then c.cardW = COL_W * 2 + GAP else c.cardW = COL_W end
        c.innerW = c.cardW - 24; c:SetWidth(c.cardW)
        wipe(c.items); wipe(c.buttonDefs); c.iconTex = nil
        local ok, show = pcall(block.update, c)
        if ok and show ~= false and (#c.items > 0 or #c.buttonDefs > 0) then
            local h = LayoutCard(c, block)
            c:ClearAllPoints()
            if block.wide then
                wide[#wide + 1] = { c = c, h = h }
            else
                local col = (colH[1] <= colH[2]) and 1 or 2
                c:SetPoint("TOPLEFT", child, "TOPLEFT", PAD + (col - 1) * (COL_W + GAP), -colH[col])
                colH[col] = colH[col] + h + GAP
            end
            c:Show()
            used[block.key] = true
        end
    end
    local y = math.max(colH[1], colH[2])
    for _, w in ipairs(wide) do
        w.c:SetPoint("TOPLEFT", child, "TOPLEFT", PAD, -y)
        w.c.homeTop = y
        y = y + w.h + GAP
    end
    for key, c in pairs(cards) do if not used[key] then c:Hide(); c.homeTop = nil end end
    child:SetHeight(math.max(y, 1))
end
MSC.UpdateHomeView = Render

-- 3.12.0: opens the window on Home and scrolls to a card (What's New)
function MSC.ShowHomeCard(key)
    if MSC.OpenMainWindow then MSC.OpenMainWindow(VIEW_KEY) end
    if not (view and view:IsShown()) then return end
    Render()
    local c = cards[key]
    if not (c and c:IsShown() and c.homeTop and view.Scroll) then return end
    local function Go()
        local range = view.Scroll:GetVerticalScrollRange() or 0
        view.Scroll:SetVerticalScroll(math.max(0, math.min(range, c.homeTop)))
    end
    Go()
    if C_Timer and C_Timer.After then C_Timer.After(0, Go) end -- the scroll range settles a frame later
end

local function InitView(parent)
    local f = CreateFrame("Frame", nil, parent); f:SetAllPoints(); f:Hide()
    view = f

    -- Header (3.12.0: a banner): your portrait in a class-colour ring, your class art bright on the right fading
    -- into the dark, your name in your class colour, level and class, and the total score of what you wear
    local _, class = UnitClass("player")
    local cc = (class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]) or { r = 1, g = 0.82, b = 0 }
    local banner = CreateFrame("Frame", nil, f); banner:SetPoint("TOPLEFT", 0, 0); banner:SetPoint("TOPRIGHT", 0, 0); banner:SetHeight(HEADER_H)
    banner:SetClipsChildren(true)
    f.Banner = banner
    local tint = banner:CreateTexture(nil, "BACKGROUND", nil, 0); tint:SetAllPoints(); tint:SetColorTexture(1, 1, 1, 1)
    if not (tint.SetGradient and CreateColor and pcall(tint.SetGradient, tint, "HORIZONTAL", CreateColor(cc.r, cc.g, cc.b, 0.16), CreateColor(cc.r, cc.g, cc.b, 0.02))) then
        tint:SetColorTexture(cc.r, cc.g, cc.b, 0.06)
    end
    if class then
        -- The art in two halves that fade in from the left and out towards the score, so it never has a hard edge
        -- and stays behind the middle of the banner
        local file = "Interface\\AddOns\\SharpiesGearJudge\\Textures\\" .. class:sub(1, 1):upper() .. class:sub(2):lower() .. ".tga"
        local ART, PEAK = 320, 0.38
        for half = 1, 2 do
            local art = banner:CreateTexture(nil, "BACKGROUND", nil, 1)
            art:SetTexture(file); art:SetSize(ART / 2, ART)
            art:SetTexCoord((half - 1) * 0.5, half * 0.5, 0, 1)
            art:SetPoint(half == 1 and "RIGHT" or "LEFT", banner, "CENTER", 150, 0)
            local from, to = (half == 1) and 0 or PEAK, (half == 1) and PEAK or 0
            if not (art.SetGradient and CreateColor and pcall(art.SetGradient, art, "HORIZONTAL", CreateColor(1, 1, 1, from), CreateColor(1, 1, 1, to))) then
                art:SetAlpha(0.2)
            end
        end
    end
    local edge = banner:CreateTexture(nil, "BORDER"); edge:SetHeight(2); edge:SetPoint("BOTTOMLEFT"); edge:SetPoint("BOTTOMRIGHT")
    edge:SetColorTexture(1, 1, 1, 1)
    if not (edge.SetGradient and CreateColor and pcall(edge.SetGradient, edge, "HORIZONTAL", CreateColor(cc.r, cc.g, cc.b, 0.9), CreateColor(cc.r, cc.g, cc.b, 0))) then
        edge:SetColorTexture(cc.r, cc.g, cc.b, 0.5)
    end

    -- Portrait: a round face with a class-colour ring
    local ring = banner:CreateTexture(nil, "ARTWORK", nil, 1); ring:SetSize(62, 62); ring:SetPoint("LEFT", PAD, 0)
    ring:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask"); ring:SetVertexColor(cc.r, cc.g, cc.b, 1)
    f.Portrait = banner:CreateTexture(nil, "ARTWORK", nil, 2); f.Portrait:SetSize(56, 56); f.Portrait:SetPoint("CENTER", ring, "CENTER", 0, 0)
    -- crop the portrait's edge (the game's render can leave a dark crescent there) and keep it round
    f.Portrait:SetTexCoord(0.1, 0.9, 0.1, 0.9)
    if banner.CreateMaskTexture and f.Portrait.AddMaskTexture then
        local mask = banner:CreateMaskTexture()
        mask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(f.Portrait)
        f.Portrait:AddMaskTexture(mask)
    end

    f.Name = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    f.Name:SetPoint("TOPLEFT", ring, "TOPRIGHT", 12, -8)
    f.Sub = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.Sub:SetPoint("TOPLEFT", f.Name, "BOTTOMLEFT", 0, -4)
    local m = C("Muted"); f.Sub:SetTextColor(m[1], m[2], m[3])
    f.Upgrades = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.Upgrades:SetPoint("TOPLEFT", f.Sub, "BOTTOMLEFT", 0, -4); f.Upgrades:SetTextColor(GREEN[1], GREEN[2], GREEN[3])
    f.Pulse = f.Upgrades:CreateAnimationGroup(); f.Pulse:SetLooping("BOUNCE")
    local dim = f.Pulse:CreateAnimation("Alpha"); dim:SetFromAlpha(1); dim:SetToAlpha(0.45); dim:SetDuration(0.9); dim:SetSmoothing("IN_OUT")
    f.Score = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    f.Score:SetPoint("RIGHT", -PAD - SCROLLBAR_W + 12, 8)
    local v = C("Value"); f.Score:SetTextColor(v[1], v[2], v[3])
    f.ScoreLabel = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.ScoreLabel:SetPoint("TOPRIGHT", f.Score, "BOTTOMRIGHT", 0, -4)
    f.ScoreLabel:SetText(L["Total Score"]); f.ScoreLabel:SetTextColor(m[1], m[2], m[3])

    local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
    f.Scroll = scroll
    scroll:SetPoint("TOPLEFT", 0, -HEADER_H - 10)
    scroll:SetPoint("BOTTOMRIGHT", -SCROLLBAR_W, 6)
    child = CreateFrame("Frame", nil, scroll)
    child:SetSize(830 - SCROLLBAR_W, 1)
    scroll:SetScrollChild(child)

    f:SetScript("OnShow", function()
        if f.Banner then f.ShownScore, f.CountShown = nil, nil end -- count up again from 0
        Render()
    end)
    local since = 0
    f:SetScript("OnUpdate", function(_, dt)
        since = since + dt
        if since >= REFRESH_SECONDS then since = 0; Render() end
    end)
    MSC[VIEW_KEY] = f
end

if MSC.RegisterPluginTab then
    MSC.RegisterPluginTab(L["Home"], "Interface\\Icons\\INV_Misc_Book_11", InitView, VIEW_KEY, "UpdateHomeView")
end

-- =============================================================
-- THE CORE'S CARDS
-- =============================================================
local function AddOnLoaded(name)
    if C_AddOns and C_AddOns.IsAddOnLoaded then return C_AddOns.IsAddOnLoaded(name) and true or false end
    return IsAddOnLoaded and IsAddOnLoaded(name) and true or false
end
local GetMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata

-- Your Gear: profile, total score and the biggest upgrades in your bags, with Equip Best Upgrade
MSC.AddHomeBlock({ key = "gear", title = L["Your Gear"], color = "Gold", order = 10, icon = "Interface\\Icons\\INV_Chest_Plate06", update = function(card)
    local score, key = MSC.GetWornScore()
    if not score then return false end
    card:Line(L["Profile"], (MSC.ProfileName and MSC.ProfileName(key)) or key or "")
    card:Line(L["Total Score"], string.format("%.1f", score))
    -- 3.12.0: missing enchants (the My Gear tab flashes their slots)
    local missing = MSC.CountMissingEnchants and MSC.CountMissingEnchants() or 0
    if missing > 0 then card:Text(string.format(missing == 1 and L["%d missing enchant"] or L["%d missing enchants"], missing), ORANGE) end
    local list = MSC.ListBagUpgrades and MSC.ListBagUpgrades()
    if list and #list == 0 then
        card:Text(L["No upgrades in your bags"], MUTED)
    elseif list then
        card:Text(string.format(#list == 1 and L["%d upgrade in your bags"] or L["%d upgrades in your bags"], #list), GREEN)
        for i = 1, math.min(4, #list) do
            local e = list[i]
            card:Line(e.link, e.pct and string.format("+%.1f", e.gain) or L["(empty slot)"], GREEN, e.link)
        end
        card:Button(L["Equip Best Upgrade"], function() MSC.EquipBestUpgrade() end)
    end
    card:Button(L["Details"], function() if MSC.OpenMainWindow then MSC.OpenMainWindow("ViewReceipt") end end) -- the My Gear tab
    return true
end })

-- Sharpie's Leveling Guide (WoW Forever): where you are in the chapter and the time left, from its read-only API
MSC.AddHomeBlock({ key = "guide", title = "Sharpie's Leveling Guide", color = "Teal", order = 60, icon = "Interface\\Icons\\INV_Misc_Book_09", update = function(card)
    local API = _G.SharpiesLevelingGuideAPI
    if not (API and API.IsReady and API.IsReady()) then return false end
    local p = API.GetChapterProgress and API.GetChapterProgress()
    if not p then return false end
    card:Line(L["Chapter"], p.name or "")
    if card.Bar then
        card:Bar(L["Step"], p.step or 0, p.steps or 0, string.format(L["%d of %d"], p.step or 0, p.steps or 0))
    else
        card:Line(L["Step"], string.format(L["%d of %d"], p.step or 0, p.steps or 0))
    end
    if p.secondsPerStep and (p.stepsLeft or 0) > 0 and SecondsToTime then
        card:Line(L["Time left"], SecondsToTime(p.secondsPerStep * p.stepsLeft, true))
    end
    local goal = API.GetXPGoal and API.GetXPGoal()
    if goal and goal.text then card:Line(L["Next goal"], goal.text) end
    if SlashCmdList and SlashCmdList.SHARPIESLEVELINGGUIDE then
        card:Button(L["Show or hide the guide"], function() SlashCmdList.SHARPIESLEVELINGGUIDE("") end)
        card:Button(L["Settings"], function() SlashCmdList.SHARPIESLEVELINGGUIDE("options") end) -- its options window
    end
    return true
end })

-- Sharpie's Loot Tracker: this session's time, value and gold per hour, from its read-only API
local function Money(copper)
    copper = math.floor(copper or 0)
    local text = GetCoinTextureString and GetCoinTextureString(math.abs(copper)) or tostring(math.abs(copper))
    return (copper < 0) and ("-" .. text) or text
end
MSC.AddHomeBlock({ key = "loot", title = "Sharpie's Loot Tracker", color = "Red", order = 70, icon = "Interface\\Icons\\INV_Misc_Bag_10", update = function(card)
    local API = _G.SharpiesLootTrackerAPI
    if not (API and API.GetSession) then return false end
    local s = API.GetSession()
    if not s or (s.seconds or 0) <= 0 then
        card:Text(L["No loot tracked yet."], MUTED)
    else
        card:Line(L["Session"], SecondsToTime and SecondsToTime(s.seconds, true) or tostring(math.floor(s.seconds)))
        card:Line(L["Value"], Money(s.net))
        if s.perHour then card:Line(L["Per hour"], Money(s.perHour)) end
        if s.bestLink then card:Line(L["Best drop"], s.bestLink, nil, s.bestLink) end
    end
    if API.Toggle then card:Button(L["Open Loot Tracker"], API.Toggle) end
    -- Its settings are /slt commands (and the Prices button in its window): this lists them in chat
    if SlashCmdList and SlashCmdList.SHARPIESLOOTTRACKER then
        card:Button(L["Settings"], function() SlashCmdList.SHARPIESLOOTTRACKER("help") end)
    end
    return true
end })

-- What's New (3.12.0): replaces the popup; the current release's notes and the Discord invite, full width at the bottom
local newsBlock = { key = "news", title = L["What's new"], color = "Gold", order = 100, wide = true, icon = "Interface\\Icons\\INV_Misc_Note_01" }
newsBlock.update = function(card)
    local lines, version = nil, nil
    if MSC.GetWhatsNewLines then lines, version = MSC.GetWhatsNewLines() end
    if not lines then return false end
    newsBlock.title = (version and version ~= "") and (L["What's new"] .. "  ·  v" .. version) or L["What's new"]
    local gold = MSC.Theme.Section.Gold
    for _, text in ipairs(lines) do
        if type(text) == "table" then
            card:Text(" "); card:Text(text.header, gold)   -- an older release
        else
            card:Text("|cffffd100-|r  " .. text)
        end
    end
    card:Text(" ")
    card:Text(L["Join the Sharpie's Gear Judge Discord to request features, report bugs, and tell us when a stat weight feels off for your spec. Click the link and press Ctrl+C to copy it."], MUTED)
    if MSC.DiscordURL then card:Link(MSC.DiscordURL) end
    return true
end
MSC.AddHomeBlock(newsBlock)

-- Sharpie's Addons: every addon in the suite, with its version or "Not installed"
local SUITE = {
    { "SharpiesGearJudge", "Gear Judge" },
    { "SharpiesGearJudge_Roadmap", "Roadmap" },
    { "SharpiesGearJudge_Talents", "Talents", forever = true },
    { "SharpiesGearJudge_Laboratory", "The Lab" },
    { "SharpiesGearJudge_Roster", "Roster" },
    { "SharpiesGearJudge_XP", "XP Bar" },
    { "SharpiesLevelingGuide", "Leveling Guide", forever = true },
    { "SharpiesGPS", "GPS & Maps", forever = true },
    { "SharpiesLootTracker", "Loot Tracker" },
}
MSC.AddHomeBlock({ key = "suite", title = L["Sharpie's Addons"], color = "Blue", order = 90, icon = "Interface\\Icons\\INV_Misc_Gear_01", update = function(card)
    local missing = false
    for _, a in ipairs(SUITE) do
        if not a.forever or MSC.IsForever then
            if AddOnLoaded(a[1]) then
                local v = GetMetadata and GetMetadata(a[1], "Version") or ""
                v = tostring(v or ""):gsub("%-%a+$", "")
                card:Line(a[2], (v ~= "") and ("v" .. v) or "")
            else
                card:Line(a[2], L["Not installed"], MUTED)
                missing = true
            end
        end
    end
    if missing then card:Text(L["Get the others free on CurseForge."], MUTED) end
    return true
end })
