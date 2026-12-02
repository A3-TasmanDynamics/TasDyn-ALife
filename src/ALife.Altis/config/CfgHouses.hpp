// Houses (ALife_fnc_house, ALife_fnc_houseMenu). Any of Altis's own houses
// listed below can be bought by a civilian: walk up to one (or stand inside)
// and press Windows. Owning one gives you:
//   - storage: items and cash, the same window as a vehicle trunk (how much
//     fits depends on the house's size);
//   - gear storage: weapons, clothing, vests, backpacks and magazines, in a
//     crate in Arma's own inventory (one person at a time; how much fits
//     also depends on the size);
//   - storage upgrades: the owner pays (bank) for more room in both, up to
//     Upgrades >> levels;
//   - a spawn point (the spawn screen lists your houses and ones you have
//     a key to);
//   - lock / unlock (every door), and keys you can give to other players;
//   - a garage, once the owner builds one (Garage: a price, from the bank,
//     after the storage is upgraded to minLevel): store and take out your
//     vehicles at the house.
// Garages (Altis's roller-door garages) are bought the same way and do the
// same, with only a little storage and a garage from the start -- and you
// can own maxGarages of them on top of your maxOwned houses. Their garage is
// your one garage list, like every other garage.
//
// It's bought once from your bank and kept until you sell it back
// (sellRate of what you paid, into your bank). Both storages have to be empty
// to sell, and upgrades aren't paid back.
//
// Getting into a locked house without a key:
//   - police can raid it while its owner is wanted (raidTime s): the doors
//     open and police can search the storage -- illegal items (CfgItems
//     illegal = 1) are seized into the evidence vault;
//   - a civilian with Bolt Cutters can break in (breakInTime s), only while
//     the owner is online and with at least minCops police on: the owner
//     and police are alerted (a map marker), the robber is wanted (crime),
//     and the doors and storage stay open until the owner locks up again
//     or brokenFor s pass.
// Bought houses are saved in the database (houses, house_keys).

class CfgHouses
{
    maxOwned = 2;             // houses one player can own
    maxGarages = 2;           // garages one player can own (as well as their houses)
    sellRate = 0.5;           // selling back pays this share of the price paid
    range = 25;               // metres from the house's centre to use its menu (big houses are big)
    garageRange = 30;         // metres: vehicles parked this close can be stored at the house
    blockedNear = 40;         // metres: houses this close to a shop or processor's worker, a police / EMS
                              // receptionist, the jail or the evidence vault aren't for sale
    blockedMarkers[] = {};    // more markers to keep clear the same way (placed in Eden)

    raidTime = 15;            // seconds police take to break the door in
    breakInTime = 90;         // seconds a robber takes, cutting the lock
    minCops = 2;              // police online for a break-in
    brokenFor = 600;          // seconds a broken-into house stays open (unless the owner locks it)
    crime = "house_robbery";  // CfgCrimes: what a robber is wanted for
    gearCrate = "Box_NATO_Equip_F"; // what the gear sits in while it's open

    // Storage upgrades: each level adds addPerLevel of the size's own storage
    // and gear room (0.5 = half as much again). Level n costs the size's price
    // x costRate x n (a large house: $100,000, $200,000, $300,000).
    class Upgrades
    {
        levels = 3;
        addPerLevel = 0.5;
        costRate = 0.25;
    };

    // A house's garage (roller-door garages have theirs already): bought once
    // by the owner, from the bank, when the storage is at minLevel or above
    // (0 = any time). Not paid back on selling.
    class Garage
    {
        price = 60000;
        minLevel = 1;
    };

    // Sizes: price (bank), storage (item weight it holds), gear (the gear
    // crate's load, in Arma's own mass: a rifle is about 100, a vest 80-120,
    // a uniform 30-40), kind ("house", the default, or "garage": counted
    // against maxGarages). Each building class below picks one.
    class Sizes
    {
        class garage { name = "Garage";       price = 75000;  storage = 50;  gear = 500;  kind = "garage"; };
        class shed   { name = "Shed";         price = 50000;  storage = 100; gear = 1000; };
        class small  { name = "Small house";  price = 125000; storage = 200; gear = 2000; };
        class medium { name = "House";        price = 250000; storage = 350; gear = 3500; };
        class large  { name = "Large house";  price = 400000; storage = 500; gear = 5000; };
    };

    // The buildings for sale (Altis's own, from the game's data) and their size.
    class Buildings
    {
        class Land_i_Stone_Shed_V1_F        { size = "shed"; };
        class Land_i_Stone_Shed_V2_F        { size = "shed"; };
        class Land_i_Stone_Shed_V3_F        { size = "shed"; };

        class Land_i_Garage_V1_F            { size = "garage"; };
        class Land_i_Garage_V2_F            { size = "garage"; };

        class Land_i_House_Small_01_V1_F    { size = "small"; };
        class Land_i_House_Small_01_V2_F    { size = "small"; };
        class Land_i_House_Small_01_V3_F    { size = "small"; };
        class Land_u_House_Small_01_V1_F    { size = "small"; };
        class Land_i_House_Small_02_V1_F    { size = "small"; };
        class Land_i_House_Small_02_V2_F    { size = "small"; };
        class Land_i_House_Small_02_V3_F    { size = "small"; };
        class Land_u_House_Small_02_V1_F    { size = "small"; };
        class Land_i_House_Small_03_V1_F    { size = "small"; };
        class Land_i_Stone_HouseSmall_V1_F  { size = "small"; };
        class Land_i_Stone_HouseSmall_V2_F  { size = "small"; };
        class Land_i_Stone_HouseSmall_V3_F  { size = "small"; };

        class Land_i_Shop_01_V1_F           { size = "medium"; };
        class Land_i_Shop_01_V2_F           { size = "medium"; };
        class Land_i_Shop_01_V3_F           { size = "medium"; };
        class Land_u_Shop_01_V1_F           { size = "medium"; };
        class Land_i_Shop_02_V1_F           { size = "medium"; };
        class Land_i_Shop_02_V2_F           { size = "medium"; };
        class Land_i_Shop_02_V3_F           { size = "medium"; };
        class Land_u_Shop_02_V1_F           { size = "medium"; };
        class Land_i_Stone_HouseBig_V1_F    { size = "medium"; };
        class Land_i_Stone_HouseBig_V2_F    { size = "medium"; };
        class Land_i_Stone_HouseBig_V3_F    { size = "medium"; };
        class Land_u_House_Big_01_V1_F      { size = "medium"; };
        class Land_u_House_Big_02_V1_F      { size = "medium"; };

        class Land_i_House_Big_01_V1_F      { size = "large"; };
        class Land_i_House_Big_01_V2_F      { size = "large"; };
        class Land_i_House_Big_01_V3_F      { size = "large"; };
        class Land_i_House_Big_02_V1_F      { size = "large"; };
        class Land_i_House_Big_02_V2_F      { size = "large"; };
        class Land_i_House_Big_02_V3_F      { size = "large"; };
    };
};
