-- Decompiled with Potassium's decompiler.

local LevelCurve = require(script.Parent.LevelCurve);
local LevelSeason = require(script.Parent.LevelSeason);
local u1 = {
    FIRST = 2,
    LAST = LevelCurve.MAX,
    GROWTOKEN = 1486,
    UWS = 12600,
    DWS = 13574,
    HIGH_SPRAY_MIN_LEVEL = 100,
    TOKENS_PER_FULL_UPGRADE = 5,
    ATTRIBUTE = "LevelRewards",
    LOADED_ATTRIBUTE = "ProgressLoaded"
};
local GROWTOKEN = u1.GROWTOKEN;
local UWS = u1.UWS;
local DWS = u1.DWS;

local function one(p2: number) -- Line: 52
    return {
        count = 1,
        id = p2
    };
end;

local u3 = {
    [2] = {
        items = { {
                id = 156,
                count = 1
            } }
    },
    [3] = {
        items = { {
                id = 228,
                count = 5
            } }
    },
    [5] = {
        slots = 1
    },
    [7] = {
        items = { {
                id = 1778,
                count = 3
            } }
    },
    [8] = {
        items = { {
                id = 818,
                count = 1
            } }
    },
    [10] = {
        items = { {
                id = 1062,
                count = 2
            } }
    },
    [12] = {
        items = { {
                id = 228,
                count = 10
            } }
    },
    [15] = {
        items = {
            {
                count = 5,
                id = GROWTOKEN
            }
        }
    },
    [18] = {
        items = { {
                id = 1876,
                count = 1
            } }
    },
    [20] = {
        items = { {
                id = 1062,
                count = 3
            } }
    },
    [25] = {
        slots = 1,
        items = { {
                id = 1672,
                count = 1
            } }
    },
    [30] = {
        items = {
            {
                id = 1438,
                count = 1
            },
            {
                count = 5,
                id = GROWTOKEN
            }
        }
    },
    [35] = {
        items = { {
                id = 6846,
                count = 1
            } }
    },
    [40] = {
        items = { {
                id = 1996,
                count = 1
            } }
    },
    [45] = {
        items = { {
                id = 1778,
                count = 5
            } }
    },
    [50] = {
        slots = 1,
        items = { {
                id = 362,
                count = 1
            } }
    },
    [60] = {
        items = {
            {
                id = 1874,
                count = 1
            },
            {
                count = 10,
                id = GROWTOKEN
            }
        }
    },
    [70] = {
        items = { {
                id = 2970,
                count = 1
            } }
    },
    [75] = {
        items = {
            {
                count = 15,
                id = GROWTOKEN
            }
        }
    },
    [80] = {
        items = { {
                id = 1062,
                count = 5
            } }
    },
    [90] = {
        items = { {
                id = 11094,
                count = 1
            } }
    },
    [100] = {
        slots = 1,
        items = {
            {
                id = 1206,
                count = 1
            },
            {
                count = 25,
                id = GROWTOKEN
            },
            {
                count = 1,
                id = UWS
            }
        }
    },
    [110] = {
        items = { {
                id = 1966,
                count = 1
            }, {
                id = 1746,
                count = 1
            } }
    },
    [125] = {
        items = {
            {
                id = 1062,
                count = 10
            },
            {
                count = 25,
                id = GROWTOKEN
            },
            {
                count = 1,
                id = UWS
            },
            {
                count = 1,
                id = DWS
            }
        }
    },
    [150] = {
        slots = 1,
        items = {
            {
                count = 30,
                id = GROWTOKEN
            },
            {
                count = 2,
                id = UWS
            },
            {
                count = 1,
                id = DWS
            }
        }
    },
    [175] = {
        items = {
            {
                id = 14550,
                count = 1
            },
            {
                count = 2,
                id = UWS
            },
            {
                count = 2,
                id = DWS
            }
        }
    },
    [200] = {
        slots = 1,
        items = {
            {
                id = 6946,
                count = 1
            },
            {
                count = 50,
                id = GROWTOKEN
            },
            {
                count = 3,
                id = UWS
            },
            {
                count = 2,
                id = DWS
            }
        }
    },
    [225] = {
        items = {
            {
                id = 6948,
                count = 1
            },
            {
                id = 1778,
                count = 25
            },
            {
                count = 3,
                id = UWS
            },
            {
                count = 3,
                id = DWS
            }
        }
    },
    [250] = {
        slots = 1,
        items = {
            {
                id = 14746,
                count = 2
            },
            {
                count = 100,
                id = GROWTOKEN
            },
            {
                count = 5,
                id = UWS
            },
            {
                count = 5,
                id = DWS
            }
        }
    }
};
u1.LUNARIUM = 9508;

function u1.Lunarium(p4: number) -- Line: 90
    -- upvalues: u1 (copy)
    return (p4 < u1.FIRST or u1.LAST < p4) and 0 or (p4 < 50 and 20 or (p4 < 150 and 30 or 40)) + (p4 % 5 == 0 and (p4 < 50 and 160 or (p4 < 150 and 320 or 480)) or 0);
end;

u1.BOUND_MACHINES = table.freeze({
    [5638] = true,
    [9850] = true,
    [10266] = true,
    [6946] = true,
    [6948] = true,
    [6950] = true,
    [6952] = true,
    [6954] = true
});

function u1.Gems(p5: number) -- Line: 105
    -- upvalues: u1 (copy), LevelCurve (copy)
    if p5 < u1.FIRST or u1.LAST < p5 then
        return 0;
    end;

    local v6 = 0.05 * LevelCurve.Step(p5 - 1) / 50 + 0.5;
    local v7 = math.floor(v6) * 50;

    return math.max(50, v7);
end;

function u1.Get(p8: number) -- Line: 111
    -- upvalues: u3 (copy), u1 (copy)
    local v9 = u3[p8];
    local v10 = not (v9 and v9.items) and {} or v9.items;
    local v11 = u1.Lunarium(p8);

    if v11 > 0 then
        v10 = table.clone(v10);
        table.insert(v10, {
            id = u1.LUNARIUM,
            count = v11
        });
    end;

    return {
        level = p8,
        gems = u1.Gems(p8),
        items = v10,
        slots = not (v9 and v9.slots) and 0 or v9.slots
    };
end;

function u1.IsMilestone(p12: number) -- Line: 127
    -- upvalues: u3 (copy)
    return u3[p12] ~= nil;
end;

function u1.MilestonesAfter(p13: number) -- Line: 132
    -- upvalues: u3 (copy)
    local v14 = {};

    for i in pairs(u3) do
        if p13 < i then
            table.insert(v14, i);
        end;
    end;

    table.sort(v14);

    return v14;
end;

function u1.PlayerSeason(p15: userdata) -- Line: 142
    -- upvalues: LevelSeason (copy)
    local Attribute = p15:GetAttribute(LevelSeason.SEASON_ATTRIBUTE);

    if typeof(Attribute) == "number" and (Attribute == Attribute and Attribute >= 1) then
        return math.floor(Attribute);
    end;

    return LevelSeason.Current();
end;

function u1.Parse(p16: any, p17: number?) -- Line: 150
    -- upvalues: LevelSeason (copy), u1 (copy)
    local v18 = {};

    if typeof(p16) ~= "string" or p16 == "" then
        return v18;
    end;

    local v19;

    if typeof(p17) == "number" and p17 >= 1 then
        v19 = math.floor(p17);
    else
        v19 = LevelSeason.Current();
    end;

    local string_match_ret, v20 = string.match(p16, "^s(%d+):(.*)$");

    if string_match_ret then
        if tonumber(string_match_ret) ~= v19 then
            return v18;
        end;
    else
        if v19 ~= 1 then
            return v18;
        end;

        v20 = p16;
    end;

    for i in string.gmatch(v20, "%d+") do
        local v21 = tonumber(i);

        if v21 and (u1.FIRST <= v21 and v21 <= u1.LAST) then
            v18[v21] = true;
        end;
    end;

    return v18;
end;

function u1.Format(p22: table, p23: number?) -- Line: 171
    -- upvalues: LevelSeason (copy)
    local v24;

    if typeof(p23) == "number" and p23 >= 1 then
        v24 = math.floor(p23);
    else
        v24 = LevelSeason.Current();
    end;

    local v25 = {};

    for i in pairs(p22) do
        table.insert(v25, i);
    end;

    table.sort(v25);
    local v26 = {};

    for _, v in ipairs(v25) do
        local v27 = tostring(v);
        table.insert(v26, v27);
    end;

    return "s" .. v24 .. ":" .. table.concat(v26, ",");
end;

function u1.Claimable(p28: number, p29: table) -- Line: 182
    -- upvalues: u1 (copy)
    local v30 = {};

    for i = u1.FIRST, math.min(p28, u1.LAST) do
        local v31;

        if p29[i] then
            v31 = i;
        else
            table.insert(v30, i);
            v31 = i;
        end;
    end;

    return v30;
end;

function u1.Reached(p32: userdata) -- Line: 191
    -- upvalues: u1 (copy)
    if p32:GetAttribute(u1.LOADED_ATTRIBUTE) ~= true then
        return nil;
    end;

    local Attribute = p32:GetAttribute("Level");

    if typeof(Attribute) == "number" then
        return math.floor(Attribute);
    end;

    return nil;
end;

function u1.Waiting(p33: userdata) -- Line: 198
    -- upvalues: u1 (copy)
    local v34 = u1.Reached(p33);

    if not v34 then
        return 0;
    end;

    local v35 = u1.PlayerSeason(p33);

    return #u1.Claimable(v34, u1.Parse(p33:GetAttribute(u1.ATTRIBUTE), v35));
end;

function u1.StepXP(p36: number) -- Line: 206
    -- upvalues: LevelCurve (copy)
    return LevelCurve.Step(p36);
end;

return u1;