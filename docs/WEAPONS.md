# Weapons

Every player-usable weapon in the game, with magazines and attachments, grouped by faction and ready
to add to the shops. Taken from the game's own data on the server (`Arma 3 Server`, every base and
DLC `.pbo`), so class names, names and magazines match the version the server runs. Clothing:
[CLOTHING.md](CLOTHING.md); backpacks: [BACKPACKS.md](BACKPACKS.md).

## How to add one

A row in a shop's `items[]` (weapons and kit), `mags[]` or `accs[]` in
`src/ALife.Altis/config/CfgWeapons.hpp`: `{class, "name" ("" = the game's), buy, sell, "licence", level}`.
Each group ends with paste-ready blocks: they keep every row the shop sells now (marked **now**, at
its current price and name) and add the rest, so pasting a block over a shop's list drops nothing.
Prices are suggestions anchored to the current shops; sell is half the buy price.

Magazines: each group lists the standard magazine of every weapon in it. A weapon takes more than
one (tracers, other colours); the full list is in the game's Arsenal, or ask for it.

**Left out on purpose:** launchers (Titan, PCML, MAAWS, RPG-7, RPG-42, Vorona: they kill vehicles
and helicopters outright), thermal sights (TWS), and presets with attachments already fitted
(`..._ACO_F`, `..._DMS_F`: the same rifle, sell the sight separately). They're in the lists at the
bottom.

**DLC:** Marksmen weapons (the DMRs, Navid, SPMG) show a nag to players who don't own the DLC when
they pick one up; check before relying on them. The rest is base game, Apex or Contact data, or the
free ADR-97 pack, which everyone can use.

## Civilian

Pistols and a PDW at the Gun Store (`WeaponShops >> gun`, `gun` licence). The hunting shotgun and rifle need the `hunting` licence as well (a row's own licence).

### Weapons

| Weapon | Class | Type | Magazine | Buy | Sell | DLC |
|---|---|---|---|---|---|---|
| P07 9 mm | `hgun_P07_F` | Pistol | `16Rnd_9x21_Mag` | $1,500 **now** | $750 | base game |
| Rook-40 9 mm | `hgun_Rook40_F` | Pistol | `16Rnd_9x21_Mag` | $2,000 **now** | $1,000 | base game |
| ACP-C2 .45 ACP | `hgun_ACPC2_F` | Pistol | `9Rnd_45ACP_Mag` | $3,500 **now** | $1,750 | base game |
| Zubr .45 ACP | `hgun_Pistol_heavy_02_F` | Pistol | `6Rnd_45ACP_Cylinder` | $4,500 **now** | $2,250 | base game |
| 4-five .45 ACP | `hgun_Pistol_heavy_01_F` | Pistol | `11Rnd_45ACP_Mag` | $6,000 **now** | $3,000 | base game |
| PDW2000 9 mm | `hgun_PDW2000_F` | SMG | `30Rnd_9x21_Mag` | $15,000 **now** | $7,500 | base game |
| Starter Pistol | `hgun_Pistol_Signal_F` | Pistol | `6Rnd_GreenSignal_F` | $500 | $250 | Karts |
| PM 9 mm | `hgun_Pistol_01_F` | Pistol | `10Rnd_9x21_Mag` | $1,000 | $500 | base game |
| P07 9 mm (Black) | `hgun_P07_blk_F` | Pistol | `16Rnd_9x21_Mag` | $1,500 | $750 | base game |
| P07 9 mm (Khaki) | `hgun_P07_khk_F` | Pistol | `16Rnd_9x21_Mag` | $1,500 | $750 | base game |
| 4-five .45 ACP (Green) | `hgun_Pistol_heavy_01_green_F` | Pistol | `11Rnd_45ACP_Mag` | $6,000 | $3,000 | base game |
| Kozlice 12G | `sgun_HunterShotgun_01_F` | Shotgun | `2Rnd_12Gauge_Pellets` | $8,000, hunting | $4,000 | Contact |
| Mk14 7.62 mm (Classic) | `srifle_DMR_06_hunter_F` | Marksman / sniper | `10Rnd_Mk14_762x51_Mag` | $12,000, hunting | $6,000 | Contact |

### Magazines

| Magazine | Class | Rounds | Buy | Sell |
|---|---|---|---|---|
| 9 mm 16Rnd Mag | `16Rnd_9x21_Mag` | 16 | $25 **now** | $12 |
| .45 ACP 9Rnd Mag | `9Rnd_45ACP_Mag` | 9 | $45 **now** | $22 |
| .45 ACP 6Rnd Cylinder | `6Rnd_45ACP_Cylinder` | 6 | $50 **now** | $25 |
| .45 ACP 11Rnd Mag | `11Rnd_45ACP_Mag` | 11 | $60 **now** | $30 |
| 9 mm 30Rnd Mag | `30Rnd_9x21_Mag` | 30 | $75 **now** | $37 |
| 6Rnd Signal Cylinder (Green) | `6Rnd_GreenSignal_F` | 6 | $30 | $15 |
| 9 mm 10Rnd Mag | `10Rnd_9x21_Mag` | 10 | $15 | $7 |
| 12 Gauge 2Rnd Pellets | `2Rnd_12Gauge_Pellets` | 2 | $50 | $25 |
| 7.62 mm 10rnd Mk14 Mag | `10Rnd_Mk14_762x51_Mag` | 10 | $250 | $125 |

### Attachments

| Attachment | Class | Kind | Buy | Sell |
|---|---|---|---|---|
| Yorris J2 | `optic_Yorris` | optic | $1,000 **now** | $500 |
| MRD | `optic_MRD` | optic | $1,000 **now** | $500 |
| ACO SMG (Green) | `optic_ACO_grn_smg` | optic | $1,500 **now** | $750 |
| Pistol Flashlight | `acc_flashlight_pistol` | rail | $500 **now** | $250 |
| MRD (Black) | `optic_MRD_black` | optic | $1,000 | $500 |
| ACO SMG (Red) | `optic_Aco_smg` | optic | $1,500 | $750 |
| Mk17 Holosight SMG | `optic_Holosight_smg` | optic | $1,500 | $750 |
| Flashlight | `acc_flashlight_smg_01` | rail | $1,500 | $750 |

Paste into `WeaponShops >> gun`:

```cpp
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
```

## Rebel

The guerilla arsenal: AKs, TRGs, Mk20s, Katibas, older marksman rifles and light machine guns. The Rebel Armoury (`WeaponShops >> rebel`, `rebel` licence).

### Weapons

| Weapon | Class | Type | Magazine | Buy | Sell | DLC |
|---|---|---|---|---|---|---|
| AKS-74U 5.45 mm | `arifle_AKS_F` | Rifle | `30Rnd_545x39_Mag_F` | $22,000 **now** | $11,000 | base game |
| TRG-20 5.56 mm | `arifle_TRG20_F` | Rifle | `30Rnd_556x45_Stanag` | $25,000 **now** | $12,500 | base game |
| TRG-21 5.56 mm | `arifle_TRG21_F` | Rifle | `30Rnd_556x45_Stanag` | $30,000 **now** | $15,000 | base game |
| Mk20 5.56 mm (Camo) | `arifle_Mk20_F` | Rifle | `30Rnd_556x45_Stanag` | $30,000 **now** | $15,000 | base game |
| Katiba 6.5 mm | `arifle_Katiba_F` | Rifle | `30Rnd_65x39_caseless_green` | $35,000 **now** | $17,500 | base game |
| AKM 7.62 mm | `arifle_AKM_F` | Rifle | `30Rnd_762x39_Mag_F` | $40,000 **now** | $20,000 | base game |
| Rahim 7.62 mm | `srifle_DMR_01_F` | Marksman / sniper | `10Rnd_762x54_Mag` | $50,000 **now** | $25,000 | base game |
| Mk18 ABR 7.62 mm | `srifle_EBR_F` | Marksman / sniper | `20Rnd_762x51_Mag` | $60,000 **now** | $30,000 | base game |
| PM 9 mm | `hgun_Pistol_01_F` | Pistol | `10Rnd_9x21_Mag` | $1,000 | $500 | base game |
| Rook-40 9 mm | `hgun_Rook40_F` | Pistol | `16Rnd_9x21_Mag` | $2,000 | $1,000 | base game |
| Vermin SMG .45 ACP | `SMG_01_F` | SMG | `30Rnd_45ACP_Mag_SMG_01` | $18,000 | $9,000 | base game |
| TRG-21 EGLM 5.56 mm | `arifle_TRG21_GL_F` | Rifle | `30Rnd_556x45_Stanag` | $40,000 | $20,000 | base game |
| Mk20C 5.56 mm (Camo) | `arifle_Mk20C_F` | Rifle | `30Rnd_556x45_Stanag` | $27,500 | $13,750 | base game |
| Mk20 EGLM 5.56 mm (Camo) | `arifle_Mk20_GL_F` | Rifle | `30Rnd_556x45_Stanag` | $40,000 | $20,000 | base game |
| Katiba Carbine 6.5 mm | `arifle_Katiba_C_F` | Rifle | `30Rnd_65x39_caseless_green` | $32,500 | $16,250 | base game |
| Katiba GL 6.5 mm | `arifle_Katiba_GL_F` | Rifle | `30Rnd_65x39_caseless_green` | $45,000 | $22,500 | base game |
| SDAR 5.56 mm | `arifle_SDAR_F` | Rifle | `20Rnd_556x45_UW_mag` | $20,000 | $10,000 | base game |
| Mk14 7.62 mm (Olive) | `srifle_DMR_06_olive_F` | Marksman / sniper | `20Rnd_762x51_Mag` | $65,000 | $32,500 | Marksmen |
| Mk14 7.62 mm (Camo) | `srifle_DMR_06_camo_F` | Marksman / sniper | `20Rnd_762x51_Mag` | $65,000 | $32,500 | Marksmen |
| LIM-85 5.56 mm | `LMG_03_F` | Machine gun | `200Rnd_556x45_Box_F` | $60,000 | $30,000 | base game |
| Zafir 7.62 mm | `LMG_Zafir_F` | Machine gun | `150Rnd_762x54_Box` | $85,000 | $42,500 | base game |

### Magazines

| Magazine | Class | Rounds | Buy | Sell |
|---|---|---|---|---|
| 5.45 mm 30Rnd Reload Tracer (Yellow) Mag | `30Rnd_545x39_Mag_F` | 30 | $150 **now** | $75 |
| 5.56 mm 30rnd Reload Tracer (Yellow) Mag | `30Rnd_556x45_Stanag` | 30 | $125 **now** | $62 |
| 6.5 mm 30Rnd Caseless Mag | `30Rnd_65x39_caseless_green` | 30 | $275 **now** | $137 |
| 7.62 mm 30Rnd AKM Reload Tracer (Yellow) Mag | `30Rnd_762x39_Mag_F` | 30 | $300 **now** | $150 |
| 7.62 mm 10Rnd Mag | `10Rnd_762x54_Mag` | 10 | $500 **now** | $250 |
| 7.62 mm 20Rnd Mag | `20Rnd_762x51_Mag` | 20 | $500 **now** | $250 |
| 9 mm 10Rnd Mag | `10Rnd_9x21_Mag` | 10 | $15 | $7 |
| 9 mm 16Rnd Mag | `16Rnd_9x21_Mag` | 16 | $25 | $12 |
| .45 ACP 30Rnd Vermin Mag | `30Rnd_45ACP_Mag_SMG_01` | 30 | $150 | $75 |
| 5.56 mm 20Rnd Dual Purpose Mag | `20Rnd_556x45_UW_mag` | 20 | $100 | $50 |
| 5.56 mm 200Rnd Reload Tracer (Yellow) Box | `200Rnd_556x45_Box_F` | 200 | $300 | $150 |
| 7.62 mm 150Rnd Box | `150Rnd_762x54_Box` | 150 | $3,000 | $1,500 |

### Attachments

| Attachment | Class | Kind | Buy | Sell |
|---|---|---|---|---|
| ACO (Green) | `optic_ACO_grn` | optic | $3,500 **now** | $1,750 |
| Mk17 Holosight | `optic_Holosight` | optic | $3,600 **now** | $1,800 |
| MRCO | `optic_MRCO` | optic | $7,500 **now** | $3,750 |
| ARCO | `optic_Arco` | optic | $8,000 **now** | $4,000 |
| RCO | `optic_Hamr` | optic | $8,500 **now** | $4,250 |
| Flashlight | `acc_flashlight` | rail | $1,000 **now** | $500 |
| ACO (Red) | `optic_Aco` | optic | $3,500 | $1,750 |
| ERCO (Khaki) | `optic_ERCO_khk_F` | optic | $8,000 | $4,000 |
| DMS | `optic_DMS` | optic | $12,000 | $6,000 |
| MOS | `optic_SOS` | optic | $12,000 | $6,000 |
| Kahlia (Old) | `optic_KHS_old` | optic | $15,000 | $7,500 |
| IR Laser Pointer | `acc_pointer_IR` | rail | $2,000 | $1,000 |
| Bipod (Olive) [AAF] | `bipod_03_F_oli` | bipod | $1,500 | $750 |
| Sound Suppressor (5.56 mm) | `muzzle_snds_M` | muzzle | $15,000 | $7,500 |
| Sound Suppressor (6.5 mm) | `muzzle_snds_H` | muzzle | $15,000 | $7,500 |
| Sound Suppressor (7.62 mm) | `muzzle_snds_B` | muzzle | $15,000 | $7,500 |

Paste into `WeaponShops >> rebel`:

```cpp
items[] = {
    {"arifle_AKS_F"         , "", 22000, 11000, "", 0},  // AKS-74U 5.45 mm -- DLC: Apex
    {"arifle_TRG20_F"       , "", 25000, 12500, "", 0},  // TRG-20 5.56 mm
    {"arifle_TRG21_F"       , "", 30000, 15000, "", 0},  // TRG-21 5.56 mm
    {"arifle_Mk20_F"        , "", 30000, 15000, "", 0},  // Mk20 5.56 mm (Camo)
    {"arifle_Katiba_F"      , "", 35000, 17500, "", 0},  // Katiba 6.5 mm
    {"arifle_AKM_F"         , "", 40000, 20000, "", 0},  // AKM 7.62 mm -- DLC: Apex
    {"srifle_DMR_01_F"      , "", 50000, 25000, "", 0},  // Rahim 7.62 mm -- Rahim
    {"srifle_EBR_F"         , "", 60000, 30000, "", 0},  // Mk18 ABR 7.62 mm -- Mk18 ABR
    {"hgun_Pistol_01_F"     , "", 1000, 500, "", 0},  // PM 9 mm
    {"hgun_Rook40_F"        , "", 2000, 1000, "", 0},  // Rook-40 9 mm
    {"SMG_01_F"             , "", 18000, 9000, "", 0},  // Vermin SMG .45 ACP
    {"arifle_TRG21_GL_F"    , "", 40000, 20000, "", 0},  // TRG-21 EGLM 5.56 mm
    {"arifle_Mk20C_F"       , "", 27500, 13750, "", 0},  // Mk20C 5.56 mm (Camo)
    {"arifle_Mk20_GL_F"     , "", 40000, 20000, "", 0},  // Mk20 EGLM 5.56 mm (Camo)
    {"arifle_Katiba_C_F"    , "", 32500, 16250, "", 0},  // Katiba Carbine 6.5 mm
    {"arifle_Katiba_GL_F"   , "", 45000, 22500, "", 0},  // Katiba GL 6.5 mm
    {"arifle_SDAR_F"        , "", 20000, 10000, "", 0},  // SDAR 5.56 mm
    {"srifle_DMR_06_olive_F", "", 65000, 32500, "", 0},  // Mk14 7.62 mm (Olive) -- DLC: Marksmen
    {"srifle_DMR_06_camo_F" , "", 65000, 32500, "", 0},  // Mk14 7.62 mm (Camo) -- DLC: Marksmen
    {"LMG_03_F"             , "", 60000, 30000, "", 0},  // LIM-85 5.56 mm
    {"LMG_Zafir_F"          , "", 85000, 42500, "", 0}  // Zafir 7.62 mm
};
mags[] = {
    {"30Rnd_545x39_Mag_F"        , "", 150, 75, "", 0},  // 5.45 mm 30Rnd Reload Tracer (Yellow) Mag
    {"30Rnd_556x45_Stanag"       , "", 125, 62, "", 0},  // 5.56 mm 30rnd Reload Tracer (Yellow) Mag
    {"30Rnd_65x39_caseless_green", "", 275, 137, "", 0},  // 6.5 mm 30Rnd Caseless Mag
    {"30Rnd_762x39_Mag_F"        , "", 300, 150, "", 0},  // 7.62 mm 30Rnd AKM Reload Tracer (Yellow) Mag
    {"10Rnd_762x54_Mag"          , "", 500, 250, "", 0},  // 7.62 mm 10Rnd Mag
    {"20Rnd_762x51_Mag"          , "", 500, 250, "", 0},  // 7.62 mm 20Rnd Mag
    {"10Rnd_9x21_Mag"            , "", 15, 7, "", 0},  // 9 mm 10Rnd Mag
    {"16Rnd_9x21_Mag"            , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
    {"30Rnd_45ACP_Mag_SMG_01"    , "", 150, 75, "", 0},  // .45 ACP 30Rnd Vermin Mag
    {"20Rnd_556x45_UW_mag"       , "", 100, 50, "", 0},  // 5.56 mm 20Rnd Dual Purpose Mag
    {"200Rnd_556x45_Box_F"       , "", 300, 150, "", 0},  // 5.56 mm 200Rnd Reload Tracer (Yellow) Box
    {"150Rnd_762x54_Box"         , "", 3000, 1500, "", 0}  // 7.62 mm 150Rnd Box
};
accs[] = {
    {"optic_ACO_grn"   , "", 3500, 1750, "", 0},  // ACO (Green)
    {"optic_Holosight" , "", 3600, 1800, "", 0},  // Mk17 Holosight
    {"optic_MRCO"      , "", 7500, 3750, "", 0},  // MRCO
    {"optic_Arco"      , "", 8000, 4000, "", 0},  // ARCO
    {"optic_Hamr"      , "", 8500, 4250, "", 0},  // RCO
    {"acc_flashlight"  , "", 1000, 500, "", 0},  // Flashlight
    {"optic_Aco"       , "", 3500, 1750, "", 0},  // ACO (Red)
    {"optic_ERCO_khk_F", "", 8000, 4000, "", 0},  // ERCO (Khaki)
    {"optic_DMS"       , "", 12000, 6000, "", 0},  // DMS
    {"optic_SOS"       , "", 12000, 6000, "", 0},  // MOS
    {"optic_KHS_old"   , "", 15000, 7500, "", 0},  // Kahlia (Old)
    {"acc_pointer_IR"  , "", 2000, 1000, "", 0},  // IR Laser Pointer
    {"bipod_03_F_oli"  , "", 1500, 750, "", 0},  // Bipod (Olive) [AAF]
    {"muzzle_snds_M"   , "", 15000, 7500, "", 0},  // Sound Suppressor (5.56 mm)
    {"muzzle_snds_H"   , "", 15000, 7500, "", 0},  // Sound Suppressor (6.5 mm)
    {"muzzle_snds_B"   , "", 15000, 7500, "", 0}  // Sound Suppressor (7.62 mm)
};
```

## Cartel

Modern hardware: AK-12s, Promets, CAR-95s, Type 115s, the heavy marksman rifles, the Navid and the two anti-materiel rifles. Priced 1.25x. No cartel armoury yet: add `WeaponShops >> cartel` and a CfgShops entry.

### Weapons

| Weapon | Class | Type | Magazine | Buy | Sell | DLC |
|---|---|---|---|---|---|---|
| AKU-12 7.62 mm | `arifle_AK12U_F` | Rifle | `30Rnd_762x39_AK12_Mag_F` | $50,000 | $25,000 | Contact |
| AK-12 7.62 mm | `arifle_AK12_F` | Rifle | `30Rnd_762x39_AK12_Mag_F` | $56,000 | $28,000 | base game |
| AK-12 GL 7.62 mm | `arifle_AK12_GL_F` | Rifle | `30Rnd_762x39_AK12_Mag_F` | $69,000 | $34,500 | base game |
| RPK-12 7.62 mm | `arifle_RPK12_F` | Machine gun | `75rnd_762x39_AK12_Mag_F` | $75,000 | $37,500 | Contact |
| Promet 6.5 mm (Black) | `arifle_MSBS65_black_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | $56,000 | $28,000 | Contact |
| Promet MR 6.5 mm (Black) | `arifle_MSBS65_Mark_black_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | $62,500 | $31,250 | Contact |
| Promet GL 6.5 mm (Black) | `arifle_MSBS65_GL_black_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | $69,000 | $34,500 | Contact |
| CAR-95 5.8 mm (Hex) | `arifle_CTAR_hex_F` | Rifle | `30Rnd_580x42_Mag_F` | $50,000 | $25,000 | base game |
| CAR-95 GL 5.8 mm (Hex) | `arifle_CTAR_GL_hex_F` | Rifle | `30Rnd_580x42_Mag_F` | $62,500 | $31,250 | base game |
| CAR-95-1 5.8mm (Hex) | `arifle_CTARS_hex_F` | Machine gun | `100Rnd_580x42_hex_Mag_F` | $69,000 | $34,500 | base game |
| Type 115 6.5 mm (Hex) | `arifle_ARX_hex_F` | Rifle | `30Rnd_65x39_caseless_green` | $75,000 | $37,500 | base game |
| CMR-76 6.5 mm (Hex) | `srifle_DMR_07_hex_F` | Marksman / sniper | `20Rnd_650x39_Cased_Mag_F` | $69,000 | $34,500 | Apex |
| Cyrus 9.3 mm (Hex) | `srifle_DMR_05_hex_F` | Marksman / sniper | `10Rnd_93x64_DMR_05_Mag` | $125,000 | $62,500 | Marksmen |
| ASP-1 Kir 12.7 mm (Tan) | `srifle_DMR_04_Tan_F` | Marksman / sniper | `10Rnd_127x54_Mag` | $106,000 | $53,000 | Marksmen |
| Navid 9.3 mm (Hex) | `MMG_01_hex_F` | Machine gun | `150Rnd_93x64_Mag` | $150,000 | $75,000 | Marksmen |
| M320 LRR .408 (Camo) | `srifle_LRR_camo_F` | Marksman / sniper | `7Rnd_408_Mag` | $250,000 | $125,000 | base game |
| GM6 Lynx 12.7 mm (Camo) | `srifle_GM6_camo_F` | Marksman / sniper | `5Rnd_127x108_Mag` | $312,500 | $156,250 | base game |

### Magazines

| Magazine | Class | Rounds | Buy | Sell |
|---|---|---|---|---|
| 7.62 mm 30rnd AK12 Mag | `30Rnd_762x39_AK12_Mag_F` | 30 | $400 | $200 |
| 7.62 mm 75rnd AK12 Mag | `75rnd_762x39_AK12_Mag_F` | 75 | $400 | $200 |
| 6.5 mm 30Rnd Promet Mag | `30Rnd_65x39_caseless_msbs_mag` | 30 | $350 | $175 |
| 5.8 mm 30Rnd Mag | `30Rnd_580x42_Mag_F` | 30 | $200 | $100 |
| 5.8 mm 100Rnd Hex Mag | `100Rnd_580x42_hex_Mag_F` | 100 | $250 | $125 |
| 6.5 mm 30Rnd Caseless Mag | `30Rnd_65x39_caseless_green` | 30 | $350 | $175 |
| 6.5 mm 20Rnd Mag | `20Rnd_650x39_Cased_Mag_F` | 20 | $250 | $125 |
| 9.3 mm 10Rnd Mag | `10Rnd_93x64_DMR_05_Mag` | 10 | $750 | $375 |
| 12.7 mm 10Rnd Mag | `10Rnd_127x54_Mag` | 10 | $900 | $450 |
| 9.3mm 150Rnd Belt | `150Rnd_93x64_Mag` | 150 | $4,500 | $2,250 |
| .408 7Rnd LRR Mag | `7Rnd_408_Mag` | 7 | $1,850 | $925 |
| 12.7 mm 5Rnd Mag | `5Rnd_127x108_Mag` | 5 | $1,900 | $950 |

### Attachments

| Attachment | Class | Kind | Buy | Sell |
|---|---|---|---|---|
| ARCO AK (Black) | `optic_Arco_AK_blk_F` | optic | $10,000 | $5,000 |
| ARCO (Green Hex) | `optic_Arco_ghex_F` | optic | $10,000 | $5,000 |
| Promet Modular Sight (Black) | `optic_ico_01_black_f` | optic | $10,000 | $5,000 |
| DMS (Green Hex) | `optic_DMS_ghex_F` | optic | $15,000 | $7,500 |
| Kahlia (Hex) | `optic_KHS_hex` | optic | $19,000 | $9,500 |
| LRPS (Green Hex) | `optic_LRPS_ghex_F` | optic | $25,000 | $12,500 |
| NVS | `optic_NVS` | optic | $37,500 | $18,750 |
| Nightstalker | `optic_Nightstalker` | optic | $50,000 | $25,000 |
| IR Laser Pointer | `acc_pointer_IR` | rail | $2,500 | $1,250 |
| Bipod (Hex) [CSAT] | `bipod_02_F_hex` | bipod | $1,900 | $950 |
| Stealth Sound Suppressor (5.8 mm, Hex) | `muzzle_snds_58_hex_F` | muzzle | $19,000 | $9,500 |
| Stealth Sound Suppressor (6.5 mm, Hex) | `muzzle_snds_65_TI_hex_F` | muzzle | $19,000 | $9,500 |
| Sound Suppressor (7.62 mm) | `muzzle_snds_B` | muzzle | $19,000 | $9,500 |
| Sound Suppressor (9.3mm, Tan) | `muzzle_snds_93mmg_tan` | muzzle | $19,000 | $9,500 |
| Sound Suppressor (.338, Sand) | `muzzle_snds_338_sand` | muzzle | $19,000 | $9,500 |

Paste into `WeaponShops >> cartel`:

```cpp
items[] = {
    {"arifle_AK12U_F"            , "", 50000, 25000, "", 0},  // AKU-12 7.62 mm -- DLC: Contact
    {"arifle_AK12_F"             , "", 56000, 28000, "", 0},  // AK-12 7.62 mm
    {"arifle_AK12_GL_F"          , "", 69000, 34500, "", 0},  // AK-12 GL 7.62 mm
    {"arifle_RPK12_F"            , "", 75000, 37500, "", 0},  // RPK-12 7.62 mm -- DLC: Contact
    {"arifle_MSBS65_black_F"     , "", 56000, 28000, "", 0},  // Promet 6.5 mm (Black) -- DLC: Contact
    {"arifle_MSBS65_Mark_black_F", "", 62500, 31250, "", 0},  // Promet MR 6.5 mm (Black) -- DLC: Contact
    {"arifle_MSBS65_GL_black_F"  , "", 69000, 34500, "", 0},  // Promet GL 6.5 mm (Black) -- DLC: Contact
    {"arifle_CTAR_hex_F"         , "", 50000, 25000, "", 0},  // CAR-95 5.8 mm (Hex)
    {"arifle_CTAR_GL_hex_F"      , "", 62500, 31250, "", 0},  // CAR-95 GL 5.8 mm (Hex)
    {"arifle_CTARS_hex_F"        , "", 69000, 34500, "", 0},  // CAR-95-1 5.8mm (Hex)
    {"arifle_ARX_hex_F"          , "", 75000, 37500, "", 0},  // Type 115 6.5 mm (Hex)
    {"srifle_DMR_07_hex_F"       , "", 69000, 34500, "", 0},  // CMR-76 6.5 mm (Hex) -- DLC: Apex
    {"srifle_DMR_05_hex_F"       , "", 125000, 62500, "", 0},  // Cyrus 9.3 mm (Hex) -- DLC: Marksmen
    {"srifle_DMR_04_Tan_F"       , "", 106000, 53000, "", 0},  // ASP-1 Kir 12.7 mm (Tan) -- DLC: Marksmen
    {"MMG_01_hex_F"              , "", 150000, 75000, "", 0},  // Navid 9.3 mm (Hex) -- DLC: Marksmen
    {"srifle_LRR_camo_F"         , "", 250000, 125000, "", 0},  // M320 LRR .408 (Camo)
    {"srifle_GM6_camo_F"         , "", 312500, 156250, "", 0}  // GM6 Lynx 12.7 mm (Camo)
};
mags[] = {
    {"30Rnd_762x39_AK12_Mag_F"      , "", 400, 200, "", 0},  // 7.62 mm 30rnd AK12 Mag
    {"75rnd_762x39_AK12_Mag_F"      , "", 400, 200, "", 0},  // 7.62 mm 75rnd AK12 Mag
    {"30Rnd_65x39_caseless_msbs_mag", "", 350, 175, "", 0},  // 6.5 mm 30Rnd Promet Mag
    {"30Rnd_580x42_Mag_F"           , "", 200, 100, "", 0},  // 5.8 mm 30Rnd Mag
    {"100Rnd_580x42_hex_Mag_F"      , "", 250, 125, "", 0},  // 5.8 mm 100Rnd Hex Mag
    {"30Rnd_65x39_caseless_green"   , "", 350, 175, "", 0},  // 6.5 mm 30Rnd Caseless Mag
    {"20Rnd_650x39_Cased_Mag_F"     , "", 250, 125, "", 0},  // 6.5 mm 20Rnd Mag
    {"10Rnd_93x64_DMR_05_Mag"       , "", 750, 375, "", 0},  // 9.3 mm 10Rnd Mag
    {"10Rnd_127x54_Mag"             , "", 900, 450, "", 0},  // 12.7 mm 10Rnd Mag
    {"150Rnd_93x64_Mag"             , "", 4500, 2250, "", 0},  // 9.3mm 150Rnd Belt
    {"7Rnd_408_Mag"                 , "", 1850, 925, "", 0},  // .408 7Rnd LRR Mag
    {"5Rnd_127x108_Mag"             , "", 1900, 950, "", 0}  // 12.7 mm 5Rnd Mag
};
accs[] = {
    {"optic_Arco_AK_blk_F"    , "", 10000, 5000, "", 0},  // ARCO AK (Black)
    {"optic_Arco_ghex_F"      , "", 10000, 5000, "", 0},  // ARCO (Green Hex)
    {"optic_ico_01_black_f"   , "", 10000, 5000, "", 0},  // Promet Modular Sight (Black)
    {"optic_DMS_ghex_F"       , "", 15000, 7500, "", 0},  // DMS (Green Hex)
    {"optic_KHS_hex"          , "", 19000, 9500, "", 0},  // Kahlia (Hex)
    {"optic_LRPS_ghex_F"      , "", 25000, 12500, "", 0},  // LRPS (Green Hex)
    {"optic_NVS"              , "", 37500, 18750, "", 0},  // NVS
    {"optic_Nightstalker"     , "", 50000, 25000, "", 0},  // Nightstalker
    {"acc_pointer_IR"         , "", 2500, 1250, "", 0},  // IR Laser Pointer
    {"bipod_02_F_hex"         , "", 1900, 950, "", 0},  // Bipod (Hex) [CSAT]
    {"muzzle_snds_58_hex_F"   , "", 19000, 9500, "", 0},  // Stealth Sound Suppressor (5.8 mm, Hex)
    {"muzzle_snds_65_TI_hex_F", "", 19000, 9500, "", 0},  // Stealth Sound Suppressor (6.5 mm, Hex)
    {"muzzle_snds_B"          , "", 19000, 9500, "", 0},  // Sound Suppressor (7.62 mm)
    {"muzzle_snds_93mmg_tan"  , "", 19000, 9500, "", 0},  // Sound Suppressor (9.3mm, Tan)
    {"muzzle_snds_338_sand"   , "", 19000, 9500, "", 0}  // Sound Suppressor (.338, Sand)
};
```

## Gangs

Street guns: pistols, SMGs, the sawed-off shotgun and a couple of compact rifles. No gang armoury yet (a hideout or black-market shop).

### Weapons

| Weapon | Class | Type | Magazine | Buy | Sell | DLC |
|---|---|---|---|---|---|---|
| Rook-40 9 mm | `hgun_Rook40_F` | Pistol | `16Rnd_9x21_Mag` | $2,000 | $1,000 | base game |
| ACP-C2 .45 ACP | `hgun_ACPC2_F` | Pistol | `9Rnd_45ACP_Mag` | $3,500 | $1,750 | base game |
| Zubr .45 ACP | `hgun_Pistol_heavy_02_F` | Pistol | `6Rnd_45ACP_Cylinder` | $4,500 | $2,250 | base game |
| PM 9 mm | `hgun_Pistol_01_F` | Pistol | `10Rnd_9x21_Mag` | $1,000 | $500 | base game |
| Kozlice 12G (Sawed-Off) | `sgun_HunterShotgun_01_sawedoff_F` | Shotgun | `2Rnd_12Gauge_Pellets` | $6,000 | $3,000 | Contact |
| Protector 9 mm | `SMG_05_F` | SMG | `30Rnd_9x21_Mag_SMG_02` | $12,000 | $6,000 | base game |
| Sting 9 mm | `SMG_02_F` | SMG | `30Rnd_9x21_Mag_SMG_02` | $15,000 | $7,500 | base game |
| Vermin SMG .45 ACP | `SMG_01_F` | SMG | `30Rnd_45ACP_Mag_SMG_01` | $18,000 | $9,000 | base game |
| ADR-97C 5.7 mm (Black) | `SMG_03C_black` | SMG | `50Rnd_570x28_SMG_03` | $20,000 | $10,000 | ADR-97 pack (free) |
| ADR-97 5.7 mm (Black) | `SMG_03_black` | SMG | `50Rnd_570x28_SMG_03` | $20,000 | $10,000 | ADR-97 pack (free) |
| PDW2000 9 mm | `hgun_PDW2000_F` | SMG | `30Rnd_9x21_Mag` | $15,000 | $7,500 | base game |
| AKS-74U 5.45 mm | `arifle_AKS_F` | Rifle | `30Rnd_545x39_Mag_F` | $22,000 | $11,000 | base game |
| Mk20C 5.56 mm | `arifle_Mk20C_plain_F` | Rifle | `30Rnd_556x45_Stanag` | $27,500 | $13,750 | base game |

### Magazines

| Magazine | Class | Rounds | Buy | Sell |
|---|---|---|---|---|
| 9 mm 16Rnd Mag | `16Rnd_9x21_Mag` | 16 | $25 | $12 |
| .45 ACP 9Rnd Mag | `9Rnd_45ACP_Mag` | 9 | $45 | $22 |
| .45 ACP 6Rnd Cylinder | `6Rnd_45ACP_Cylinder` | 6 | $30 | $15 |
| 9 mm 10Rnd Mag | `10Rnd_9x21_Mag` | 10 | $15 | $7 |
| 12 Gauge 2Rnd Pellets | `2Rnd_12Gauge_Pellets` | 2 | $50 | $25 |
| 9 mm 30Rnd Mag | `30Rnd_9x21_Mag_SMG_02` | 30 | $45 | $22 |
| .45 ACP 30Rnd Vermin Mag | `30Rnd_45ACP_Mag_SMG_01` | 30 | $150 | $75 |
| 5.7 mm 50Rnd ADR-97 Mag | `50Rnd_570x28_SMG_03` | 50 | $100 | $50 |
| 9 mm 30Rnd Mag | `30Rnd_9x21_Mag` | 30 | $45 | $22 |
| 5.45 mm 30Rnd Reload Tracer (Yellow) Mag | `30Rnd_545x39_Mag_F` | 30 | $150 | $75 |
| 5.56 mm 30rnd Reload Tracer (Yellow) Mag | `30Rnd_556x45_Stanag` | 30 | $100 | $50 |

### Attachments

| Attachment | Class | Kind | Buy | Sell |
|---|---|---|---|---|
| ACO SMG (Red) | `optic_Aco_smg` | optic | $1,500 | $750 |
| Mk17 Holosight SMG (Black) | `optic_Holosight_smg_blk_F` | optic | $1,500 | $750 |
| MRD (Black) | `optic_MRD_black` | optic | $1,000 | $500 |
| Yorris J2 | `optic_Yorris` | optic | $1,000 | $500 |
| Pistol Flashlight | `acc_flashlight_pistol` | rail | $500 | $250 |
| Flashlight | `acc_flashlight_smg_01` | rail | $1,500 | $750 |
| Sound Suppressor (9 mm) | `muzzle_snds_L` | muzzle | $5,000 | $2,500 |
| Sound Suppressor (.45 ACP) | `muzzle_snds_acp` | muzzle | $5,000 | $2,500 |
| Sound Suppressor (5.7 mm) | `muzzle_snds_570` | muzzle | $7,500 | $3,750 |

Paste into `WeaponShops >> gang`:

```cpp
items[] = {
    {"hgun_Rook40_F"                   , "", 2000, 1000, "", 0},  // Rook-40 9 mm
    {"hgun_ACPC2_F"                    , "", 3500, 1750, "", 0},  // ACP-C2 .45 ACP
    {"hgun_Pistol_heavy_02_F"          , "", 4500, 2250, "", 0},  // Zubr .45 ACP
    {"hgun_Pistol_01_F"                , "", 1000, 500, "", 0},  // PM 9 mm
    {"sgun_HunterShotgun_01_sawedoff_F", "", 6000, 3000, "", 0},  // Kozlice 12G (Sawed-Off) -- DLC: Contact
    {"SMG_05_F"                        , "", 12000, 6000, "", 0},  // Protector 9 mm
    {"SMG_02_F"                        , "", 15000, 7500, "", 0},  // Sting 9 mm
    {"SMG_01_F"                        , "", 18000, 9000, "", 0},  // Vermin SMG .45 ACP
    {"SMG_03C_black"                   , "", 20000, 10000, "", 0},  // ADR-97C 5.7 mm (Black) -- DLC: ADR-97 pack (free)
    {"SMG_03_black"                    , "", 20000, 10000, "", 0},  // ADR-97 5.7 mm (Black) -- DLC: ADR-97 pack (free)
    {"hgun_PDW2000_F"                  , "", 15000, 7500, "", 0},  // PDW2000 9 mm
    {"arifle_AKS_F"                    , "", 22000, 11000, "", 0},  // AKS-74U 5.45 mm
    {"arifle_Mk20C_plain_F"            , "", 27500, 13750, "", 0}  // Mk20C 5.56 mm
};
mags[] = {
    {"16Rnd_9x21_Mag"        , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
    {"9Rnd_45ACP_Mag"        , "", 45, 22, "", 0},  // .45 ACP 9Rnd Mag
    {"6Rnd_45ACP_Cylinder"   , "", 30, 15, "", 0},  // .45 ACP 6Rnd Cylinder
    {"10Rnd_9x21_Mag"        , "", 15, 7, "", 0},  // 9 mm 10Rnd Mag
    {"2Rnd_12Gauge_Pellets"  , "", 50, 25, "", 0},  // 12 Gauge 2Rnd Pellets
    {"30Rnd_9x21_Mag_SMG_02" , "", 45, 22, "", 0},  // 9 mm 30Rnd Mag
    {"30Rnd_45ACP_Mag_SMG_01", "", 150, 75, "", 0},  // .45 ACP 30Rnd Vermin Mag
    {"50Rnd_570x28_SMG_03"   , "", 100, 50, "", 0},  // 5.7 mm 50Rnd ADR-97 Mag
    {"30Rnd_9x21_Mag"        , "", 45, 22, "", 0},  // 9 mm 30Rnd Mag
    {"30Rnd_545x39_Mag_F"    , "", 150, 75, "", 0},  // 5.45 mm 30Rnd Reload Tracer (Yellow) Mag
    {"30Rnd_556x45_Stanag"   , "", 100, 50, "", 0}  // 5.56 mm 30rnd Reload Tracer (Yellow) Mag
};
accs[] = {
    {"optic_Aco_smg"            , "", 1500, 750, "", 0},  // ACO SMG (Red)
    {"optic_Holosight_smg_blk_F", "", 1500, 750, "", 0},  // Mk17 Holosight SMG (Black)
    {"optic_MRD_black"          , "", 1000, 500, "", 0},  // MRD (Black)
    {"optic_Yorris"             , "", 1000, 500, "", 0},  // Yorris J2
    {"acc_flashlight_pistol"    , "", 500, 250, "", 0},  // Pistol Flashlight
    {"acc_flashlight_smg_01"    , "", 1500, 750, "", 0},  // Flashlight
    {"muzzle_snds_L"            , "", 5000, 2500, "", 0},  // Sound Suppressor (9 mm)
    {"muzzle_snds_acp"          , "", 5000, 2500, "", 0},  // Sound Suppressor (.45 ACP)
    {"muzzle_snds_570"          , "", 7500, 3750, "", 0}  // Sound Suppressor (5.7 mm)
};
```

## Police

Everything the Police Armoury sells now (`WeaponShops >> cop`, kept as is: the tasers, kit and levels), plus suggestions: the black P07 and 4-five, the ADR-97 and the SDAR for the coast guard.

### Weapons

| Weapon | Class | Type | Magazine | Buy | Sell | DLC |
|---|---|---|---|---|---|---|
| P07 9 mm ("Taser Pistol") | `hgun_P07_snds_F` | Pistol | `16Rnd_9x21_Mag` | $2,000 **now** | $1,000 | base game |
| Mk20 5.56 mm ("Taser Rifle") | `arifle_Mk20_plain_F` | Rifle | `30Rnd_556x45_Stanag` | $6,000 **now** | $3,000 | base game |
| P07 9 mm | `hgun_P07_F` | Pistol | `16Rnd_9x21_Mag` | $1,500 **now** | $750 | base game |
| Protector 9 mm | `SMG_05_F` | SMG | `30Rnd_9x21_Mag_SMG_02` | $12,000 **now**, level 1 | $6,000 | base game |
| Sting 9 mm | `SMG_02_F` | SMG | `30Rnd_9x21_Mag_SMG_02` | $15,000 **now**, level 2 | $7,500 | base game |
| SPAR-16 5.56 mm (Black) | `arifle_SPAR_01_blk_F` | Rifle | `30Rnd_556x45_Stanag` | $20,000 **now**, level 2 | $10,000 | base game |
| SPAR-16S 5.56 mm (Black) | `arifle_SPAR_02_blk_F` | Rifle | `150Rnd_556x45_Drum_Mag_F` | $25,000 **now**, level 3 | $12,500 | Apex |
| SPAR-17 7.62 mm (Black) | `arifle_SPAR_03_blk_F` | Rifle | `20Rnd_762x51_Mag` | $30,000 **now**, level 4 | $15,000 | base game |
| MXC 6.5 mm (Black) | `arifle_MXC_Black_F` | Rifle | `30Rnd_65x39_caseless_black_mag` | $30,000 **now**, level 3 | $15,000 | base game |
| MX 6.5 mm (Black) | `arifle_MX_Black_F` | Rifle | `30Rnd_65x39_caseless_black_mag` | $35,000 **now**, level 4 | $17,500 | base game |
| MXM 6.5 mm (Black) | `arifle_MXM_Black_F` | Rifle | `30Rnd_65x39_caseless_black_mag` | $45,000 **now**, level 5 | $22,500 | base game |
| MX SW 6.5 mm (Black) | `arifle_MX_SW_Black_F` | Machine gun | `100Rnd_65x39_caseless_black_mag` | $50,000 **now**, level 4 | $25,000 | base game |
| Mk-I EMR 7.62 mm (Black) | `srifle_DMR_03_F` | Marksman / sniper | `20Rnd_762x51_Mag` | $50,000 **now**, level 6 | $25,000 | Marksmen |
| Mk200 6.5 mm (Black) | `LMG_Mk200_black_F` | Machine gun | `200Rnd_65x39_cased_Box` | $50,000 **now**, level 6 | $25,000 | base game |
| MAR-10 .338 (Black) | `srifle_DMR_02_F` | Marksman / sniper | `10Rnd_338_Mag` | $50,000 **now**, level 6 | $25,000 | Marksmen |
| P07 9 mm (Black) | `hgun_P07_blk_F` | Pistol | `16Rnd_9x21_Mag` | $1,500 | $750 | base game |
| 4-five .45 ACP | `hgun_Pistol_heavy_01_F` | Pistol | `11Rnd_45ACP_Mag` | $6,000, level 1 | $3,000 | base game |
| ADR-97C TR 5.7 mm (Black) | `SMG_03C_TR_black` | SMG | `50Rnd_570x28_SMG_03` | $20,000, level 2 | $10,000 | ADR-97 pack (free) |
| ADR-97 TR 5.7 mm (Black) | `SMG_03_TR_black` | SMG | `50Rnd_570x28_SMG_03` | $20,000, level 2 | $10,000 | ADR-97 pack (free) |
| SDAR 5.56 mm | `arifle_SDAR_F` | Rifle | `20Rnd_556x45_UW_mag` | $20,000, cg, level 2 | $10,000 | base game |
| CMR-76 6.5 mm (Black) | `srifle_DMR_07_blk_F` | Marksman / sniper | `20Rnd_650x39_Cased_Mag_F` | $55,000, level 5 | $27,500 | Apex |

Also kept in the block: `SmokeShell`, `SmokeShellBlue`, `ItemMap`, `ItemCompass`, `ItemWatch`, `ItemRadio`, `ItemGPS`, `Binocular`, `Rangefinder`, `NVGoggles_OPFOR` (kit, grenades).

### Magazines

| Magazine | Class | Rounds | Buy | Sell |
|---|---|---|---|---|
| 9 mm 16Rnd Mag | `16Rnd_9x21_Mag` | 16 | $25 **now** | $12 |
| 9 mm 16Rnd Reload Tracer (Yellow) Mag ("Taser Cartridges (Pistol)") | `16Rnd_9x21_yellow_Mag` | 16 | $40 **now** | $20 |
| 5.56 mm 30rnd Tracer (Yellow) Mag ("Taser Cartridges (Rifle)") | `30Rnd_556x45_Stanag_Tracer_Yellow` | 30 | $80 **now** | $40 |
| 9 mm 30Rnd Mag | `30Rnd_9x21_Mag_SMG_02` | 30 | $75 **now** | $37 |
| 5.56 mm 30rnd Reload Tracer (Yellow) Mag | `30Rnd_556x45_Stanag` | 30 | $80 **now** | $40 |
| 5.56 mm 150Rnd Mag | `150Rnd_556x45_Drum_Mag_F` | 150 | $150 **now** | $75 |
| 7.62 mm 20Rnd Mag | `20Rnd_762x51_Mag` | 20 | $100 **now** | $50 |
| 6.5 mm 30Rnd Black Mag | `30Rnd_65x39_caseless_black_mag` | 30 | $130 **now** | $65 |
| 6.5 mm 100Rnd Black Mag | `100Rnd_65x39_caseless_black_mag` | 100 | $200 **now** | $100 |
| 6.5 mm 200Rnd Belt | `200Rnd_65x39_cased_Box` | 200 | $400 **now** | $200 |
| .338 LM 10Rnd Mag | `10Rnd_338_Mag` | 10 | $150 **now** | $75 |
| .45 ACP 11Rnd Mag | `11Rnd_45ACP_Mag` | 11 | $50 | $25 |
| 5.7 mm 50Rnd ADR-97 Mag | `50Rnd_570x28_SMG_03` | 50 | $100 | $50 |
| 5.56 mm 20Rnd Dual Purpose Mag | `20Rnd_556x45_UW_mag` | 20 | $100 | $50 |
| 6.5 mm 20Rnd Mag | `20Rnd_650x39_Cased_Mag_F` | 20 | $200 | $100 |

### Attachments

| Attachment | Class | Kind | Buy | Sell |
|---|---|---|---|---|
| Sound Suppressor (9 mm) | `muzzle_snds_L` | muzzle | $650 **now** | $325 |
| Flashlight | `acc_flashlight` | rail | $750 **now**, level 1 | $375 |
| Pistol Flashlight | `acc_flashlight_pistol` | rail | $500 **now** | $250 |
| Mk17 Holosight (Black) | `optic_Holosight_blk_F` | optic | $1,200 **now**, level 1 | $600 |
| ACO (Red) | `optic_Aco` | optic | $1,500 **now**, level 2 | $750 |
| MRD (Black) | `optic_MRD_black` | optic | $2,000 **now**, level 2 | $1,000 |
| MRCO | `optic_MRCO` | optic | $2,500 **now**, level 2 | $1,250 |
| ARCO (Black) | `optic_Arco_blk_F` | optic | $2,500 **now**, level 2 | $1,250 |
| RCO | `optic_Hamr` | optic | $3,500 **now**, level 2 | $1,750 |
| ERCO (Black) | `optic_ERCO_blk_F` | optic | $3,000 **now**, level 2 | $1,500 |
| AMS (Black) | `optic_AMS` | optic | $4,000 **now**, level 4 | $2,000 |
| DMS | `optic_DMS` | optic | $4,500 **now**, level 4 | $2,250 |
| Kahlia (Black) | `optic_KHS_blk` | optic | $3,500 **now**, level 4 | $1,750 |
| LRPS | `optic_LRPS` | optic | $5,000 **now**, level 4 | $2,500 |
| Bipod (Black) [NATO] | `bipod_01_F_blk` | bipod | $800 **now**, level 2 | $400 |
| Mk17 Holosight SMG (Black) | `optic_Holosight_smg_blk_F` | optic | $600, level 1 | $300 |
| IR Laser Pointer | `acc_pointer_IR` | rail | $800, level 2 | $400 |
| Sound Suppressor (5.7 mm) | `muzzle_snds_570` | muzzle | $3,000, level 3 | $1,500 |

Paste into `WeaponShops >> cop`:

```cpp
items[] = {
    {"hgun_P07_snds_F"       , "Taser Pistol", 2000, 1000, "", 0},  // P07 9 mm, black suppressor (ALife_fnc_taser)
    {"arifle_Mk20_plain_F"   , "Taser Rifle", 6000, 3000, "", 0},  // Mk20 5.56 mm (ALife_fnc_taser)
    {"hgun_P07_F"            , "", 1500, 750, "", 0},  // P07 9 mm
    {"SMG_05_F"              , "", 12000, 6000, "", 1},  // Protector 9 mm -- DLC: Apex (Protector)
    {"SMG_02_F"              , "", 15000, 7500, "", 2},  // Sting 9 mm -- Sting
    {"arifle_SPAR_01_blk_F"  , "", 20000, 10000, "", 2},  // SPAR-16 5.56 mm (Black)
    {"arifle_SPAR_02_blk_F"  , "", 25000, 12500, "", 3},  // SPAR-16S 5.56 mm (Black)
    {"arifle_SPAR_03_blk_F"  , "", 30000, 15000, "", 4},  // SPAR-17 7.62 mm (Black)
    {"arifle_MXC_Black_F"    , "", 30000, 15000, "", 3},  // MXC 6.5 mm
    {"arifle_MX_Black_F"     , "", 35000, 17500, "", 4},  // MX 6.5 mm
    {"arifle_MXM_Black_F"    , "", 45000, 22500, "", 5},  // MXM 6.5 mm
    {"arifle_MX_SW_Black_F"  , "", 50000, 25000, "", 4},  // MX SW 6.5 mm
    {"srifle_DMR_03_F"       , "", 50000, 25000, "", 6},  // Mk-I EMR 7.62 mm (Black)
    {"LMG_Mk200_black_F"     , "", 50000, 25000, "", 6},  // Mk200 6.5 mm
    {"srifle_DMR_02_F"       , "", 50000, 25000, "", 6},  // MAR-10 .338 (Black)
    {"SmokeShell"            , "", 50, 25, "", 2},  // Smoke Shell (White)
    {"SmokeShellBlue"        , "", 50, 25, "", 2},  // Smoke Shell (Blue)
    {"ItemMap"               , "", 50, 25, "", 0},  // Map
    {"ItemCompass"           , "", 50, 25, "", 0},  // Compass
    {"ItemWatch"             , "", 50, 25, "", 0},  // Watch
    {"ItemRadio"             , "", 100, 50, "", 0},  // Radio
    {"ItemGPS"               , "", 100, 50, "", 0},  // GPS
    {"Binocular"             , "", 150, 75, "", 0},  // Binoculars
    {"Rangefinder"           , "", 500, 250, "", 2},  // Rangefinder
    {"NVGoggles_OPFOR"       , "", 1200, 600, "", 1},  // NV Goggles (Black)
    {"hgun_P07_blk_F"        , "", 1500, 750, "", 0},  // P07 9 mm (Black)
    {"hgun_Pistol_heavy_01_F", "", 6000, 3000, "", 1},  // 4-five .45 ACP
    {"SMG_03C_TR_black"      , "", 20000, 10000, "", 2},  // ADR-97C TR 5.7 mm (Black) -- DLC: ADR-97 pack (free)
    {"SMG_03_TR_black"       , "", 20000, 10000, "", 2},  // ADR-97 TR 5.7 mm (Black) -- DLC: ADR-97 pack (free)
    {"arifle_SDAR_F"         , "", 20000, 10000, "cg", 2},  // SDAR 5.56 mm
    {"srifle_DMR_07_blk_F"   , "", 55000, 27500, "", 5}  // CMR-76 6.5 mm (Black) -- DLC: Apex
};
mags[] = {
    {"16Rnd_9x21_Mag"                   , "", 25, 12, "", 0},  // 9 mm 16Rnd Mag
    {"16Rnd_9x21_yellow_Mag"            , "Taser Cartridges (Pistol)", 40, 20, "", 0},  // 9 mm 16Rnd Reload Tracer (Yellow) Mag
    {"30Rnd_556x45_Stanag_Tracer_Yellow", "Taser Cartridges (Rifle)", 80, 40, "", 0},  // 5.56 mm 30rnd Tracer (Yellow) Mag
    {"30Rnd_9x21_Mag_SMG_02"            , "", 75, 37, "", 1},  // 9 mm 30Rnd Mag
    {"30Rnd_556x45_Stanag"              , "", 80, 40, "", 0},  // 5.56 mm 30rnd Mag
    {"150Rnd_556x45_Drum_Mag_F"         , "", 150, 75, "", 3},  // 5.56 mm 150rnd Drum Mag
    {"20Rnd_762x51_Mag"                 , "", 100, 50, "", 4},  // 7.62 mm 20rnd Mag
    {"30Rnd_65x39_caseless_black_mag"   , "", 130, 65, "", 3},  // 6.5 mm 30Rnd Black Mag
    {"100Rnd_65x39_caseless_black_mag"  , "", 200, 100, "", 4},  // 6.5 mm 100Rnd Black Mag
    {"200Rnd_65x39_cased_Box"           , "", 400, 200, "", 6},  // 6.5 mm 200Rnd Cased Box
    {"10Rnd_338_Mag"                    , "", 150, 75, "", 6},  // .338 10Rnd Mag
    {"11Rnd_45ACP_Mag"                  , "", 50, 25, "", 0},  // .45 ACP 11Rnd Mag
    {"50Rnd_570x28_SMG_03"              , "", 100, 50, "", 0},  // 5.7 mm 50Rnd ADR-97 Mag
    {"20Rnd_556x45_UW_mag"              , "", 100, 50, "", 0},  // 5.56 mm 20Rnd Dual Purpose Mag
    {"20Rnd_650x39_Cased_Mag_F"         , "", 200, 100, "", 0}  // 6.5 mm 20Rnd Mag
};
accs[] = {
    {"muzzle_snds_L"            , "", 650, 325, "", 0},  // Sound Suppressor (9 mm)
    {"acc_flashlight"           , "", 750, 375, "", 1},  // Flashlight
    {"acc_flashlight_pistol"    , "", 500, 250, "", 0},  // Pistol Flashlight
    {"optic_Holosight_blk_F"    , "", 1200, 600, "", 1},  // Mk17 Holosight (Black)
    {"optic_Aco"                , "", 1500, 750, "", 2},  // ACO
    {"optic_MRD_black"          , "", 2000, 1000, "", 2},  // MRD (Black)
    {"optic_MRCO"               , "", 2500, 1250, "", 2},  // MRCO
    {"optic_Arco_blk_F"         , "", 2500, 1250, "", 2},  // ARCO (Black)
    {"optic_Hamr"               , "", 3500, 1750, "", 2},  // RCO
    {"optic_ERCO_blk_F"         , "", 3000, 1500, "", 2},  // ECO (Black)
    {"optic_AMS"                , "", 4000, 2000, "", 4},  // AMS
    {"optic_DMS"                , "", 4500, 2250, "", 4},  // DMS
    {"optic_KHS_blk"            , "", 3500, 1750, "", 4},  // KHS (Black)
    {"optic_LRPS"               , "", 5000, 2500, "", 4},  // LRPS
    {"bipod_01_F_blk"           , "", 800, 400, "", 2},  // Bipod (Black)
    {"optic_Holosight_smg_blk_F", "", 600, 300, "", 1},  // Mk17 Holosight SMG (Black)
    {"acc_pointer_IR"           , "", 800, 400, "", 2},  // IR Laser Pointer
    {"muzzle_snds_570"          , "", 3000, 1500, "", 3}  // Sound Suppressor (5.7 mm)
};
```

## EMS

EMS carry no weapons: `WeaponShops >> medic_kit` sells kit only (map, GPS, binoculars, NVGs...).

## Everything else

### Weapons (101)

Every other weapon (other colours, launchers, the Spectrum Device left out).

<details><summary>Show</summary>

| Weapon | Class | Type | Magazine | DLC |
|---|---|---|---|---|
| Titan MPRL (Sand) | `launch_B_Titan_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL (Olive) | `launch_B_Titan_olive_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL Compact (Sand) | `launch_B_Titan_short_F` | Launcher | `Titan_AT` | base game |
| Titan MPRL Compact (Tropic) | `launch_B_Titan_short_tna_F` | Launcher | `Titan_AT` | base game |
| Titan MPRL (Tropic) | `launch_B_Titan_tna_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL (Geometric) | `launch_I_Titan_eaf_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL (Digital) | `launch_I_Titan_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL Compact (Olive) | `launch_I_Titan_short_F` | Launcher | `Titan_AT` | base game |
| MAAWS Mk4 Mod 1 (Green) | `launch_MRAWS_green_F` | Launcher | `MRAWS_HEAT_F` | base game |
| MAAWS Mk4 Mod 0 (Green) | `launch_MRAWS_green_rail_F` | Launcher | `MRAWS_HEAT_F` | base game |
| MAAWS Mk4 Mod 1 (Olive) | `launch_MRAWS_olive_F` | Launcher | `MRAWS_HEAT_F` | base game |
| MAAWS Mk4 Mod 0 (Olive) | `launch_MRAWS_olive_rail_F` | Launcher | `MRAWS_HEAT_F` | base game |
| MAAWS Mk4 Mod 1 (Sand) | `launch_MRAWS_sand_F` | Launcher | `MRAWS_HEAT_F` | base game |
| MAAWS Mk4 Mod 0 (Sand) | `launch_MRAWS_sand_rail_F` | Launcher | `MRAWS_HEAT_F` | base game |
| PCML | `launch_NLAW_F` | Launcher | `NLAW_F` | base game |
| Titan MPRL (Hex) | `launch_O_Titan_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL (Green Hex) | `launch_O_Titan_ghex_F` | Launcher | `Titan_AA` | base game |
| Titan MPRL Compact (Coyote) | `launch_O_Titan_short_F` | Launcher | `Titan_AT` | base game |
| Titan MPRL Compact (Green Hex) | `launch_O_Titan_short_ghex_F` | Launcher | `Titan_AT` | base game |
| 9M135 Vorona (Brown) | `launch_O_Vorona_brown_F` | Launcher | `Vorona_HEAT` | base game |
| 9M135 Vorona (Green) | `launch_O_Vorona_green_F` | Launcher | `Vorona_HEAT` | base game |
| RPG-42 Alamut | `launch_RPG32_F` | Launcher | `RPG32_F` | base game |
| RPG-42 Alamut (Green Hex) | `launch_RPG32_ghex_F` | Launcher | `RPG32_F` | base game |
| RPG-42 (Green) | `launch_RPG32_green_F` | Launcher | `RPG32_F` | base game |
| RPG-7 | `launch_RPG7_F` | Launcher | `RPG7_F` | base game |
| CAR-95-1 5.8mm (Black) | `arifle_CTARS_blk_F` | Machine gun | `100Rnd_580x42_Mag_F` | base game |
| CAR-95-1 5.8mm (Green Hex) | `arifle_CTARS_ghex_F` | Machine gun | `100Rnd_580x42_ghex_Mag_F` | base game |
| RPK-12 7.62 mm (Arid) | `arifle_RPK12_arid_F` | Machine gun | `75rnd_762x39_AK12_Arid_Mag_F` | Contact |
| RPK-12 7.62 mm (Lush) | `arifle_RPK12_lush_F` | Machine gun | `75rnd_762x39_AK12_Lush_Mag_F` | Contact |
| LIM-85 5.56 mm | `LMG_03_Vehicle_F` | Machine gun | `200Rnd_556x45_Box_F` | base game |
| Mk200 6.5 mm | `LMG_Mk200_F` | Machine gun | `200Rnd_65x39_cased_Box` | base game |
| SPMG .338 (MTP) | `MMG_02_camo_F` | Machine gun | `130Rnd_338_Mag` | Marksmen |
| MAR-10 .338 (Camo) | `srifle_DMR_02_camo_F` | Marksman / sniper | `10Rnd_338_Mag` | Marksmen |
| MAR-10 .338 (Sand) | `srifle_DMR_02_sniper_F` | Marksman / sniper | `10Rnd_338_Mag` | Marksmen |
| Mk-I EMR 7.62 mm (Khaki) | `srifle_DMR_03_khaki_F` | Marksman / sniper | `20Rnd_762x51_Mag` | Marksmen |
| Mk-I EMR 7.62 mm (Camo) | `srifle_DMR_03_multicam_F` | Marksman / sniper | `20Rnd_762x51_Mag` | Marksmen |
| Mk-I EMR 7.62 mm (Sand) | `srifle_DMR_03_tan_F` | Marksman / sniper | `20Rnd_762x51_Mag` | Marksmen |
| Mk-I EMR 7.62 mm (Woodland) | `srifle_DMR_03_woodland_F` | Marksman / sniper | `20Rnd_762x51_Mag` | Marksmen |
| ASP-1 Kir 12.7 mm (Black) | `srifle_DMR_04_F` | Marksman / sniper | `10Rnd_127x54_Mag` | Marksmen |
| Cyrus 9.3 mm (Black) | `srifle_DMR_05_blk_F` | Marksman / sniper | `10Rnd_93x64_DMR_05_Mag` | Marksmen |
| Cyrus 9.3 mm (Tan) | `srifle_DMR_05_tan_f` | Marksman / sniper | `10Rnd_93x64_DMR_05_Mag` | Marksmen |
| CMR-76 6.5 mm (Green Hex) | `srifle_DMR_07_ghex_F` | Marksman / sniper | `20Rnd_650x39_Cased_Mag_F` | Apex |
| GM6 Lynx 12.7 mm | `srifle_GM6_F` | Marksman / sniper | `5Rnd_127x108_Mag` | base game |
| GM6 Lynx 12.7 mm (Green Hex) | `srifle_GM6_ghex_F` | Marksman / sniper | `5Rnd_127x108_Mag` | base game |
| M320 LRR .408 | `srifle_LRR_F` | Marksman / sniper | `7Rnd_408_Mag` | base game |
| M320 LRR .408 (Tropic) | `srifle_LRR_tna_F` | Marksman / sniper | `7Rnd_408_Mag` | base game |
| Spectrum Device | `hgun_esd_01_dummy_F` | Pistol | `` | Contact |
| AK-12 7.62 mm (Arid) | `arifle_AK12_arid_F` | Rifle | `30rnd_762x39_AK12_Arid_Mag_F` | Contact |
| AK-12 GL 7.62 mm (Arid) | `arifle_AK12_GL_arid_F` | Rifle | `30rnd_762x39_AK12_Arid_Mag_F` | Contact |
| AK-12 GL 7.62 mm (Lush) | `arifle_AK12_GL_lush_F` | Rifle | `30rnd_762x39_AK12_Lush_Mag_F` | Contact |
| AK-12 7.62 mm (Lush) | `arifle_AK12_lush_F` | Rifle | `30rnd_762x39_AK12_Lush_Mag_F` | Contact |
| AKU-12 7.62 mm (Arid) | `arifle_AK12U_arid_F` | Rifle | `30rnd_762x39_AK12_Arid_Mag_F` | Contact |
| AKU-12 7.62 mm (Lush) | `arifle_AK12U_lush_F` | Rifle | `30rnd_762x39_AK12_Lush_Mag_F` | Contact |
| Type 115 6.5 mm (Black) | `arifle_ARX_blk_F` | Rifle | `30Rnd_65x39_caseless_green` | base game |
| Type 115 6.5 mm (Green Hex) | `arifle_ARX_ghex_F` | Rifle | `30Rnd_65x39_caseless_green` | base game |
| CAR-95 5.8 mm (Black) | `arifle_CTAR_blk_F` | Rifle | `30Rnd_580x42_Mag_F` | base game |
| CAR-95 5.8 mm (Green Hex) | `arifle_CTAR_ghex_F` | Rifle | `30Rnd_580x42_Mag_F` | base game |
| CAR-95 GL 5.8 mm (Black) | `arifle_CTAR_GL_blk_F` | Rifle | `30Rnd_580x42_Mag_F` | base game |
| CAR-95 GL 5.8 mm (Green Hex) | `arifle_CTAR_GL_ghex_F` | Rifle | `30Rnd_580x42_Mag_F` | base game |
| Mk20 EGLM 5.56 mm | `arifle_Mk20_GL_plain_F` | Rifle | `30Rnd_556x45_Stanag` | base game |
| Promet 6.5 mm (Camo) | `arifle_MSBS65_camo_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet 6.5 mm | `arifle_MSBS65_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet GL 6.5 mm (Camo) | `arifle_MSBS65_GL_camo_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet GL 6.5 mm | `arifle_MSBS65_GL_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet GL 6.5 mm (Sand) | `arifle_MSBS65_GL_sand_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet MR 6.5 mm (Camo) | `arifle_MSBS65_Mark_camo_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet MR 6.5 mm | `arifle_MSBS65_Mark_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet MR 6.5 mm (Sand) | `arifle_MSBS65_Mark_sand_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet 6.5 mm (Sand) | `arifle_MSBS65_sand_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet SG 6.5 mm (Black) | `arifle_MSBS65_UBS_black_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet SG 6.5 mm (Camo) | `arifle_MSBS65_UBS_camo_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet SG 6.5 mm | `arifle_MSBS65_UBS_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| Promet SG 6.5 mm (Sand) | `arifle_MSBS65_UBS_sand_F` | Rifle | `30Rnd_65x39_caseless_msbs_mag` | Contact |
| MX 6.5 mm | `arifle_MX_F` | Rifle | `30Rnd_65x39_caseless_mag` | base game |
| MX 3GL 6.5 mm (Black) | `arifle_MX_GL_Black_F` | Rifle | `30Rnd_65x39_caseless_black_mag` | base game |
| MX 3GL 6.5 mm | `arifle_MX_GL_F` | Rifle | `30Rnd_65x39_caseless_mag` | base game |
| MX 3GL 6.5 mm (Khaki) | `arifle_MX_GL_khk_F` | Rifle | `30Rnd_65x39_caseless_khaki_mag` | base game |
| MX 6.5 mm (Khaki) | `arifle_MX_khk_F` | Rifle | `30Rnd_65x39_caseless_khaki_mag` | base game |
| MXC 6.5 mm | `arifle_MXC_F` | Rifle | `30Rnd_65x39_caseless_mag` | base game |
| MXC 6.5 mm (Khaki) | `arifle_MXC_khk_F` | Rifle | `30Rnd_65x39_caseless_khaki_mag` | base game |
| MXM 6.5 mm | `arifle_MXM_F` | Rifle | `30Rnd_65x39_caseless_mag` | base game |
| MXM 6.5 mm (Khaki) | `arifle_MXM_khk_F` | Rifle | `30Rnd_65x39_caseless_khaki_mag` | base game |
| SPAR-16 GL 5.56 mm (Black) | `arifle_SPAR_01_GL_blk_F` | Rifle | `30Rnd_556x45_Stanag` | base game |
| SPAR-16 GL 5.56 mm (Khaki) | `arifle_SPAR_01_GL_khk_F` | Rifle | `30Rnd_556x45_Stanag` | base game |
| SPAR-16 GL 5.56 mm (Sand) | `arifle_SPAR_01_GL_snd_F` | Rifle | `30Rnd_556x45_Stanag_Sand` | base game |
| SPAR-16 5.56 mm (Khaki) | `arifle_SPAR_01_khk_F` | Rifle | `30Rnd_556x45_Stanag` | base game |
| SPAR-16 5.56 mm (Sand) | `arifle_SPAR_01_snd_F` | Rifle | `30Rnd_556x45_Stanag_Sand` | base game |
| SPAR-17 7.62 mm (Khaki) | `arifle_SPAR_03_khk_F` | Rifle | `20Rnd_762x51_Mag` | base game |
| SPAR-17 7.62 mm (Sand) | `arifle_SPAR_03_snd_F` | Rifle | `20Rnd_762x51_Mag` | base game |
| ADR-97 5.7 mm (Camo) | `SMG_03_camo` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97 5.7 mm (Hex) | `SMG_03_hex` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97 5.7 mm (Khaki) | `SMG_03_khaki` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97 TR 5.7 mm (Camo) | `SMG_03_TR_camo` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97 TR 5.7 mm (Hex) | `SMG_03_TR_hex` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97 TR 5.7 mm (Khaki) | `SMG_03_TR_khaki` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C 5.7 mm (Camo) | `SMG_03C_camo` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C 5.7 mm (Hex) | `SMG_03C_hex` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C 5.7 mm (Khaki) | `SMG_03C_khaki` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C TR 5.7 mm (Camo) | `SMG_03C_TR_camo` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C TR 5.7 mm (Hex) | `SMG_03C_TR_hex` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |
| ADR-97C TR 5.7 mm (Khaki) | `SMG_03C_TR_khaki` | SMG | `50Rnd_570x28_SMG_03` | ADR-97 pack (free) |

</details>

### Attachments (100)

<details><summary>Show</summary>

| Attachment | Class | Kind | DLC |
|---|---|---|---|
| Bipod (Black) [NATO] | `bipod_01_F_blk` | bipod | Marksmen |
| Bipod (Khaki) [NATO] | `bipod_01_F_khk` | bipod | Marksmen |
| Bipod (MTP) [NATO] | `bipod_01_F_mtp` | bipod | Marksmen |
| Bipod (Sand) [NATO] | `bipod_01_F_snd` | bipod | Marksmen |
| Bipod (Arid) [Spetsnaz] | `bipod_02_F_arid` | bipod | Contact |
| Bipod (Black) [CSAT] | `bipod_02_F_blk` | bipod | Marksmen |
| Bipod (Hex) [CSAT] | `bipod_02_F_hex` | bipod | Marksmen |
| Bipod (Lush) [Spetsnaz] | `bipod_02_F_lush` | bipod | Contact |
| Bipod (Tan) [CSAT] | `bipod_02_F_tan` | bipod | Marksmen |
| Bipod (Black) [AAF] | `bipod_03_F_blk` | bipod | Marksmen |
| Bipod (Olive) [AAF] | `bipod_03_F_oli` | bipod | Marksmen |
| Sound Suppressor (.338, Black) | `muzzle_snds_338_black` | muzzle | Marksmen |
| Sound Suppressor (.338, Green) | `muzzle_snds_338_green` | muzzle | Marksmen |
| Sound Suppressor (.338, Sand) | `muzzle_snds_338_sand` | muzzle | Marksmen |
| Sound Suppressor (5.7 mm) | `muzzle_snds_570` | muzzle | ADR-97 pack (free) |
| Stealth Sound Suppressor (5.8 mm, Black) | `muzzle_snds_58_blk_F` | muzzle | base game |
| Stealth Sound Suppressor (5.8 mm, Green Hex) | `muzzle_snds_58_ghex_F` | muzzle | base game |
| Stealth Sound Suppressor (5.8 mm, Hex) | `muzzle_snds_58_hex_F` | muzzle | base game |
| Stealth Sound Suppressor (6.5 mm, Black) | `muzzle_snds_65_TI_blk_F` | muzzle | base game |
| Stealth Sound Suppressor (6.5 mm, Green Hex) | `muzzle_snds_65_TI_ghex_F` | muzzle | base game |
| Stealth Sound Suppressor (6.5 mm, Hex) | `muzzle_snds_65_TI_hex_F` | muzzle | base game |
| Sound Suppressor (9.3mm, Black) | `muzzle_snds_93mmg` | muzzle | Marksmen |
| Sound Suppressor (9.3mm, Tan) | `muzzle_snds_93mmg_tan` | muzzle | Marksmen |
| Sound Suppressor (.45 ACP) | `muzzle_snds_acp` | muzzle | base game |
| Sound Suppressor (7.62 mm) | `muzzle_snds_B` | muzzle | base game |
| Sound Suppressor (7.62 mm, Arid) | `muzzle_snds_B_arid_F` | muzzle | Contact |
| Sound Suppressor (7.62 mm, Khaki) | `muzzle_snds_B_khk_F` | muzzle | base game |
| Sound Suppressor (7.62 mm, Lush) | `muzzle_snds_B_lush_F` | muzzle | Contact |
| Sound Suppressor (7.62 mm, Sand) | `muzzle_snds_B_snd_F` | muzzle | base game |
| Sound Suppressor (6.5 mm) | `muzzle_snds_H` | muzzle | base game |
| Sound Suppressor (6.5 mm, Khaki) | `muzzle_snds_H_khk_F` | muzzle | base game |
| Sound Suppressor (6.5 mm, Sand) | `muzzle_snds_H_snd_F` | muzzle | base game |
| Sound Suppressor (9 mm) | `muzzle_snds_L` | muzzle | base game |
| Sound Suppressor (5.56 mm) | `muzzle_snds_M` | muzzle | base game |
| Sound Suppressor (5.56 mm, Khaki) | `muzzle_snds_m_khk_F` | muzzle | base game |
| Sound Suppressor (5.56 mm, Sand) | `muzzle_snds_m_snd_F` | muzzle | base game |
| ACO (Red) | `optic_Aco` | optic | base game |
| ACO (Green) | `optic_ACO_grn` | optic | base game |
| ACO SMG (Green) | `optic_ACO_grn_smg` | optic | base game |
| ACO SMG (Red) | `optic_Aco_smg` | optic | base game |
| AMS (Black) | `optic_AMS` | optic | Marksmen |
| AMS (Khaki) | `optic_AMS_khk` | optic | Marksmen |
| AMS (Sand) | `optic_AMS_snd` | optic | Marksmen |
| ARCO | `optic_Arco` | optic | base game |
| ARCO AK (Arid) | `optic_Arco_AK_arid_F` | optic | Contact |
| ARCO AK (Black) | `optic_Arco_AK_blk_F` | optic | Contact |
| ARCO AK (Lush) | `optic_Arco_AK_lush_F` | optic | Contact |
| ARCO (Arid) | `optic_Arco_arid_F` | optic | Contact |
| ARCO (Black) | `optic_Arco_blk_F` | optic | base game |
| ARCO (Green Hex) | `optic_Arco_ghex_F` | optic | base game |
| ARCO (Lush) | `optic_Arco_lush_F` | optic | Contact |
| DMS | `optic_DMS` | optic | base game |
| DMS (Green Hex) | `optic_DMS_ghex_F` | optic | base game |
| DMS (Old) | `optic_DMS_weathered_F` | optic | Contact |
| DMS Kir (Old) | `optic_DMS_weathered_Kir_F` | optic | Contact |
| ERCO (Black) | `optic_ERCO_blk_F` | optic | base game |
| ERCO (Khaki) | `optic_ERCO_khk_F` | optic | base game |
| ERCO (Sand) | `optic_ERCO_snd_F` | optic | base game |
| RCO | `optic_Hamr` | optic | base game |
| RCO (Khaki) | `optic_Hamr_khk_F` | optic | base game |
| Mk17 Holosight | `optic_Holosight` | optic | base game |
| Mk17 Holosight (Arid) | `optic_Holosight_arid_F` | optic | Contact |
| Mk17 Holosight (Black) | `optic_Holosight_blk_F` | optic | base game |
| Mk17 Holosight (Khaki) | `optic_Holosight_khk_F` | optic | base game |
| Mk17 Holosight (Lush) | `optic_Holosight_lush_F` | optic | Contact |
| Mk17 Holosight SMG | `optic_Holosight_smg` | optic | base game |
| Mk17 Holosight SMG (Black) | `optic_Holosight_smg_blk_F` | optic | base game |
| Mk17 Holosight SMG (Khaki) | `optic_Holosight_smg_khk_F` | optic | base game |
| Promet Modular Sight (Black) | `optic_ico_01_black_f` | optic | Contact |
| Promet Modular Sight (Camo) | `optic_ico_01_camo_f` | optic | Contact |
| Promet Modular Sight | `optic_ico_01_f` | optic | Contact |
| Promet Modular Sight (Sand) | `optic_ico_01_sand_f` | optic | Contact |
| Kahlia (Black) | `optic_KHS_blk` | optic | Marksmen |
| Kahlia (Hex) | `optic_KHS_hex` | optic | Marksmen |
| Kahlia (Old) | `optic_KHS_old` | optic | Marksmen |
| Kahlia (Tan) | `optic_KHS_tan` | optic | Marksmen |
| LRPS | `optic_LRPS` | optic | base game |
| LRPS (Green Hex) | `optic_LRPS_ghex_F` | optic | base game |
| LRPS (Tropic) | `optic_LRPS_tna_F` | optic | base game |
| MRCO | `optic_MRCO` | optic | base game |
| MRD | `optic_MRD` | optic | base game |
| MRD (Black) | `optic_MRD_black` | optic | Contact |
| Nightstalker | `optic_Nightstalker` | optic | base game |
| NVS | `optic_NVS` | optic | base game |
| MOS | `optic_SOS` | optic | base game |
| MOS (Khaki) | `optic_SOS_khk_F` | optic | base game |
| TWS | `optic_tws` | optic | base game |
| TWS MG | `optic_tws_mg` | optic | base game |
| Yorris J2 | `optic_Yorris` | optic | base game |
| Flashlight | `acc_flashlight` | rail | base game |
| Pistol Flashlight | `acc_flashlight_pistol` | rail | base game |
| Flashlight | `acc_flashlight_smg_01` | rail | base game |
| IR Laser Pointer | `acc_pointer_IR` | rail | base game |

</details>

