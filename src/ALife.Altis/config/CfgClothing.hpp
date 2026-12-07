// Clothing shops, in Tonic's row format (Config_Clothing) with our licence
// / rank fields instead of condition strings. Each shop:
//
//   name     -- shown in the shop window
//   side     -- "civ" / "cop" / "medic": who can use it
//   licence  -- needed to use the shop at all (CfgLicences key, "" = none)
//   level    -- minimum cop_level / medic_level to use it (0 = any)
//   lists[]  -- optional: shared lists it sells too (ClothingLists, below)
//   uniforms[], headgear[], goggles[], vests[], backpacks[]
//
// Each row: {classname, "name" ("" = Arma's own), price,
//            "licence" ("" = none), level (0 = any)}
//
// Where each shop is: CfgShops.

// Shared lists: rows several clothing shops sell, kept in one place. A shop
// names the ones it wants in lists[] and sells them after its own rows; a
// class in both keeps the shop's own row (ALife_fnc_shopRows). A shared list
// is laid out like a shop: uniforms[], headgear[], goggles[], vests[],
// backpacks[] -- any of them, rows the same as a shop's.

class ClothingLists
{
    // Civilian headgear: the Clothing Store, Rebel Clothing and Cartel Clothing.
    class civ_headgear
    {
        headgear[] = {
            {"H_Cap_red"                      , "", 100, "", 0},  // Cap (Red)
            {"H_Cap_blu"                      , "", 100, "", 0},  // Cap (Blue)
            {"H_Cap_grn"                      , "", 100, "", 0},  // Cap (Green)
            {"H_Cap_blk"                      , "", 100, "", 0},  // Cap (Black)
            {"H_Cap_oli"                      , "", 100, "", 0},  // Cap (Olive)
            {"H_Cap_tan"                      , "", 100, "", 0},  // Cap (Tan)
            {"H_Cap_surfer"                   , "", 100, "", 0},  // Cap (Surfer)
            {"H_Cap_Lyfe"                     , "", 100, "", 0},  // Cap (Lyfe)
            {"H_Cap_MaldenTours"              , "", 100, "", 0},  // Cap (Malden Tours)
            {"H_Cap_grn_BI"                   , "", 100, "", 0},  // Cap (BI)
            {"H_Cap_blk_CMMG"                 , "", 100, "", 0},  // Cap (CMMG)
            {"H_Cap_blk_ION"                  , "", 100, "", 0},  // Cap (ION)
            {"H_Cap_press"                    , "", 1000, "", 0},  // Cap (Press)
            {"H_Bandanna_gry"                 , "", 150, "", 0},  // Bandana (Black)
            {"H_Bandanna_blu"                 , "", 150, "", 0},  // Bandana (Blue)
            {"H_Bandanna_sand"                , "", 150, "", 0},  // Bandana (Sand)
            {"H_Bandanna_surfer"              , "", 150, "", 0},  // Bandana (Surfer)
            {"H_Bandanna_surfer_blk"          , "", 150, "", 0},  // Bandana (Surfer, Black)
            {"H_Bandanna_surfer_grn"          , "", 150, "", 0},  // Bandana (Surfer, Green)
            {"H_Watchcap_blk"                 , "", 100, "", 0},  // Beanie
            {"H_Watchcap_cbr"                 , "", 100, "", 0},  // Beanie (Coyote)
            {"H_Watchcap_khk"                 , "", 100, "", 0},  // Beanie (Khaki)
            {"H_Hat_blue"                     , "", 250, "", 0},  // Hat (Blue)
            {"H_Hat_brown"                    , "", 250, "", 0},  // Hat (Brown)
            {"H_Hat_camo"                     , "", 250, "", 0},  // Hat (Camo)
            {"H_Hat_checker"                  , "", 250, "", 0},  // Hat (Checker)
            {"H_Hat_grey"                     , "", 250, "", 0},  // Hat (Grey)
            {"H_Hat_tan"                      , "", 250, "", 0},  // Hat (Tan)
            {"H_Hat_Safari_olive_F"           , "", 250, "", 0},  // Safari Hat (Olive) -- DLC: Laws of War
            {"H_Hat_Safari_sand_F"            , "", 250, "", 0},  // Safari Hat (Sand) -- DLC: Laws of War
            {"H_StrawHat"                     , "", 225, "", 0},  // Straw Hat
            {"H_StrawHat_dark"                , "", 225, "", 0},  // Straw Hat (Dark)
            {"H_Booniehat_tan"                , "", 300, "", 0},  // Boonie Hat (Sand)
            {"H_Construction_basic_yellow_F"  , "", 300, "", 0},  // Hard Hat (Yellow) -- DLC: Laws of War
            {"H_Construction_basic_orange_F"  , "", 300, "", 0},  // Hard Hat (Orange) -- DLC: Laws of War
            {"H_Construction_basic_white_F"   , "", 300, "", 0},  // Hard Hat (White) -- DLC: Laws of War
            {"H_Construction_earprot_yellow_F", "", 300, "", 0},  // Hard Hat (Yellow, Ear Protectors) -- DLC: Laws of War
            {"H_EarProtectors_yellow_F"       , "", 150, "", 0},  // Ear Protectors (Yellow) -- DLC: Laws of War
            {"H_RacingHelmet_1_black_F"       , "", 800, "", 0},  // Racing Helmet (Black) -- DLC: Karts
            {"H_RacingHelmet_1_red_F"         , "", 800, "", 0},  // Racing Helmet (Red) -- DLC: Karts
            {"H_RacingHelmet_1_white_F"       , "", 800, "", 0},  // Racing Helmet (White) -- DLC: Karts
            {"H_Helmet_Skate"                 , "", 500, "", 0},  // Skate Helmet -- DLC: Apex
            {"H_PASGT_basic_blue_press_F"     , "", 1000, "", 0},  // Press Helmet -- DLC: Laws of War
            {"H_Hat_Tinfoil_F"                , "", 50, "", 0}  // Tin Foil Hat -- DLC: Contact
        };
    };

    // Civilian glasses and facewear: the same three shops.
    class civ_goggles
    {
        goggles[] = {
            {"G_Shades_Black"       , "", 50, "", 0},  // Shades (Black)
            {"G_Shades_Blue"        , "", 50, "", 0},  // Shades (Blue)
            {"G_Shades_Green"       , "", 50, "", 0},  // Shades (Green)
            {"G_Shades_Red"         , "", 50, "", 0},  // Shades (Red)
            {"G_Sport_Blackred"     , "", 75, "", 0},  // Sport Shades (Vulcan)
            {"G_Sport_BlackWhite"   , "", 75, "", 0},  // Sport Shades (Shadow)
            {"G_Sport_Blackyellow"  , "", 75, "", 0},  // Sport Shades (Poison)
            {"G_Sport_Checkered"    , "", 75, "", 0},  // Sport Shades (Style)
            {"G_Sport_Greenblack"   , "", 75, "", 0},  // Sport Shades (Yetti)
            {"G_Sport_Red"          , "", 75, "", 0},  // Sport Shades (Fire)
            {"G_Squares"            , "", 50, "", 0},  // Square Spectacles
            {"G_Squares_Tinted"     , "", 50, "", 0},  // Square Shades
            {"G_Spectacles"         , "", 50, "", 0},  // Spectacle Glasses
            {"G_Spectacles_Tinted"  , "", 50, "", 0},  // Tinted Spectacles
            {"G_Aviator"            , "", 100, "", 0},  // Aviator Glasses
            {"G_Lady_Blue"          , "", 100, "", 0},  // Ladies Shades
            {"G_Tactical_Clear"     , "", 100, "", 0},  // Tactical Glasses
            {"G_EyeProtectors_F"    , "", 150, "", 0},  // Safety Goggles -- DLC: Laws of War
            {"G_Respirator_white_F" , "", 400, "", 0},  // Respirator (White) -- DLC: Laws of War
            {"G_Respirator_yellow_F", "", 400, "", 0},  // Respirator (Yellow) -- DLC: Laws of War
            {"G_WirelessEarpiece_F" , "", 300, "", 0},  // Wireless Earpiece -- DLC: Laws of War
            {"G_I_Diving"           , "", 500, "dive", 0}  // Diving Goggles [AAF] (licence dive)
        };
    };
};

class ClothingShops
{
    class civ
    {
        name = "Clothing Store";
        side = "civ";
        licence = "";
        level = 0;
        lists[] = { "civ_headgear", "civ_goggles" };  // shared: ClothingLists
        uniforms[] = {
            {"U_C_Poloshirt_blue"              , "", 250, "", 0},  // Commoner Clothes (Blue)
            {"U_C_Poloshirt_burgundy"          , "", 275, "", 0},  // Commoner Clothes (Burgundy)
            {"U_C_Poloshirt_redwhite"          , "", 150, "", 0},  // Commoner Clothes (Red-White)
            {"U_C_Poloshirt_salmon"            , "", 175, "", 0},  // Commoner Clothes (Salmon)
            {"U_C_Poloshirt_stripped"          , "", 125, "", 0},  // Commoner Clothes (Striped)
            {"U_C_Poloshirt_tricolour"         , "", 350, "", 0},  // Commoner Clothes (Tricolor)
            {"U_C_Poor_1"                      , "", 500, "", 0},  // Worn Clothes
            {"U_C_WorkerCoveralls"             , "", 450, "", 0},  // Worker Coveralls
            {"U_C_Man_casual_1_F"              , "", 600, "", 0},  // Casual Clothes (Navy) -- DLC: Apex
            {"U_C_Man_casual_2_F"              , "", 500, "", 0},  // Casual Clothes (Blue) -- DLC: Apex
            {"U_C_Man_casual_3_F"              , "", 500, "", 0},  // Casual Clothes (Green) -- DLC: Apex
            {"U_C_Man_casual_4_F"              , "", 500, "", 0},  // Summer Clothes (Sky) -- DLC: Apex
            {"U_C_Man_casual_5_F"              , "", 500, "", 0},  // Summer Clothes (Yellow) -- DLC: Apex
            {"U_C_Man_casual_6_F"              , "", 500, "", 0},  // Summer Clothes (Red) -- DLC: Apex
            {"U_C_man_sport_1_F"               , "", 500, "", 0},  // Sport Clothes (Beach) -- DLC: Apex
            {"U_C_man_sport_2_F"               , "", 300, "", 0},  // Sport Clothes (Orange) -- DLC: Apex
            {"U_C_man_sport_3_F"               , "", 300, "", 0},  // Sport Clothes (Blue) -- DLC: Apex
            {"U_C_ArtTShirt_01_v1_F"           , "", 300, "", 0},  // Casual Clothes (Art of War) -- DLC: Contact
            {"U_C_ArtTShirt_01_v2_F"           , "", 300, "", 0},  // Casual Clothes (Drones) -- DLC: Contact
            {"U_C_ArtTShirt_01_v4_F"           , "", 300, "", 0},  // Casual Clothes (Exhibition) -- DLC: Contact
            {"U_C_ArtTShirt_01_v6_F"           , "", 300, "", 0},  // Casual Clothes (Abstract) -- DLC: Contact
            {"U_OrestesBody"                   , "", 1100, "", 0},  // Jacket and Shorts
            {"U_C_Uniform_Farmer_01_F"         , "", 400, "", 0},  // Farmer Outfit -- DLC: Contact
            {"U_C_Mechanic_01_F"               , "", 700, "", 0},  // Mechanic Clothes -- DLC: Laws of War
            {"U_C_ConstructionCoverall_Black_F", "", 600, "", 0},  // Construction Coverall (Black) -- DLC: Laws of War
            {"U_C_ConstructionCoverall_Blue_F" , "", 600, "", 0},  // Construction Coverall (Blue) -- DLC: Laws of War
            {"U_C_ConstructionCoverall_Red_F"  , "", 600, "", 0},  // Construction Coverall (Red) -- DLC: Laws of War
            {"U_C_ConstructionCoverall_Vrana_F", "", 600, "", 0},  // Construction Coverall (Vrana) -- DLC: Laws of War
            {"U_C_Driver_1_black"              , "", 800, "", 0},  // Driver Coverall (Black) -- DLC: Karts
            {"U_C_Driver_1_blue"               , "", 800, "", 0},  // Driver Coverall (Blue) -- DLC: Karts
            {"U_C_Driver_1_red"                , "", 800, "", 0},  // Driver Coverall (Red) -- DLC: Karts
            {"U_C_Driver_1_white"              , "", 800, "", 0},  // Driver Coverall (White) -- DLC: Karts
            {"U_C_Driver_2"                    , "", 800, "", 0},  // Driver Coverall (Bluking) -- DLC: Karts
            {"U_C_Driver_3"                    , "", 800, "", 0},  // Driver Coverall (Redstone) -- DLC: Karts
            {"U_C_Scientist"                   , "", 900, "", 0},  // Scientist Clothes
            {"U_C_Uniform_Scientist_01_F"      , "", 900, "", 0},  // Scientist Outfit (Formal, White) -- DLC: Contact
            {"U_C_Uniform_Scientist_02_F"      , "", 900, "", 0},  // Scientist Outfit (Informal, Black) -- DLC: Contact
            {"U_C_Journalist"                  , "", 1200, "", 0},  // Journalist Clothes
            {"U_C_HunterBody_grn"              , "", 1500, "", 0},  // Hunting Clothes
            {"U_Rangemaster"                   , "", 1250, "", 0},  // Rangemaster Suit
            {"U_Competitor"                    , "", 1000, "", 0},  // Competitor Suit
            {"U_C_FormalSuit_01_black_F"       , "", 1500, "", 0},  // Formal Suit (Black) -- DLC: Contact
            {"U_C_FormalSuit_01_blue_F"        , "", 1500, "", 0},  // Formal Suit (Blue) -- DLC: Contact
            {"U_C_FormalSuit_01_gray_F"        , "", 1500, "", 0},  // Formal Suit (Gray) -- DLC: Contact
            {"U_C_FormalSuit_01_khaki_F"       , "", 1500, "", 0},  // Formal Suit (Khaki) -- DLC: Contact
            {"U_C_FormalSuit_01_tshirt_black_F", "", 1500, "", 0},  // Formal Suit (T-Shirt, Black) -- DLC: Contact
            {"U_C_FormalSuit_01_tshirt_gray_F" , "", 1500, "", 0},  // Formal Suit (T-Shirt, Gray) -- DLC: Contact
            {"U_C_CBRN_Suit_01_Blue_F"         , "", 3000, "", 0},  // CBRN Suit (Blue) -- DLC: Contact
            {"U_C_CBRN_Suit_01_White_F"        , "", 3000, "", 0},  // CBRN Suit (White) -- DLC: Contact
            {"U_I_Wetsuit"                     , "", 2500, "dive", 0}  // Wetsuit [AAF] (licence dive)
        };
        backpacks[] = {
            {"B_Messenger_Black_F"                   , "", 1500, "", 0},  // Messenger Bag (Black) (+4 carry) -- DLC: Laws of War
            {"B_Messenger_Coyote_F"                  , "", 1500, "", 0},  // Messenger Bag (Coyote) (+4 carry) -- DLC: Laws of War
            {"B_Messenger_Gray_F"                    , "", 1500, "", 0},  // Messenger Bag (Gray) (+4 carry) -- DLC: Laws of War
            {"B_Messenger_Olive_F"                   , "", 1500, "", 0},  // Messenger Bag (Olive) (+4 carry) -- DLC: Laws of War
            {"B_LegStrapBag_black_F"                 , "", 1000, "", 0},  // Leg Strap Bag (Black) (+3 carry) -- DLC: Laws of War
            {"B_LegStrapBag_coyote_F"                , "", 1000, "", 0},  // Leg Strap Bag (Coyote) (+3 carry) -- DLC: Laws of War
            {"B_CivilianBackpack_01_Everyday_Astra_F", "", 4000, "", 0},  // Everyday Backpack (Astra) (+12 carry) -- DLC: Art of War
            {"B_CivilianBackpack_01_Everyday_Black_F", "", 4000, "", 0},  // Everyday Backpack (Black) (+12 carry) -- DLC: Art of War
            {"B_CivilianBackpack_01_Everyday_Vrana_F", "", 4000, "", 0},  // Everyday Backpack (Vrana) (+12 carry) -- DLC: Art of War
            {"B_CivilianBackpack_01_Sport_Blue_F"    , "", 4000, "", 0},  // Sports Backpack (Blue) (+12 carry) -- DLC: Art of War
            {"B_CivilianBackpack_01_Sport_Green_F"   , "", 4000, "", 0},  // Sports Backpack (Green) (+12 carry) -- DLC: Art of War
            {"B_CivilianBackpack_01_Sport_Red_F"     , "", 4000, "", 0},  // Sports Backpack (Red) (+12 carry) -- DLC: Art of War
            {"B_AssaultPack_blk"                     , "", 2500, "", 0},  // Assault Pack (Black) (+6 carry)
            {"B_AssaultPack_cbr"                     , "", 2500, "", 0},  // Assault Pack (Coyote) (+6 carry)
            {"B_FieldPack_blk"                       , "", 3000, "", 0},  // Field Pack (Black) (+10 carry)
            {"B_FieldPack_cbr"                       , "", 3000, "", 0},  // Field Pack (Coyote) (+10 carry)
            {"B_Kitbag_cbr"                          , "", 4500, "", 0},  // Kitbag (Coyote) (+14 carry)
            {"B_Kitbag_tan"                          , "", 4500, "", 0},  // Kitbag (Tan) (+14 carry)
            {"B_Carryall_blk"                        , "", 6500, "", 0},  // Carryall Backpack (Black) (+20 carry)
            {"B_Carryall_cbr"                        , "", 6500, "", 0}  // Carryall Backpack (Coyote) (+20 carry)
        };
    };

    class rebel
    {
        name = "Rebel Clothing";
        side = "civ";
        licence = "rebel";
        level = 0;
        lists[] = { "civ_headgear", "civ_goggles" };  // shared: ClothingLists
        uniforms[] = {
            {"U_BG_Guerilla1_1"             , "", 5000, "", 0},  // Guerilla Garment
            {"U_BG_Guerilla1_2_F"           , "", 5000, "", 0},  // Guerilla Garment (Olive) -- DLC: Laws of War
            {"U_BG_Guerilla2_1"             , "", 5000, "", 0},  // Guerilla Outfit (Plain, Dark)
            {"U_BG_Guerilla2_2"             , "", 5000, "", 0},  // Guerilla Outfit (Pattern)
            {"U_BG_Guerilla2_3"             , "", 5000, "", 0},  // Guerilla Outfit (Plain, Light)
            {"U_BG_Guerilla3_1"             , "", 5500, "", 0},  // Guerilla Smocks
            {"U_BG_Guerrilla_6_1"           , "", 5000, "", 0},  // Guerilla Apparel
            {"U_BG_leader"                  , "", 7500, "", 0},  // Guerilla Uniform
            {"U_I_G_resistanceLeader_F"     , "", 11500, "", 0},  // Combat Fatigues (Stavrou)
            {"U_I_G_Story_Protagonist_F"    , "", 7500, "", 0},  // Worn Combat Fatigues (Kerry)
            {"U_I_C_Soldier_Para_1_F"       , "", 7500, "", 0},  // Paramilitary Garb (Tee) -- DLC: Apex
            {"U_I_C_Soldier_Para_2_F"       , "", 7500, "", 0},  // Paramilitary Garb (Jacket) -- DLC: Apex
            {"U_I_C_Soldier_Para_3_F"       , "", 7500, "", 0},  // Paramilitary Garb (Shirt) -- DLC: Apex
            {"U_I_C_Soldier_Para_4_F"       , "", 7500, "", 0},  // Paramilitary Garb (Tank Top) -- DLC: Apex
            {"U_I_C_Soldier_Para_5_F"       , "", 7500, "", 0},  // Paramilitary Garb (Shorts) -- DLC: Apex
            {"U_I_L_Uniform_01_camo_F"      , "", 7500, "", 0},  // Deserter Clothes (Jacket) -- DLC: Contact
            {"U_I_L_Uniform_01_deserter_F"  , "", 7500, "", 0},  // Deserter Clothes (T-Shirt) -- DLC: Contact
            {"U_I_CombatUniform"            , "", 10000, "", 0},  // Combat Fatigues [AAF]
            {"U_I_CombatUniform_shortsleeve", "", 10000, "", 0},  // Combat Fatigues [AAF] (Rolled-up)
            {"U_I_E_Uniform_01_F"           , "", 10000, "", 0},  // Combat Fatigues [LDF] -- DLC: Contact
            {"U_I_E_Uniform_01_sweater_F"   , "", 10000, "", 0},  // Combat Fatigues (Sweater) [LDF] -- DLC: Contact
            {"U_B_CombatUniform_mcam_wdl_f" , "", 10000, "", 0},  // Combat Fatigues (Woodland) -- DLC: Contact
            {"U_I_GhillieSuit"              , "", 17500, "", 0},  // Ghillie Suit [AAF]
            {"U_I_FullGhillie_lsh"          , "", 17500, "", 0},  // Full Ghillie (Lush) [AAF] -- DLC: Marksmen
            {"U_O_SpecopsUniform_ocamo"     , "", 17500, "", 0}  // Recon Fatigues (Hex)
        };
        headgear[] = {
            {"H_Shemag_olive"       , "", 850, "", 0},  // Shemag (Olive)
            {"H_Shemag_olive_hs"    , "", 850, "", 0},  // Shemag (Olive, Headset)
            {"H_ShemagOpen_khk"     , "", 800, "", 0},  // Shemag (White)
            {"H_ShemagOpen_tan"     , "", 850, "", 0},  // Shemag (Tan)
            {"H_Bandanna_khk"       , "", 500, "", 0},  // Bandana (Khaki)
            {"H_Bandanna_khk_hs"    , "", 500, "", 0},  // Bandana (Headset)
            {"H_Bandanna_camo"      , "", 500, "", 0},  // Bandana (Woodland)
            {"H_Bandanna_cbr"       , "", 500, "", 0},  // Bandana (Coyote)
            {"H_Bandanna_sgg"       , "", 500, "", 0},  // Bandana (Sage)
            {"H_Booniehat_khk"      , "", 650, "", 0},  // Boonie Hat (Khaki)
            {"H_Booniehat_oli"      , "", 650, "", 0},  // Boonie Hat (Olive)
            {"H_Booniehat_mgrn"     , "", 650, "", 0},  // Boonie Hat (Green) -- DLC: Contact
            {"H_Booniehat_wdl"      , "", 650, "", 0},  // Boonie Hat (Woodland) -- DLC: Contact
            {"H_Booniehat_dgtl"     , "", 650, "", 0},  // Boonie Hat [AAF]
            {"H_MilCap_grn"         , "", 600, "", 0},  // Military Cap (Green) -- DLC: Contact
            {"H_MilCap_wdl"         , "", 600, "", 0},  // Military Cap (Woodland) -- DLC: Contact
            {"H_MilCap_dgtl"        , "", 600, "", 0},  // Military Cap [AAF]
            {"H_Watchcap_camo"      , "", 400, "", 0},  // Beanie (Green)
            {"H_Cap_oli_hs"         , "", 300, "", 0},  // Cap (Olive, Headset)
            {"H_HelmetIA"           , "", 6000, "", 0},  // Modular Helmet
            {"H_HelmetB_plain_wdl"  , "", 6000, "", 0},  // Combat Helmet (Woodland) -- DLC: Contact
            {"H_HelmetHBK_F"        , "", 6000, "", 0},  // Advanced Modular Helmet (Olive) -- DLC: Contact
            {"H_HelmetHBK_headset_F", "", 6000, "", 0}  // Advanced Modular Helmet -- DLC: Contact
        };
        goggles[] = {
            {"G_Balaclava_blk"       , "", 2000, "", 0},  // Balaclava (Black)
            {"G_Balaclava_oli"       , "", 2000, "", 0},  // Balaclava (Olive)
            {"G_Balaclava_combat"    , "", 2000, "", 0},  // Balaclava (Combat Goggles)
            {"G_Balaclava_lowprofile", "", 2000, "", 0},  // Balaclava (Low Profile Goggles)
            {"G_Bandanna_blk"        , "", 1500, "", 0},  // Bandana (Black)
            {"G_Bandanna_oli"        , "", 1500, "", 0},  // Bandana (Olive)
            {"G_Bandanna_khk"        , "", 1500, "", 0},  // Bandana (Khaki)
            {"G_Bandanna_tan"        , "", 1500, "", 0},  // Bandana (Tan)
            {"G_Bandanna_shades"     , "", 1500, "", 0},  // Bandana (Shades)
            {"G_Combat"              , "", 1000, "", 0},  // Combat Goggles
            {"G_Lowprofile"          , "", 1000, "", 0}  // Low Profile Goggles
        };
        vests[] = {
            {"V_BandollierB_cbr"               , "", 4500, "", 0},  // Slash Bandolier (Coyote)
            {"V_BandollierB_khk"               , "", 4500, "", 0},  // Slash Bandolier (Khaki)
            {"V_BandollierB_oli"               , "", 4500, "", 0},  // Slash Bandolier (Olive)
            {"V_BandollierB_rgr"               , "", 4500, "", 0},  // Slash Bandolier (Green)
            {"V_Chestrig_khk"                  , "", 6500, "", 0},  // Chest Rig (Khaki)
            {"V_Chestrig_oli"                  , "", 6500, "", 0},  // Chest Rig (Olive)
            {"V_Chestrig_rgr"                  , "", 6500, "", 0},  // Chest Rig (Green)
            {"V_TacChestrig_grn_F"             , "", 6500, "", 0},  // Tactical Chest Rig (Green) -- DLC: Apex
            {"V_TacChestrig_oli_F"             , "", 6500, "", 0},  // Tactical Chest Rig (Olive) -- DLC: Apex
            {"V_TacChestrig_cbr_F"             , "", 6500, "", 0},  // Tactical Chest Rig (Coyote) -- DLC: Apex
            {"V_HarnessO_brn"                  , "", 7500, "", 0},  // LBV Harness
            {"V_HarnessOGL_brn"                , "", 6000, "", 0},  // LBV Grenadier Harness
            {"V_SmershVest_01_F"               , "", 7500, "", 0},  // Kipchak Vest -- DLC: Contact
            {"V_TacVest_khk"                   , "", 12500, "", 0},  // Tactical Vest (Khaki)
            {"V_TacVest_oli"                   , "", 12500, "", 0},  // Tactical Vest (Olive)
            {"V_TacVest_camo"                  , "", 12500, "", 0},  // Tactical Vest (Camo)
            {"V_TacVest_brn"                   , "", 12500, "", 0},  // Tactical Vest (Brown)
            {"V_I_G_resistanceLeader_F"        , "", 12500, "", 0},  // Tactical Vest (Stavrou)
            {"V_PlateCarrierIA1_dgtl"          , "", 25000, "", 0},  // GA Carrier Lite (Digital)
            {"V_PlateCarrierIA2_dgtl"          , "", 25000, "", 0},  // GA Carrier Rig (Digital)
            {"V_CarrierRigKBT_01_light_Olive_F", "", 25000, "", 0},  // Modular Carrier Lite (Olive) -- DLC: Contact
            {"V_PlateCarrier1_wdl"             , "", 25000, "", 0}  // Carrier Lite (Woodland) -- DLC: Contact
        };
        backpacks[] = {
            {"B_Kitbag_cbr"             , "", 4500, "", 0},  // Kitbag (Coyote)
            {"B_LegStrapBag_olive_F"    , "", 1000, "", 0},  // Leg Strap Bag (Olive) (+3 carry) -- DLC: Laws of War
            {"B_AssaultPack_khk"        , "", 2500, "", 0},  // Assault Pack (Khaki) (+6 carry)
            {"B_AssaultPack_rgr"        , "", 2500, "", 0},  // Assault Pack (Green) (+6 carry)
            {"B_AssaultPack_sgg"        , "", 2500, "", 0},  // Assault Pack (Sage) (+6 carry)
            {"B_AssaultPack_wdl_F"      , "", 2500, "", 0},  // Assault Pack (Woodland) (+6 carry) -- DLC: Contact (Livonia)
            {"B_FieldPack_khk"          , "", 3000, "", 0},  // Field Pack (Khaki) (+10 carry)
            {"B_FieldPack_oli"          , "", 3000, "", 0},  // Field Pack (Olive) (+10 carry)
            {"B_FieldPack_green_F"      , "", 3000, "", 0},  // Field Pack (Green) (+10 carry) -- DLC: Contact (Livonia)
            {"B_FieldPack_taiga_F"      , "", 3000, "", 0},  // Field Pack (Taiga) (+10 carry) -- DLC: Contact (Livonia)
            {"B_TacticalPack_rgr"       , "", 4000, "", 0},  // Tactical Backpack (Green) (+12 carry)
            {"B_TacticalPack_oli"       , "", 4000, "", 0},  // Tactical Backpack (Olive) (+12 carry)
            {"B_ViperLightHarness_khk_F", "", 4500, "", 0},  // Viper Light Harness (Khaki) (+13 carry) -- DLC: Apex
            {"B_ViperLightHarness_oli_F", "", 4500, "", 0},  // Viper Light Harness (Olive) (+13 carry) -- DLC: Apex
            {"B_Kitbag_rgr"             , "", 4500, "", 0},  // Kitbag (Green) (+14 carry)
            {"B_Kitbag_sgg"             , "", 4500, "", 0},  // Kitbag (Sage) (+14 carry)
            {"B_Carryall_khk"           , "", 6500, "", 0},  // Carryall Backpack (Khaki) (+20 carry)
            {"B_Carryall_oli"           , "", 6500, "", 0},  // Carryall Backpack (Olive) (+20 carry)
            {"B_Carryall_green_F"       , "", 6500, "", 0},  // Carryall Backpack (Green) (+20 carry) -- DLC: Contact (Livonia)
            {"B_Carryall_taiga_F"       , "", 6500, "", 0},  // Carryall Backpack (Taiga) (+20 carry) -- DLC: Contact (Livonia)
            {"B_Carryall_wdl_F"         , "", 6500, "", 0}  // Carryall Backpack (Woodland) (+20 carry) -- DLC: Contact (Livonia)
        };
    };

    // Hex, green hex, Syndikat and Spetsnaz, priced 1.5x rebel (docs/CLOTHING.md),
    // and the cartel backpacks (docs/BACKPACKS.md). At the cartel_trader NPCs.
    class cartel
    {
        name = "Cartel Clothing";
        side = "civ";
        licence = "cartel";
        level = 0;
        lists[] = { "civ_headgear", "civ_goggles" };  // shared: ClothingLists
        uniforms[] = {
            {"U_I_C_Soldier_Camo_F"        , "", 11250, "", 0},  // Syndikat Uniform -- DLC: Apex
            {"U_O_CombatUniform_ocamo"     , "", 15000, "", 0},  // Fatigues (Hex) [CSAT]
            {"U_O_T_Soldier_F"             , "", 15000, "", 0},  // Fatigues (Green Hex) [CSAT] -- DLC: Apex
            {"U_O_officer_noInsignia_hex_F", "", 15000, "", 0},  // Light Fatigues (Hex)
            {"U_O_SpecopsUniform_ocamo"    , "", 15000, "", 0},  // Recon Fatigues (Hex)
            {"U_O_OfficerUniform_ocamo"    , "", 15000, "", 0},  // Officer Fatigues (Hex)
            {"U_O_T_Officer_F"             , "", 15000, "", 0},  // Officer Fatigues (Green Hex) [CSAT] -- DLC: Apex
            {"U_O_R_Gorka_01_F"            , "", 15000, "", 0},  // Granit-B Suit -- DLC: Contact
            {"U_O_R_Gorka_01_brown_F"      , "", 15000, "", 0},  // Granit-B Suit (Weathered) -- DLC: Contact
            {"U_O_R_Gorka_01_camo_F"       , "", 15000, "", 0},  // Granit-T Suit -- DLC: Contact
            {"U_O_V_Soldier_Viper_F"       , "", 30000, "", 0},  // Special Purpose Suit (Green Hex) -- DLC: Apex
            {"U_O_V_Soldier_Viper_hex_F"   , "", 30000, "", 0},  // Special Purpose Suit (Hex) -- DLC: Apex
            {"U_O_GhillieSuit"             , "", 26250, "", 0},  // Ghillie Suit [CSAT]
            {"U_O_T_Sniper_F"              , "", 15000, "", 0},  // Ghillie Suit (Green Hex) [CSAT] -- DLC: Apex
            {"U_O_FullGhillie_ard"         , "", 26250, "", 0}  // Full Ghillie (Arid) [CSAT] -- DLC: Marksmen
        };
        headgear[] = {
            {"H_MilCap_ocamo"                 , "", 900, "", 0},  // Military Cap (Hex)
            {"H_MilCap_ghex_F"                , "", 900, "", 0},  // Military Cap (Green Hex) -- DLC: Apex
            {"H_Cap_brn_SPECOPS"              , "", 450, "", 0},  // Cap [OPFOR]
            {"H_Beret_CSAT_01_F"              , "", 1500, "", 0},  // Beret (Red) [CSAT] -- DLC: Old Man
            {"H_HelmetO_ocamo"                , "", 12000, "", 0},  // Protector Helmet (Hex)
            {"H_HelmetO_ghex_F"               , "", 12000, "", 0},  // Protector Helmet (Green Hex) -- DLC: Apex
            {"H_HelmetSpecO_ocamo"            , "", 15000, "", 0},  // Assassin Helmet (Hex)
            {"H_HelmetSpecO_ghex_F"           , "", 15000, "", 0},  // Assassin Helmet (Green Hex) -- DLC: Apex
            {"H_HelmetLeaderO_ocamo"          , "", 18000, "", 0},  // Defender Helmet (Hex)
            {"H_HelmetLeaderO_ghex_F"         , "", 18000, "", 0},  // Defender Helmet (Green Hex) -- DLC: Apex
            {"H_HelmetAggressor_F"            , "", 15000, "", 0},  // Avenger Helmet -- DLC: Contact
            {"H_HelmetAggressor_cover_F"      , "", 15000, "", 0},  // Avenger Helmet (Cover B) -- DLC: Contact
            {"H_HelmetAggressor_cover_taiga_F", "", 15000, "", 0},  // Avenger Helmet (Cover T) -- DLC: Contact
            {"H_HelmetO_ViperSP_hex_F"        , "", 18000, "", 0},  // Special Purpose Helmet (Hex) -- DLC: Apex
            {"H_HelmetO_ViperSP_ghex_F"       , "", 18000, "", 0}  // Special Purpose Helmet (Green Hex) -- DLC: Apex
        };
        goggles[] = {
            {"G_Bandanna_Syndikat1"               , "", 2250, "", 0},  // Bandana (Skull) [Syndikat]
            {"G_Bandanna_Syndikat2"               , "", 2250, "", 0},  // Bandana [Syndikat]
            {"G_Tactical_Black"                   , "", 150, "", 0},  // Tactical Shades
            {"G_Combat_Goggles_tna_F"             , "", 1500, "", 0},  // Combat Goggles (Green) -- DLC: Apex
            {"G_Balaclava_TI_blk_F"               , "", 6000, "", 0},  // Stealth Balaclava (Black) -- DLC: Apex
            {"G_Balaclava_TI_G_blk_F"             , "", 6000, "", 0},  // Stealth Balaclava (Black, Goggles) -- DLC: Apex
            {"G_Balaclava_TI_tna_F"               , "", 6000, "", 0},  // Stealth Balaclava (Green) -- DLC: Apex
            {"G_Balaclava_TI_G_tna_F"             , "", 6000, "", 0},  // Stealth Balaclava (Green, Goggles) -- DLC: Apex
            {"G_AirPurifyingRespirator_02_black_F", "", 4500, "", 0},  // APR (Black) [CSAT] -- DLC: Contact
            {"G_AirPurifyingRespirator_02_olive_F", "", 4500, "", 0},  // APR (Olive) [CSAT] -- DLC: Contact
            {"G_AirPurifyingRespirator_02_sand_F" , "", 4500, "", 0}  // APR (Sand) [CSAT] -- DLC: Contact
        };
        vests[] = {
            {"V_BandollierB_ghex_F"            , "", 6750, "", 0},  // Slash Bandolier (Green Hex) -- DLC: Apex
            {"V_HarnessO_ghex_F"               , "", 11250, "", 0},  // LBV Harness (Green Hex) -- DLC: Apex
            {"V_HarnessOGL_ghex_F"             , "", 9000, "", 0},  // LBV Grenadier Harness (Green Hex) -- DLC: Apex
            {"V_TacVestIR_blk"                 , "", 18750, "", 0},  // Raven Vest
            {"V_SmershVest_01_radio_F"         , "", 11250, "", 0},  // Kipchak Vest (Tactical Radio) -- DLC: Contact
            {"V_CarrierRigKBT_01_Olive_F"      , "", 37500, "", 0},  // Modular Carrier Vest (Olive) -- DLC: Contact
            {"V_CarrierRigKBT_01_heavy_Olive_F", "", 37500, "", 0},  // Modular Carrier GL Rig (Olive) -- DLC: Contact
            {"V_PlateCarrierIAGL_oli"          , "", 75000, "", 0},  // GA Carrier GL Rig (Olive) -- DLC: Marksmen
            {"V_PlateCarrierSpec_rgr"          , "", 52500, "", 0},  // Carrier Special Rig (Green) -- DLC: Marksmen
            {"V_PlateCarrierH_CTRG"            , "", 45000, "", 0}  // CTRG Plate Carrier Rig Mk.2 (Heavy)
        };
        backpacks[] = {
            {"B_AssaultPack_ocamo"       , "", 2500, "", 0},  // Assault Pack (Hex) (+6 carry)
            {"B_AssaultPack_dgtl"        , "", 2500, "", 0},  // Assault Pack (Digital) (+6 carry)
            {"B_FieldPack_ocamo"         , "", 3000, "", 0},  // Field Pack (Hex) (+10 carry)
            {"B_FieldPack_ghex_F"        , "", 3000, "", 0},  // Field Pack (Green Hex) (+10 carry) -- DLC: Apex
            {"B_TacticalPack_ocamo"      , "", 4000, "", 0},  // Tactical Backpack (Hex) (+12 carry)
            {"B_ViperLightHarness_hex_F" , "", 4500, "", 0},  // Viper Light Harness (Hex) (+13 carry) -- DLC: Apex
            {"B_ViperLightHarness_ghex_F", "", 4500, "", 0},  // Viper Light Harness (Green Hex) (+13 carry) -- DLC: Apex
            {"B_ViperHarness_hex_F"      , "", 5500, "", 0},  // Viper Harness (Hex) (+16 carry) -- DLC: Apex
            {"B_ViperHarness_ghex_F"     , "", 5500, "", 0},  // Viper Harness (Green Hex) (+16 carry) -- DLC: Apex
            {"B_ViperHarness_khk_F"      , "", 5500, "", 0},  // Viper Harness (Khaki) (+16 carry) -- DLC: Apex
            {"B_ViperHarness_oli_F"      , "", 5500, "", 0},  // Viper Harness (Olive) (+16 carry) -- DLC: Apex
            {"B_Carryall_ocamo"          , "", 6500, "", 0},  // Carryall Backpack (Hex) (+20 carry)
            {"B_Carryall_ghex_F"         , "", 6500, "", 0},  // Carryall Backpack (Green Hex) (+20 carry) -- DLC: Apex
            {"B_Bergen_hex_F"            , "", 9000, "", 0},  // Bergen Backpack (Hex) (+24 carry) -- DLC: Apex
            {"B_Bergen_dgtl_F"           , "", 9000, "", 0}  // Bergen Backpack (Digital) (+24 carry) -- DLC: Apex
        };
    };

    class cop
    {
        name = "Police Uniforms";
        side = "cop";
        licence = "";
        level = 0;
        lists[] = { "civ_headgear", "civ_goggles" };
        uniforms[] = {
            {"U_Rangemaster"      , "", 25, "", 0},  // Rangemaster Suit
            {"U_B_HeliPilotCoveralls", "", 100, "cAir", 1},  // Heli Pilot Coveralls
            {"U_B_Wetsuit", "", 100, "cg", 1},  // Wetsuit
            {"U_B_CombatUniform_mcam_tshirt", "", 150, "csrg", 2},  // Combat Fatigues (MTP) (Tee)
            {"U_B_CombatUniform_mcam", "", 250, "csrg", 2},  // Combat Fatigues (MTP)
            {"U_B_CombatUniform_mcam_vest", "", 350, "csrg", 2} // Recon Fatigues (MTP)
        };
        headgear[] = {
            {"H_Cap_police"  , "", 25, "", 0},  // Cap (Police)
            {"H_Cap_blk_Syndikat_F", "", 25, "", 0},  // Cap (Black)
            {"H_Watchcap_blk", "", 25, "", 0},  // Beanie (Black)
            {"H_Beret_blk", "", 50, "", 1},  // Beret (Black)
            {"H_Beret_02" , "", 75, "", 5},  // Beret [NATO] - Command
            {"H_Beret_Colonel", "", 100, "", 8}, // Beret [NATO] (Colonel) - Cabinet
            {"H_CrewHelmetHeli_B", "", 200, "", 4},  // Heli Crew Helmet [NATO]
            {"H_PilotHelmetFighter_B", "", 300, "", 6},  // Pilot Helmet [NATO]
            {"H_PilotHelmetHeli_B", "", 300, "", 2}  // Heli Pilot Helmet [NATO]
        };
        goggles[] = {
            {"G_Aviator"     , "", 50, "", 0},  // Aviator Glasses
            {"G_Shades_Black", "", 50, "", 0},  // Shades (Black)
            {"G_Spectacles", "", 50, "", 0}, // Spectacle Glasses
            {"G_Spectacles_Tinted", "", 50, "", 0}, // Spectacle Glasses (Tinted)
            {"G_Squares", "", 50, "", 0}, // Square Spectacles
            {"G_Squares_Tinted", "", 50, "", 0}, // Square Shades 
            {"G_Tactical_Black", "", 50, "", 0},  // Tactical Glasses (Black)
            {"G_B_Diving", "", 100, "", 1},  // Diving Goggles
            {"G_Balaclava_TI_blk_F", "", 150, "", 2}  // Stealth Balaclava (Black)
        };
        vests[] = {
            {"V_Rangemaster_belt"  , "", 800, "", 0},  // Rangemaster Belt
            {"V_TacVest_blk_POLICE", "", 1500, "", 1},  // Tactical Vest (Police)
            {"V_RebreatherB"     , "", 2000, "", 2},  // Rebreather (Black)
            {"V_PlateCarrier1_blk", "", 3500, "", 1},  // Carrier Lite (Black)
            {"V_PlateCarrier2_blk" , "", 3500, "", 3},  // Carrier Rig (Black)
            {"V_PlateCarrierGL_blk", "", 4000, "", 6},  // Carrier GL Rig (Black)
            {"V_PlateCarrierSpec_blk", "", 5000, "", 6}  // Carrier Special Rig (Black)
        };
        backpacks[] = {
            {"B_Carryall_blk"   , "", 1500, "", 0}  // Carryall Backpack (Black)
        };
    };

    class medic
    {
        name = "EMS Uniforms";
        side = "medic";
        licence = "";
        level = 0;
        lists[] = { "civ_headgear", "civ_goggles" };
        uniforms[] = {
            {"U_C_Paramedic_01_F", "", 25, "", 0},  // Paramedic Outfit -- DLC: Laws of War
            {"U_Rangemaster"     , "", 25, "", 0}  // Rangemaster Suit
        };
        headgear[] = {
            {"H_Cap_blk"    , "", 25, "", 0},  // Cap (Black)
            {"H_Cap_marshal", "", 25, "", 2}  // Marshal Cap
        };
        goggles[] = {
            {"G_Aviator", "", 50, "", 0}  // Aviator Glasses
        };
        vests[] = {
            {"V_Safety_yellow_F", "", 100, "", 0},  // Safety Vest (Yellow) -- DLC: Laws of War
            {"V_Safety_orange_F", "", 100, "", 0}  // Safety Vest (Orange) -- DLC: Laws of War
        };
        backpacks[] = {
            {"B_Carryall_blk"   , "", 1500, "", 0}  // Carryall Backpack (Black)
        };
    };
};

// Uniform textures by group, applied while the uniform is worn (its main
// texture, hidden selection 0; ALife_fnc_applySkins). Placeholder cop and
// medic textures are recoloured vanilla (tools/textures/make_placeholders.py):
// drop the real PAAs in at the same paths under textures\uniforms\.
//
//   cop / medic: rows {uniform classname, texture}
//   gang:        rows {gang tag ("" = any gang), uniform classname, texture},
//                for civilians in a gang (the website's gangs); a row naming
//                the player's own tag wins over a "" row

class UniformTextures
{
    class cop
    {
        textures[] = {
            {"U_Rangemaster", "textures\uniforms\cop_uniform.paa"}  // Rangemaster Suit
        };
    };
    class medic
    {
        textures[] = {
            {"U_Rangemaster", "textures\uniforms\medic_uniform.paa"}  // Rangemaster Suit
        };
    };
    class gang
    {
        textures[] = {
            // {"", "U_IG_Guerilla1_1", "textures\uniforms\gang_guerilla.paa"},   // every gang
            // {"TDA", "U_IG_Guerilla1_1", "textures\uniforms\gang_tda.paa"}      // one gang, by tag
        };
    };
};

// Extra carry weight from the backpack you're wearing, on top of
// CfgALife >> carryWeight (and the Strong Back perk): ALife_fnc_carryWeight.
// One line per backpack class -- wherever it came from (a shop, a locker,
// the ground). A backpack not listed here adds nothing.
class BackpackCarry
{
    B_LegStrapBag_black_F =                  3;   // Leg Strap Bag (Black) (80)
    B_LegStrapBag_coyote_F =                 3;   // Leg Strap Bag (Coyote) (80)
    B_LegStrapBag_olive_F =                  3;   // Leg Strap Bag (Olive) (80)
    B_RadioBag_01_black_F =                  3;   // Radio Pack (Black) (80)
    B_RadioBag_01_digi_F =                   3;   // Radio Pack (Digital) [AAF] (80)
    B_RadioBag_01_eaf_F =                    3;   // Radio Pack (Geometric) [LDF] (80)
    B_RadioBag_01_ghex_F =                   3;   // Radio Pack (Green Hex) [CSAT] (80)
    B_RadioBag_01_hex_F =                    3;   // Radio Pack (Hex) [CSAT] (80)
    B_RadioBag_01_mtp_F =                    3;   // Radio Pack (MTP) [NATO] (80)
    B_RadioBag_01_tropic_F =                 3;   // Radio Pack (Tropic) [NATO] (80)
    B_RadioBag_01_oucamo_F =                 3;   // Radio Pack (Urban) [CSAT] (80)
    B_RadioBag_01_wdl_F =                    3;   // Radio Pack (Woodland) [NATO] (80)
    B_Messenger_Black_F =                    4;   // Messenger Bag (Black) (140)
    B_Messenger_Coyote_F =                   4;   // Messenger Bag (Coyote) (140)
    B_Messenger_Gray_F =                     4;   // Messenger Bag (Gray) (140)
    B_Messenger_Olive_F =                    4;   // Messenger Bag (Olive) (140)
    B_Messenger_IDAP_F =                     4;   // Messenger Bag [IDAP] (140)
    B_AssaultPack_blk =                      6;   // Assault Pack (Black) (160)
    B_AssaultPack_cbr =                      6;   // Assault Pack (Coyote) (160)
    B_AssaultPack_dgtl =                     6;   // Assault Pack (Digital) (160)
    B_AssaultPack_eaf_F =                    6;   // Assault Pack (Geometric) (160)
    B_AssaultPack_rgr =                      6;   // Assault Pack (Green) (160)
    B_AssaultPack_ocamo =                    6;   // Assault Pack (Hex) (160)
    B_AssaultPack_khk =                      6;   // Assault Pack (Khaki) (160)
    B_AssaultPack_mcamo =                    6;   // Assault Pack (MTP) (160)
    B_AssaultPack_sgg =                      6;   // Assault Pack (Sage) (160)
    B_AssaultPack_tna_F =                    6;   // Assault Pack (Tropic) (160)
    B_AssaultPack_wdl_F =                    6;   // Assault Pack (Woodland) (160)
    B_AssaultPack_Kerry =                    6;   // US Assault Pack (Kerry) (160)
    B_FieldPack_blk =                        10;  // Field Pack (Black) (200)
    B_FieldPack_cbr =                        10;  // Field Pack (Coyote) (200)
    B_FieldPack_ghex_F =                     10;  // Field Pack (Green Hex) (200)
    B_FieldPack_green_F =                    10;  // Field Pack (Green) (200)
    B_FieldPack_ocamo =                      10;  // Field Pack (Hex) (200)
    B_FieldPack_khk =                        10;  // Field Pack (Khaki) (200)
    B_FieldPack_oli =                        10;  // Field Pack (Olive) (200)
    B_FieldPack_taiga_F =                    10;  // Field Pack (Taiga) (200)
    B_FieldPack_oucamo =                     10;  // Field Pack (Urban) (200)
    B_CivilianBackpack_01_Everyday_Astra_F = 12;  // Everyday Backpack (Astra) (240)
    B_CivilianBackpack_01_Everyday_Black_F = 12;  // Everyday Backpack (Black) (240)
    B_CivilianBackpack_01_Everyday_Vrana_F = 12;  // Everyday Backpack (Vrana) (240)
    B_CivilianBackpack_01_Everyday_IDAP_F =  12;  // Everyday Backpack [IDAP] (240)
    B_CivilianBackpack_01_Sport_Blue_F =     12;  // Sports Backpack (Blue) (240)
    B_CivilianBackpack_01_Sport_Green_F =    12;  // Sports Backpack (Green) (240)
    B_CivilianBackpack_01_Sport_Red_F =      12;  // Sports Backpack (Red) (240)
    B_TacticalPack_blk =                     12;  // Tactical Backpack (Black) (240)
    B_TacticalPack_rgr =                     12;  // Tactical Backpack (Green) (240)
    B_TacticalPack_ocamo =                   12;  // Tactical Backpack (Hex) (240)
    B_TacticalPack_mcamo =                   12;  // Tactical Backpack (MTP) (240)
    B_TacticalPack_oli =                     12;  // Tactical Backpack (Olive) (240)
    B_ViperLightHarness_blk_F =              13;  // Viper Light Harness (Black) (260)
    B_ViperLightHarness_ghex_F =             13;  // Viper Light Harness (Green Hex) (260)
    B_ViperLightHarness_hex_F =              13;  // Viper Light Harness (Hex) (260)
    B_ViperLightHarness_khk_F =              13;  // Viper Light Harness (Khaki) (260)
    B_ViperLightHarness_oli_F =              13;  // Viper Light Harness (Olive) (260)
    B_Kitbag_cbr =                           14;  // Kitbag (Coyote) (280)
    B_Kitbag_rgr =                           14;  // Kitbag (Green) (280)
    B_Kitbag_mcamo =                         14;  // Kitbag (MTP) (280)
    B_Kitbag_sgg =                           14;  // Kitbag (Sage) (280)
    B_Kitbag_tan =                           14;  // Kitbag (Tan) (280)
    B_ViperHarness_blk_F =                   16;  // Viper Harness (Black) (300)
    B_ViperHarness_ghex_F =                  16;  // Viper Harness (Green Hex) (300)
    B_ViperHarness_hex_F =                   16;  // Viper Harness (Hex) (300)
    B_ViperHarness_khk_F =                   16;  // Viper Harness (Khaki) (300)
    B_ViperHarness_oli_F =                   16;  // Viper Harness (Olive) (300)
    B_Carryall_blk =                         20;  // Carryall Backpack (Black) (320)
    B_Carryall_cbr =                         20;  // Carryall Backpack (Coyote) (320)
    B_Carryall_eaf_F =                       20;  // Carryall Backpack (Geometric) (320)
    B_Carryall_ghex_F =                      20;  // Carryall Backpack (Green Hex) (320)
    B_Carryall_green_F =                     20;  // Carryall Backpack (Green) (320)
    B_Carryall_ocamo =                       20;  // Carryall Backpack (Hex) (320)
    B_Carryall_khk =                         20;  // Carryall Backpack (Khaki) (320)
    B_Carryall_mcamo =                       20;  // Carryall Backpack (MTP) (320)
    B_Carryall_oli =                         20;  // Carryall Backpack (Olive) (320)
    B_Carryall_taiga_F =                     20;  // Carryall Backpack (Taiga) (320)
    B_Carryall_oucamo =                      20;  // Carryall Backpack (Urban) (320)
    B_Carryall_wdl_F =                       20;  // Carryall Backpack (Woodland) (320)
    B_Bergen_dgtl_F =                        24;  // Bergen Backpack (Digital) (480)
    B_Bergen_hex_F =                         24;  // Bergen Backpack (Hex) (480)
    B_Bergen_mcamo_F =                       24;  // Bergen Backpack (MTP) (480)
    B_Bergen_tna_F =                         24;  // Bergen Backpack (Tropic) (480)
};
