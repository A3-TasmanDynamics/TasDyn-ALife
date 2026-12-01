// Skills and the talent tree (the phone's Perks app).
//
// A skill levels up as you do it. Every level past 1 gives one point to
// spend in that skill's branch of the tree (CfgPerks). XP comes from:
//   mining      every swing at a mine, more for the rare find
//   processing  every unit processed (3 XP each)
//   mechanic    a repair (25 XP) or a refuel (10 XP)
//   medical     first aid on yourself (5), treating someone (15), CPR (5 a
//               try, 30 if it brings them back), a defibrillator revive (40)
//   farming     every pick at an orchard (2 XP)
//   fitness     distance on foot, checked by the server every 30 s (1 XP per
//               50 m; vehicles, teleports and standing still don't count) Saved per player in the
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
    // The other branches: 10 levels, 9 points -- all three perks to rank 3.
    // Roughly 10-13 hours of doing it to max one.
    class processing { name = "Processing"; maxLevel = 10; xpPerLevel = 35; };   // ~9.5 h of processing
    class mechanic { name = "Mechanic"; maxLevel = 10; xpPerLevel = 30; };       // ~100 repairs
    class medical { name = "Medical"; maxLevel = 10; xpPerLevel = 35; };         // ~70 revives
    class fitness { name = "Fitness"; maxLevel = 10; xpPerLevel = 60; };         // ~13 h on foot
    class farming { name = "Farming"; maxLevel = 10; xpPerLevel = 30; };         // ~10 h of picking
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
    // ---- Mining ----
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

    // ---- Processing ----
    class efficientWorker
    {
        skill = "processing"; name = "Efficient Worker";
        description = "Processing takes less time.";
        maxRank = 3; perRank = 10; effect = "% faster processing";
        requires[] = {};
    };
    class haggler
    {
        skill = "processing"; name = "Haggler";
        description = "Without the processing licence, the workers charge you less.";
        maxRank = 3; perRank = 15; effect = "% off the fee without a licence";
        requires[] = {};
    };
    class refiner
    {
        skill = "processing"; name = "Refiner";
        description = "Now and then a batch comes out with an extra unit.";
        maxRank = 3; perRank = 5; effect = "% chance of a bonus unit per batch";
        requires[] = { "efficientWorker", 1 };
    };

    // ---- Mechanic ----
    class quickFix
    {
        skill = "mechanic"; name = "Quick Fix";
        description = "Repairs and refuelling take less time.";
        maxRank = 3; perRank = 15; effect = "% faster repairs and refuelling";
        requires[] = {};
    };
    class thrifty
    {
        skill = "mechanic"; name = "Thrifty";
        description = "Sometimes a repair doesn't use up your toolkit.";
        maxRank = 3; perRank = 15; effect = "% chance to keep the toolkit";
        requires[] = {};
    };
    class extraCan
    {
        skill = "mechanic"; name = "Extra Can";
        description = "You get more out of a fuel can.";
        maxRank = 3; perRank = 5; effect = "% more of a tank per fuel can";
        requires[] = { "quickFix", 1 };
    };

    // ---- Medical ----
    class fieldMedic
    {
        skill = "medical"; name = "Field Medic";
        description = "First aid kits and medkits heal more when you use them on yourself.";
        maxRank = 3; perRank = 15; effect = "% more healing";
        requires[] = {};
    };
    class steadyHands
    {
        skill = "medical"; name = "Steady Hands";
        description = "Revives and CPR take less time.";
        maxRank = 3; perRank = 15; effect = "% faster revives and CPR";
        requires[] = {};
    };
    class cprTraining
    {
        skill = "medical"; name = "CPR Training";
        description = "CPR brings someone back more often.";
        maxRank = 3; perRank = 10; effect = "% more chance CPR works";
        requires[] = { "fieldMedic", 1 };
    };

    // ---- Fitness ----
    class endurance
    {
        skill = "fitness"; name = "Endurance";
        description = "Running and carrying wear you out more slowly.";
        maxRank = 3; perRank = 15; effect = "% slower stamina loss";
        requires[] = {};
    };
    class ironStomach
    {
        skill = "fitness"; name = "Iron Stomach";
        description = "You get hungry and thirsty more slowly.";
        maxRank = 3; perRank = 15; effect = "% slower food and water loss";
        requires[] = {};
    };
    class secondWind
    {
        skill = "fitness"; name = "Second Wind";
        description = "You get your breath back faster.";
        maxRank = 3; perRank = 15; effect = "% faster stamina recovery";
        requires[] = { "endurance", 1 };
    };

    // ---- Farming ----
    class quickPicker
    {
        skill = "farming"; name = "Quick Picker";
        description = "You pick faster at the orchards.";
        maxRank = 3; perRank = 10; effect = "% faster picking";
        requires[] = {};
    };
    class greenThumb
    {
        skill = "farming"; name = "Green Thumb";
        description = "Sometimes you come away with two instead of one.";
        maxRank = 3; perRank = 8; effect = "% chance of a double pick";
        requires[] = {};
    };
    class freshProduce
    {
        skill = "farming"; name = "Fresh Produce";
        description = "Fruit, juice, cider and jam fill you up more when you eat or drink them.";
        maxRank = 3; perRank = 20; effect = "% more food and water from produce";
        requires[] = { "quickPicker", 1 };
    };
};
