# Backpacks

Every player-usable backpack in the game, grouped by faction, ready to add to the shops. Taken from
the game's own data on the server (`Arma 3 Server`, every base and DLC `.pbo`), so class names,
names and capacities match the version the server runs. (The BI wiki page blocks automated readers;
its table is generated from the same data.)

## How to add one

Two places, both in `src/ALife.Altis/config/CfgClothing.hpp`:

1. **Sell it**: a row in a shop's `backpacks[]`: `{class, "name" ("" = the game's), price, "licence", level}`.
2. **Make it carry more**: a line in `class BackpackCarry` (the full block is at the bottom: paste it
   once and every bag below already has its weight, wherever players get it).

## Carry weight and price by size

Anchored to the bags you already sell (Assault Pack +6 / $2,500, Field Pack +10 / $3,000, Kitbag +14 /
$4,500, Carryall +20 / $6,500). Base carry is 24.

| Capacity in game | Bags | Carry | Price |
|---|---|---|---|
| 80 | Leg Strap Bag, Radio Pack | +3 | $1,000 |
| 140 | Messenger Bag | +4 | $1,500 |
| 160 | Assault Pack | +6 | $2,500 |
| 200 | Field Pack | +10 | $3,000 |
| 240 | Tactical, Everyday, Sports Backpack | +12 | $4,000 |
| 260 | Viper Light Harness | +13 | $4,500 |
| 280 | Kitbag | +14 | $4,500 |
| 300 | Viper Harness | +16 | $5,500 |
| 320 | Carryall | +20 | $6,500 |
| 480 | Bergen | +24 | $9,000 |

**DLC:** bags marked with a DLC come from that DLC's data. Every client has the data, but check how
players who don't own the DLC see them in your shop before relying on them; the base-game bags are
safe for everyone.

## Civilian

Everyday, sports and messenger bags, and plain colours. Sold at the Clothing Store (`ClothingShops >> civ`).

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Messenger Bag (Black) | `B_Messenger_Black_F` | 140 | +4 | $1,500 | Laws of War |
| Messenger Bag (Coyote) | `B_Messenger_Coyote_F` | 140 | +4 | $1,500 | Laws of War |
| Messenger Bag (Gray) | `B_Messenger_Gray_F` | 140 | +4 | $1,500 | Laws of War |
| Messenger Bag (Olive) | `B_Messenger_Olive_F` | 140 | +4 | $1,500 | Laws of War |
| Leg Strap Bag (Black) | `B_LegStrapBag_black_F` | 80 | +3 | $1,000 | Laws of War |
| Leg Strap Bag (Coyote) | `B_LegStrapBag_coyote_F` | 80 | +3 | $1,000 | Laws of War |
| Everyday Backpack (Astra) | `B_CivilianBackpack_01_Everyday_Astra_F` | 240 | +12 | $4,000 | Art of War |
| Everyday Backpack (Black) | `B_CivilianBackpack_01_Everyday_Black_F` | 240 | +12 | $4,000 | Art of War |
| Everyday Backpack (Vrana) | `B_CivilianBackpack_01_Everyday_Vrana_F` | 240 | +12 | $4,000 | Art of War |
| Sports Backpack (Blue) | `B_CivilianBackpack_01_Sport_Blue_F` | 240 | +12 | $4,000 | Art of War |
| Sports Backpack (Green) | `B_CivilianBackpack_01_Sport_Green_F` | 240 | +12 | $4,000 | Art of War |
| Sports Backpack (Red) | `B_CivilianBackpack_01_Sport_Red_F` | 240 | +12 | $4,000 | Art of War |
| Assault Pack (Black) | `B_AssaultPack_blk` | 160 | +6 | $2,500 | base game |
| Assault Pack (Coyote) | `B_AssaultPack_cbr` | 160 | +6 | $2,500 | base game |
| Field Pack (Black) | `B_FieldPack_blk` | 200 | +10 | $3,000 | base game |
| Field Pack (Coyote) | `B_FieldPack_cbr` | 200 | +10 | $3,000 | base game |
| Kitbag (Coyote) | `B_Kitbag_cbr` | 280 | +14 | $4,500 | base game |
| Kitbag (Tan) | `B_Kitbag_tan` | 280 | +14 | $4,500 | base game |
| Carryall Backpack (Black) | `B_Carryall_blk` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (Coyote) | `B_Carryall_cbr` | 320 | +20 | $6,500 | base game |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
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
```

## Rebel

Greens, khaki, olive and woodland: the guerrilla look. For the rebel clothing shop.

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Leg Strap Bag (Olive) | `B_LegStrapBag_olive_F` | 80 | +3 | $1,000 | Laws of War |
| Assault Pack (Khaki) | `B_AssaultPack_khk` | 160 | +6 | $2,500 | base game |
| Assault Pack (Green) | `B_AssaultPack_rgr` | 160 | +6 | $2,500 | base game |
| Assault Pack (Sage) | `B_AssaultPack_sgg` | 160 | +6 | $2,500 | base game |
| Assault Pack (Woodland) | `B_AssaultPack_wdl_F` | 160 | +6 | $2,500 | Contact (Livonia) |
| Field Pack (Khaki) | `B_FieldPack_khk` | 200 | +10 | $3,000 | base game |
| Field Pack (Olive) | `B_FieldPack_oli` | 200 | +10 | $3,000 | base game |
| Field Pack (Green) | `B_FieldPack_green_F` | 200 | +10 | $3,000 | Contact (Livonia) |
| Field Pack (Taiga) | `B_FieldPack_taiga_F` | 200 | +10 | $3,000 | Contact (Livonia) |
| Tactical Backpack (Green) | `B_TacticalPack_rgr` | 240 | +12 | $4,000 | base game |
| Tactical Backpack (Olive) | `B_TacticalPack_oli` | 240 | +12 | $4,000 | base game |
| Viper Light Harness (Khaki) | `B_ViperLightHarness_khk_F` | 260 | +13 | $4,500 | Apex |
| Viper Light Harness (Olive) | `B_ViperLightHarness_oli_F` | 260 | +13 | $4,500 | Apex |
| Kitbag (Green) | `B_Kitbag_rgr` | 280 | +14 | $4,500 | base game |
| Kitbag (Sage) | `B_Kitbag_sgg` | 280 | +14 | $4,500 | base game |
| Carryall Backpack (Khaki) | `B_Carryall_khk` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (Olive) | `B_Carryall_oli` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (Green) | `B_Carryall_green_F` | 320 | +20 | $6,500 | Contact (Livonia) |
| Carryall Backpack (Taiga) | `B_Carryall_taiga_F` | 320 | +20 | $6,500 | Contact (Livonia) |
| Carryall Backpack (Woodland) | `B_Carryall_wdl_F` | 320 | +20 | $6,500 | Contact (Livonia) |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
backpacks[] = {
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
```

## Cartel

Hex, green hex and digital: well-funded, military-grade, the biggest bags. There's no cartel clothing shop yet (CfgShops); add one, or sell these from the rebel armoury.

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Assault Pack (Hex) | `B_AssaultPack_ocamo` | 160 | +6 | $2,500 | base game |
| Assault Pack (Digital) | `B_AssaultPack_dgtl` | 160 | +6 | $2,500 | base game |
| Field Pack (Hex) | `B_FieldPack_ocamo` | 200 | +10 | $3,000 | base game |
| Field Pack (Green Hex) | `B_FieldPack_ghex_F` | 200 | +10 | $3,000 | Apex |
| Tactical Backpack (Hex) | `B_TacticalPack_ocamo` | 240 | +12 | $4,000 | base game |
| Viper Light Harness (Hex) | `B_ViperLightHarness_hex_F` | 260 | +13 | $4,500 | Apex |
| Viper Light Harness (Green Hex) | `B_ViperLightHarness_ghex_F` | 260 | +13 | $4,500 | Apex |
| Viper Harness (Hex) | `B_ViperHarness_hex_F` | 300 | +16 | $5,500 | Apex |
| Viper Harness (Green Hex) | `B_ViperHarness_ghex_F` | 300 | +16 | $5,500 | Apex |
| Viper Harness (Khaki) | `B_ViperHarness_khk_F` | 300 | +16 | $5,500 | Apex |
| Viper Harness (Olive) | `B_ViperHarness_oli_F` | 300 | +16 | $5,500 | Apex |
| Carryall Backpack (Hex) | `B_Carryall_ocamo` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (Green Hex) | `B_Carryall_ghex_F` | 320 | +20 | $6,500 | Apex |
| Bergen Backpack (Hex) | `B_Bergen_hex_F` | 480 | +24 | $9,000 | Apex |
| Bergen Backpack (Digital) | `B_Bergen_dgtl_F` | 480 | +24 | $9,000 | Apex |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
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
```

## Gangs

Black and urban: the street look. No gang shop yet; these suit a gang hideout shop or the black market.

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Messenger Bag (Black) | `B_Messenger_Black_F` | 140 | +4 | $1,500 | Laws of War |
| Leg Strap Bag (Black) | `B_LegStrapBag_black_F` | 80 | +3 | $1,000 | Laws of War |
| Everyday Backpack (Black) | `B_CivilianBackpack_01_Everyday_Black_F` | 240 | +12 | $4,000 | Art of War |
| Assault Pack (Black) | `B_AssaultPack_blk` | 160 | +6 | $2,500 | base game |
| Tactical Backpack (Black) | `B_TacticalPack_blk` | 240 | +12 | $4,000 | base game |
| Field Pack (Urban) | `B_FieldPack_oucamo` | 200 | +10 | $3,000 | base game |
| Viper Light Harness (Black) | `B_ViperLightHarness_blk_F` | 260 | +13 | $4,500 | Apex |
| Viper Harness (Black) | `B_ViperHarness_blk_F` | 300 | +16 | $5,500 | Apex |
| Carryall Backpack (Urban) | `B_Carryall_oucamo` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (Black) | `B_Carryall_blk` | 320 | +20 | $6,500 | base game |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
backpacks[] = {
    {"B_Messenger_Black_F"                   , "", 1500, "", 0},  // Messenger Bag (Black) (+4 carry) -- DLC: Laws of War
    {"B_LegStrapBag_black_F"                 , "", 1000, "", 0},  // Leg Strap Bag (Black) (+3 carry) -- DLC: Laws of War
    {"B_CivilianBackpack_01_Everyday_Black_F", "", 4000, "", 0},  // Everyday Backpack (Black) (+12 carry) -- DLC: Art of War
    {"B_AssaultPack_blk"                     , "", 2500, "", 0},  // Assault Pack (Black) (+6 carry)
    {"B_TacticalPack_blk"                    , "", 4000, "", 0},  // Tactical Backpack (Black) (+12 carry)
    {"B_FieldPack_oucamo"                    , "", 3000, "", 0},  // Field Pack (Urban) (+10 carry)
    {"B_ViperLightHarness_blk_F"             , "", 4500, "", 0},  // Viper Light Harness (Black) (+13 carry) -- DLC: Apex
    {"B_ViperHarness_blk_F"                  , "", 5500, "", 0},  // Viper Harness (Black) (+16 carry) -- DLC: Apex
    {"B_Carryall_oucamo"                     , "", 6500, "", 0},  // Carryall Backpack (Urban) (+20 carry)
    {"B_Carryall_blk"                        , "", 6500, "", 0}  // Carryall Backpack (Black) (+20 carry)
};
```

## Police

Black and MTP, plus radio packs. The Bergen and Viper Harness suit the Special Response Group (`csrg` licence).

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Assault Pack (Black) | `B_AssaultPack_blk` | 160 | +6 | $2,500 | base game |
| Assault Pack (MTP) | `B_AssaultPack_mcamo` | 160 | +6 | $2,500 | base game |
| Field Pack (Black) | `B_FieldPack_blk` | 200 | +10 | $3,000 | base game |
| Tactical Backpack (Black) | `B_TacticalPack_blk` | 240 | +12 | $4,000 | base game |
| Tactical Backpack (MTP) | `B_TacticalPack_mcamo` | 240 | +12 | $4,000 | base game |
| Radio Pack (Black) | `B_RadioBag_01_black_F` | 80 | +3 | $1,000 | Contact (Livonia) |
| Radio Pack (MTP) [NATO] | `B_RadioBag_01_mtp_F` | 80 | +3 | $1,000 | Contact (Livonia) |
| Kitbag (MTP) | `B_Kitbag_mcamo` | 280 | +14 | $4,500 | base game |
| Carryall Backpack (Black) | `B_Carryall_blk` | 320 | +20 | $6,500 | base game |
| Carryall Backpack (MTP) | `B_Carryall_mcamo` | 320 | +20 | $6,500 | base game |
| Viper Harness (Black) | `B_ViperHarness_blk_F` | 300 | +16 | $5,500 | Apex |
| Bergen Backpack (MTP) | `B_Bergen_mcamo_F` | 480 | +24 | $9,000 | Apex |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
backpacks[] = {
    {"B_AssaultPack_blk"    , "", 2500, "", 0},  // Assault Pack (Black) (+6 carry)
    {"B_AssaultPack_mcamo"  , "", 2500, "", 0},  // Assault Pack (MTP) (+6 carry)
    {"B_FieldPack_blk"      , "", 3000, "", 0},  // Field Pack (Black) (+10 carry)
    {"B_TacticalPack_blk"   , "", 4000, "", 0},  // Tactical Backpack (Black) (+12 carry)
    {"B_TacticalPack_mcamo" , "", 4000, "", 0},  // Tactical Backpack (MTP) (+12 carry)
    {"B_RadioBag_01_black_F", "", 1000, "", 0},  // Radio Pack (Black) (+3 carry) -- DLC: Contact (Livonia)
    {"B_RadioBag_01_mtp_F"  , "", 1000, "", 0},  // Radio Pack (MTP) [NATO] (+3 carry) -- DLC: Contact (Livonia)
    {"B_Kitbag_mcamo"       , "", 4500, "", 0},  // Kitbag (MTP) (+14 carry)
    {"B_Carryall_blk"       , "", 6500, "", 0},  // Carryall Backpack (Black) (+20 carry)
    {"B_Carryall_mcamo"     , "", 6500, "", 0},  // Carryall Backpack (MTP) (+20 carry)
    {"B_ViperHarness_blk_F" , "", 5500, "", 0},  // Viper Harness (Black) (+16 carry) -- DLC: Apex
    {"B_Bergen_mcamo_F"     , "", 9000, "", 0}  // Bergen Backpack (MTP) (+24 carry) -- DLC: Apex
};
```

## EMS

IDAP (the aid charity) and plain colours.

| Backpack | Class | Capacity | Carry | Price | DLC |
|---|---|---|---|---|---|
| Messenger Bag [IDAP] | `B_Messenger_IDAP_F` | 140 | +4 | $1,500 | Laws of War |
| Everyday Backpack [IDAP] | `B_CivilianBackpack_01_Everyday_IDAP_F` | 240 | +12 | $4,000 | Art of War |
| Leg Strap Bag (Black) | `B_LegStrapBag_black_F` | 80 | +3 | $1,000 | Laws of War |
| Field Pack (Black) | `B_FieldPack_blk` | 200 | +10 | $3,000 | base game |
| Kitbag (Tan) | `B_Kitbag_tan` | 280 | +14 | $4,500 | base game |
| Carryall Backpack (Black) | `B_Carryall_blk` | 320 | +20 | $6,500 | base game |

Paste into a shop's `backpacks[]` (adjust prices, licences, levels to taste):

```cpp
backpacks[] = {
    {"B_Messenger_IDAP_F"                   , "", 1500, "", 0},  // Messenger Bag [IDAP] (+4 carry) -- DLC: Laws of War
    {"B_CivilianBackpack_01_Everyday_IDAP_F", "", 4000, "", 0},  // Everyday Backpack [IDAP] (+12 carry) -- DLC: Art of War
    {"B_LegStrapBag_black_F"                , "", 1000, "", 0},  // Leg Strap Bag (Black) (+3 carry) -- DLC: Laws of War
    {"B_FieldPack_blk"                      , "", 3000, "", 0},  // Field Pack (Black) (+10 carry)
    {"B_Kitbag_tan"                         , "", 4500, "", 0},  // Kitbag (Tan) (+14 carry)
    {"B_Carryall_blk"                       , "", 6500, "", 0}  // Carryall Backpack (Black) (+20 carry)
};
```

## Carry weights for every backpack

Replaces `class BackpackCarry` at the bottom of `CfgClothing.hpp`. It covers every bag above and
the ones not in any group, so a backpack counts wherever it came from: shop, locker, loot or staff.

Not in any group (kept for completeness in the carry table): the other radio packs (faction camos), the Tropic Assault Pack and Bergen (Tanoa camo), US Assault Pack (Kerry, a campaign character's bag), and the Combination Unit Respirator (a breathing set, 20 capacity, left out).

```cpp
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
```

