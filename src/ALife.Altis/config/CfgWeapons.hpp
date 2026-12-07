//
//   name     -- shown in the shop window
//   side     -- "civ" / "cop" / "medic": who can use it
//   licence  -- needed to use the shop at all (CfgLicences key, "" = none)
//   level    -- minimum cop_level / medic_level to use it (0 = any)
//   gang     -- optional: 1 = only for players in a gang
//   items[]  -- weapons and kit (map, GPS, binoculars, NVGs, first aid...)
//   mags[]   -- magazines
//   accs[]   -- attachments
//
// Each row: {classname, "name" ("" = Arma's own), buy price, sell price,
//            "licence" ("" = none), level (0 = any)}
//
// Where each shop is: CfgShops. Everything is vanilla Arma 3 or official
// DLC (marked "DLC: <name>"); players without a DLC can still buy its gear.

class WeaponShops
{
    class genstore
    {
        name = "General Store";
        side = "civ";
        licence = "";
        level = 0;
        items[] = {
            {"ItemMap"        , "", 50, 25, "", 0},  // Map
            {"ItemCompass"    , "", 50, 25, "", 0},  // Compass
            {"ItemWatch"      , "", 50, 25, "", 0},  // Watch
            {"ItemRadio"      , "", 100, 50, "", 0},  // Radio
            {"ItemGPS"        , "", 100, 50, "", 0},  // GPS
            {"Binocular"      , "", 150, 75, "", 0},  // Binoculars
            {"Chemlight_green", "", 30, 15, "", 0},  // Chemlight (Green)
            {"NVGoggles"      , "", 2000, 1000, "", 0}  // NV Goggles (Brown)
        };
    };

    class gun
    {
        name = "Gun Store";
        side = "civ";
        licence = "gun";
        level = 0;
        items[] = {
            {"hgun_P07_F"                  , "", 1500, 750, "", 0},  // P07 9 mm
            {"hgun_Rook40_F"               , "", 2000, 1000, "", 0},  // Rook-40 9 mm
            {"hgun_ACPC2_F"                , "", 3500, 1750, "", 0},  // ACP-C2 .45 ACP
            {"hgun_Pistol_heavy_02_F"      , "", 4500, 2250, "", 0},  // Zubr .45 ACP -- Zubr
            {"hgun_Pistol_heavy_01_F"      , "", 6000, 3000, "", 0},  // 4-five .45 ACP -- 4-five
            {"hgun_PDW2000_F"              , "", 15000, 7500, "", 0},  // PDW2000 9 mm
            {"hgun_Pistol_Signal_F"        , "", 500, 250, "", 0},  // Starter Pistol -- DLC: Karts
            {"hgun_Pistol_01_F"            , "", 1000, 500, "", 0},  // PM 9 mm
            {"hgun_P07_blk_F"              , "", 1500, 750, "", 0},  // P07 9 mm (Black)
            {"hgun_P07_khk_F"              , "", 1500, 750, "", 0},  // P07 9 mm (Khaki)
            {"hgun_Pistol_heavy_01_green_F", "", 6000, 3000, "", 0},  // 4-five .45 ACP (Green)
            {"sgun_HunterShotgun_01_F"     , "", 8000, 4000, "hunting", 0},  // Kozlice 12G -- DLC: Contact
            {"srifle_DMR_06_hunter_F"      , "", 12000, 6000, "hunting", 0}  // Mk14 7.62 mm (Classic) -- DLC: Contact
        };
        mags[] = {
            {"16Rnd_9x21_Mag"       , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
            {"9Rnd_45ACP_Mag"       , "", 45, 22, "", 0},  // .45 ACP 9Rnd Mag
            {"6Rnd_45ACP_Cylinder"  , "", 50, 25, "", 0},  // .45 ACP 6Rnd Cylinder
            {"11Rnd_45ACP_Mag"      , "", 60, 30, "", 0},  // .45 ACP 11Rnd Mag
            {"30Rnd_9x21_Mag"       , "", 75, 37, "", 0},  // 9 mm 30Rnd Mag
            {"6Rnd_GreenSignal_F"   , "", 30, 15, "", 0},  // 6Rnd Signal Cylinder (Green)
            {"10Rnd_9x21_Mag"       , "", 15, 7, "", 0},  // 9 mm 10Rnd Mag
            {"2Rnd_12Gauge_Pellets" , "", 50, 25, "", 0},  // 12 Gauge 2Rnd Pellets
            {"10Rnd_Mk14_762x51_Mag", "", 250, 125, "", 0}  // 7.62 mm 10rnd Mk14 Mag
        };
        accs[] = {
            {"optic_Yorris"         , "", 1000, 500, "", 0},  // Yorris J2
            {"optic_MRD"            , "", 1000, 500, "", 0},  // MRD
            {"optic_ACO_grn_smg"    , "", 1500, 750, "", 0},  // ACO SMG (Green)
            {"acc_flashlight_pistol", "", 500, 250, "", 0},  // Pistol Flashlight
            {"optic_MRD_black"      , "", 1000, 500, "", 0},  // MRD (Black)
            {"optic_Aco_smg"        , "", 1500, 750, "", 0},  // ACO SMG (Red)
            {"optic_Holosight_smg"  , "", 1500, 750, "", 0},  // Mk17 Holosight SMG
            {"acc_flashlight_smg_01", "", 1500, 750, "", 0}  // Flashlight
        };
    };

    class rebel
    {
        name = "Rebel Armoury";
        side = "civ";
        licence = "rebel";
        level = 0;
        items[] = {
            {"hgun_Pistol_01_F"                , "", 1000, 500, "", 0},  // PM 9 mm
            {"hgun_Rook40_F"                   , "", 2000, 1000, "", 0},  // Rook-40 9 mm
            {"hgun_ACPC2_F"                    , "", 3500, 1750, "", 0},  // ACP-C2 .45 ACP
            {"hgun_Pistol_heavy_02_F"          , "", 4500, 2250, "", 0},  // Zubr .45 ACP
            {"sgun_HunterShotgun_01_sawedoff_F", "", 6000, 3000, "", 0},  // Kozlice 12G (Sawed-Off) -- DLC: Contact
            {"SMG_05_F"                        , "", 12000, 6000, "", 0},  // Protector 9 mm
            {"SMG_02_F"                        , "", 15000, 7500, "", 0},  // Sting 9 mm
            {"hgun_PDW2000_F"                  , "", 15000, 7500, "", 0},  // PDW2000 9 mm
            {"SMG_01_F"                        , "", 18000, 9000, "", 0},  // Vermin SMG .45 ACP
            {"arifle_SDAR_F"                   , "", 20000, 10000, "", 0},  // SDAR 5.56 mm
            {"SMG_03C_black"                   , "", 20000, 10000, "", 0},  // ADR-97C 5.7 mm (Black) -- DLC: ADR-97 pack (free)
            {"SMG_03_black"                    , "", 20000, 10000, "", 0},  // ADR-97 5.7 mm (Black) -- DLC: ADR-97 pack (free)
            {"arifle_AKS_F"                    , "", 22000, 11000, "", 0},  // AKS-74U 5.45 mm -- DLC: Apex
            {"arifle_TRG20_F"                  , "", 25000, 12500, "", 0},  // TRG-20 5.56 mm
            {"arifle_Mk20C_F"                  , "", 27500, 13750, "", 0},  // Mk20C 5.56 mm (Camo)
            {"arifle_Mk20C_plain_F"            , "", 27500, 13750, "", 0},  // Mk20C 5.56 mm
            {"arifle_TRG21_F"                  , "", 30000, 15000, "", 0},  // TRG-21 5.56 mm
            {"arifle_Mk20_F"                   , "", 30000, 15000, "", 0},  // Mk20 5.56 mm (Camo)
            {"arifle_Katiba_C_F"               , "", 32500, 16250, "", 0},  // Katiba Carbine 6.5 mm
            {"arifle_Katiba_F"                 , "", 35000, 17500, "", 0},  // Katiba 6.5 mm
            {"arifle_AKM_F"                    , "", 40000, 20000, "", 0},  // AKM 7.62 mm -- DLC: Apex
            {"arifle_TRG21_GL_F"               , "", 40000, 20000, "", 0},  // TRG-21 EGLM 5.56 mm
            {"arifle_Mk20_GL_F"                , "", 40000, 20000, "", 0},  // Mk20 EGLM 5.56 mm (Camo)
            {"arifle_AK12U_F"                  , "", 40000, 20000, "", 0},  // AKU-12 7.62 mm -- DLC: Contact
            {"arifle_CTAR_hex_F"               , "", 40000, 20000, "", 0},  // CAR-95 5.8 mm (Hex)
            {"arifle_Katiba_GL_F"              , "", 45000, 22500, "", 0},  // Katiba GL 6.5 mm
            {"arifle_AK12_F"                   , "", 45000, 22500, "", 0},  // AK-12 7.62 mm
            {"arifle_MSBS65_black_F"           , "", 45000, 22500, "", 0},  // Promet 6.5 mm (Black) -- DLC: Contact
            {"srifle_DMR_01_F"                 , "", 50000, 25000, "", 0},  // Rahim 7.62 mm -- Rahim
            {"arifle_MSBS65_Mark_black_F"      , "", 50000, 25000, "", 0},  // Promet MR 6.5 mm (Black) -- DLC: Contact
            {"arifle_CTAR_GL_hex_F"            , "", 50000, 25000, "", 0},  // CAR-95 GL 5.8 mm (Hex)
            {"arifle_AK12_GL_F"                , "", 55000, 27500, "", 0},  // AK-12 GL 7.62 mm
            {"arifle_MSBS65_GL_black_F"        , "", 55000, 27500, "", 0},  // Promet GL 6.5 mm (Black) -- DLC: Contact
            {"arifle_CTARS_hex_F"              , "", 55000, 27500, "", 0},  // CAR-95-1 5.8mm (Hex)
            {"srifle_DMR_07_hex_F"             , "", 55000, 27500, "", 0},  // CMR-76 6.5 mm (Hex) -- DLC: Apex
            {"srifle_EBR_F"                    , "", 60000, 30000, "", 0},  // Mk18 ABR 7.62 mm -- Mk18 ABR
            {"LMG_03_F"                        , "", 60000, 30000, "", 0},  // LIM-85 5.56 mm
            {"arifle_RPK12_F"                  , "", 60000, 30000, "", 0},  // RPK-12 7.62 mm -- DLC: Contact
            {"arifle_ARX_hex_F"                , "", 60000, 30000, "", 0},  // Type 115 6.5 mm (Hex)
            {"srifle_DMR_06_olive_F"           , "", 65000, 32500, "", 0},  // Mk14 7.62 mm (Olive) -- DLC: Marksmen
            {"srifle_DMR_06_camo_F"            , "", 65000, 32500, "", 0},  // Mk14 7.62 mm (Camo) -- DLC: Marksmen
            {"LMG_Zafir_F"                     , "", 85000, 42500, "", 0},  // Zafir 7.62 mm
            {"srifle_DMR_04_Tan_F"             , "", 85000, 42500, "", 0},  // ASP-1 Kir 12.7 mm (Tan) -- DLC: Marksmen
            {"srifle_DMR_05_hex_F"             , "", 100000, 50000, "", 0},  // Cyrus 9.3 mm (Hex) -- DLC: Marksmen
            {"MMG_01_hex_F"                    , "", 120000, 60000, "", 0},  // Navid 9.3 mm (Hex) -- DLC: Marksmen
            {"srifle_LRR_camo_F"               , "", 200000, 100000, "", 0},  // M320 LRR .408 (Camo)
            {"srifle_GM6_camo_F"               , "", 250000, 125000, "", 0}  // GM6 Lynx 12.7 mm (Camo)
        };
        mags[] = {
            {"10Rnd_9x21_Mag"               , "", 15, 7, "", 0},  // 9 mm 10Rnd Mag
            {"16Rnd_9x21_Mag"               , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
            {"6Rnd_45ACP_Cylinder"          , "", 30, 15, "", 0},  // .45 ACP 6Rnd Cylinder
            {"9Rnd_45ACP_Mag"               , "", 45, 22, "", 0},  // .45 ACP 9Rnd Mag
            {"30Rnd_9x21_Mag_SMG_02"        , "", 45, 22, "", 0},  // 9 mm 30Rnd Mag
            {"30Rnd_9x21_Mag"               , "", 45, 22, "", 0},  // 9 mm 30Rnd Mag
            {"2Rnd_12Gauge_Pellets"         , "", 50, 25, "", 0},  // 12 Gauge 2Rnd Pellets
            {"20Rnd_556x45_UW_mag"          , "", 100, 50, "", 0},  // 5.56 mm 20Rnd Dual Purpose Mag
            {"50Rnd_570x28_SMG_03"          , "", 100, 50, "", 0},  // 5.7 mm 50Rnd ADR-97 Mag
            {"30Rnd_556x45_Stanag"          , "", 125, 62, "", 0},  // 5.56 mm 30rnd Reload Tracer (Yellow) Mag
            {"30Rnd_545x39_Mag_F"           , "", 150, 75, "", 0},  // 5.45 mm 30Rnd Reload Tracer (Yellow) Mag
            {"30Rnd_45ACP_Mag_SMG_01"       , "", 150, 75, "", 0},  // .45 ACP 30Rnd Vermin Mag
            {"30Rnd_580x42_Mag_F"           , "", 150, 75, "", 0},  // 5.8 mm 30Rnd Mag
            {"100Rnd_580x42_hex_Mag_F"      , "", 200, 100, "", 0},  // 5.8 mm 100Rnd Hex Mag
            {"20Rnd_650x39_Cased_Mag_F"     , "", 200, 100, "", 0},  // 6.5 mm 20Rnd Mag
            {"30Rnd_65x39_caseless_msbs_mag", "", 250, 125, "", 0},  // 6.5 mm 30Rnd Promet Mag
            {"30Rnd_65x39_caseless_green"   , "", 275, 137, "", 0},  // 6.5 mm 30Rnd Caseless Mag
            {"30Rnd_762x39_Mag_F"           , "", 300, 150, "", 0},  // 7.62 mm 30Rnd AKM Reload Tracer (Yellow) Mag
            {"200Rnd_556x45_Box_F"          , "", 300, 150, "", 0},  // 5.56 mm 200Rnd Reload Tracer (Yellow) Box
            {"30Rnd_762x39_AK12_Mag_F"      , "", 300, 150, "", 0},  // 7.62 mm 30rnd AK12 Mag
            {"75rnd_762x39_AK12_Mag_F"      , "", 300, 150, "", 0},  // 7.62 mm 75rnd AK12 Mag
            {"10Rnd_762x54_Mag"             , "", 500, 250, "", 0},  // 7.62 mm 10Rnd Mag
            {"20Rnd_762x51_Mag"             , "", 500, 250, "", 0},  // 7.62 mm 20Rnd Mag
            {"10Rnd_93x64_DMR_05_Mag"       , "", 600, 300, "", 0},  // 9.3 mm 10Rnd Mag
            {"10Rnd_127x54_Mag"             , "", 700, 350, "", 0},  // 12.7 mm 10Rnd Mag
            {"7Rnd_408_Mag"                 , "", 1450, 725, "", 0},  // .408 7Rnd LRR Mag
            {"5Rnd_127x108_Mag"             , "", 1500, 750, "", 0},  // 12.7 mm 5Rnd Mag
            {"150Rnd_762x54_Box"            , "", 3000, 1500, "", 0},  // 7.62 mm 150Rnd Box
            {"150Rnd_93x64_Mag"             , "", 3600, 1800, "", 0}  // 9.3mm 150Rnd Belt
        };
        accs[] = {
            {"acc_flashlight_pistol"    , "", 500, 250, "", 0},  // Pistol Flashlight
            {"acc_flashlight"           , "", 1000, 500, "", 0},  // Flashlight
            {"optic_MRD_black"          , "", 1000, 500, "", 0},  // MRD (Black)
            {"optic_Yorris"             , "", 1000, 500, "", 0},  // Yorris J2
            {"bipod_03_F_oli"           , "", 1500, 750, "", 0},  // Bipod (Olive) [AAF]
            {"bipod_02_F_lush"          , "", 1500, 750, "", 0},  // Bipod (Lush) [AAF]
            {"bipod_01_F_snd"           , "", 1500, 750, "", 0},  // Bipod (Sand) [AAF]
            {"bipod_02_F_hex"           , "", 1500, 750, "", 0},  // Bipod (Hex) [CSAT]
            {"optic_Aco_smg"            , "", 1500, 750, "", 0},  // ACO SMG (Red)
            {"optic_Holosight_smg_blk_F", "", 1500, 750, "", 0},  // Mk17 Holosight SMG (Black)
            {"acc_flashlight_smg_01"    , "", 1500, 750, "", 0},  // Flashlight
            {"acc_pointer_IR"           , "", 2000, 1000, "", 0},  // IR Laser Pointer
            {"optic_ACO_grn"            , "", 3500, 1750, "", 0},  // ACO (Green)
            {"optic_Aco"                , "", 3500, 1750, "", 0},  // ACO (Red)
            {"optic_Holosight"          , "", 3600, 1800, "", 0},  // Mk17 Holosight
            {"muzzle_snds_L"            , "", 5000, 2500, "", 0},  // Sound Suppressor (9 mm)
            {"muzzle_snds_acp"          , "", 5000, 2500, "", 0},  // Sound Suppressor (.45 ACP)
            {"optic_MRCO"               , "", 7500, 3750, "", 0},  // MRCO
            {"muzzle_snds_570"          , "", 7500, 3750, "", 0},  // Sound Suppressor (5.7 mm)
            {"optic_Arco"               , "", 8000, 4000, "", 0},  // ARCO
            {"optic_ERCO_khk_F"         , "", 8000, 4000, "", 0},  // ERCO (Khaki)
            {"optic_Arco_AK_blk_F"      , "", 8000, 4000, "", 0},  // ARCO AK (Black)
            {"optic_Arco_ghex_F"        , "", 8000, 4000, "", 0},  // ARCO (Green Hex)
            {"optic_ico_01_black_f"     , "", 8000, 4000, "", 0},  // Promet Modular Sight (Black)
            {"optic_Hamr"               , "", 8500, 4250, "", 0},  // RCO
            {"optic_DMS"                , "", 12000, 6000, "", 0},  // DMS
            {"optic_SOS"                , "", 12000, 6000, "", 0},  // MOS
            {"optic_DMS_ghex_F"         , "", 12000, 6000, "", 0},  // DMS (Green Hex)
            {"optic_KHS_old"            , "", 15000, 7500, "", 0},  // Kahlia (Old)
            {"optic_KHS_hex"            , "", 15000, 7500, "", 0},  // Kahlia (Hex)
            {"muzzle_snds_58_hex_F"     , "", 15000, 7500, "", 0},  // Stealth Sound Suppressor (5.8 mm, Hex)
            {"muzzle_snds_65_TI_hex_F"  , "", 15000, 7500, "", 0},  // Stealth Sound Suppressor (6.5 mm, Hex)
            {"muzzle_snds_B"            , "", 15000, 7500, "", 0},  // Sound Suppressor (7.62 mm)
            {"muzzle_snds_93mmg_tan"    , "", 15000, 7500, "", 0},  // Sound Suppressor (9.3mm, Tan)
            {"muzzle_snds_338_sand"     , "", 15000, 7500, "", 0},  // Sound Suppressor (.338, Sand)
            {"optic_LRPS_ghex_F"        , "", 20000, 10000, "", 0},  // LRPS (Green Hex)
            {"optic_NVS"                , "", 30000, 15000, "", 0},  // NVS
            {"optic_Nightstalker"       , "", 40000, 20000, "", 0}  // Nightstalker
        };
    };

    // The same stock as the Rebel Armoury (inherited: change it there), with
    // its own licence (CfgLicences >> cartel).
    class cartel: rebel
    {
        name = "Cartel Armoury";
        licence = "cartel";
    };

    // At gang hideouts (CfgShops >> gang_armoury), for anyone in a gang
    // (gang = 1: ALife_fnc_shopAccess). The Rebel Armoury's stock.
    class gang: rebel
    {
        name = "Gang Armoury";
        licence = "";
        gang = 1;
    };

    class cop
    {
        name = "Police Armoury";  // weapons, magazines, attachments and kit (Police Supplies merged in)
        side = "cop";
        licence = "";
        level = 0;
        items[] = {
            {"hgun_P07_snds_F", "Taser Pistol", 2000, 1000, "", 0},  // P07 9 mm, black suppressor (ALife_fnc_taser)
            {"arifle_Mk20_plain_F", "Taser Rifle", 6000, 3000, "", 0},  // Mk20 5.56 mm (ALife_fnc_taser)
            {"hgun_P07_F"     , "", 1500, 750, "", 0},  // P07 9 mm
            {"SMG_05_F"       , "", 12000, 6000, "", 1},  // Protector 9 mm -- DLC: Apex (Protector)
            {"SMG_02_F"       , "", 15000, 7500, "", 2},  // Sting 9 mm -- Sting
            {"arifle_SPAR_01_blk_F", "", 20000, 10000, "", 2},  // SPAR-16 5.56 mm (Black)
            {"arifle_SPAR_02_blk_F", "", 25000, 12500, "", 3},  // SPAR-16S 5.56 mm (Black)
            {"arifle_SPAR_03_blk_F", "", 30000, 15000, "", 4},  // SPAR-17 7.62 mm (Black)
            {"arifle_MXC_Black_F"   , "", 30000, 15000, "", 3},  // MXC 6.5 mm
            {"arifle_MX_Black_F"    , "", 35000, 17500, "", 4},  // MX 6.5 mm
            {"arifle_MXM_Black_F"   , "", 45000, 22500, "", 5},  // MXM 6.5 mm
            {"arifle_MX_SW_Black_F", "", 50000, 25000, "", 4},   // MX SW 6.5 mm
            {"srifle_DMR_03_F", "", 50000, 25000, "", 6},     // Mk-I EMR 7.62 mm (Black)
            {"LMG_Mk200_black_F", "", 50000, 25000, "", 6},    // Mk200 6.5 mm
            {"srifle_DMR_02_F", "", 50000, 25000, "", 6},     // MAR-10 .338 (Black)
            {"SmokeShell", "", 50, 25, "", 2},  // Smoke Shell (White)
            {"SmokeShellBlue", "", 50, 25, "", 2},  // Smoke Shell (Blue)

            // Kit
            {"ItemMap"    , "", 50, 25, "", 0},  // Map
            {"ItemCompass", "", 50, 25, "", 0},  // Compass
            {"ItemWatch"  , "", 50, 25, "", 0},  // Watch
            {"ItemRadio"  , "", 100, 50, "", 0},  // Radio
            {"ItemGPS"    , "", 100, 50, "", 0},  // GPS
            {"Binocular"  , "", 150, 75, "", 0},  // Binoculars
            {"Rangefinder", "", 500, 250, "", 2},  // Rangefinder
            {"NVGoggles_OPFOR"  , "", 1200, 600, "", 1}  // NV Goggles (Black)
        };
        mags[] = {
            {"16Rnd_9x21_Mag"          , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
            {"16Rnd_9x21_yellow_Mag"   , "Taser Cartridges (Pistol)", 40, 20, "", 0},  // 9 mm 16Rnd Reload Tracer (Yellow) Mag
            {"30Rnd_556x45_Stanag_Tracer_Yellow", "Taser Cartridges (Rifle)", 80, 40, "", 0},  // 5.56 mm 30rnd Tracer (Yellow) Mag
            {"30Rnd_9x21_Mag_SMG_02"   , "", 75, 37, "", 1},  // 9 mm 30Rnd Mag
            {"30Rnd_556x45_Stanag"     , "", 80, 40, "", 0},  // 5.56 mm 30rnd Mag
            {"150Rnd_556x45_Drum_Mag_F", "", 150, 75, "", 3},  // 5.56 mm 150rnd Drum Mag
            {"20Rnd_762x51_Mag", "", 100, 50, "", 4},  // 7.62 mm 20rnd Mag
            {"30Rnd_65x39_caseless_black_mag", "", 130, 65, "", 3},  // 6.5 mm 30Rnd Black Mag
            {"100Rnd_65x39_caseless_black_mag", "", 200, 100, "", 4},  // 6.5 mm 100Rnd Black Mag
            {"200Rnd_65x39_cased_Box", "", 400, 200, "", 6},  // 6.5 mm 200Rnd Cased Box
            {"10Rnd_338_Mag", "", 150, 75, "", 6}  // .338 10Rnd Mag
        };
        accs[] = {
            {"muzzle_snds_L"        , "", 650, 325, "", 0},  // Sound Suppressor (9 mm)
            {"acc_flashlight"       , "", 750, 375, "", 1},  // Flashlight
            {"acc_flashlight_pistol", "", 500, 250, "", 0},  // Pistol Flashlight
            {"optic_Holosight_blk_F", "", 1200, 600, "", 1},  // Mk17 Holosight (Black)
            {"optic_Aco"            , "", 1500, 750, "", 2},  // ACO
            {"optic_MRD_black"      , "", 2000, 1000, "", 2},  // MRD (Black)
            {"optic_MRCO"           , "", 2500, 1250, "", 2},  // MRCO
            {"optic_Arco_blk_F"     , "", 2500, 1250, "", 2},  // ARCO (Black)
            {"optic_Hamr"           , "", 3500, 1750, "", 2},  // RCO
            {"optic_ERCO_blk_F"     , "", 3000, 1500, "", 2},  // ECO (Black)
            {"optic_AMS"            , "", 4000, 2000, "", 4},  // AMS
            {"optic_DMS"            , "", 4500, 2250, "", 4},  // DMS
            {"optic_KHS_blk"        , "", 3500, 1750, "", 4},  // KHS (Black)
            {"optic_LRPS"           , "", 5000, 2500, "", 4},  // LRPS
            {"bipod_01_F_blk"       , "", 800, 400, "", 2}   // Bipod (Black)
            
        };
    };

    class medic_kit
    {
        name = "EMS Equipment";
        side = "medic";
        licence = "";
        level = 0;
        items[] = {
            {"ItemMap"        , "", 50, 25, "", 0},  // Map
            {"ItemCompass"    , "", 50, 25, "", 0},  // Compass
            {"ItemWatch"      , "", 50, 25, "", 0},  // Watch
            {"ItemRadio"      , "", 100, 50, "", 0},  // Radio
            {"ItemGPS"        , "", 100, 50, "", 0},  // GPS
            {"Binocular"      , "", 150, 75, "", 0},  // Binoculars
            {"Chemlight_green", "", 30, 15, "", 0},  // Chemlight (Green)
            {"NVGoggles"      , "", 1200, 600, "", 1}  // NV Goggles (Brown)
        };
    };
};
