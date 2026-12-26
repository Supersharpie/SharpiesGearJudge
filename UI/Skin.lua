local addonName, MSC = ...

-- =============================================================
-- FLAT CONTROLS (3.12.0)
-- =============================================================
-- The game's stock buttons, checkboxes, dropdown boxes and scrollbars restyled in place to match the flat
-- theme: dark fill, 1px edge, the accent colour on hover and for ticks, arrows and scroll thumbs. A control
-- keeps its template, scripts and size; only its art is swapped, so no page has to rebuild anything.
--
-- MSC.Skin.Tree(frame) restyles every stock control under a frame. The main window runs it on the open tab
-- (after a tab opens and after a click in the window), so plugin tabs get the look without any code of
-- their own. A control with .sgjNoSkin = true is left alone (and so is everything under such a frame).
-- Settings > Classic Blizzard Buttons (SGJ_Settings.ClassicWidgets) turns all of it off.

MSC.Skin = MSC.Skin or {}
local S = MSC.Skin

local WHITE = "Interface\\Buttons\\WHITE8X8"
local ARROW = "Interface\\ChatFrame\\ChatFrameExpandArrow"
local TICK = "Interface\\Buttons\\UI-CheckBox-Check"
local EDGE_IDLE = { 1, 1, 1, 0.18 }
local EDGE_OFF = { 1, 1, 1, 0.07 }

function S.Enabled()
    return not (SGJ_Settings and SGJ_Settings.ClassicWidgets)
end

local function Accent()
    local a = MSC.Theme and MSC.Theme.Accent
    if a then return a[1], a[2], a[3] end
    return 1, 0.82, 0
end

local function PanelColor()
    local p = MSC.Theme and MSC.Theme.Panel
    if p then return p[1], p[2], p[3] end
    return 0.10, 0.10, 0.12
end

local function IsTexture(o)
    return type(o) == "table" and o.GetObjectType and o:GetObjectType() == "Texture"
end

local function Fade(tex)
    if tex and tex.SetAlpha then tex:SetAlpha(0) end
end

-- A flat fill with a 1px edge drawn on `owner`, inset from its corners. Returns a box with SetEdge(r, g, b, a)
-- and SetFill(r, g, b, a).
local function FlatBox(owner, left, top, right, bottom)
    local box = {}
    local fill = owner:CreateTexture(nil, "BACKGROUND", nil, 1)
    fill:SetPoint("TOPLEFT", left or 0, -(top or 0)); fill:SetPoint("BOTTOMRIGHT", -(right or 0), bottom or 0)
    local r, g, b = PanelColor()
    fill:SetColorTexture(r, g, b, 0.9)
    box.fill = fill
    box.edges = {}
    local function Line(p1, p2, horizontal)
        local t = owner:CreateTexture(nil, "BORDER", nil, 1)
        t:SetPoint(p1, fill, p1, 0, 0); t:SetPoint(p2, fill, p2, 0, 0)
        if horizontal then t:SetHeight(1) else t:SetWidth(1) end
        t:SetColorTexture(1, 1, 1, 1)
        box.edges[#box.edges + 1] = t
    end
    Line("TOPLEFT", "TOPRIGHT", true); Line("BOTTOMLEFT", "BOTTOMRIGHT", true)
    Line("TOPLEFT", "BOTTOMLEFT", false); Line("TOPRIGHT", "BOTTOMRIGHT", false)
    function box:SetEdge(er, eg, eb, ea)
        for _, t in ipairs(self.edges) do t:SetVertexColor(er, eg, eb, ea or 1) end
    end
    function box:SetFill(fr, fg, fb, fa)
        self.fill:SetColorTexture(fr, fg, fb, fa or 0.9)
    end
    box:SetEdge(unpack(EDGE_IDLE))
    return box
end

-- -------------------------------------------------------------
-- Buttons (UIPanelButtonTemplate)
-- -------------------------------------------------------------
-- primary: the page's main action keeps an accent edge.
function S.Button(b, primary)
    if not b or b.sgjSkinned or b.sgjNoSkin then return end
    b.sgjSkinned = true
    Fade(b.Left); Fade(b.Middle); Fade(b.Right)
    Fade(b:GetNormalTexture()); Fade(b:GetPushedTexture()); Fade(b:GetDisabledTexture())

    local box = FlatBox(b)
    b.sgjBox = box
    local pr, pg, pb = PanelColor()

    -- The highlight stays a real highlight texture, so LockHighlight (a lit "on" button) keeps working.
    b:SetHighlightTexture(WHITE, "ADD")
    local hl = b:GetHighlightTexture()
    if hl then
        local r, g, bl = Accent()
        hl:ClearAllPoints(); hl:SetPoint("TOPLEFT", 1, -1); hl:SetPoint("BOTTOMRIGHT", -1, 1)
        hl:SetVertexColor(r, g, bl, 0.16)
    end

    -- White text instead of the template's gold, at the size the page gave the button
    local fs = b:GetFontString()
    local small = false
    if fs then
        local _, h = fs:GetFont()
        small = (h or 12) < 11.5
    end
    local normal = small and GameFontHighlightSmall or GameFontHighlight
    local off = small and GameFontDisableSmall or GameFontDisable
    if normal then b:SetNormalFontObject(normal); b:SetHighlightFontObject(normal) end
    if off then b:SetDisabledFontObject(off) end

    local function Paint(self, over)
        if not self:IsEnabled() then
            box:SetEdge(unpack(EDGE_OFF))
        elseif over or primary then
            local r, g, bl = Accent()
            box:SetEdge(r, g, bl, over and 0.85 or 0.6)
        else
            box:SetEdge(unpack(EDGE_IDLE))
        end
    end
    b:HookScript("OnEnter", function(self) Paint(self, true) end)
    b:HookScript("OnLeave", function(self) Paint(self, false) end)
    b:HookScript("OnEnable", function(self) Paint(self, self:IsMouseOver()) end)
    b:HookScript("OnDisable", function(self) Paint(self, false) end)
    b:HookScript("OnMouseDown", function(self) if self:IsEnabled() then box:SetFill(pr * 0.5, pg * 0.5, pb * 0.5, 0.95) end end)
    b:HookScript("OnMouseUp", function() box:SetFill(pr, pg, pb, 0.9) end)
    b:HookScript("OnHide", function() box:SetFill(pr, pg, pb, 0.9) end)
    Paint(b, false)
end

-- -------------------------------------------------------------
-- Scrollbars (UIPanelScrollFrameTemplate)
-- -------------------------------------------------------------
-- A slim track with an accent thumb, no arrow buttons; hidden while there is nothing to scroll.
function S.ScrollBar(sf)
    if not sf or sf.sgjNoSkin then return end
    local name = sf.GetName and sf:GetName()
    local bar = sf.ScrollBar or (name and _G[name .. "ScrollBar"])
    if not bar or bar.sgjSkinned or bar.sgjNoSkin or not bar.GetThumbTexture then return end
    bar.sgjSkinned = true
    local barName = bar:GetName()

    local thumb = bar.ThumbTexture or bar:GetThumbTexture()
    for _, region in ipairs({ bar:GetRegions() }) do
        if region ~= thumb and IsTexture(region) then region:SetAlpha(0) end
    end
    for _, key in ipairs({ "ScrollUpButton", "ScrollDownButton" }) do
        local btn = bar[key] or (barName and _G[barName .. key])
        if btn then btn:SetAlpha(0); btn:EnableMouse(false) end
    end

    local track = bar:CreateTexture(nil, "BACKGROUND")
    track:SetPoint("TOP", 0, 0); track:SetPoint("BOTTOM", 0, 0); track:SetWidth(6)
    track:SetColorTexture(1, 1, 1, 0.10)

    if thumb then
        local r, g, b = Accent()
        thumb:SetTexture(WHITE); thumb:SetTexCoord(0, 1, 0, 1)
        thumb:SetVertexColor(r, g, b, 0.75); thumb:SetSize(6, 48)
        bar:HookScript("OnEnter", function() thumb:SetVertexColor(r, g, b, 1) end)
        bar:HookScript("OnLeave", function() thumb:SetVertexColor(r, g, b, 0.75) end)
    end

    local function Sync()
        local range = sf.GetVerticalScrollRange and sf:GetVerticalScrollRange() or 0
        bar:SetAlpha((range or 0) > 0.5 and 1 or 0)
    end
    sf:HookScript("OnScrollRangeChanged", Sync)
    sf:HookScript("OnShow", Sync)
    Sync()
    if C_Timer and C_Timer.After then C_Timer.After(0, Sync) end -- the range is often only known a frame later
end

-- -------------------------------------------------------------
-- Checkboxes (UICheckButtonTemplate, ChatConfigCheckButtonTemplate ...)
-- -------------------------------------------------------------
function S.Check(cb)
    if not cb or cb.sgjSkinned or cb.sgjNoSkin then return end
    cb.sgjSkinned = true
    local size = math.min(cb:GetWidth() or 0, cb:GetHeight() or 0)
    if size <= 0 then size = 24 end
    local inset = math.floor(size * 0.2 + 0.5)

    Fade(cb:GetNormalTexture()); Fade(cb:GetPushedTexture()); Fade(cb:GetDisabledTexture())
    local box = FlatBox(cb, inset, inset, inset, inset)
    cb.sgjBox = box

    cb:SetHighlightTexture(WHITE, "ADD")
    local hl = cb:GetHighlightTexture()
    if hl then
        hl:ClearAllPoints(); hl:SetPoint("TOPLEFT", inset + 1, -(inset + 1)); hl:SetPoint("BOTTOMRIGHT", -(inset + 1), inset + 1)
        hl:SetVertexColor(1, 1, 1, 0.10)
    end

    local r, g, b = Accent()
    local function Tick(tex, tr, tg, tb)
        if not tex then return end
        tex:SetTexture(TICK); tex:SetTexCoord(0, 1, 0, 1)
        tex:ClearAllPoints(); tex:SetAllPoints(cb)
        tex:SetDesaturated(true); tex:SetVertexColor(tr, tg, tb, 1)
    end
    Tick(cb:GetCheckedTexture(), r, g, b)
    if cb.GetDisabledCheckedTexture then Tick(cb:GetDisabledCheckedTexture(), 0.5, 0.5, 0.5) end

    cb:HookScript("OnEnter", function(self) if self:IsEnabled() then box:SetEdge(r, g, b, 0.85) end end)
    cb:HookScript("OnLeave", function() box:SetEdge(unpack(EDGE_IDLE)) end)
end

-- -------------------------------------------------------------
-- Dropdown boxes (UIDropDownMenuTemplate)
-- -------------------------------------------------------------
-- Only the closed box; the list that opens is the game's shared menu and stays as it is.
function S.Dropdown(dd)
    if not dd or dd.sgjSkinned or dd.sgjNoSkin then return end
    dd.sgjSkinned = true
    local name = dd:GetName()
    local function Part(key) return dd[key] or (name and _G[name .. key]) end
    Fade(Part("Left")); Fade(Part("Middle")); Fade(Part("Right"))

    local box = FlatBox(dd, 16, 3, 16, 5)
    dd.sgjBox = box
    local r, g, b = Accent()

    local btn = Part("Button")
    if btn then
        Fade(btn:GetNormalTexture()); Fade(btn:GetPushedTexture()); Fade(btn:GetDisabledTexture()); Fade(btn:GetHighlightTexture())
        local arrow = btn:CreateTexture(nil, "OVERLAY")
        arrow:SetSize(14, 14); arrow:SetPoint("CENTER", 0, -1)
        arrow:SetTexture(ARROW); arrow:SetRotation(-math.pi / 2)
        arrow:SetDesaturated(true); arrow:SetVertexColor(r, g, b, 1)
        btn.sgjSkinned = true

        -- The whole box opens the menu, not just the arrow.
        local hit = CreateFrame("Button", nil, dd)
        hit:SetPoint("TOPLEFT", 16, -3); hit:SetPoint("BOTTOMRIGHT", btn, "BOTTOMLEFT", 0, 0)
        hit:SetFrameLevel(btn:GetFrameLevel())
        hit.sgjSkinned = true
        hit:SetScript("OnClick", function() if btn:IsEnabled() then btn:Click() end end)
        local function Over() if btn:IsEnabled() then box:SetEdge(r, g, b, 0.85) end end
        local function Out() box:SetEdge(unpack(EDGE_IDLE)) end
        hit:SetScript("OnEnter", function(self)
            Over()
            local onEnter = dd:GetScript("OnEnter"); if onEnter then onEnter(dd) end
        end)
        hit:SetScript("OnLeave", function(self)
            Out()
            local onLeave = dd:GetScript("OnLeave"); if onLeave then onLeave(dd) end
        end)
        btn:HookScript("OnEnter", Over); btn:HookScript("OnLeave", Out)
    end
end

-- -------------------------------------------------------------
-- Finding the stock controls under a frame
-- -------------------------------------------------------------
local function IsPanelButton(f)
    return IsTexture(f.Left) and IsTexture(f.Middle) and IsTexture(f.Right)
end

local function IsDropdown(f)
    local name = f:GetName()
    local btn = f.Button or (name and _G[name .. "Button"])
    local left = f.Left or (name and _G[name .. "Left"])
    local text = f.Text or (name and _G[name .. "Text"])
    return IsTexture(left) and text ~= nil and type(btn) == "table" and btn.GetObjectType and btn:GetObjectType() == "Button"
end

-- A tick box, not an item slot or a custom toggle: its checked art is the game's tick.
local function IsTickBox(f)
    local ct = f.GetCheckedTexture and f:GetCheckedTexture()
    if not ct or not f:GetNormalTexture() then return false end
    local atlas = ct.GetAtlas and ct:GetAtlas()
    if type(atlas) == "string" and atlas:lower():find("check", 1, true) then return true end
    local tex = ct:GetTexture()
    if tex == 130751 then return true end -- Interface\Buttons\UI-CheckBox-Check
    return type(tex) == "string" and tex:lower():find("check", 1, true) ~= nil
end

local function Walk(frame, depth)
    if depth > 12 then return end
    local kids = { frame:GetChildren() }
    for i = 1, #kids do
        local c = kids[i]
        if not c.sgjNoSkin and not (c.IsForbidden and c:IsForbidden()) then
            local kind = c:GetObjectType()
            if kind == "CheckButton" then
                if not c.sgjSkinned and IsTickBox(c) then S.Check(c) end
            elseif kind == "Button" then
                if c.sgjSkinned then
                    -- done
                elseif IsPanelButton(c) then
                    S.Button(c)
                else
                    Walk(c, depth + 1)
                end
            elseif kind == "ScrollFrame" then
                S.ScrollBar(c)
                Walk(c, depth + 1)
            elseif kind == "Slider" or kind == "EditBox" or kind == "PlayerModel" or kind == "DressUpModel" or kind == "StatusBar" then
                -- nothing to restyle inside these
            elseif kind == "Frame" and not c.sgjSkinned and IsDropdown(c) then
                -- a menu holder with no place on screen is not a visible box
                if c:GetNumPoints() > 0 then S.Dropdown(c) end
            elseif not (kind == "Frame" and c.sgjSkinned) then
                Walk(c, depth + 1)
            end
        end
    end
end

function S.Tree(frame)
    if not frame or not S.Enabled() then return end
    local ok, err = pcall(Walk, frame, 0)
    if not ok and not S.warned then
        S.warned = true
        if geterrorhandler then geterrorhandler()(err) end
    end
end

-- The open tab, now and again shortly after (rows and panels a page builds a moment later).
local pending = false
function S.QueueTab(delay)
    if pending or not S.Enabled() then return end
    pending = true
    C_Timer.After(delay or 0.1, function()
        pending = false
        local f = MSC.MainFrame
        if not (f and f:IsShown()) then return end
        local tab = MSC.RegisteredTabs and MSC.RegisteredTabs[MSC.ActiveTab or 0]
        local view = tab and MSC[tab.view]
        if view then S.Tree(view) end
    end)
end

function S.SkinOpenTab()
    if not S.Enabled() then return end
    local tab = MSC.RegisteredTabs and MSC.RegisteredTabs[MSC.ActiveTab or 0]
    local view = tab and MSC[tab.view]
    if view then S.Tree(view) end
    S.QueueTab(0.3)
    C_Timer.After(1.2, function() S.QueueTab(0.1) end)
end

-- A click in the window can build new controls (a sub-tab, a details panel): look again after it.
local watcher = CreateFrame("Frame")
watcher:SetScript("OnEvent", function()
    local f = MSC.MainFrame
    if f and f:IsShown() and f:IsMouseOver() then S.QueueTab(0.1) end
end)
pcall(watcher.RegisterEvent, watcher, "GLOBAL_MOUSE_UP")
