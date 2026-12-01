// Skills and the talent tree (the phone's Perks app).
//
// A skill levels up as you do it (Mining XP from every swing at a mine,
// more for the rare find). Every level past 1 gives one point to spend in
// that skill's branch of the tree (CfgPerks). Saved per player in the
// database (player_skills, player_perks) through the extension's "skills"
// command; ALife_fnc_skills applies the rules below on the server.

class CfgSkills
{
    //   name        -- shown on the phone
    //   maxLevel    -- the top level (points stop here)
    //   xpPerLevel  -- total XP for level L is xpPerLevel * (L - 1)^2,
    //                  e.g. 400: level 2 at 400 XP, 5 at 6,400, 10 at 32,400,
    //                  15 at 78,400 (about 20 hours of mining)
    class mining { name = "Mining"; maxLevel = 15; xpPerLevel = 400; };
};

class CfgPerks
{
    //   skill        -- the CfgSkills branch it belongs to (spends its points)
    //   name         -- shown on the phone
    //   description  -- what it does, plain text
    //   maxRank      -- how many points it can take
    //   perRank      -- the effect each rank adds (see effect)
    //   effect       -- how perRank reads on the phone, after the number,
    //                   e.g. "% more likely to find the rare material"
    //   requires[]   -- {perk, rank} needed first ({} = none) -- the tree
    //
    // The four Mining perks use 14 points in all: everything by level 15.
    class prospector
    {
        skill = "mining"; name = "Prospector";
        description = "You read the rock better: the rare find (diamonds, copper, iron, salt) turns up more often.";
        maxRank = 5; perRank = 10; effect = "% more likely to find the rare material";
        requires[] = {};
    };
    class quickHands
    {
        skill = "mining"; name = "Quick Hands";
        description = "Faster swings: every find takes less time.";
        maxRank = 3; perRank = 8; effect = "% faster mining";
        requires[] = {};
    };
    class luckyStrike
    {
        skill = "mining"; name = "Lucky Strike";
        description = "Sometimes a swing breaks off two instead of one.";
        maxRank = 3; perRank = 5; effect = "% chance of a double find";
        requires[] = { "prospector", 2 };
    };
    class strongBack
    {
        skill = "mining"; name = "Strong Back";
        description = "Carry more in your pockets, everywhere.";
        maxRank = 3; perRank = 4; effect = " more carry weight";
        requires[] = { "quickHands", 1 };
    };
};
