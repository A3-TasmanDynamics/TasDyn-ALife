// Virtual items: things you carry that aren't Arma gear. Stored per faction
// in players.<faction>_items as [[class,count],...]. Every change goes
// through the server (ALife_fnc_itemsChange). Prices are in CfgMarket;
// which shops sell them is in CfgShops (items[]).
//
//   displayName -- shown in the phone's Inventory app and shops
//   description -- one line, shown when selected
//   icon        -- picture path (tools/phone_icons/make_items.py)
//   weight      -- counts towards carry weight (CfgALife >> carryWeight) and
//                  vehicle trunk space
//   use         -- what the Use button does (ALife_fnc_useItem), one used up:
//                    "consume"  eat / drink: `food` / `water` back (of 100, CfgALife >>
//                               Survival), energy = 1 resets stamina, heal = health (0-1)
//                    "heal"     heal yourself by `heal`
//                    "repair"   fully repair the vehicle you're next to
//                    "refuel"   add `fuel` (0-1 of a tank) to the vehicle you're next to
//                    "lockpick" unlock the locked vehicle you're next to, with `chance`
//                    "place"    put `object` down in front of you (police placeables);
//                               spikes = 1: it pops the tyres of vehicles driving over it
//                  useTime: seconds with a progress bar (moving cancels). No `use`
//                  = not usable from the inventory.
//   illegal     -- 1: against the law to carry (shown in red in the shops and phone)
//   produce     -- 1: a crop or a farm product (the Fresh Produce perk makes eating /
//                  drinking it fill you up more)
//   anim        -- the looped kneeling move played while using it (one the
//                  game blends into, so everyone sees it smoothly: the
//                  AinvPknlMstpSnonWnonDnon_medic0..5 loops), "" = none (vanilla
//                  Arma has no eating / drinking animation)

class CfgItems
{
    // ---- Food and drink ----
    class water
    {
        displayName = "Water Bottle";
        description = "Bottled water.";
        icon = "ui\items\water_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; water = 45;
    };
    class coffee
    {
        displayName = "Coffee";
        description = "A takeaway coffee.";
        icon = "ui\items\coffee_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; water = 20; energy = 1;
    };
    class donut
    {
        displayName = "Donut";
        description = "Glazed. A police favourite.";
        icon = "ui\items\donut_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 20;
    };
    class apple
    {
        displayName = "Apple";
        description = "Fresh from an Altis orchard.";
        icon = "ui\items\apple_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 15; water = 5; produce = 1;
    };
    class tbacon
    {
        displayName = "Tactical Bacon";
        description = "Bacon in a can. Keeps forever.";
        icon = "ui\items\tbacon_ca.paa";
        weight = 1;
        use = "consume"; useTime = 3; food = 40;
    };
    class redgull
    {
        displayName = "Redgull";
        description = "Energy drink. Pricey.";
        icon = "ui\items\redgull_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; water = 30; energy = 1;
    };

    // ---- Tools ----
    class pickaxe
    {
        displayName = "Pickaxe";
        description = "For mining rock and ore.";
        icon = "ui\items\pickaxe_ca.paa";
        weight = 2;
    };
    class fuelcan
    {
        displayName = "Fuel Can";
        description = "A full jerry can to refuel a vehicle.";
        icon = "ui\items\fuelcan_ca.paa";
        weight = 5;
        use = "refuel"; useTime = 8; fuel = 0.25;   // a quarter tank
        anim = "AinvPknlMstpSnonWnonDnon_medic0";
    };
    class lockpick
    {
        displayName = "Lockpick";
        description = "Opens locked vehicles. Illegal to use.";
        icon = "ui\items\lockpick_ca.paa";
        weight = 1;
        illegal = 1;
        use = "lockpick"; useTime = 10; chance = 0.35; // used up either way
        anim = "AinvPknlMstpSnonWnonDnon_medic1";
    };
    class toolkit
    {
        displayName = "Toolkit";
        description = "Repairs a damaged vehicle.";
        icon = "ui\items\toolkit_ca.paa";
        weight = 4;
        use = "repair"; useTime = 12;
        anim = "AinvPknlMstpSnonWnonDnon_medic4";
    };
    // Breaking into the police evidence vault (ALife_fnc_evidence): the
    // outer door, the vault room door, the keypad. Rebel market only.
    class boltcutter
    {
        displayName = "Bolt Cutters";
        description = "Cuts through the evidence building's door. Used up. Illegal.";
        icon = "ui\items\boltcutter_ca.paa";
        weight = 4;
        illegal = 1;
    };
    class blastingcharge
    {
        displayName = "Blasting Charge";
        description = "Blows the evidence vault room door. Stand well back. Illegal.";
        icon = "ui\items\blastingcharge_ca.paa";
        weight = 5;
        illegal = 1;
    };
    class keypaddecoder
    {
        displayName = "Keypad Decoder";
        description = "Reads the evidence vault keypad so you can crack its code. Illegal.";
        icon = "ui\items\keypaddecoder_ca.paa";
        weight = 2;
        illegal = 1;
    };
    class zipties
    {
        displayName = "Zip Ties";
        description = "Restrains a player. Rebel market only.";
        icon = "ui\items\zipties_ca.paa";
        weight = 1;
    };
    class spikestrip
    {
        displayName = "Spike Strip";
        description = "Police only. Lay it across a road: it pops the tyres of anything driving over it.";
        icon = "ui\items\spikestrip_ca.paa";
        weight = 5;
        use = "place"; useTime = 2; object = "Land_Razorwire_F"; spikes = 1;
    };

    // ---- Police placeables (Use to put down; Windows on it to pick up) ----
    class cone
    {
        displayName = "Road Cone";
        description = "Police only. A traffic cone with a light.";
        icon = "ui\items\cone_ca.paa";
        weight = 1;
        use = "place"; useTime = 1; object = "RoadCone_L_F";
    };
    class barrier
    {
        displayName = "Road Barrier";
        description = "Police only. A red and white road barrier.";
        icon = "ui\items\barrier_ca.paa";
        weight = 3;
        use = "place"; useTime = 2; object = "RoadBarrier_F";
    };
    class roadlight
    {
        displayName = "Portable Light";
        description = "Police only. A floodlight on a stand.";
        icon = "ui\items\roadlight_ca.paa";
        weight = 3;
        use = "place"; useTime = 2; object = "Land_PortableLight_single_F";
    };
    class arrowsign
    {
        displayName = "Arrow Sign";
        description = "Police only. A lit arrow board to steer traffic.";
        icon = "ui\items\arrowsign_ca.paa";
        weight = 3;
        use = "place"; useTime = 2; object = "ArrowDesk_L_F";
    };

    // ---- Medical ----
    // First Aid Kit < Medkit; only a Defibrillator revives.
    class firstaid
    {
        displayName = "First Aid Kit";
        description = "Patches you up a little (35% health).";
        icon = "ui\items\firstaid_ca.paa";
        weight = 1;
        use = "heal"; useTime = 4; heal = 0.35;
        anim = "AinvPknlMstpSnonWnonDnon_medic2";
    };
    class medkit
    {
        displayName = "Medkit";
        description = "Heals fully: yourself, or (medics) another player.";
        icon = "ui\items\medkit_ca.paa";
        weight = 2;
        use = "heal"; useTime = 6; heal = 1;
        anim = "AinvPknlMstpSnonWnonDnon_medic2";
    };
    class defib
    {
        displayName = "Defibrillator";
        description = "Medics: revives an incapacitated player. Not used up.";
        icon = "ui\items\defib_ca.paa";
        weight = 3;
    };

    // ---- Resources (gathered and processed: CfgResources.hpp) ----
    class oil_raw
    {
        displayName = "Crude Oil";
        description = "Unprocessed oil from an oil field. Refine it at an oil refinery.";
        icon = "ui\items\oil_raw_ca.paa";
        weight = 7;
    };
    class oil_refined
    {
        displayName = "Refined Oil";
        description = "Processed oil, ready to sell or use.";
        icon = "ui\items\oil_refined_ca.paa";
        weight = 6;
    };
    class copper_ore
    {
        displayName = "Copper Ore";
        description = "Unprocessed copper from a copper mine. Smelt it into bars.";
        icon = "ui\items\copper_ore_ca.paa";
        weight = 4;
    };
    class copper_bar
    {
        displayName = "Copper Bar";
        description = "Smelted copper.";
        icon = "ui\items\copper_bar_ca.paa";
        weight = 3;
    };
    class iron_ore
    {
        displayName = "Iron Ore";
        description = "Unprocessed iron from an iron mine. Smelt it into bars.";
        icon = "ui\items\iron_ore_ca.paa";
        weight = 5;
    };
    class iron_bar
    {
        displayName = "Iron Bar";
        description = "Smelted iron.";
        icon = "ui\items\iron_bar_ca.paa";
        weight = 3;
    };
    class salt_raw
    {
        displayName = "Rock Salt";
        description = "Unprocessed salt from a salt flat. Refine it.";
        icon = "ui\items\salt_raw_ca.paa";
        weight = 3;
    };
    class salt
    {
        displayName = "Refined Salt";
        description = "Clean, refined salt.";
        icon = "ui\items\salt_ca.paa";
        weight = 1;
    };
    class sand
    {
        displayName = "Sand";
        description = "Sand from a sand mine. Melt it into glass.";
        icon = "ui\items\sand_ca.paa";
        weight = 3;
    };
    class glass
    {
        displayName = "Glass";
        description = "A pane of glass, made from sand.";
        icon = "ui\items\glass_ca.paa";
        weight = 1;
    };
    class diamond_raw
    {
        displayName = "Uncut Diamond";
        description = "A rough diamond from a diamond mine. Have it cut.";
        icon = "ui\items\diamond_raw_ca.paa";
        weight = 4;
    };
    class diamond
    {
        displayName = "Cut Diamond";
        description = "A cut and polished diamond.";
        icon = "ui\items\diamond_ca.paa";
        weight = 2;
    };
    class rock
    {
        displayName = "Rock";
        description = "Rock from a quarry. Grind it into cement.";
        icon = "ui\items\rock_ca.paa";
        weight = 6;
    };
    class cement
    {
        displayName = "Cement Bag";
        description = "A bag of cement, made from rock.";
        icon = "ui\items\cement_ca.paa";
        weight = 5;
    };

    // ---- Farming: crops picked at orchards (CfgResources >> CfgGathering)
    // and what the presses make of them (CfgProcessing). produce = 1: the
    // Fresh Produce perk makes it fill you up more when you eat / drink it.
    class pear
    {
        displayName = "Pear";
        description = "Picked at the pear orchard. Eat it, sell it, or press it into jam with a peach.";
        icon = "ui\items\pear_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 15; water = 5; produce = 1;
    };
    class peach
    {
        displayName = "Peach";
        description = "Picked at the peach orchard. Eat it, sell it, or press it into jam with a pear.";
        icon = "ui\items\peach_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 15; water = 8; produce = 1;
    };
    class orange
    {
        displayName = "Orange";
        description = "Picked at the orange grove. Eat it, sell it, or press it into juice.";
        icon = "ui\items\orange_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 10; water = 10; produce = 1;
    };
    class lemon
    {
        displayName = "Lemon";
        description = "Picked at the lemon grove. Sour on its own: press it into lemonade.";
        icon = "ui\items\lemon_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 5; water = 8; produce = 1;
    };
    class olive
    {
        displayName = "Olives";
        description = "A handful from the olive grove. Press them into olive oil.";
        icon = "ui\items\olive_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 8; produce = 1;
    };
    class grapes
    {
        displayName = "Grapes";
        description = "A bunch from the vineyard. Eat them, or make wine.";
        icon = "ui\items\grapes_ca.paa";
        weight = 1;
        use = "consume"; useTime = 2; food = 10; water = 8; produce = 1;
    };
    class cider
    {
        displayName = "Cider";
        description = "Pressed from apples at the cider press.";
        icon = "ui\items\cider_ca.paa";
        weight = 2;
        use = "consume"; useTime = 3; water = 25; food = 5; produce = 1;
    };
    class jam
    {
        displayName = "Fruit Jam";
        description = "Pear and peach jam from the preserves kitchen.";
        icon = "ui\items\jam_ca.paa";
        weight = 2;
        use = "consume"; useTime = 3; food = 35; produce = 1;
    };
    class orange_juice
    {
        displayName = "Orange Juice";
        description = "Fresh-squeezed at the juice press.";
        icon = "ui\items\orange_juice_ca.paa";
        weight = 2;
        use = "consume"; useTime = 2; water = 40; food = 5; produce = 1;
    };
    class lemonade
    {
        displayName = "Lemonade";
        description = "Made from lemons at the lemonade stand.";
        icon = "ui\items\lemonade_ca.paa";
        weight = 2;
        use = "consume"; useTime = 2; water = 35; food = 5; produce = 1;
    };
    class olive_oil
    {
        displayName = "Olive Oil";
        description = "Pressed at the olive mill. Sells well.";
        icon = "ui\items\olive_oil_ca.paa";
        weight = 2;
    };
    class wine
    {
        displayName = "Wine";
        description = "Made from grapes at the winery. The best money in farming.";
        icon = "ui\items\wine_ca.paa";
        weight = 2;
    };
};
