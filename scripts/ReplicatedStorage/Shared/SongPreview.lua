-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local script_Parent = script.Parent;
local AssetAudio = require(script_Parent.AssetAudio);
local MusicConfig = require(script_Parent.MusicConfig);
local TileConfig = require(script_Parent.TileConfig);
local u1 = {
    MAX_SECONDS = 30
};
local Width = TileConfig.World.Width;
local Height = TileConfig.World.Height;
local BAND_ROWS = MusicConfig.BAND_ROWS;
local u2 = {};
local u3 = {};

local function rackNotes(p4: string) -- Line: 37
    -- upvalues: u3 (copy), MusicConfig (copy)
    local v5 = u3[p4];

    if v5 then
        return v5;
    end;

    local v6 = MusicConfig.ParseNotesString(p4);
    u3[p4] = v6;

    return v6;
end;

local function poolFor(p7) -- Line: 45
    -- upvalues: MusicConfig (copy), u2 (copy), AssetAudio (copy), SoundService (copy)
    local v8 = MusicConfig.FileName(p7);
    local v9 = u2[v8];

    if v9 then
        return v9, false;
    end;

    local v10, v11 = AssetAudio.Note(p7.family, p7.note);

    if not v10 then
        return nil, false;
    end;

    local v12 = {
        nextVoice = 1,
        sounds = {}
    };

    for i = 1, 6 do
        local Sound = Instance.new("Sound");
        Sound.Name = "Preview_" .. v8;
        Sound.SoundId = v10;
        Sound.PlaybackSpeed = 2 ^ ((p7.note - v11) / 12);
        Sound:SetAttribute("ScreenMusic", true);
        Sound.Parent = SoundService;
        v12.sounds[i] = Sound;
        local _ = i;
    end;

    u2[v8] = v12;

    return v12, true;
end;

local function warm(p13: table) -- Line: 65
    -- upvalues: poolFor (copy), ContentProvider (copy)
    local u14 = {};

    for _, v in ipairs(p13) do
        local v15, v16 = poolFor(v);

        if v15 and v16 then
            table.insert(u14, v15.sounds[1]);
        end;
    end;

    if #u14 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 72
        -- upvalues: ContentProvider (ref), u14 (copy)
        pcall(function() -- Line: 72
            -- upvalues: ContentProvider (ref), u14 (ref)
            ContentProvider:PreloadAsync(u14);
        end);
    end);
end;

local function playNote(p17: any, p18: number) -- Line: 75
    -- upvalues: poolFor (copy)
    if p18 <= 0 then
        return;
    end;

    local v19 = poolFor(p17);

    if not v19 then
        return;
    end;

    local v20 = v19.sounds[v19.nextVoice];
    v19.nextVoice = v19.nextVoice % #v19.sounds + 1;

    if v20.IsPlaying then
        v20:Stop();
    end;

    v20.Volume = math.min(p18 * 0.6, 10);
    v20.TimePosition = 0;
    v20:Play();
end;

local u21 = nil;
local u22 = nil;
local u23 = nil;

function u1.Stop() -- Line: 92
    -- upvalues: u21 (ref), u2 (copy), Players (copy), u23 (ref), u22 (ref)
    local v24 = u21;

    if not v24 then
        return;
    end;

    u21 = nil;
    v24:Disconnect();

    for _, v in pairs(u2) do
        for _, v2 in ipairs(v.sounds) do
            v2:Stop();
        end;
    end;

    local v25 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v25 then
        v25:SetAttribute("ScreenMusic", u23);
    end;

    local v26 = u22;
    u22 = nil;

    if v26 then
        task.spawn(v26);
    end;
end;

function u1.IsPlaying() -- Line: 107
    -- upvalues: u21 (ref)
    return u21 ~= nil;
end;

function u1.Play(p27: table, p28: function?) -- Line: 112
    -- upvalues: u1 (copy), BAND_ROWS (copy), Width (copy), MusicConfig (copy), Height (copy), u3 (copy), warm (copy), playNote (copy), Players (copy), u23 (ref), u22 (ref), u21 (ref), RunService (copy)
    u1.Stop();
    local u29 = {};
    local u30 = {};
    local u31 = (1 / 0);
    local u32 = -1;

    local function consider(p33: number, p34: number) -- Line: 117
        -- upvalues: BAND_ROWS (ref), Width (ref), u31 (ref), u32 (ref)
        local v35 = p33 + (p34 - p34 % BAND_ROWS) * Width;
        local math_min_ret = math.min(u31, v35);
        local math_max_ret = math.max(u32, v35);
        u31 = math_min_ret;
        u32 = math_max_ret;
    end;

    local u36 = {};
    local u37 = {};

    local function note(p38) -- Line: 123
        -- upvalues: MusicConfig (ref), u37 (copy), u36 (copy)
        local v39 = MusicConfig.FileName(p38);

        if not u37[v39] then
            u37[v39] = true;
            table.insert(u36, p38);
        end;
    end;

    local v40 = p27.sheets or {};

    for i = 1, #v40 - 2, 3 do
        local v41 = v40[i];
        local v42 = v40[i + 1];
        local v43 = v40[i + 2];
        local v44;

        if typeof(v41) == "number" and (typeof(v42) == "number" and (typeof(v43) == "number" and (v41 >= 0 and (Width > v41 and (v42 >= 0 and (Height > v42 and MusicConfig.IsSheetMusic(v43))))))) then
            u29[v41 + v42 * Width] = v43;
            local v45 = v41 + (v42 - v42 % BAND_ROWS) * Width;
            u31 = math.min(u31, v45);
            u32 = math.max(u32, v45);
            local v46 = MusicConfig.NoteForTileY(v43, v42);

            if v46 then
                local v47 = MusicConfig.FileName(v46);

                if u37[v47] then
                    v44 = i;
                else
                    u37[v47] = true;
                    table.insert(u36, v46);
                    v44 = i;
                end;
            else
                v44 = i;
            end;
        else
            v44 = i;
        end;
    end;

    for _, v in ipairs(p27.racks or {}) do
        local v48 = v[1];
        local v49 = v[2];
        local v50 = v[3];
        local v51 = v[4];

        if typeof(v48) == "number" and (typeof(v49) == "number" and (typeof(v50) == "string" and (v48 >= 0 and (Width > v48 and (v49 >= 0 and Height > v49))))) then
            local Volume = MusicConfig.Volume;

            if typeof(v51) ~= "number" then
                v51 = MusicConfig.DEFAULT_VOLUME;
            end;

            local v52 = Volume(v51);

            if v52 > 0 then
                local v53 = u3[v50];

                if not v53 then
                    v53 = MusicConfig.ParseNotesString(v50);
                    u3[v50] = v53;
                end;

                u30[v48 + v49 * Width] = {
                    notes = v53,
                    volume = v52
                };
                local v54 = v48 + (v49 - v49 % BAND_ROWS) * Width;
                u31 = math.min(u31, v54);
                u32 = math.max(u32, v54);

                for _, v2 in ipairs(v53) do
                    local v55 = MusicConfig.FileName(v2);

                    if not u37[v55] then
                        u37[v55] = true;
                        table.insert(u36, v2);
                    end;
                end;
            end;
        end;
    end;

    if u32 < 0 then
        if p28 then
            task.spawn(p28);
        end;

        return;
    end;

    warm(u36);
    local u56 = u31;
    local u57 = u32;
    local u58 = MusicConfig.StepSeconds(p27.bpm);
    local u59 = {};
    local u60 = {};

    local function clearRepeats() -- Line: 161
        -- upvalues: BAND_ROWS (ref), u59 (copy), u60 (copy)
        for i = 0, BAND_ROWS - 1 do
            u59[i] = 0;
            u60[i] = 0;
            local _ = i;
        end;
    end;

    local u61 = u56;

    for i = 0, BAND_ROWS - 1 do
        u59[i] = 0;
        u60[i] = 0;
        local _ = i;
    end;

    local u62 = {};
    local u63 = {};

    local function queue(p64: any, p65: number) -- Line: 168
        -- upvalues: MusicConfig (ref), u62 (copy), u63 (copy)
        if p65 <= 0 then
            return;
        end;

        local math_min_ret = math.min(p65, 1);
        local v66 = MusicConfig.FileName(p64);
        local v67 = u62[v66];

        if v67 then
            v67.volume = v67.volume + math_min_ret;

            return;
        end;

        u62[v66] = {
            note = p64,
            volume = math_min_ret
        };
        table.insert(u63, v66);
    end;

    local function advance() -- Line: 178
        -- upvalues: u61 (ref), Width (ref), BAND_ROWS (ref), Height (ref), u30 (copy), queue (copy), u29 (copy), MusicConfig (ref), u59 (copy), u60 (copy), u63 (copy), playNote (ref), u62 (copy), u56 (copy), u57 (copy)
        local v68 = u61 % Width;
        local v69 = u61 // Width;
        local v70 = -1;

        for i = 0, BAND_ROWS - 1 do
            local v71 = v69 + i;

            if Height <= v71 then
                break;
            end;

            local v72 = v68 + v71 * Width;
            local v73 = u30[v72];
            local v74;

            if v73 then
                v74 = i;

                for _, v in ipairs(v73.notes) do
                    queue(v, v73.volume);
                end;
            else
                v74 = i;
            end;

            local v75 = u29[v72];

            if v75 then
                if v75 == MusicConfig.REPEAT_BEGIN then
                    u59[v74] = u61;
                elseif v70 == -1 and (v75 == MusicConfig.REPEAT_END and u60[v74] < v68) then
                    v70 = u59[v74];
                    u60[v74] = v68;
                end;

                local v76 = MusicConfig.NoteForTileY(v75, v71);

                if v76 then
                    queue(v76, 1);
                end;
            end;
        end;

        for _, v in ipairs(u63) do
            playNote(u62[v].note, u62[v].volume);
        end;

        table.clear(u62);
        table.clear(u63);

        if v70 == -1 then
            u61 = u61 + 1;

            if u61 % Width == 0 then
                u61 = (u61 // Width + BAND_ROWS - 1) * Width;
            end;

            if u57 < u61 then
                u61 = u56;

                for i = 0, BAND_ROWS - 1 do
                    u59[i] = 0;
                    u60[i] = 0;
                    local _ = i;
                end;
            end;

            return;
        end;

        if v70 <= u56 then
            v70 = u56;
        end;

        u61 = v70;

        for i = 0, BAND_ROWS - 1 do
            local v77;

            if u61 < u59[i] then
                u59[i] = 0;
                u60[i] = 0;
                v77 = i;
            else
                v77 = i;
            end;
        end;
    end;

    local v78 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v79;

    if v78 then
        v79 = v78:GetAttribute("ScreenMusic");
    else
        v79 = nil;
    end;

    u23 = v79;

    if v78 then
        v78:SetAttribute("ScreenMusic", true);
    end;

    u22 = p28;
    local u80 = 0;
    local u81 = u58;
    u21 = RunService.Heartbeat:Connect(function(p82) -- Line: 222
        -- upvalues: u80 (ref), u1 (ref), u81 (ref), u58 (copy), advance (copy)
        u80 = u80 + p82;

        if u80 >= u1.MAX_SECONDS then
            u1.Stop();

            return;
        end;

        u81 = u81 + p82;
        local v83 = 0;

        while u58 <= u81 and v83 < 8 do
            u81 = u81 - u58;
            v83 = v83 + 1;
            advance();
        end;

        if u58 < u81 then
            u81 = 0;
        end;
    end);
end;

return u1;