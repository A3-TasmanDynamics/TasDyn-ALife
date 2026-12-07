# Clothing

Every player-usable uniform, headgear, facewear item and vest in the game, grouped by faction and
ready to add to the shops. Taken from the game's own data on the server (`Arma 3 Server`, every base
and DLC `.pbo`), so class names, names, capacities and armour match the version the server runs.
Backpacks have their own page: [BACKPACKS.md](BACKPACKS.md).

## How to add one

A row in a shop's `uniforms[]`, `headgear[]`, `goggles[]` or `vests[]` in
`src/ALife.Altis/config/CfgClothing.hpp`: `{class, "name" ("" = the game's), price, "licence", level}`.
Each group below ends with paste-ready blocks. Prices are suggestions, anchored to what the shops
charge now; rows a shop already sells keep their current price (marked **now** in the tables).

**Shared lists:** the civilian headgear and facewear are kept once, in `ClothingLists >> civ_headgear`
and `civ_goggles`, and the Clothing Store, Rebel Clothing and Cartel Clothing all sell them
(`lists[] = { "civ_headgear", "civ_goggles" };`). Each shop's own `headgear[]` / `goggles[]` are its
extras on top; a class in both uses the shop's own row. The Civilian group's headgear and facewear
blocks below are those shared lists' `headgear[]` / `goggles[]`.

Columns:

- **Load**: how much the uniform or vest holds, in Arma's own mass units (a rifle magazine is about 10).
- **Armour**: the vest's chest or the helmet's head protection (- = none). The Carrier GL Rig and EOD
  vests (78) are the strongest in the game.
- **Wear**: which side can put the uniform on from the inventory screen: **C** civilian (and rebels,
  cartel, gangs), **P** police (BLUFOR), **E** EMS (independent). The shop dresses you with
  `setUnitLoadout`, which ignores this, so any uniform can be sold to anyone; the column only
  matters for uniforms picked up from a crate, a body or the ground.

**DLC:** items marked with a DLC come from that DLC's data. Every client has the data, but check how
players who don't own the DLC see them before relying on them; base-game items are safe for everyone.

**Hidden classes in the shops now:** `U_IG_Guerilla1_1` (Guerilla Garment), `H_Cap_blk_Syndikat_F` (Cap (Black)), `U_IG_Guerilla3_1` (Guerilla Smocks), `U_C_Commoner1_1` (Commoner Clothes 2), `U_IG_Guerilla2_1` (Guerilla Outfit (Plain, Dark)).
They're hidden duplicates (scope 1: not in the Arsenal) and work fine; the visible equivalents are
`U_BG_Guerilla1_1`, `U_BG_Guerilla2_1`, `U_BG_Guerilla3_1` and `H_Cap_blk`, which the blocks
below use.

## Civilian

Everyday, work and sports clothes. The Clothing Store (`ClothingShops >> civ`). Diving kit needs the `dive` licence.

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Commoner Clothes (Blue) | `U_C_Poloshirt_blue` | 20 | C | $250 **now** | base game |
| Commoner Clothes (Burgundy) | `U_C_Poloshirt_burgundy` | 20 | C | $275 **now** | base game |
| Commoner Clothes (Red-White) | `U_C_Poloshirt_redwhite` | 20 | C | $150 **now** | base game |
| Commoner Clothes (Salmon) | `U_C_Poloshirt_salmon` | 20 | C | $175 **now** | base game |
| Commoner Clothes (Striped) | `U_C_Poloshirt_stripped` | 20 | C | $125 **now** | base game |
| Commoner Clothes (Tricolor) | `U_C_Poloshirt_tricolour` | 20 | C | $350 **now** | base game |
| Worn Clothes | `U_C_Poor_1` | 30 | C | $500 **now** | base game |
| Worker Coveralls | `U_C_WorkerCoveralls` | 30 | C | $450 **now** | base game |
| Casual Clothes (Navy) | `U_C_Man_casual_1_F` | 30 | C | $600 **now** | Apex |
| Casual Clothes (Blue) | `U_C_Man_casual_2_F` | 30 | C | $500 **now** | Apex |
| Casual Clothes (Green) | `U_C_Man_casual_3_F` | 30 | C | $500 **now** | Apex |
| Summer Clothes (Sky) | `U_C_Man_casual_4_F` | 30 | C | $500 **now** | Apex |
| Summer Clothes (Yellow) | `U_C_Man_casual_5_F` | 30 | C | $500 **now** | Apex |
| Summer Clothes (Red) | `U_C_Man_casual_6_F` | 30 | C | $500 **now** | Apex |
| Sport Clothes (Beach) | `U_C_man_sport_1_F` | 20 | C | $500 **now** | Apex |
| Sport Clothes (Orange) | `U_C_man_sport_2_F` | 20 | C | $300 **now** | Apex |
| Sport Clothes (Blue) | `U_C_man_sport_3_F` | 20 | C | $300 **now** | Apex |
| Casual Clothes (Art of War) | `U_C_ArtTShirt_01_v1_F` | 20 | C | $300 **now** | Contact |
| Casual Clothes (Drones) | `U_C_ArtTShirt_01_v2_F` | 20 | C | $300 **now** | Contact |
| Casual Clothes (Exhibition) | `U_C_ArtTShirt_01_v4_F` | 20 | C | $300 **now** | Contact |
| Casual Clothes (Abstract) | `U_C_ArtTShirt_01_v6_F` | 20 | C | $300 **now** | Contact |
| Jacket and Shorts | `U_OrestesBody` | 20 | C | $1,100 **now** | base game |
| Farmer Outfit | `U_C_Uniform_Farmer_01_F` | 20 | C | $400 **now** | Contact |
| Mechanic Clothes | `U_C_Mechanic_01_F` | 30 | CE | $700 **now** | Laws of War |
| Construction Coverall (Black) | `U_C_ConstructionCoverall_Black_F` | 30 | C | $600 **now** | Laws of War |
| Construction Coverall (Blue) | `U_C_ConstructionCoverall_Blue_F` | 30 | C | $600 **now** | Laws of War |
| Construction Coverall (Red) | `U_C_ConstructionCoverall_Red_F` | 30 | C | $600 **now** | Laws of War |
| Construction Coverall (Vrana) | `U_C_ConstructionCoverall_Vrana_F` | 30 | C | $600 **now** | Laws of War |
| Driver Coverall (Black) | `U_C_Driver_1_black` | 20 | C | $800 **now** | Karts |
| Driver Coverall (Blue) | `U_C_Driver_1_blue` | 20 | C | $800 **now** | Karts |
| Driver Coverall (Red) | `U_C_Driver_1_red` | 20 | C | $800 **now** | Karts |
| Driver Coverall (White) | `U_C_Driver_1_white` | 20 | C | $800 **now** | Karts |
| Driver Coverall (Bluking) | `U_C_Driver_2` | 20 | C | $800 **now** | Karts |
| Driver Coverall (Redstone) | `U_C_Driver_3` | 20 | C | $800 **now** | Karts |
| Scientist Clothes | `U_C_Scientist` | 20 | C | $900 **now** | base game |
| Scientist Outfit (Formal, White) | `U_C_Uniform_Scientist_01_F` | 20 | C | $900 **now** | Contact |
| Scientist Outfit (Informal, Black) | `U_C_Uniform_Scientist_02_F` | 20 | C | $900 **now** | Contact |
| Journalist Clothes | `U_C_Journalist` | 20 | C | $1,200 **now** | base game |
| Hunting Clothes | `U_C_HunterBody_grn` | 30 | CE | $1,500 **now** | base game |
| Rangemaster Suit | `U_Rangemaster` | 20 | CP | $1,250 **now** | base game |
| Competitor Suit | `U_Competitor` | 30 | CP | $1,000 **now** | base game |
| Formal Suit (Black) | `U_C_FormalSuit_01_black_F` | 20 | C | $1,500 **now** | Contact |
| Formal Suit (Blue) | `U_C_FormalSuit_01_blue_F` | 20 | C | $1,500 **now** | Contact |
| Formal Suit (Gray) | `U_C_FormalSuit_01_gray_F` | 20 | C | $1,500 **now** | Contact |
| Formal Suit (Khaki) | `U_C_FormalSuit_01_khaki_F` | 20 | C | $1,500 **now** | Contact |
| Formal Suit (T-Shirt, Black) | `U_C_FormalSuit_01_tshirt_black_F` | 20 | C | $1,500 **now** | Contact |
| Formal Suit (T-Shirt, Gray) | `U_C_FormalSuit_01_tshirt_gray_F` | 20 | C | $1,500 **now** | Contact |
| CBRN Suit (Blue) | `U_C_CBRN_Suit_01_Blue_F` | 30 | CPE | $3,000 **now** | Contact |
| CBRN Suit (White) | `U_C_CBRN_Suit_01_White_F` | 30 | CPE | $3,000 **now** | Contact |
| Wetsuit [AAF] | `U_I_Wetsuit` | 80 | CE | $2,500 **now** | base game |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Cap (Red) | `H_Cap_red` | - | $100 **now** | base game |
| Cap (Blue) | `H_Cap_blu` | - | $100 **now** | base game |
| Cap (Green) | `H_Cap_grn` | - | $100 **now** | base game |
| Cap (Black) | `H_Cap_blk` | - | $100 **now** | base game |
| Cap (Olive) | `H_Cap_oli` | - | $100 **now** | base game |
| Cap (Tan) | `H_Cap_tan` | - | $100 **now** | base game |
| Cap (Surfer) | `H_Cap_surfer` | - | $100 **now** | base game |
| Cap (Lyfe) | `H_Cap_Lyfe` | - | $100 **now** | base game |
| Cap (Malden Tours) | `H_Cap_MaldenTours` | - | $100 **now** | base game |
| Cap (BI) | `H_Cap_grn_BI` | - | $100 **now** | base game |
| Cap (CMMG) | `H_Cap_blk_CMMG` | - | $100 **now** | base game |
| Cap (ION) | `H_Cap_blk_ION` | - | $100 **now** | base game |
| Cap (Press) | `H_Cap_press` | - | $1,000 **now** | base game |
| Bandana (Black) | `H_Bandanna_gry` | - | $150 **now** | base game |
| Bandana (Blue) | `H_Bandanna_blu` | - | $150 **now** | base game |
| Bandana (Sand) | `H_Bandanna_sand` | - | $150 **now** | base game |
| Bandana (Surfer) | `H_Bandanna_surfer` | - | $150 **now** | base game |
| Bandana (Surfer, Black) | `H_Bandanna_surfer_blk` | - | $150 **now** | base game |
| Bandana (Surfer, Green) | `H_Bandanna_surfer_grn` | - | $150 **now** | base game |
| Beanie | `H_Watchcap_blk` | - | $100 **now** | base game |
| Beanie (Coyote) | `H_Watchcap_cbr` | - | $100 **now** | base game |
| Beanie (Khaki) | `H_Watchcap_khk` | - | $100 **now** | base game |
| Hat (Blue) | `H_Hat_blue` | - | $250 **now** | base game |
| Hat (Brown) | `H_Hat_brown` | - | $250 **now** | base game |
| Hat (Camo) | `H_Hat_camo` | - | $250 **now** | base game |
| Hat (Checker) | `H_Hat_checker` | - | $250 **now** | base game |
| Hat (Grey) | `H_Hat_grey` | - | $250 **now** | base game |
| Hat (Tan) | `H_Hat_tan` | - | $250 **now** | base game |
| Safari Hat (Olive) | `H_Hat_Safari_olive_F` | - | $250 **now** | Laws of War |
| Safari Hat (Sand) | `H_Hat_Safari_sand_F` | - | $250 **now** | Laws of War |
| Straw Hat | `H_StrawHat` | - | $225 **now** | base game |
| Straw Hat (Dark) | `H_StrawHat_dark` | - | $225 **now** | base game |
| Boonie Hat (Sand) | `H_Booniehat_tan` | - | $300 **now** | base game |
| Hard Hat (Yellow) | `H_Construction_basic_yellow_F` | 2 | $300 **now** | Laws of War |
| Hard Hat (Orange) | `H_Construction_basic_orange_F` | 2 | $300 **now** | Laws of War |
| Hard Hat (White) | `H_Construction_basic_white_F` | 2 | $300 **now** | Laws of War |
| Hard Hat (Yellow, Ear Protectors) | `H_Construction_earprot_yellow_F` | 2 | $300 **now** | Laws of War |
| Ear Protectors (Yellow) | `H_EarProtectors_yellow_F` | - | $150 **now** | Laws of War |
| Racing Helmet (Black) | `H_RacingHelmet_1_black_F` | 4 | $800 **now** | Karts |
| Racing Helmet (Red) | `H_RacingHelmet_1_red_F` | 4 | $800 **now** | Karts |
| Racing Helmet (White) | `H_RacingHelmet_1_white_F` | 4 | $800 **now** | Karts |
| Skate Helmet | `H_Helmet_Skate` | 4 | $500 **now** | Apex |
| Press Helmet | `H_PASGT_basic_blue_press_F` | 6 | $1,000 **now** | Laws of War |
| Tin Foil Hat | `H_Hat_Tinfoil_F` | - | $50 **now** | Contact |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Shades (Black) | `G_Shades_Black` | $50 **now** | base game |
| Shades (Blue) | `G_Shades_Blue` | $50 **now** | base game |
| Shades (Green) | `G_Shades_Green` | $50 **now** | base game |
| Shades (Red) | `G_Shades_Red` | $50 **now** | base game |
| Sport Shades (Vulcan) | `G_Sport_Blackred` | $75 **now** | base game |
| Sport Shades (Shadow) | `G_Sport_BlackWhite` | $75 **now** | base game |
| Sport Shades (Poison) | `G_Sport_Blackyellow` | $75 **now** | base game |
| Sport Shades (Style) | `G_Sport_Checkered` | $75 **now** | base game |
| Sport Shades (Yetti) | `G_Sport_Greenblack` | $75 **now** | base game |
| Sport Shades (Fire) | `G_Sport_Red` | $75 **now** | base game |
| Square Spectacles | `G_Squares` | $50 **now** | base game |
| Square Shades | `G_Squares_Tinted` | $50 **now** | base game |
| Spectacle Glasses | `G_Spectacles` | $50 **now** | base game |
| Tinted Spectacles | `G_Spectacles_Tinted` | $50 **now** | base game |
| Aviator Glasses | `G_Aviator` | $100 **now** | base game |
| Ladies Shades | `G_Lady_Blue` | $100 **now** | base game |
| Tactical Glasses | `G_Tactical_Clear` | $100 **now** | base game |
| Safety Goggles | `G_EyeProtectors_F` | $150 **now** | Laws of War |
| Respirator (White) | `G_Respirator_white_F` | $400 **now** | Laws of War |
| Respirator (Yellow) | `G_Respirator_yellow_F` | $400 **now** | Laws of War |
| Wireless Earpiece | `G_WirelessEarpiece_F` | $300 **now** | Laws of War |
| Diving Goggles [AAF] | `G_I_Diving` | $500 **now** | base game |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Safety Vest (Yellow) | `V_Safety_yellow_F` | 0 / - | $200 | Laws of War |
| Safety Vest (Orange) | `V_Safety_orange_F` | 0 / - | $200 | Laws of War |
| Safety Vest (Blue) | `V_Safety_blue_F` | 0 / - | $200 | Laws of War |
| Multi-Pocket Vest (Black) | `V_Pocketed_black_F` | 70 / - | $1,500 | Laws of War |
| Multi-Pocket Vest (Coyote) | `V_Pocketed_coyote_F` | 70 / - | $1,500 | Laws of War |
| Multi-Pocket Vest (Olive) | `V_Pocketed_olive_F` | 70 / - | $1,500 | Laws of War |
| Leg Strap Bag (Black) | `V_LegStrapBag_black_F` | 80 / - | $1,000 | Laws of War |
| Leg Strap Bag (Coyote) | `V_LegStrapBag_coyote_F` | 80 / - | $1,000 | Laws of War |
| Rangemaster Belt | `V_Rangemaster_belt` | 40 / - | $800 | base game |
| Vest (Press) | `V_Press_F` | 40 / 12 | $3,000 | base game |
| Rebreather [AAF] | `V_RebreatherIA` | 0 / - | $2,500 | base game |

Paste into `ClothingShops >> civ` (adjust prices, licences, levels to taste):

```cpp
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
// ClothingLists >> civ_headgear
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
// ClothingLists >> civ_goggles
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
vests[] = {
    {"V_Safety_yellow_F"     , "", 200, "", 0},  // Safety Vest (Yellow) -- DLC: Laws of War
    {"V_Safety_orange_F"     , "", 200, "", 0},  // Safety Vest (Orange) -- DLC: Laws of War
    {"V_Safety_blue_F"       , "", 200, "", 0},  // Safety Vest (Blue) -- DLC: Laws of War
    {"V_Pocketed_black_F"    , "", 1500, "", 0},  // Multi-Pocket Vest (Black) -- DLC: Laws of War
    {"V_Pocketed_coyote_F"   , "", 1500, "", 0},  // Multi-Pocket Vest (Coyote) -- DLC: Laws of War
    {"V_Pocketed_olive_F"    , "", 1500, "", 0},  // Multi-Pocket Vest (Olive) -- DLC: Laws of War
    {"V_LegStrapBag_black_F" , "", 1000, "", 0},  // Leg Strap Bag (Black) -- DLC: Laws of War
    {"V_LegStrapBag_coyote_F", "", 1000, "", 0},  // Leg Strap Bag (Coyote) -- DLC: Laws of War
    {"V_Rangemaster_belt"    , "", 800, "", 0},  // Rangemaster Belt
    {"V_Press_F"             , "", 3000, "", 0},  // Vest (Press)
    {"V_RebreatherIA"        , "", 2500, "dive", 0}  // Rebreather [AAF] (licence dive)
};
```

## Rebel

Guerilla greens, woodland and stolen AAF / LDF kit. The rebel clothing shop (`ClothingShops >> rebel`, `rebel` licence).

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Guerilla Garment | `U_BG_Guerilla1_1` | 30 | CP | $5,000 **now** | base game |
| Guerilla Garment (Olive) | `U_BG_Guerilla1_2_F` | 30 | CP | $5,000 **now** | Laws of War |
| Guerilla Outfit (Plain, Dark) | `U_BG_Guerilla2_1` | 30 | CP | $5,000 **now** | base game |
| Guerilla Outfit (Pattern) | `U_BG_Guerilla2_2` | 30 | CP | $5,000 **now** | base game |
| Guerilla Outfit (Plain, Light) | `U_BG_Guerilla2_3` | 30 | CP | $5,000 **now** | base game |
| Guerilla Smocks | `U_BG_Guerilla3_1` | 50 | CP | $5,500 **now** | base game |
| Guerilla Apparel | `U_BG_Guerrilla_6_1` | 30 | CP | $5,000 **now** | base game |
| Guerilla Uniform | `U_BG_leader` | 40 | CP | $7,500 **now** | base game |
| Combat Fatigues (Stavrou) | `U_I_G_resistanceLeader_F` | 40 | CP | $11,500 **now** | base game |
| Worn Combat Fatigues (Kerry) | `U_I_G_Story_Protagonist_F` | 40 | CP | $7,500 **now** | base game |
| Paramilitary Garb (Tee) | `U_I_C_Soldier_Para_1_F` | 40 | CE | $7,500 **now** | Apex |
| Paramilitary Garb (Jacket) | `U_I_C_Soldier_Para_2_F` | 40 | CE | $7,500 **now** | Apex |
| Paramilitary Garb (Shirt) | `U_I_C_Soldier_Para_3_F` | 40 | CE | $7,500 **now** | Apex |
| Paramilitary Garb (Tank Top) | `U_I_C_Soldier_Para_4_F` | 40 | CE | $7,500 **now** | Apex |
| Paramilitary Garb (Shorts) | `U_I_C_Soldier_Para_5_F` | 40 | CE | $7,500 **now** | Apex |
| Deserter Clothes (Jacket) | `U_I_L_Uniform_01_camo_F` | 40 | CE | $7,500 **now** | Contact |
| Deserter Clothes (T-Shirt) | `U_I_L_Uniform_01_deserter_F` | 40 | CE | $7,500 **now** | Contact |
| Combat Fatigues [AAF] | `U_I_CombatUniform` | 40 | CE | $10,000 **now** | base game |
| Combat Fatigues [AAF] (Rolled-up) | `U_I_CombatUniform_shortsleeve` | 40 | CE | $10,000 **now** | base game |
| Combat Fatigues [LDF] | `U_I_E_Uniform_01_F` | 40 | CE | $10,000 **now** | Contact |
| Combat Fatigues (Sweater) [LDF] | `U_I_E_Uniform_01_sweater_F` | 40 | CE | $10,000 **now** | Contact |
| Combat Fatigues (Woodland) | `U_B_CombatUniform_mcam_wdl_f` | 40 | CP | $10,000 **now** | Contact |
| Ghillie Suit [AAF] | `U_I_GhillieSuit` | 60 | CE | $17,500 **now** | base game |
| Full Ghillie (Lush) [AAF] | `U_I_FullGhillie_lsh` | 60 | CE | $17,500 **now** | Marksmen |
| Recon Fatigues (Hex) | `U_O_SpecopsUniform_ocamo` | 40 | C | $17,500 **now** | base game |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Shemag (Olive) | `H_Shemag_olive` | - | $850 **now** | base game |
| Shemag (Olive, Headset) | `H_Shemag_olive_hs` | - | $850 **now** | base game |
| Shemag (White) | `H_ShemagOpen_khk` | - | $800 **now** | base game |
| Shemag (Tan) | `H_ShemagOpen_tan` | - | $850 **now** | base game |
| Bandana (Khaki) | `H_Bandanna_khk` | - | $500 **now** | base game |
| Bandana (Headset) | `H_Bandanna_khk_hs` | - | $500 **now** | base game |
| Bandana (Woodland) | `H_Bandanna_camo` | - | $500 **now** | base game |
| Bandana (Coyote) | `H_Bandanna_cbr` | - | $500 **now** | base game |
| Bandana (Sage) | `H_Bandanna_sgg` | - | $500 **now** | base game |
| Boonie Hat (Khaki) | `H_Booniehat_khk` | - | $650 **now** | base game |
| Boonie Hat (Olive) | `H_Booniehat_oli` | - | $650 **now** | base game |
| Boonie Hat (Green) | `H_Booniehat_mgrn` | - | $650 **now** | Contact |
| Boonie Hat (Woodland) | `H_Booniehat_wdl` | - | $650 **now** | Contact |
| Boonie Hat [AAF] | `H_Booniehat_dgtl` | - | $650 **now** | base game |
| Military Cap (Green) | `H_MilCap_grn` | - | $600 **now** | Contact |
| Military Cap (Woodland) | `H_MilCap_wdl` | - | $600 **now** | Contact |
| Military Cap [AAF] | `H_MilCap_dgtl` | - | $600 **now** | base game |
| Beanie (Green) | `H_Watchcap_camo` | - | $400 **now** | base game |
| Cap (Olive, Headset) | `H_Cap_oli_hs` | - | $300 **now** | base game |
| Modular Helmet | `H_HelmetIA` | 6 | $6,000 **now** | base game |
| Combat Helmet (Woodland) | `H_HelmetB_plain_wdl` | 6 | $6,000 **now** | Contact |
| Advanced Modular Helmet (Olive) | `H_HelmetHBK_F` | 6 | $6,000 **now** | Contact |
| Advanced Modular Helmet | `H_HelmetHBK_headset_F` | 6 | $6,000 **now** | Contact |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Balaclava (Black) | `G_Balaclava_blk` | $2,000 **now** | base game |
| Balaclava (Olive) | `G_Balaclava_oli` | $2,000 **now** | base game |
| Balaclava (Combat Goggles) | `G_Balaclava_combat` | $2,000 **now** | base game |
| Balaclava (Low Profile Goggles) | `G_Balaclava_lowprofile` | $2,000 **now** | base game |
| Bandana (Black) | `G_Bandanna_blk` | $1,500 **now** | base game |
| Bandana (Olive) | `G_Bandanna_oli` | $1,500 **now** | base game |
| Bandana (Khaki) | `G_Bandanna_khk` | $1,500 **now** | base game |
| Bandana (Tan) | `G_Bandanna_tan` | $1,500 **now** | base game |
| Bandana (Shades) | `G_Bandanna_shades` | $1,500 **now** | base game |
| Combat Goggles | `G_Combat` | $1,000 **now** | base game |
| Low Profile Goggles | `G_Lowprofile` | $1,000 **now** | base game |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Slash Bandolier (Coyote) | `V_BandollierB_cbr` | 80 / - | $4,500 **now** | base game |
| Slash Bandolier (Khaki) | `V_BandollierB_khk` | 80 / - | $4,500 **now** | base game |
| Slash Bandolier (Olive) | `V_BandollierB_oli` | 80 / - | $4,500 **now** | base game |
| Slash Bandolier (Green) | `V_BandollierB_rgr` | 80 / - | $4,500 **now** | base game |
| Chest Rig (Khaki) | `V_Chestrig_khk` | 140 / - | $6,500 **now** | base game |
| Chest Rig (Olive) | `V_Chestrig_oli` | 140 / - | $6,500 **now** | base game |
| Chest Rig (Green) | `V_Chestrig_rgr` | 140 / - | $6,500 **now** | base game |
| Tactical Chest Rig (Green) | `V_TacChestrig_grn_F` | 140 / - | $6,500 **now** | Apex |
| Tactical Chest Rig (Olive) | `V_TacChestrig_oli_F` | 140 / - | $6,500 **now** | Apex |
| Tactical Chest Rig (Coyote) | `V_TacChestrig_cbr_F` | 140 / - | $6,500 **now** | Apex |
| LBV Harness | `V_HarnessO_brn` | 160 / - | $7,500 **now** | base game |
| LBV Grenadier Harness | `V_HarnessOGL_brn` | 120 / - | $6,000 **now** | base game |
| Kipchak Vest | `V_SmershVest_01_F` | 160 / - | $7,500 **now** | Contact |
| Tactical Vest (Khaki) | `V_TacVest_khk` | 100 / 8 | $12,500 **now** | base game |
| Tactical Vest (Olive) | `V_TacVest_oli` | 100 / 8 | $12,500 **now** | base game |
| Tactical Vest (Camo) | `V_TacVest_camo` | 100 / 8 | $12,500 **now** | base game |
| Tactical Vest (Brown) | `V_TacVest_brn` | 100 / 8 | $12,500 **now** | base game |
| Tactical Vest (Stavrou) | `V_I_G_resistanceLeader_F` | 100 / 8 | $12,500 **now** | base game |
| GA Carrier Lite (Digital) | `V_PlateCarrierIA1_dgtl` | 120 / 16 | $25,000 **now** | base game |
| GA Carrier Rig (Digital) | `V_PlateCarrierIA2_dgtl` | 120 / 16 | $25,000 **now** | base game |
| Modular Carrier Lite (Olive) | `V_CarrierRigKBT_01_light_Olive_F` | 130 / 16 | $25,000 **now** | Contact |
| Carrier Lite (Woodland) | `V_PlateCarrier1_wdl` | 140 / 16 | $25,000 **now** | Contact |

Paste into `ClothingShops >> rebel` (adjust prices, licences, levels to taste):

```cpp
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
```

## Cartel

Hex, green hex, Syndikat and Spetsnaz: well-funded and the best armour, priced 1.5x rebel. Cartel Clothing (`ClothingShops >> cartel`, `cartel` licence) at the cartel_trader NPCs.

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Syndikat Uniform | `U_I_C_Soldier_Camo_F` | 40 | CE | $11,250 **now** | Apex |
| Fatigues (Hex) [CSAT] | `U_O_CombatUniform_ocamo` | 40 | C | $15,000 **now** | base game |
| Fatigues (Green Hex) [CSAT] | `U_O_T_Soldier_F` | 40 | C | $15,000 **now** | Apex |
| Light Fatigues (Hex) | `U_O_officer_noInsignia_hex_F` | 40 | C | $15,000 **now** | base game |
| Recon Fatigues (Hex) | `U_O_SpecopsUniform_ocamo` | 40 | C | $15,000 **now** | base game |
| Officer Fatigues (Hex) | `U_O_OfficerUniform_ocamo` | 40 | C | $15,000 **now** | base game |
| Officer Fatigues (Green Hex) [CSAT] | `U_O_T_Officer_F` | 40 | C | $15,000 **now** | Apex |
| Granit-B Suit | `U_O_R_Gorka_01_F` | 40 | C | $15,000 **now** | Contact |
| Granit-B Suit (Weathered) | `U_O_R_Gorka_01_brown_F` | 40 | C | $15,000 **now** | Contact |
| Granit-T Suit | `U_O_R_Gorka_01_camo_F` | 40 | C | $15,000 **now** | Contact |
| Special Purpose Suit (Green Hex) | `U_O_V_Soldier_Viper_F` | 20 | C | $30,000 **now** | Apex |
| Special Purpose Suit (Hex) | `U_O_V_Soldier_Viper_hex_F` | 20 | C | $30,000 **now** | Apex |
| Ghillie Suit [CSAT] | `U_O_GhillieSuit` | 60 | C | $26,250 **now** | base game |
| Ghillie Suit (Green Hex) [CSAT] | `U_O_T_Sniper_F` | 40 | C | $15,000 **now** | Apex |
| Full Ghillie (Arid) [CSAT] | `U_O_FullGhillie_ard` | 60 | C | $26,250 **now** | Marksmen |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Military Cap (Hex) | `H_MilCap_ocamo` | - | $900 **now** | base game |
| Military Cap (Green Hex) | `H_MilCap_ghex_F` | - | $900 **now** | Apex |
| Cap [OPFOR] | `H_Cap_brn_SPECOPS` | - | $450 **now** | base game |
| Beret (Red) [CSAT] | `H_Beret_CSAT_01_F` | - | $1,500 **now** | Old Man |
| Protector Helmet (Hex) | `H_HelmetO_ocamo` | 8 | $12,000 **now** | base game |
| Protector Helmet (Green Hex) | `H_HelmetO_ghex_F` | 8 | $12,000 **now** | Apex |
| Assassin Helmet (Hex) | `H_HelmetSpecO_ocamo` | 10 | $15,000 **now** | base game |
| Assassin Helmet (Green Hex) | `H_HelmetSpecO_ghex_F` | 10 | $15,000 **now** | Apex |
| Defender Helmet (Hex) | `H_HelmetLeaderO_ocamo` | 12 | $18,000 **now** | base game |
| Defender Helmet (Green Hex) | `H_HelmetLeaderO_ghex_F` | 12 | $18,000 **now** | Apex |
| Avenger Helmet | `H_HelmetAggressor_F` | 10 | $15,000 **now** | Contact |
| Avenger Helmet (Cover B) | `H_HelmetAggressor_cover_F` | 10 | $15,000 **now** | Contact |
| Avenger Helmet (Cover T) | `H_HelmetAggressor_cover_taiga_F` | 10 | $15,000 **now** | Contact |
| Special Purpose Helmet (Hex) | `H_HelmetO_ViperSP_hex_F` | 12 | $18,000 **now** | Apex |
| Special Purpose Helmet (Green Hex) | `H_HelmetO_ViperSP_ghex_F` | 12 | $18,000 **now** | Apex |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Bandana (Skull) [Syndikat] | `G_Bandanna_Syndikat1` | $2,250 **now** | base game |
| Bandana [Syndikat] | `G_Bandanna_Syndikat2` | $2,250 **now** | base game |
| Tactical Shades | `G_Tactical_Black` | $150 **now** | base game |
| Combat Goggles (Green) | `G_Combat_Goggles_tna_F` | $1,500 **now** | Apex |
| Stealth Balaclava (Black) | `G_Balaclava_TI_blk_F` | $6,000 **now** | Apex |
| Stealth Balaclava (Black, Goggles) | `G_Balaclava_TI_G_blk_F` | $6,000 **now** | Apex |
| Stealth Balaclava (Green) | `G_Balaclava_TI_tna_F` | $6,000 **now** | Apex |
| Stealth Balaclava (Green, Goggles) | `G_Balaclava_TI_G_tna_F` | $6,000 **now** | Apex |
| APR (Black) [CSAT] | `G_AirPurifyingRespirator_02_black_F` | $4,500 **now** | Contact |
| APR (Olive) [CSAT] | `G_AirPurifyingRespirator_02_olive_F` | $4,500 **now** | Contact |
| APR (Sand) [CSAT] | `G_AirPurifyingRespirator_02_sand_F` | $4,500 **now** | Contact |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Slash Bandolier (Green Hex) | `V_BandollierB_ghex_F` | 80 / - | $6,750 **now** | Apex |
| LBV Harness (Green Hex) | `V_HarnessO_ghex_F` | 160 / - | $11,250 **now** | Apex |
| LBV Grenadier Harness (Green Hex) | `V_HarnessOGL_ghex_F` | 120 / - | $9,000 **now** | Apex |
| Raven Vest | `V_TacVestIR_blk` | 140 / 8 | $18,750 **now** | base game |
| Kipchak Vest (Tactical Radio) | `V_SmershVest_01_radio_F` | 160 / - | $11,250 **now** | Contact |
| Modular Carrier Vest (Olive) | `V_CarrierRigKBT_01_Olive_F` | 60 / 16 | $37,500 **now** | Contact |
| Modular Carrier GL Rig (Olive) | `V_CarrierRigKBT_01_heavy_Olive_F` | 130 / 16 | $37,500 **now** | Contact |
| GA Carrier GL Rig (Olive) | `V_PlateCarrierIAGL_oli` | 120 / 78 | $75,000 **now** | Marksmen |
| Carrier Special Rig (Green) | `V_PlateCarrierSpec_rgr` | 100 / 24 | $52,500 **now** | Marksmen |
| CTRG Plate Carrier Rig Mk.2 (Heavy) | `V_PlateCarrierH_CTRG` | 140 / 20 | $45,000 **now** | base game |

Paste into `ClothingShops >> cartel` (adjust prices, licences, levels to taste):

```cpp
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
```

## Gangs

Street clothes, tracksuits, skulls and black: priced 0.8x rebel. No gang shop yet (a gang hideout or black-market shop). Gang uniform textures: `UniformTextures >> gang`.

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Bandit Clothes (Polo Shirt) | `U_I_C_Soldier_Bandit_1_F` | 30 | CE | $4,000 | Apex |
| Bandit Clothes (Skull) | `U_I_C_Soldier_Bandit_2_F` | 30 | CE | $4,000 | Apex |
| Bandit Clothes (Tee) | `U_I_C_Soldier_Bandit_3_F` | 30 | CE | $4,000 | Apex |
| Bandit Clothes (Checkered) | `U_I_C_Soldier_Bandit_4_F` | 30 | CE | $4,000 | Apex |
| Bandit Clothes (Tank Top) | `U_I_C_Soldier_Bandit_5_F` | 30 | CE | $4,000 | Apex |
| Looter Clothes (Leather Jacket) | `U_C_E_LooterJacket_01_F` | 30 | CE | $4,000 | Contact |
| Looter Clothes (T-Shirt, Black) | `U_I_L_Uniform_01_tshirt_black_F` | 40 | CE | $6,000 | Contact |
| Looter Clothes (T-Shirt, Olive) | `U_I_L_Uniform_01_tshirt_olive_F` | 40 | CE | $6,000 | Contact |
| Looter Clothes (T-Shirt, Skull) | `U_I_L_Uniform_01_tshirt_skull_F` | 40 | CE | $6,000 | Contact |
| Looter Clothes (T-Shirt, Sport) | `U_I_L_Uniform_01_tshirt_sport_F` | 40 | CE | $6,000 | Contact |
| Tracksuit (Black) | `U_O_R_Gorka_01_black_F` | 40 | CE | $8,000 | Contact |
| Fatigues (Urban) [CSAT] | `U_O_CombatUniform_oucamo` | 40 | C | $8,000 | base game |
| CTRG Urban Uniform | `U_B_CTRG_Soldier_urb_1_F` | 40 | CP | $8,000 | Apex |
| CTRG Urban Uniform (Tee) | `U_B_CTRG_Soldier_urb_2_F` | 40 | CP | $8,000 | Apex |
| CTRG Urban Uniform (Rolled-up) | `U_B_CTRG_Soldier_urb_3_F` | 40 | CP | $8,000 | Apex |
| Formal Suit (Black) | `U_C_FormalSuit_01_black_F` | 20 | C | $3,200 | Contact |
| Formal Suit (T-Shirt, Black) | `U_C_FormalSuit_01_tshirt_black_F` | 20 | C | $3,200 | Contact |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Beanie | `H_Watchcap_blk` | - | $300 | base game |
| Cap (Black) | `H_Cap_blk` | - | $250 | base game |
| Cap (US Black) | `H_Cap_usblack` | - | $250 | base game |
| Bandana (Black) | `H_Bandanna_gry` | - | $400 | base game |
| Bandana (Surfer, Black) | `H_Bandanna_surfer_blk` | - | $400 | base game |
| Hat (Checker) | `H_Hat_checker` | - | $400 | base game |
| Light Combat Helmet (Black) | `H_HelmetB_light_black` | 4 | $3,200 | base game |
| Protector Helmet (Urban) | `H_HelmetO_oucamo` | 8 | $6,400 | base game |
| Defender Helmet (Urban) | `H_HelmetLeaderO_oucamo` | 12 | $9,600 | base game |
| Assassin Helmet (Black) | `H_HelmetSpecO_blk` | 10 | $8,000 | base game |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Balaclava (Black) | `G_Balaclava_blk` | $1,600 | base game |
| Balaclava (Skull) | `G_Balaclava_Skull1` | $1,600 | base game |
| Balaclava (Blue Stripe) | `G_Balaclava_BlueStrips` | $1,600 | base game |
| Balaclava (Orange Pattern) | `G_Balaclava_Flames1` | $1,600 | base game |
| Balaclava (Halloween) | `G_Balaclava_Halloween_01` | $1,600 | base game |
| Balaclava (Scarecrow) | `G_Balaclava_Scarecrow_01` | $1,600 | base game |
| Bandana (Skull) | `G_Bandanna_Skull1` | $1,200 | base game |
| Bandana (Skull, Ornamental) | `G_Bandanna_Skull2` | $1,200 | base game |
| Bandana (Candy Skull) | `G_Bandanna_CandySkull` | $1,200 | base game |
| Bandana (Beast) | `G_Bandanna_beast` | $1,200 | base game |
| Bandana (Red Flames) | `G_Bandanna_RedFlame1` | $1,200 | base game |
| Bandana (Blue Flame) | `G_Bandanna_BlueFlame1` | $1,200 | base game |
| Bandana (Orange Flames) | `G_Bandanna_OrangeFlame1` | $1,200 | base game |
| Bandana (Vampire) | `G_Bandanna_Vampire_01` | $1,200 | base game |
| Bandana (Aviator) | `G_Bandanna_aviator` | $1,200 | base game |
| Shades (Black) | `G_Shades_Black` | $50 | base game |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Slash Bandolier (Black) | `V_BandollierB_blk` | 80 / - | $3,600 | base game |
| Chest Rig (Black) | `V_Chestrig_blk` | 140 / - | $5,200 | base game |
| Multi-Pocket Vest (Black) | `V_Pocketed_black_F` | 70 / - | $3,200 | Laws of War |
| Leg Strap Bag (Black) | `V_LegStrapBag_black_F` | 80 / - | $3,600 | Laws of War |
| Tactical Vest (Black) | `V_TacVest_blk` | 100 / 8 | $10,000 | base game |
| LBV Harness (Grey) | `V_HarnessO_gry` | 160 / - | $6,000 | base game |
| LBV Grenadier Harness (Grey) | `V_HarnessOGL_gry` | 120 / - | $4,800 | base game |
| Carrier Lite (Black) | `V_PlateCarrier1_blk` | 140 / 16 | $20,000 | base game |

Paste into `ClothingShops >> gang` (adjust prices, licences, levels to taste):

```cpp
uniforms[] = {
    {"U_I_C_Soldier_Bandit_1_F"        , "", 4000, "", 0},  // Bandit Clothes (Polo Shirt) -- DLC: Apex
    {"U_I_C_Soldier_Bandit_2_F"        , "", 4000, "", 0},  // Bandit Clothes (Skull) -- DLC: Apex
    {"U_I_C_Soldier_Bandit_3_F"        , "", 4000, "", 0},  // Bandit Clothes (Tee) -- DLC: Apex
    {"U_I_C_Soldier_Bandit_4_F"        , "", 4000, "", 0},  // Bandit Clothes (Checkered) -- DLC: Apex
    {"U_I_C_Soldier_Bandit_5_F"        , "", 4000, "", 0},  // Bandit Clothes (Tank Top) -- DLC: Apex
    {"U_C_E_LooterJacket_01_F"         , "", 4000, "", 0},  // Looter Clothes (Leather Jacket) -- DLC: Contact
    {"U_I_L_Uniform_01_tshirt_black_F" , "", 6000, "", 0},  // Looter Clothes (T-Shirt, Black) -- DLC: Contact
    {"U_I_L_Uniform_01_tshirt_olive_F" , "", 6000, "", 0},  // Looter Clothes (T-Shirt, Olive) -- DLC: Contact
    {"U_I_L_Uniform_01_tshirt_skull_F" , "", 6000, "", 0},  // Looter Clothes (T-Shirt, Skull) -- DLC: Contact
    {"U_I_L_Uniform_01_tshirt_sport_F" , "", 6000, "", 0},  // Looter Clothes (T-Shirt, Sport) -- DLC: Contact
    {"U_O_R_Gorka_01_black_F"          , "", 8000, "", 0},  // Tracksuit (Black) -- DLC: Contact
    {"U_O_CombatUniform_oucamo"        , "", 8000, "", 0},  // Fatigues (Urban) [CSAT]
    {"U_B_CTRG_Soldier_urb_1_F"        , "", 8000, "", 0},  // CTRG Urban Uniform -- DLC: Apex
    {"U_B_CTRG_Soldier_urb_2_F"        , "", 8000, "", 0},  // CTRG Urban Uniform (Tee) -- DLC: Apex
    {"U_B_CTRG_Soldier_urb_3_F"        , "", 8000, "", 0},  // CTRG Urban Uniform (Rolled-up) -- DLC: Apex
    {"U_C_FormalSuit_01_black_F"       , "", 3200, "", 0},  // Formal Suit (Black) -- DLC: Contact
    {"U_C_FormalSuit_01_tshirt_black_F", "", 3200, "", 0}  // Formal Suit (T-Shirt, Black) -- DLC: Contact
};
headgear[] = {
    {"H_Watchcap_blk"        , "", 300, "", 0},  // Beanie
    {"H_Cap_blk"             , "", 250, "", 0},  // Cap (Black)
    {"H_Cap_usblack"         , "", 250, "", 0},  // Cap (US Black)
    {"H_Bandanna_gry"        , "", 400, "", 0},  // Bandana (Black)
    {"H_Bandanna_surfer_blk" , "", 400, "", 0},  // Bandana (Surfer, Black)
    {"H_Hat_checker"         , "", 400, "", 0},  // Hat (Checker)
    {"H_HelmetB_light_black" , "", 3200, "", 0},  // Light Combat Helmet (Black)
    {"H_HelmetO_oucamo"      , "", 6400, "", 0},  // Protector Helmet (Urban)
    {"H_HelmetLeaderO_oucamo", "", 9600, "", 0},  // Defender Helmet (Urban)
    {"H_HelmetSpecO_blk"     , "", 8000, "", 0}  // Assassin Helmet (Black)
};
goggles[] = {
    {"G_Balaclava_blk"         , "", 1600, "", 0},  // Balaclava (Black)
    {"G_Balaclava_Skull1"      , "", 1600, "", 0},  // Balaclava (Skull)
    {"G_Balaclava_BlueStrips"  , "", 1600, "", 0},  // Balaclava (Blue Stripe)
    {"G_Balaclava_Flames1"     , "", 1600, "", 0},  // Balaclava (Orange Pattern)
    {"G_Balaclava_Halloween_01", "", 1600, "", 0},  // Balaclava (Halloween)
    {"G_Balaclava_Scarecrow_01", "", 1600, "", 0},  // Balaclava (Scarecrow)
    {"G_Bandanna_Skull1"       , "", 1200, "", 0},  // Bandana (Skull)
    {"G_Bandanna_Skull2"       , "", 1200, "", 0},  // Bandana (Skull, Ornamental)
    {"G_Bandanna_CandySkull"   , "", 1200, "", 0},  // Bandana (Candy Skull)
    {"G_Bandanna_beast"        , "", 1200, "", 0},  // Bandana (Beast)
    {"G_Bandanna_RedFlame1"    , "", 1200, "", 0},  // Bandana (Red Flames)
    {"G_Bandanna_BlueFlame1"   , "", 1200, "", 0},  // Bandana (Blue Flame)
    {"G_Bandanna_OrangeFlame1" , "", 1200, "", 0},  // Bandana (Orange Flames)
    {"G_Bandanna_Vampire_01"   , "", 1200, "", 0},  // Bandana (Vampire)
    {"G_Bandanna_aviator"      , "", 1200, "", 0},  // Bandana (Aviator)
    {"G_Shades_Black"          , "", 50, "", 0}  // Shades (Black)
};
vests[] = {
    {"V_BandollierB_blk"    , "", 3600, "", 0},  // Slash Bandolier (Black)
    {"V_Chestrig_blk"       , "", 5200, "", 0},  // Chest Rig (Black)
    {"V_Pocketed_black_F"   , "", 3200, "", 0},  // Multi-Pocket Vest (Black) -- DLC: Laws of War
    {"V_LegStrapBag_black_F", "", 3600, "", 0},  // Leg Strap Bag (Black) -- DLC: Laws of War
    {"V_TacVest_blk"        , "", 10000, "", 0},  // Tactical Vest (Black)
    {"V_HarnessO_gry"       , "", 6000, "", 0},  // LBV Harness (Grey)
    {"V_HarnessOGL_gry"     , "", 4800, "", 0},  // LBV Grenadier Harness (Grey)
    {"V_PlateCarrier1_blk"  , "", 20000, "", 0}  // Carrier Lite (Black)
};
```

## Police

Black, Gendarmerie (made for police), MTP for the SRG, and pilot / coast-guard kit. Issue prices like the current shop; levels suggested by armour.

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Rangemaster Suit | `U_Rangemaster` | 20 | CP | $25 **now** | base game |
| Gendarmerie Uniform | `U_B_GEN_Soldier_F` | 40 | CP | $100 | Apex |
| Gendarmerie Commander Uniform | `U_B_GEN_Commander_F` | 30 | CP | $100 | Apex |
| Marshal Clothes | `U_Marshal` | 20 | C | $100 | Karts |
| Heli Pilot Coveralls [NATO] | `U_B_HeliPilotCoveralls` | 40 | CP | $100 **now** | base game |
| Pilot Coveralls [NATO] | `U_B_PilotCoveralls` | 60 | CP | $250 | base game |
| Wetsuit [NATO] | `U_B_Wetsuit` | 80 | CP | $100 **now** | base game |
| Combat Fatigues (MTP) (Tee) | `U_B_CombatUniform_mcam_tshirt` | 40 | CP | $150 **now** | base game |
| Combat Fatigues (MTP) | `U_B_CombatUniform_mcam` | 40 | CP | $250 **now** | base game |
| Recon Fatigues (MTP) | `U_B_CombatUniform_mcam_vest` | 40 | CP | $350 **now** | base game |
| CTRG Urban Uniform | `U_B_CTRG_Soldier_urb_1_F` | 40 | CP | $100 | Apex |
| CTRG Combat Uniform | `U_B_CTRG_1` | 40 | CP | $100 | base game |
| Parade Uniform [US] | `U_B_ParadeUniform_01_US_F` | 20 | CP | $100 | Contact |
| Parade Uniform (Decorated) [US] | `U_B_ParadeUniform_01_US_decorated_F` | 20 | CP | $100 | Contact |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Cap (Police) | `H_Cap_police` | - | $25 **now** | base game |
| Cap (Black) | `H_Cap_blk` | - | $25 | base game |
| Beanie | `H_Watchcap_blk` | - | $25 **now** | base game |
| Rangemaster Cap | `H_Cap_headphones` | - | $25 | base game |
| Military Cap (Gendarmerie) | `H_MilCap_gen_F` | - | $25 | Apex |
| Military Cap (Blue) | `H_MilCap_blue` | - | $25 | base game |
| Beret (Gendarmerie) | `H_Beret_gen_F` | - | $25 | Apex |
| Beret (Black) | `H_Beret_blk` | - | $50 **now** | base game |
| Beret [NATO] | `H_Beret_02` | - | $75 **now** | base game |
| Beret [NATO] (Colonel) | `H_Beret_Colonel` | - | $100 **now** | base game |
| Parade Cap [US] | `H_ParadeDressCap_01_US_F` | - | $25 | Art of War |
| Basic Helmet (Black) | `H_PASGT_basic_black_F` | 6 | $240 | Laws of War |
| Light Combat Helmet (Black) | `H_HelmetB_light_black` | 4 | $160 | base game |
| Combat Helmet (Black) | `H_HelmetB_black` | 6 | $240 | base game |
| Enhanced Combat Helmet (Black) | `H_HelmetSpecB_blk` | 10 | $400 | base game |
| Heli Crew Helmet [NATO] | `H_CrewHelmetHeli_B` | 6 | $200 **now** | base game |
| Heli Pilot Helmet [NATO] | `H_PilotHelmetHeli_B` | 6 | $300 **now** | base game |
| Pilot Helmet [NATO] | `H_PilotHelmetFighter_B` | 8 | $300 **now** | base game |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Aviator Glasses | `G_Aviator` | $50 **now** | base game |
| Shades (Black) | `G_Shades_Black` | $50 **now** | base game |
| Spectacle Glasses | `G_Spectacles` | $50 **now** | base game |
| Tinted Spectacles | `G_Spectacles_Tinted` | $50 **now** | base game |
| Square Spectacles | `G_Squares` | $50 **now** | base game |
| Square Shades | `G_Squares_Tinted` | $50 **now** | base game |
| Tactical Shades | `G_Tactical_Black` | $50 **now** | base game |
| Tactical Glasses | `G_Tactical_Clear` | $50 | base game |
| Combat Goggles | `G_Combat` | $50 | base game |
| Wireless Earpiece | `G_WirelessEarpiece_F` | $50 | Laws of War |
| Balaclava (Black) | `G_Balaclava_blk` | $50 | base game |
| Diving Goggles [NATO] | `G_B_Diving` | $100 **now** | base game |
| Stealth Balaclava (Black) | `G_Balaclava_TI_blk_F` | $150 **now** | Apex |
| Stealth Balaclava (Black, Goggles) | `G_Balaclava_TI_G_blk_F` | $150 | Apex |
| APR [NATO] | `G_AirPurifyingRespirator_01_F` | $50 | Contact |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Rangemaster Belt | `V_Rangemaster_belt` | 40 / - | $800 **now** | base game |
| Tactical Vest (Police) | `V_TacVest_blk_POLICE` | 100 / 12 | $1,500 **now** | base game |
| Gendarmerie Vest | `V_TacVest_gen_F` | 100 / 12 | $1,500 | Apex |
| Tactical Vest (Black) | `V_TacVest_blk` | 100 / 8 | $1,500 | base game |
| Rebreather [NATO] | `V_RebreatherB` | 0 / - | $2,000 **now** | base game |
| Carrier Lite (Black) | `V_PlateCarrier1_blk` | 140 / 16 | $3,500 **now** | base game |
| Carrier Rig (Black) | `V_PlateCarrier2_blk` | 140 / 20 | $3,500 **now** | base game |
| CTRG Plate Carrier Rig Mk.1 (Light) | `V_PlateCarrierL_CTRG` | 140 / 16 | $3,500 | base game |
| CTRG Plate Carrier Rig Mk.2 (Heavy) | `V_PlateCarrierH_CTRG` | 140 / 20 | $3,500 | base game |
| Carrier GL Rig (Black) | `V_PlateCarrierGL_blk` | 140 / 78 | $4,000 **now** | Marksmen |
| Carrier Special Rig (Black) | `V_PlateCarrierSpec_blk` | 100 / 24 | $5,000 **now** | Marksmen |

Paste into `ClothingShops >> cop` (adjust prices, licences, levels to taste):

```cpp
uniforms[] = {
    {"U_Rangemaster"                      , "", 25, "", 0},  // Rangemaster Suit
    {"U_B_GEN_Soldier_F"                  , "", 100, "", 0},  // Gendarmerie Uniform -- DLC: Apex
    {"U_B_GEN_Commander_F"                , "", 100, "", 0},  // Gendarmerie Commander Uniform -- DLC: Apex
    {"U_Marshal"                          , "", 100, "", 0},  // Marshal Clothes -- DLC: Karts
    {"U_B_HeliPilotCoveralls"             , "", 100, "cAir", 1},  // Heli Pilot Coveralls [NATO] (licence cAir) (level 1)
    {"U_B_PilotCoveralls"                 , "", 250, "cAir", 1},  // Pilot Coveralls [NATO] (licence cAir) (level 1)
    {"U_B_Wetsuit"                        , "", 100, "cg", 1},  // Wetsuit [NATO] (licence cg) (level 1)
    {"U_B_CombatUniform_mcam_tshirt"      , "", 150, "csrg", 2},  // Combat Fatigues (MTP) (Tee) (licence csrg) (level 2)
    {"U_B_CombatUniform_mcam"             , "", 250, "csrg", 2},  // Combat Fatigues (MTP) (licence csrg) (level 2)
    {"U_B_CombatUniform_mcam_vest"        , "", 350, "csrg", 2},  // Recon Fatigues (MTP) (licence csrg) (level 2)
    {"U_B_CTRG_Soldier_urb_1_F"           , "", 100, "", 0},  // CTRG Urban Uniform -- DLC: Apex
    {"U_B_CTRG_1"                         , "", 100, "", 0},  // CTRG Combat Uniform
    {"U_B_ParadeUniform_01_US_F"          , "", 100, "", 0},  // Parade Uniform [US] -- DLC: Contact
    {"U_B_ParadeUniform_01_US_decorated_F", "", 100, "", 0}  // Parade Uniform (Decorated) [US] -- DLC: Contact
};
headgear[] = {
    {"H_Cap_police"            , "", 25, "", 0},  // Cap (Police)
    {"H_Cap_blk"               , "", 25, "", 0},  // Cap (Black)
    {"H_Watchcap_blk"          , "", 25, "", 0},  // Beanie
    {"H_Cap_headphones"        , "", 25, "", 0},  // Rangemaster Cap
    {"H_MilCap_gen_F"          , "", 25, "", 0},  // Military Cap (Gendarmerie) -- DLC: Apex
    {"H_MilCap_blue"           , "", 25, "", 0},  // Military Cap (Blue)
    {"H_Beret_gen_F"           , "", 25, "", 0},  // Beret (Gendarmerie) -- DLC: Apex
    {"H_Beret_blk"             , "", 50, "", 1},  // Beret (Black) (level 1)
    {"H_Beret_02"              , "", 75, "", 5},  // Beret [NATO] (level 5)
    {"H_Beret_Colonel"         , "", 100, "", 8},  // Beret [NATO] (Colonel) (level 8)
    {"H_ParadeDressCap_01_US_F", "", 25, "", 0},  // Parade Cap [US] -- DLC: Art of War
    {"H_PASGT_basic_black_F"   , "", 240, "", 2},  // Basic Helmet (Black) (level 2) -- DLC: Laws of War
    {"H_HelmetB_light_black"   , "", 160, "", 0},  // Light Combat Helmet (Black)
    {"H_HelmetB_black"         , "", 240, "", 2},  // Combat Helmet (Black) (level 2)
    {"H_HelmetSpecB_blk"       , "", 400, "", 4},  // Enhanced Combat Helmet (Black) (level 4)
    {"H_CrewHelmetHeli_B"      , "", 200, "", 4},  // Heli Crew Helmet [NATO] (level 4)
    {"H_PilotHelmetHeli_B"     , "", 300, "", 2},  // Heli Pilot Helmet [NATO] (level 2)
    {"H_PilotHelmetFighter_B"  , "", 300, "", 6}  // Pilot Helmet [NATO] (level 6)
};
goggles[] = {
    {"G_Aviator"                    , "", 50, "", 0},  // Aviator Glasses
    {"G_Shades_Black"               , "", 50, "", 0},  // Shades (Black)
    {"G_Spectacles"                 , "", 50, "", 0},  // Spectacle Glasses
    {"G_Spectacles_Tinted"          , "", 50, "", 0},  // Tinted Spectacles
    {"G_Squares"                    , "", 50, "", 0},  // Square Spectacles
    {"G_Squares_Tinted"             , "", 50, "", 0},  // Square Shades
    {"G_Tactical_Black"             , "", 50, "", 0},  // Tactical Shades
    {"G_Tactical_Clear"             , "", 50, "", 0},  // Tactical Glasses
    {"G_Combat"                     , "", 50, "", 0},  // Combat Goggles
    {"G_WirelessEarpiece_F"         , "", 50, "", 0},  // Wireless Earpiece -- DLC: Laws of War
    {"G_Balaclava_blk"              , "", 50, "", 0},  // Balaclava (Black)
    {"G_B_Diving"                   , "", 100, "", 1},  // Diving Goggles [NATO] (level 1)
    {"G_Balaclava_TI_blk_F"         , "", 150, "", 2},  // Stealth Balaclava (Black) (level 2) -- DLC: Apex
    {"G_Balaclava_TI_G_blk_F"       , "", 150, "", 0},  // Stealth Balaclava (Black, Goggles) -- DLC: Apex
    {"G_AirPurifyingRespirator_01_F", "", 50, "", 0}  // APR [NATO] -- DLC: Contact
};
vests[] = {
    {"V_Rangemaster_belt"    , "", 800, "", 0},  // Rangemaster Belt
    {"V_TacVest_blk_POLICE"  , "", 1500, "", 1},  // Tactical Vest (Police) (level 1)
    {"V_TacVest_gen_F"       , "", 1500, "", 0},  // Gendarmerie Vest -- DLC: Apex
    {"V_TacVest_blk"         , "", 1500, "", 0},  // Tactical Vest (Black)
    {"V_RebreatherB"         , "", 2000, "", 2},  // Rebreather [NATO] (level 2)
    {"V_PlateCarrier1_blk"   , "", 3500, "", 1},  // Carrier Lite (Black) (level 1)
    {"V_PlateCarrier2_blk"   , "", 3500, "", 3},  // Carrier Rig (Black) (level 3)
    {"V_PlateCarrierL_CTRG"  , "", 3500, "", 1},  // CTRG Plate Carrier Rig Mk.1 (Light) (level 1)
    {"V_PlateCarrierH_CTRG"  , "", 3500, "", 3},  // CTRG Plate Carrier Rig Mk.2 (Heavy) (level 3)
    {"V_PlateCarrierGL_blk"  , "", 4000, "", 6},  // Carrier GL Rig (Black) (level 6) -- DLC: Marksmen
    {"V_PlateCarrierSpec_blk", "", 5000, "", 6}  // Carrier Special Rig (Black) (level 6) -- DLC: Marksmen
};
```

## EMS

Paramedic and IDAP (the aid charity), hazmat for drug labs, and safety kit.

### Uniforms

| Uniform | Class | Load | Wear | Price | DLC |
|---|---|---|---|---|---|
| Paramedic Outfit | `U_C_Paramedic_01_F` | 30 | C | $25 **now** | Laws of War |
| Rangemaster Suit | `U_Rangemaster` | 20 | CP | $25 **now** | base game |
| Aid Worker Clothes (Cargo) [IDAP] | `U_C_IDAP_Man_cargo_F` | 30 | C | $100 | Laws of War |
| Aid Worker Clothes (Polo) [IDAP] | `U_C_IDAP_Man_casual_F` | 30 | C | $100 | Laws of War |
| Aid Worker Clothes (Jeans) [IDAP] | `U_C_IDAP_Man_Jeans_F` | 30 | C | $100 | Laws of War |
| Aid Worker Clothes (Polo, Shorts) [IDAP] | `U_C_IDAP_Man_shorts_F` | 30 | C | $100 | Laws of War |
| Aid Worker Clothes (Tee) [IDAP] | `U_C_IDAP_Man_Tee_F` | 30 | C | $100 | Laws of War |
| Aid Worker Clothes (Tee, Shorts) [IDAP] | `U_C_IDAP_Man_TeeShorts_F` | 30 | C | $100 | Laws of War |
| Worker Coveralls | `U_C_WorkerCoveralls` | 30 | C | $100 | base game |
| CBRN Suit (White) | `U_C_CBRN_Suit_01_White_F` | 30 | CPE | $100 | Contact |
| Heli Pilot Coveralls [NATO] | `U_B_HeliPilotCoveralls` | 40 | CP | $100 | base game |

### Headgear

| Headgear | Class | Armour | Price | DLC |
|---|---|---|---|---|
| Cap (Black) | `H_Cap_blk` | - | $25 **now** | base game |
| Marshal Cap | `H_Cap_marshal` | - | $25 **now** | Karts |
| Cap (Black) [IDAP] | `H_Cap_Black_IDAP_F` | - | $25 | Laws of War |
| Cap (Orange) [IDAP] | `H_Cap_Orange_IDAP_F` | - | $25 | Laws of War |
| Cap (White) [IDAP] | `H_Cap_White_IDAP_F` | - | $25 | Laws of War |
| Headset (White) | `H_HeadSet_white_F` | - | $25 | Laws of War |
| Basic Helmet (White) | `H_PASGT_basic_white_F` | 6 | $240 | Laws of War |
| Hard Hat (White, Headset) | `H_Construction_headset_white_F` | 2 | $80 | Laws of War |
| Heli Pilot Helmet [NATO] | `H_PilotHelmetHeli_B` | 6 | $240 | base game |

### Facewear (`goggles[]`)

| Facewear | Class | Price | DLC |
|---|---|---|---|
| Aviator Glasses | `G_Aviator` | $50 **now** | base game |
| Spectacle Glasses | `G_Spectacles` | $50 | base game |
| Safety Goggles | `G_EyeProtectors_F` | $50 | Laws of War |
| Safety Goggles (Earpiece) | `G_EyeProtectors_Earpiece_F` | $50 | Laws of War |
| Respirator (White) | `G_Respirator_white_F` | $50 | Laws of War |
| APR [NATO] | `G_AirPurifyingRespirator_01_F` | $50 | Contact |

### Vests

| Vest | Class | Load / Armour | Price | DLC |
|---|---|---|---|---|
| Safety Vest (Yellow) | `V_Safety_yellow_F` | 0 / - | $100 **now** | Laws of War |
| Safety Vest (Orange) | `V_Safety_orange_F` | 0 / - | $100 **now** | Laws of War |
| Safety Vest (Blue) | `V_Safety_blue_F` | 0 / - | $100 | Laws of War |
| Identification Vest [IDAP] | `V_Plain_medical_F` | 0 / - | $100 | Laws of War |
| Identification Vest (Red Crystal) | `V_Plain_crystal_F` | 0 / - | $100 | Laws of War |
| Multi-Pocket Vest (Black) | `V_Pocketed_black_F` | 70 / - | $800 | Laws of War |
| Leg Strap Bag (Black) | `V_LegStrapBag_black_F` | 80 / - | $800 | Laws of War |

Paste into `ClothingShops >> medic` (adjust prices, licences, levels to taste):

```cpp
uniforms[] = {
    {"U_C_Paramedic_01_F"      , "", 25, "", 0},  // Paramedic Outfit -- DLC: Laws of War
    {"U_Rangemaster"           , "", 25, "", 0},  // Rangemaster Suit
    {"U_C_IDAP_Man_cargo_F"    , "", 100, "", 0},  // Aid Worker Clothes (Cargo) [IDAP] -- DLC: Laws of War
    {"U_C_IDAP_Man_casual_F"   , "", 100, "", 0},  // Aid Worker Clothes (Polo) [IDAP] -- DLC: Laws of War
    {"U_C_IDAP_Man_Jeans_F"    , "", 100, "", 0},  // Aid Worker Clothes (Jeans) [IDAP] -- DLC: Laws of War
    {"U_C_IDAP_Man_shorts_F"   , "", 100, "", 0},  // Aid Worker Clothes (Polo, Shorts) [IDAP] -- DLC: Laws of War
    {"U_C_IDAP_Man_Tee_F"      , "", 100, "", 0},  // Aid Worker Clothes (Tee) [IDAP] -- DLC: Laws of War
    {"U_C_IDAP_Man_TeeShorts_F", "", 100, "", 0},  // Aid Worker Clothes (Tee, Shorts) [IDAP] -- DLC: Laws of War
    {"U_C_WorkerCoveralls"     , "", 100, "", 0},  // Worker Coveralls
    {"U_C_CBRN_Suit_01_White_F", "", 100, "", 0},  // CBRN Suit (White) -- DLC: Contact
    {"U_B_HeliPilotCoveralls"  , "", 100, "", 0}  // Heli Pilot Coveralls [NATO]
};
headgear[] = {
    {"H_Cap_blk"                     , "", 25, "", 0},  // Cap (Black)
    {"H_Cap_marshal"                 , "", 25, "", 2},  // Marshal Cap (level 2) -- DLC: Karts
    {"H_Cap_Black_IDAP_F"            , "", 25, "", 0},  // Cap (Black) [IDAP] -- DLC: Laws of War
    {"H_Cap_Orange_IDAP_F"           , "", 25, "", 0},  // Cap (Orange) [IDAP] -- DLC: Laws of War
    {"H_Cap_White_IDAP_F"            , "", 25, "", 0},  // Cap (White) [IDAP] -- DLC: Laws of War
    {"H_HeadSet_white_F"             , "", 25, "", 0},  // Headset (White) -- DLC: Laws of War
    {"H_PASGT_basic_white_F"         , "", 240, "", 0},  // Basic Helmet (White) -- DLC: Laws of War
    {"H_Construction_headset_white_F", "", 80, "", 0},  // Hard Hat (White, Headset) -- DLC: Laws of War
    {"H_PilotHelmetHeli_B"           , "", 240, "", 0}  // Heli Pilot Helmet [NATO]
};
goggles[] = {
    {"G_Aviator"                    , "", 50, "", 0},  // Aviator Glasses
    {"G_Spectacles"                 , "", 50, "", 0},  // Spectacle Glasses
    {"G_EyeProtectors_F"            , "", 50, "", 0},  // Safety Goggles -- DLC: Laws of War
    {"G_EyeProtectors_Earpiece_F"   , "", 50, "", 0},  // Safety Goggles (Earpiece) -- DLC: Laws of War
    {"G_Respirator_white_F"         , "", 50, "", 0},  // Respirator (White) -- DLC: Laws of War
    {"G_AirPurifyingRespirator_01_F", "", 50, "", 0}  // APR [NATO] -- DLC: Contact
};
vests[] = {
    {"V_Safety_yellow_F"    , "", 100, "", 0},  // Safety Vest (Yellow) -- DLC: Laws of War
    {"V_Safety_orange_F"    , "", 100, "", 0},  // Safety Vest (Orange) -- DLC: Laws of War
    {"V_Safety_blue_F"      , "", 100, "", 0},  // Safety Vest (Blue) -- DLC: Laws of War
    {"V_Plain_medical_F"    , "", 100, "", 0},  // Identification Vest [IDAP] -- DLC: Laws of War
    {"V_Plain_crystal_F"    , "", 100, "", 0},  // Identification Vest (Red Crystal) -- DLC: Laws of War
    {"V_Pocketed_black_F"   , "", 800, "", 0},  // Multi-Pocket Vest (Black) -- DLC: Laws of War
    {"V_LegStrapBag_black_F", "", 800, "", 0}  // Leg Strap Bag (Black) -- DLC: Laws of War
};
```

## Everything else

Every other usable item, for when you want something not in a group above (military faction kit,
VR suits, ghillies in other camos, crew helmets...).

### Uniforms (60)

<details><summary>Show</summary>

| Uniform | Class | Load | Wear | DLC |
|---|---|---|---|---|
| CBRN Suit (MTP) [NATO] | `U_B_CBRN_Suit_01_MTP_F` | 30 | CPE | Contact |
| CBRN Suit (Tropic) [NATO] | `U_B_CBRN_Suit_01_Tropic_F` | 30 | CPE | Contact |
| CBRN Suit (Woodland) [NATO] | `U_B_CBRN_Suit_01_Wdl_F` | 30 | CPE | Contact |
| Worn Combat Fatigues (MTP) | `U_B_CombatUniform_mcam_worn` | 40 | CP | base game |
| Combat Fatigues (Woodland, Tee) | `U_B_CombatUniform_tshirt_mcam_wdL_f` | 40 | CP | Contact |
| Recon Fatigues (Woodland) | `U_B_CombatUniform_vest_mcam_wdl_f` | 40 | CP | Contact |
| CTRG Combat Uniform (Tee) | `U_B_CTRG_2` | 40 | CP | base game |
| CTRG Combat Uniform (Rolled-up) | `U_B_CTRG_3` | 40 | CP | base game |
| CTRG Stealth Uniform (Tee, Arid) | `U_B_CTRG_Soldier_2_Arid_F` | 40 | CP | Apex |
| CTRG Stealth Uniform (Tee) | `U_B_CTRG_Soldier_2_F` | 40 | CP | Apex |
| CTRG Stealth Uniform (Rolled-up, Arid) | `U_B_CTRG_Soldier_3_Arid_F` | 40 | CP | Apex |
| CTRG Stealth Uniform (Rolled-up) | `U_B_CTRG_Soldier_3_F` | 40 | CP | Apex |
| CTRG Stealth Uniform (Arid) | `U_B_CTRG_Soldier_Arid_F` | 40 | CP | Apex |
| CTRG Stealth Uniform | `U_B_CTRG_Soldier_F` | 40 | CP | Apex |
| Full Ghillie (Arid) [NATO] | `U_B_FullGhillie_ard` | 60 | CP | Marksmen |
| Full Ghillie (Lush) [NATO] | `U_B_FullGhillie_lsh` | 60 | CP | Marksmen |
| Full Ghillie (Semi-Arid) [NATO] | `U_B_FullGhillie_sard` | 60 | CP | Marksmen |
| Ghillie Suit [NATO] | `U_B_GhillieSuit` | 60 | CP | base game |
| VR Suit [NATO] | `U_B_Protagonist_VR` | 500 | CP | base game |
| Survival Fatigues | `U_B_survival_uniform` | 40 | CP | base game |
| Full Ghillie (Jungle) [NATO] | `U_B_T_FullGhillie_tna_F` | 60 | CP | Apex |
| Ghillie Suit (Tropic) [NATO] | `U_B_T_Sniper_F` | 60 | CP | Apex |
| Combat Fatigues (Tropic, Tee) | `U_B_T_Soldier_AR_F` | 40 | CP | Apex |
| Combat Fatigues (Tropic) | `U_B_T_Soldier_F` | 40 | CP | Apex |
| Recon Fatigues (Tropic) | `U_B_T_Soldier_SL_F` | 40 | CP | Apex |
| Casual Clothes (Waltham Robotics) | `U_C_ArtTShirt_01_v3_F` | 20 | C | Contact |
| Casual Clothes (Robogeddon) | `U_C_ArtTShirt_01_v5_F` | 20 | C | Contact |
| Driver Coverall (Fuel) | `U_C_Driver_1` | 20 | C | Karts |
| Driver Coverall (Green) | `U_C_Driver_1_green` | 20 | C | Karts |
| Driver Coverall (Orange) | `U_C_Driver_1_orange` | 20 | C | Karts |
| Driver Coverall (Yellow) | `U_C_Driver_1_yellow` | 20 | C | Karts |
| Driver Coverall (Vrana) | `U_C_Driver_4` | 20 | C | Karts |
| VR Suit [Civilians] | `U_C_Protagonist_VR` | 500 | CE | base game |
| Scientist Outfit (Formal, Blue) | `U_C_Uniform_Scientist_01_formal_F` | 20 | C | Contact |
| Scientist Outfit (Informal, Red) | `U_C_Uniform_Scientist_02_formal_F` | 20 | C | Contact |
| CBRN Suit [AAF] | `U_I_CBRN_Suit_01_AAF_F` | 30 | CPE | Contact |
| CBRN Suit [LDF] | `U_I_E_CBRN_Suit_01_EAF_F` | 30 | CPE | Contact |
| Parade Uniform (Decorated) [LDF] | `U_I_E_ParadeUniform_01_LDF_decorated_F` | 20 | CE | Contact |
| Parade Uniform [LDF] | `U_I_E_ParadeUniform_01_LDF_F` | 20 | CE | Contact |
| Heli Pilot Coveralls [LDF] | `U_I_E_Uniform_01_coveralls_F` | 40 | CE | Contact |
| Combat Fatigues (Officer) [LDF] | `U_I_E_Uniform_01_officer_F` | 40 | CE | Contact |
| Combat Fatigues (Rolled-up) [LDF] | `U_I_E_Uniform_01_shortsleeve_F` | 40 | CE | Contact |
| Combat Fatigues (Tank Top) [LDF] | `U_I_E_Uniform_01_tanktop_F` | 40 | CE | Contact |
| Full Ghillie (Arid) [AAF] | `U_I_FullGhillie_ard` | 60 | CE | Marksmen |
| Full Ghillie (Semi-Arid) [AAF] | `U_I_FullGhillie_sard` | 60 | CE | Marksmen |
| Heli Pilot Coveralls [AAF] | `U_I_HeliPilotCoveralls` | 40 | CE | base game |
| Combat Fatigues [AAF] (Officer) | `U_I_OfficerUniform` | 40 | CE | base game |
| Parade Uniform (Decorated) [AAF] | `U_I_ParadeUniform_01_AAF_decorated_F` | 20 | CE | Contact |
| Parade Uniform [AAF] | `U_I_ParadeUniform_01_AAF_F` | 20 | CE | Contact |
| Pilot Coveralls [AAF] | `U_I_pilotCoveralls` | 60 | CE | base game |
| VR Suit [AAF] | `U_I_Protagonist_VR` | 500 | CE | base game |
| Full Ghillie (Lush) [CSAT] | `U_O_FullGhillie_lsh` | 60 | C | Marksmen |
| Full Ghillie (Semi-Arid) [CSAT] | `U_O_FullGhillie_sard` | 60 | C | Marksmen |
| Parade Uniform (Decorated) [CSAT] | `U_O_ParadeUniform_01_CSAT_decorated_F` | 20 | C | Contact |
| Parade Uniform [CSAT] | `U_O_ParadeUniform_01_CSAT_F` | 20 | C | Contact |
| Pilot Coveralls [CSAT] | `U_O_PilotCoveralls` | 60 | C | base game |
| VR Suit [CSAT] | `U_O_Protagonist_VR` | 500 | C | base game |
| Full Ghillie (Jungle) [CSAT] | `U_O_T_FullGhillie_tna_F` | 60 | C | Apex |
| Wetsuit [CSAT] | `U_O_Wetsuit` | 80 | C | base game |
| Tanker Coveralls [AAF] | `U_Tank_green_F` | 30 | CE | base game |

</details>

### Headgear (95)

<details><summary>Show</summary>

| Headgear | Class | Armour | DLC |
|---|---|---|---|
| Bandana (MTP) | `H_Bandanna_mcamo` | - | base game |
| Beret [LDF] | `H_Beret_EAF_01_F` | - | Contact |
| Boonie Hat [LDF] | `H_Booniehat_eaf` | - | Contact |
| Boonie Hat (Headset) | `H_Booniehat_khk_hs` | - | base game |
| Boonie Hat (MTP) | `H_Booniehat_mcamo` | - | base game |
| Boonie Hat (Taiga) | `H_Booniehat_taiga` | - | Contact |
| Boonie Hat (Tropic) | `H_Booniehat_tna_F` | - | Apex |
| Cap [AAF] | `H_Cap_blk_Raven` | - | base game |
| Cap (UK) | `H_Cap_khaki_specops_UK` | - | base game |
| Cap (US MTP) | `H_Cap_tan_specops_US` | - | base game |
| Hard Hat (Black) | `H_Construction_basic_black_F` | 2 | Laws of War |
| Hard Hat (Red) | `H_Construction_basic_red_F` | 2 | Laws of War |
| Hard Hat (Vrana) | `H_Construction_basic_vrana_F` | 2 | Laws of War |
| Hard Hat (Black, Ear Protectors) | `H_Construction_earprot_black_F` | 2 | Laws of War |
| Hard Hat (Orange, Ear Protectors) | `H_Construction_earprot_orange_F` | 2 | Laws of War |
| Hard Hat (Red, Ear Protectors) | `H_Construction_earprot_red_F` | 2 | Laws of War |
| Hard Hat (Vrana, Ear Protectors) | `H_Construction_earprot_vrana_F` | 2 | Laws of War |
| Hard Hat (White, Ear Protectors) | `H_Construction_earprot_white_F` | 2 | Laws of War |
| Hard Hat (Black, Headset) | `H_Construction_headset_black_F` | 2 | Laws of War |
| Hard Hat (Orange, Headset) | `H_Construction_headset_orange_F` | 2 | Laws of War |
| Hard Hat (Red, Headset) | `H_Construction_headset_red_F` | 2 | Laws of War |
| Hard Hat (Vrana, Headset) | `H_Construction_headset_vrana_F` | 2 | Laws of War |
| Hard Hat (Yellow, Headset) | `H_Construction_headset_yellow_F` | 2 | Laws of War |
| Heli Crew Helmet [AAF] | `H_CrewHelmetHeli_I` | 6 | base game |
| Heli Crew Helmet [LDF] | `H_CrewHelmetHeli_I_E` | 6 | base game |
| Heli Crew Helmet [CSAT] | `H_CrewHelmetHeli_O` | 6 | base game |
| Ear Protectors (Black) | `H_EarProtectors_black_F` | - | Laws of War |
| Ear Protectors (Orange) | `H_EarProtectors_orange_F` | - | Laws of War |
| Ear Protectors (Red) | `H_EarProtectors_red_F` | - | Laws of War |
| Ear Protectors (White) | `H_EarProtectors_white_F` | - | Laws of War |
| Head Bandage (Severe) | `H_HeadBandage_bloody_F` | - | Laws of War |
| Head Bandage (Clean) | `H_HeadBandage_clean_F` | - | Laws of War |
| Head Bandage (Moderate) | `H_HeadBandage_stained_F` | - | Laws of War |
| Headset (Black) | `H_HeadSet_black_F` | - | Laws of War |
| Headset (Orange) | `H_HeadSet_orange_F` | - | Laws of War |
| Headset (Red) | `H_HeadSet_red_F` | - | Laws of War |
| Headset (Yellow) | `H_HeadSet_yellow_F` | - | Laws of War |
| Combat Helmet | `H_HelmetB` | 6 | base game |
| Combat Helmet (Camo) | `H_HelmetB_camo` | 6 | base game |
| Combat Helmet (Desert) | `H_HelmetB_desert` | 6 | base game |
| Enhanced Combat Helmet (Tropic) | `H_HelmetB_Enh_tna_F` | 10 | Apex |
| Combat Helmet (Grass) | `H_HelmetB_grass` | 6 | base game |
| Light Combat Helmet | `H_HelmetB_light` | 4 | base game |
| Light Combat Helmet (Desert) | `H_HelmetB_light_desert` | 4 | base game |
| Light Combat Helmet (Grass) | `H_HelmetB_light_grass` | 4 | base game |
| Light Combat Helmet (Sand) | `H_HelmetB_light_sand` | 4 | base game |
| Light Combat Helmet (Snakeskin) | `H_HelmetB_light_snakeskin` | 4 | base game |
| Light Combat Helmet (Tropic) | `H_HelmetB_Light_tna_F` | 4 | Apex |
| Light Combat Helmet (Woodland) | `H_HelmetB_light_wdl` | 4 | Contact |
| Combat Helmet (Sand) | `H_HelmetB_sand` | 6 | base game |
| Combat Helmet (Snakeskin) | `H_HelmetB_snakeskin` | 6 | base game |
| Stealth Combat Helmet (Arid) | `H_HelmetB_TI_arid_F` | 6 | Apex |
| Stealth Combat Helmet | `H_HelmetB_TI_tna_F` | 6 | Apex |
| Combat Helmet (Tropic) | `H_HelmetB_tna_F` | 6 | Apex |
| Crew Helmet [NATO] | `H_HelmetCrew_B` | 8 | base game |
| Crew Helmet [AAF] | `H_HelmetCrew_I` | 8 | base game |
| Crew Helmet [LDF] | `H_HelmetCrew_I_E` | 8 | Contact |
| Crew Helmet [CSAT] | `H_HelmetCrew_O` | 8 | base game |
| Crew Helmet (Green Hex) [CSAT] | `H_HelmetCrew_O_ghex_F` | 8 | Apex |
| Advanced Modular Helmet (Chops) | `H_HelmetHBK_chops_F` | 7 | Contact |
| Advanced Modular Helmet (Ear Protectors) | `H_HelmetHBK_ear_F` | 7 | Contact |
| Enhanced Combat Helmet | `H_HelmetSpecB` | 10 | base game |
| Enhanced Combat Helmet (Grass) | `H_HelmetSpecB_paint1` | 10 | base game |
| Enhanced Combat Helmet (Desert) | `H_HelmetSpecB_paint2` | 10 | base game |
| Enhanced Combat Helmet (Sand) | `H_HelmetSpecB_sand` | 10 | base game |
| Enhanced Combat Helmet (Snakeskin) | `H_HelmetSpecB_snakeskin` | 10 | base game |
| Enhanced Combat Helmet (Woodland) | `H_HelmetSpecB_wdl` | 10 | Contact |
| Military Cap [LDF] | `H_MilCap_eaf` | - | Contact |
| Military Cap (Grey) | `H_MilCap_gry` | - | base game |
| Military Cap (MTP) | `H_MilCap_mcamo` | - | base game |
| Military Cap (Taiga) | `H_MilCap_taiga` | - | Contact |
| Military Cap (Tropic) | `H_MilCap_tna_F` | - | Apex |
| Parade Cap [AAF] | `H_ParadeDressCap_01_AAF_F` | - | Art of War |
| Parade Cap [CSAT] | `H_ParadeDressCap_01_CSAT_F` | - | Art of War |
| Parade Cap [LDF] | `H_ParadeDressCap_01_LDF_F` | - | Art of War |
| Basic Helmet (Blue) | `H_PASGT_basic_blue_F` | 6 | Laws of War |
| Basic Helmet (Olive) | `H_PASGT_basic_olive_F` | 6 | Laws of War |
| Press Helmet (Neck Protection) | `H_PASGT_neckprot_blue_press_F` | 8 | Laws of War |
| Pilot Helmet [AAF] | `H_PilotHelmetFighter_I` | 8 | base game |
| Pilot Helmet [LDF] | `H_PilotHelmetFighter_I_E` | 8 | Contact |
| Pilot Helmet [CSAT] | `H_PilotHelmetFighter_O` | 8 | base game |
| Heli Pilot Helmet [AAF] | `H_PilotHelmetHeli_I` | 6 | base game |
| Heli Pilot Helmet [LDF] | `H_PilotHelmetHeli_I_E` | 6 | base game |
| Heli Pilot Helmet [CSAT] | `H_PilotHelmetHeli_O` | 6 | base game |
| Racing Helmet (Blue) | `H_RacingHelmet_1_blue_F` | 4 | Karts |
| Racing Helmet (Fuel) | `H_RacingHelmet_1_F` | 4 | Karts |
| Racing Helmet (Green) | `H_RacingHelmet_1_green_F` | 4 | Karts |
| Racing Helmet (Orange) | `H_RacingHelmet_1_orange_F` | 4 | Karts |
| Racing Helmet (Yellow) | `H_RacingHelmet_1_yellow_F` | 4 | Karts |
| Racing Helmet (Bluking) | `H_RacingHelmet_2_F` | 4 | Karts |
| Racing Helmet (Redstone) | `H_RacingHelmet_3_F` | 4 | Karts |
| Racing Helmet (Vrana) | `H_RacingHelmet_4_F` | 4 | Karts |
| Crew Helmet (Soft) [CSAT] | `H_Tank_black_F` | 4 | Tanks |
| Crew Helmet (Soft) [LDF] | `H_Tank_eaf_F` | 4 | Contact |
| Wireless Earpiece | `H_WirelessEarpiece_F` | - | Laws of War |

</details>

### Facewear (`goggles[]`) (11)

<details><summary>Show</summary>

| Facewear | Class | DLC |
|---|---|---|
| Balaclava (Flecktarn) | `G_Balaclava_Flecktarn` | base game |
| Balaclava (Tropentarn) | `G_Balaclava_Tropentarn` | base game |
| Bandana (Blue Flames) | `G_Bandanna_BlueFlame2` | base game |
| Bandana (Sport) | `G_Bandanna_sport` | base game |
| Blindfold (Black) | `G_Blindfold_01_black_F` | Contact |
| Blindfold (White) | `G_Blindfold_01_white_F` | Contact |
| Diving Goggles | `G_Diving` | base game |
| VR Goggles | `G_Goggles_VR` | base game |
| Diving Goggles [CSAT] | `G_O_Diving` | base game |
| Regulator Facepiece | `G_RegulatorMask_F` | Contact |
| Respirator (Blue) | `G_Respirator_blue_F` | Laws of War |

</details>

### Vests (32)

<details><summary>Show</summary>

| Vest | Class | Load / Armour | DLC |
|---|---|---|---|
| Modular Carrier Vest (Geometric) | `V_CarrierRigKBT_01_EAF_F` | 60 / 16 | Contact |
| Modular Carrier GL Rig (Geometric) | `V_CarrierRigKBT_01_heavy_EAF_F` | 130 / 16 | Contact |
| Modular Carrier Lite (Geometric) | `V_CarrierRigKBT_01_light_EAF_F` | 130 / 16 | Contact |
| Deck Crew Vest (Blue) | `V_DeckCrew_blue_F` | 50 / 12 | Jets |
| Deck Crew Vest (Brown) | `V_DeckCrew_brown_F` | 50 / 12 | Jets |
| Deck Crew Vest (Green) | `V_DeckCrew_green_F` | 50 / 12 | Jets |
| Deck Crew Vest (Red) | `V_DeckCrew_red_F` | 50 / 12 | Jets |
| Deck Crew Vest (Violet) | `V_DeckCrew_violet_F` | 50 / 12 | Jets |
| Deck Crew Vest (White) | `V_DeckCrew_white_F` | 50 / 12 | Jets |
| Deck Crew Vest (Yellow) | `V_DeckCrew_yellow_F` | 50 / 12 | Jets |
| EOD Vest (Blue) | `V_EOD_blue_F` | 30 / 78 | Laws of War |
| EOD Vest (Coyote) | `V_EOD_coyote_F` | 30 / 78 | Laws of War |
| EOD Vest (Blue) [IDAP] | `V_EOD_IDAP_blue_F` | 30 / 78 | Laws of War |
| EOD Vest (Olive) | `V_EOD_olive_F` | 30 / 78 | Laws of War |
| Leg Strap Bag (Olive) | `V_LegStrapBag_olive_F` | 80 / - | Laws of War |
| Carrier Lite (Green) | `V_PlateCarrier1_rgr` | 140 / 16 | base game |
| Carrier Lite (Green, No Flag) | `V_PlateCarrier1_rgr_noflag_F` | 140 / 16 | Apex |
| Carrier Lite (Tropic) | `V_PlateCarrier1_tna_F` | 140 / 16 | Apex |
| Carrier Rig (Green) | `V_PlateCarrier2_rgr` | 140 / 20 | base game |
| Carrier Rig (Green, No Flag) | `V_PlateCarrier2_rgr_noflag_F` | 140 / 20 | Apex |
| Carrier Rig (Tropic) | `V_PlateCarrier2_tna_F` | 140 / 20 | Apex |
| Carrier Rig (Woodland) | `V_PlateCarrier2_wdl` | 140 / 20 | Contact |
| US Plate Carrier Rig (Kerry) | `V_PlateCarrier_Kerry` | 140 / 16 | base game |
| Carrier GL Rig (MTP) | `V_PlateCarrierGL_mtp` | 140 / 78 | Marksmen |
| Carrier GL Rig (Green) | `V_PlateCarrierGL_rgr` | 140 / 78 | Marksmen |
| Carrier GL Rig (Tropic) | `V_PlateCarrierGL_tna_F` | 140 / 78 | Apex |
| Carrier GL Rig (Woodland) | `V_PlateCarrierGL_wdl` | 140 / 78 | Contact |
| GA Carrier GL Rig (Digital) | `V_PlateCarrierIAGL_dgtl` | 120 / 78 | Marksmen |
| Carrier Special Rig (MTP) | `V_PlateCarrierSpec_mtp` | 100 / 24 | Marksmen |
| Carrier Special Rig (Tropic) | `V_PlateCarrierSpec_tna_F` | 100 / 24 | Apex |
| Carrier Special Rig (Woodland) | `V_PlateCarrierSpec_wdl` | 100 / 24 | Contact |
| Rebreather [CSAT] | `V_RebreatherIR` | 0 / - | base game |

</details>

