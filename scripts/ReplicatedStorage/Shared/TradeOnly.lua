-- Decompiled with Potassium's decompiler.

local PetBattleConfig = require(script.Parent.PetBattleConfig);
local Untradeable = require(script.Parent.Untradeable);
local u3 = {
    REFUSAL = "Battle Pets live in your Pet Roster and cannot be moved through inventory.",

    Is = function(p1) -- Line: 20, Name: Is
        -- upvalues: PetBattleConfig (copy), Untradeable (copy)
        local v2;

        if typeof(p1) == "number" then
            v2 = PetBattleConfig.IsBattlePet(p1) and not Untradeable.Is(p1);
        else
            v2 = false;
        end;

        return v2;
    end
};

function u3.Stays(p4: any, p5: number?) -- Line: 25
    -- upvalues: u3 (copy), Untradeable (copy)
    return u3.Is(p4) or Untradeable.Is(p4, p5);
end;

return table.freeze(u3);