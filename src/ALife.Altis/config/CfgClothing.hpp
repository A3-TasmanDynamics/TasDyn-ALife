// Clothing shops, in Tonic's row format (Config_Clothing) with our licence
// / rank fields instead of condition strings. Each shop:
//
//   name     -- shown in the shop window
//   side     -- "civ" / "cop" / "medic": who can use it
//   licence  -- needed to use the shop at all (CfgLicences key, "" = none)
//   level    -- minimum cop_level / medic_level to use it (0 = any)
//   uniforms[], headgear[], goggles[], vests[], backpacks[]
//
// Each row: {classname, "name" ("" = Arma's own), price,
//            "licence" ("" = none), level (0 = any)}
//
// Where each shop is: CfgShops.

class ClothingShops
{
    class civ
    {
        name = "Clothing Store";
        side = "civ";
        licence = "";
        level = 0;
        uniforms[] = {
            {"U_C_Poloshirt_blue"     , "", 250, "", 0},  // Commoner Clothes (Blue)
            {"U_C_Poloshirt_burgundy" , "", 275, "", 0},  // Commoner Clothes (Burgundy)
            {"U_C_Poloshirt_redwhite" , "", 150, "", 0},  // Commoner Clothes (Red-White)
            {"U_C_Poloshirt_salmon"   , "", 175, "", 0},  // Commoner Clothes (Salmon)
            {"U_C_Poloshirt_stripped" , "", 125, "", 0},  // Commoner Clothes (Striped)
            {"U_C_Poloshirt_tricolour", "", 350, "", 0},  // Commoner Clothes (Tricolor)
            {"U_C_Commoner1_1"        , "", 200, "", 0},  // Commoner Clothes 2
            {"U_C_WorkerCoveralls"    , "", 450, "", 0},  // Worker Coveralls
            {"U_C_HunterBody_grn"     , "", 1500, "", 0},  // Hunting Clothes
            {"U_C_Journalist"         , "", 1200, "", 0},  // Journalist Clothes
            {"U_OrestesBody"          , "", 1100, "", 0},  // Jacket and Shorts
            {"U_Rangemaster"          , "", 1250, "", 0},  // Rangemaster Suit
            {"U_C_Scientist"          , "", 900, "", 0},  // Scientist Clothes
            {"U_C_man_sport_1_F"      , "", 500, "", 0},  // Sport Clothes (Beach) -- DLC: Apex
            {"U_C_Man_casual_1_F"     , "", 600, "", 0},  // Casual Clothes (Navy) -- DLC: Apex
            {"U_C_Mechanic_01_F"      , "", 700, "", 0}  // Mechanic Clothes -- DLC: Laws of War
        };
        headgear[] = {
            {"H_Cap_red"      , "", 100, "", 0},  // Cap (Red)
            {"H_Cap_blu"      , "", 100, "", 0},  // Cap (Blue)
            {"H_Cap_grn"      , "", 100, "", 0},  // Cap (Green)
            {"H_Cap_blk"      , "", 100, "", 0},  // Cap (Black)
            {"H_Bandanna_gry" , "", 150, "", 0},  // Bandana (Black)
            {"H_Hat_brown"    , "", 250, "", 0},  // Hat (Brown)
            {"H_Hat_tan"      , "", 250, "", 0},  // Hat (Tan)
            {"H_StrawHat"     , "", 225, "", 0},  // Straw Hat
            {"H_Booniehat_tan", "", 300, "", 0}  // Boonie Hat (Sand)
        };
        goggles[] = {
            {"G_Shades_Black"  , "", 50, "", 0},  // Shades (Black)
            {"G_Shades_Blue"   , "", 50, "", 0},  // Shades (Blue)
            {"G_Sport_Blackred", "", 75, "", 0},  // Sport Shades (Vulcan)
            {"G_Squares"       , "", 50, "", 0},  // Square Spectacles
            {"G_Aviator"       , "", 100, "", 0},  // Aviator Glasses
            {"G_Spectacles"    , "", 50, "", 0}  // Spectacle Glasses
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
        uniforms[] = {
            {"U_IG_Guerilla1_1"         , "", 5000, "", 0},  // Guerilla Garment
            {"U_IG_Guerilla2_1"         , "", 5500, "", 0},  // Guerilla Outfit (Plain, Dark)
            {"U_IG_Guerilla3_1"         , "", 5500, "", 0},  // Guerilla Smocks
            {"U_I_G_resistanceLeader_F" , "", 11500, "", 0},  // Combat Fatigues (Stavrou)
            {"U_I_G_Story_Protagonist_F", "", 7500, "", 0},  // Worn Combat Fatigues (Kerry)
            {"U_O_SpecopsUniform_ocamo" , "", 17500, "", 0}  // Recon Fatigues (Hex)
        };
        headgear[] = {
            {"H_Shemag_olive"  , "", 850, "", 0},  // Shemag (Olive)
            {"H_ShemagOpen_khk", "", 800, "", 0},  // Shemag (White)
            {"H_Bandanna_khk"  , "", 500, "", 0},  // Bandana (Khaki)
            {"H_Booniehat_khk" , "", 650, "", 0}  // Boonie Hat (Khaki)
        };
        goggles[] = {
            {"G_Balaclava_blk", "", 2000, "", 0},  // Balaclava (Black)
            {"G_Bandanna_blk" , "", 1500, "", 0}  // Bandana (Black)
        };
        vests[] = {
            {"V_BandollierB_cbr"     , "", 4500, "", 0},  // Slash Bandolier (Coyote)
            {"V_HarnessO_brn"        , "", 7500, "", 0},  // LBV Harness
            {"V_TacVest_khk"         , "", 12500, "", 0},  // Tactical Vest (Khaki)
            {"V_PlateCarrierIA1_dgtl", "", 25000, "", 0}  // GA Carrier Lite (Digital)
        };
        backpacks[] = {
            {"B_FieldPack_oli"          , "", 3000, "", 0},  // Field Pack (Olive)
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

    class cop
    {
        name = "Police Uniforms";
        side = "cop";
        licence = "";
        level = 0;
        uniforms[] = {
            {"U_Rangemaster"      , "", 25, "", 0},  // Rangemaster Suit
            {"U_B_HeliPilotCoveralls", "", 100, "cAir", 1},  // Heli Pilot Coveralls
            {"U_B_Wetsuit", "", 100, "cg", 1},  // Wetsuit
            {"U_B_CombatUniform_mcam_tshirt"  , "csrg", 150, "", 2},  // Combat Fatigues (MTP) (Tee)
            {"U_B_CombatUniform_mcam", "", 250, "csrg", 2},  // Combat Fatigues (MTP)
            {"U_B_CombatUniform_mcam_vest", "csrg", 350, "", 2} // Recon Fatigues (MTP)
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
