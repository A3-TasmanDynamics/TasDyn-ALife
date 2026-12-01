// Gathering and processing (resources). Items are in CfgItems, prices in
// CfgMarket, and what buys them in VirtualShops + CfgShops (the Resource
// Trader).
//
// Markers: gathering zones are AREA markers (ellipse / rectangle);
// processors are point markers where the worker stands. A missing marker
// just means that spot doesn't exist yet. Add more spots for one resource by
// listing more markers.
//
// Press Windows inside a mine to start mining (a pickaxe); press it again to stop.
// Processing is done by an NPC: the server puts a worker (npcClass) at each
// processor marker, facing the marker's direction; look at them and press
// Windows to process. The server times both and checks again
// before anything changes (ALife_fnc_requestGather, ALife_fnc_requestProcess).

class CfgGathering
{
    // Mines and orchards. Look at nothing and press Windows inside one to
    // start; you keep going until you press Windows again, walk out, or your
    // pockets are full. Each go finds ONE thing, picked at random from
    // finds[] by its chance -- so a diamond mine mostly gives stone, and
    // the odd diamond. Where there's more than one find you choose to keep
    // everything or only the rare find (the rest is left on the ground).
    //
    //   name     -- the place, shown while working ("Mining at the Diamond Mine")
    //   verb     -- what you're doing there: "Mining", "Picking"
    //   look     -- CfgGatheringLooks class: the tool in hand and the moves
    //   tool     -- CfgItems class needed ("" = none)
    //   time     -- seconds per go (speedPerk makes it faster)
    //   skill    -- CfgSkills class that earns XP here
    //   speedPerk / doublePerk / rarePerk -- CfgPerks that make it faster,
    //               sometimes give two, make the rare find likelier ("" = none)
    //   finds[]  -- {{item, chance %}, ...}; chances add up to 100
    //   rare     -- the valuable find ("" = none): Prospector makes it likelier
    //   xp[]     -- {XP for a common find, XP for the rare find}
    //   zones[]  -- its area marker (ellipse / rectangle) in Eden: one mine of
    //               each. More markers here would make more mines of that kind.
    class rock
    {
        name = "Stone Quarry"; tool = "pickaxe"; time = 4; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "rock", 100 } }; rare = ""; xp[] = { 3, 3 };
        zones[] = { "mine_rock" };
    };
    class sand
    {
        name = "Sand Pit"; tool = "pickaxe"; time = 3; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "sand", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "mine_sand" };
    };
    class oil
    {
        name = "Oil Field"; tool = "pickaxe"; time = 5; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "oil_raw", 100 } }; rare = ""; xp[] = { 4, 4 };
        zones[] = { "mine_oil" };
    };
    class salt
    {
        name = "Salt Flats"; tool = "pickaxe"; time = 3; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "salt_raw", 80 }, { "sand", 20 } }; rare = "salt_raw"; xp[] = { 2, 4 };
        zones[] = { "mine_salt" };
    };
    class copper
    {
        name = "Copper Mine"; tool = "pickaxe"; time = 4; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "copper_ore", 60 }, { "rock", 40 } }; rare = "copper_ore"; xp[] = { 3, 6 };
        zones[] = { "mine_copper" };
    };
    class iron
    {
        name = "Iron Mine"; tool = "pickaxe"; time = 4; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "iron_ore", 60 }, { "rock", 40 } }; rare = "iron_ore"; xp[] = { 3, 6 };
        zones[] = { "mine_iron" };
    };
    class diamond
    {
        // ~4% a swing at 6 s: about 12 diamonds in 30 minutes, give or take.
        name = "Diamond Mine"; tool = "pickaxe"; time = 6; skill = "mining";
        verb = "Mining"; look = "mining"; speedPerk = "quickHands"; doublePerk = "luckyStrike"; rarePerk = "prospector";
        finds[] = { { "diamond_raw", 4 }, { "rock", 96 } }; rare = "diamond_raw"; xp[] = { 3, 30 };
        zones[] = { "mine_diamond" };
    };

    // ---- Orchards: pick by hand (no tool). One of each, at its farm_* marker.
    class farm_apple
    {
        name = "Apple Orchard"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "apple", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_apple" };
    };
    class farm_pear
    {
        name = "Pear Orchard"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "pear", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_pear" };
    };
    class farm_peach
    {
        name = "Peach Orchard"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "peach", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_peach" };
    };
    class farm_orange
    {
        name = "Orange Grove"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "orange", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_orange" };
    };
    class farm_lemon
    {
        name = "Lemon Grove"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "lemon", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_lemon" };
    };
    class farm_olive
    {
        name = "Olive Grove"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "olive", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_olive" };
    };
    class farm_grapes
    {
        name = "Vineyard"; verb = "Picking"; look = "picking"; tool = ""; time = 3; skill = "farming";
        speedPerk = "quickPicker"; doublePerk = "greenThumb"; rarePerk = "";
        finds[] = { { "grapes", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "farm_grapes" };
    };
};

// How gathering looks, per CfgGathering `look`: a tool in your hand and the
// moves you make. The server makes the tool (everyone sees it) and attaches
// it to your right hand while you work; offset / vectorDir / vectorUp place
// it in the hand (tune in game, relative to the hand bone). moves[] are
// played in turn every moveTime seconds (synced to everyone); moves[] = {}
// is the kneeling work move. tool = "" = empty hands.
class CfgGatheringLooks
{
    // Mining: vanilla Arma has no pickaxe model, so the woodcutting axe
    // (Land_Axe_F; a shovel Land_Shovel_F or hammer Land_Hammer_F also work),
    // swung forehand / backhand.
    class mining
    {
        tool = "Land_Axe_F";
        memoryPoint = "righthand";
        offset[] = { 0, 0, 0 };
        vectorDir[] = { 0, 1, 0 };
        vectorUp[] = { 0, 0, 1 };
        moves[] = { "Acts_Executioner_Forehand", "Acts_Executioner_Backhand" };
        moveTime = 1.6;
    };
    // Picking fruit: empty hands, reaching down and back up.
    class picking
    {
        tool = "";
        memoryPoint = "righthand";
        offset[] = { 0, 0, 0 };
        vectorDir[] = { 0, 1, 0 };
        vectorUp[] = { 0, 0, 1 };
        moves[] = { "AinvPercMstpSnonWnonDnon_Putdown_AmovPercMstpSnonWnonDnon" };
        moveTime = 2.2;
    };
};

class CfgProcessing
{
    npcClass = "C_Man_ConstructionWorker_01_Black_F"; // the worker at each processor

    //   name       -- the processor, shown in the menu ("Process at <name>")
    //   from[]     -- {{item, count}, ...} used per batch
    //   to[]       -- {{item, count}, ...} made per batch
    //   time       -- seconds per batch (everything you carry is processed in one go)
    //   maxTime    -- the whole job never takes longer than this
    //   licence    -- CfgLicences key that makes it free ("" = always free); it's
//                 sold at the processor (CfgLicences price / payment)
    //   fee        -- dollars per batch without that licence (taken from cash)
    //   markers[]  -- point markers: a worker stands at each one
//   radius     -- how close to the worker you must be
    class oil     { name = "Oil Refinery";    from[] = { { "oil_raw", 1 } };     to[] = { { "oil_refined", 1 } }; time = 1.5; maxTime = 30; licence = "oil";     fee = 400; markers[] = { "process_oil" }; radius = 5; };
    class copper  { name = "Copper Smelter";  from[] = { { "copper_ore", 1 } };  to[] = { { "copper_bar", 1 } };  time = 1;   maxTime = 30; licence = "copper";  fee = 250; markers[] = { "process_copper" }; radius = 5; };
    class iron    { name = "Iron Smelter";    from[] = { { "iron_ore", 1 } };    to[] = { { "iron_bar", 1 } };    time = 1;   maxTime = 30; licence = "iron";    fee = 300; markers[] = { "process_iron" }; radius = 5; };
    class salt    { name = "Salt Refinery";   from[] = { { "salt_raw", 1 } };    to[] = { { "salt", 1 } };        time = 1;   maxTime = 30; licence = "salt";    fee = 200; markers[] = { "process_salt" }; radius = 5; };
    class glass   { name = "Glass Works";     from[] = { { "sand", 1 } };        to[] = { { "glass", 1 } };       time = 1;   maxTime = 30; licence = "sand";    fee = 200; markers[] = { "process_glass" }; radius = 5; };
    class diamond { name = "Diamond Cutter";  from[] = { { "diamond_raw", 1 } }; to[] = { { "diamond", 1 } };     time = 2;   maxTime = 30; licence = "diamond"; fee = 600; markers[] = { "process_diamond" }; radius = 5; };
    class cement  { name = "Cement Plant";    from[] = { { "rock", 1 } };        to[] = { { "cement", 1 } };      time = 1.5; maxTime = 30; licence = "cement";  fee = 300; markers[] = { "process_cement" }; radius = 5; };

    // ---- Farm presses: one Food Processing licence ("produce") covers them all.
    class cider     { name = "Cider Press"; from[] = { { "apple", 2 } }; to[] = { { "cider", 1 } }; time = 1.5; maxTime = 30; licence = "produce"; fee = 150; markers[] = { "process_cider" }; radius = 5; };
    class jam       { name = "Preserves Kitchen"; from[] = { { "pear", 1 }, { "peach", 1 } }; to[] = { { "jam", 1 } }; time = 1.5; maxTime = 30; licence = "produce"; fee = 200; markers[] = { "process_jam" }; radius = 5; };
    class juice     { name = "Juice Press"; from[] = { { "orange", 2 } }; to[] = { { "orange_juice", 1 } }; time = 1.5; maxTime = 30; licence = "produce"; fee = 150; markers[] = { "process_juice" }; radius = 5; };
    class lemonade  { name = "Lemonade Stand"; from[] = { { "lemon", 2 } }; to[] = { { "lemonade", 1 } }; time = 1.5; maxTime = 30; licence = "produce"; fee = 150; markers[] = { "process_lemonade" }; radius = 5; };
    class olive_oil { name = "Olive Mill"; from[] = { { "olive", 3 } }; to[] = { { "olive_oil", 1 } }; time = 2; maxTime = 30; licence = "produce"; fee = 200; markers[] = { "process_olive_oil" }; radius = 5; };
    class wine      { name = "Winery"; from[] = { { "grapes", 3 } }; to[] = { { "wine", 1 } }; time = 2; maxTime = 30; licence = "produce"; fee = 250; markers[] = { "process_wine" }; radius = 5; };
};
