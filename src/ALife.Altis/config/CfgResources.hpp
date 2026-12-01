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
    // Mines. Look at nothing and press Windows inside one to start mining;
    // you keep swinging until you press Windows again, walk out, or your
    // pockets are full. Each swing finds ONE thing, picked at random from
    // finds[] by its chance -- so a diamond mine mostly gives stone, and
    // the odd diamond. In a mine with more than one find you choose to keep
    // everything or only the rare find (the rest is left on the ground).
    //
    //   name     -- the mine, shown while mining ("Mining at the Diamond Mine")
    //   tool     -- CfgItems class needed ("" = none)
    //   time     -- seconds per swing (Quick Hands makes it faster)
    //   skill    -- CfgSkills class that earns XP here
    //   finds[]  -- {{item, chance %}, ...}; chances add up to 100
    //   rare     -- the valuable find ("" = none): Prospector makes it likelier
    //   xp[]     -- {XP for a common find, XP for the rare find}
    //   zones[]  -- its area marker (ellipse / rectangle) in Eden: one mine of
    //               each. More markers here would make more mines of that kind.
    class rock
    {
        name = "Stone Quarry"; tool = "pickaxe"; time = 4; skill = "mining";
        finds[] = { { "rock", 100 } }; rare = ""; xp[] = { 3, 3 };
        zones[] = { "mine_rock" };
    };
    class sand
    {
        name = "Sand Pit"; tool = "pickaxe"; time = 3; skill = "mining";
        finds[] = { { "sand", 100 } }; rare = ""; xp[] = { 2, 2 };
        zones[] = { "mine_sand" };
    };
    class oil
    {
        name = "Oil Field"; tool = "pickaxe"; time = 5; skill = "mining";
        finds[] = { { "oil_raw", 100 } }; rare = ""; xp[] = { 4, 4 };
        zones[] = { "mine_oil" };
    };
    class salt
    {
        name = "Salt Flats"; tool = "pickaxe"; time = 3; skill = "mining";
        finds[] = { { "salt_raw", 80 }, { "sand", 20 } }; rare = "salt_raw"; xp[] = { 2, 4 };
        zones[] = { "mine_salt" };
    };
    class copper
    {
        name = "Copper Mine"; tool = "pickaxe"; time = 4; skill = "mining";
        finds[] = { { "copper_ore", 60 }, { "rock", 40 } }; rare = "copper_ore"; xp[] = { 3, 6 };
        zones[] = { "mine_copper" };
    };
    class iron
    {
        name = "Iron Mine"; tool = "pickaxe"; time = 4; skill = "mining";
        finds[] = { { "iron_ore", 60 }, { "rock", 40 } }; rare = "iron_ore"; xp[] = { 3, 6 };
        zones[] = { "mine_iron" };
    };
    class diamond
    {
        // ~4% a swing at 6 s: about 12 diamonds in 30 minutes, give or take.
        name = "Diamond Mine"; tool = "pickaxe"; time = 6; skill = "mining";
        finds[] = { { "diamond_raw", 4 }, { "rock", 96 } }; rare = "diamond_raw"; xp[] = { 3, 30 };
        zones[] = { "mine_diamond" };
    };
};

// How mining looks: a tool in your hand and a swing. Vanilla Arma has no
// pickaxe model, so the tool is the woodcutting axe (Land_Axe_F); a shovel
// (Land_Shovel_F) or hammer (Land_Hammer_F) also work. tool = "" hides it.
// The server makes the tool (everyone sees it) and attaches it to your
// right hand for as long as you mine. offset / vectorDir / vectorUp place it
// in the hand -- tune them in game (they're relative to the hand bone).
// moves[] are swung in turn every moveTime seconds; moves[] = {} goes back to
// the old kneeling work move.
class CfgMiningLook
{
    tool = "Land_Axe_F";
    memoryPoint = "righthand";
    offset[] = { 0, 0, 0 };
    vectorDir[] = { 0, 1, 0 };
    vectorUp[] = { 0, 0, 1 };
    moves[] = { "Acts_Executioner_Forehand", "Acts_Executioner_Backhand" };
    moveTime = 1.6;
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
};
