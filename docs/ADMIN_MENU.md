# Admin menu make-over

Goal: an in-game admin menu that does everything Fini Anti-Hack & Admin Tools and infiSTAR do for
a Life server, and is better at the things that matter to running one: every action is checked
by the server, gated by the staff member's website rank, logged to the staff log / #staff-log,
and the menu shows enough about a player to make a decision without leaving the game.

## What the others have

**Fini** (from its screenshots): one window. A sidebar (Main Menu, Player List, Admin Logs,
Hacker Logs, Weapons, Vehicles, V Items, Backpack, Loadouts, Death Logs, Variable Viewer), the
player list (admins first, faction colours), an action list, an item / vehicle spawn list, and
Execute / Message Everyone / Message Target. Header: online players and uptime.

- Self: God Mode, Vehicle God Mode, Auto Revive, ESP, AI ESP, Map Markers, Dead Markers,
  Non-finite Ammo, Rapid Fire, No Recoil, No Sway, No Fatigue, Stealth mode, Sprinting Speed, Fly
  mode, Map Teleport, No Grass, Vehicle Boost, Display near Players, Goto Player by Name, List AIs,
  Disable Announcements, Self Disconnect, Revive Near / All Players, Toggle Chat, Free Cam,
  Virtual Arsenal, Virtual Garage, Day / Night Time (global).
- Player: Ban, Kick, Kill, Freeze / Unfreeze, Restrain / Unrestrain, Jail / Free, Zeus, Heal,
  Revive, Teleport to, Teleport target to me, Spectate, Copy Loadout, Transfer Loadout, Move into
  target vehicle, Move target into your vehicle. Shows name, Steam name, UID, grid, health.
- Executor: run any code locally, globally, on the server or on a player; watch expressions.

**infiSTAR** (product page): spawn vehicles / buildings / equipment crates, player and vehicle
features, player names (ESP), instant teleport, spectator mode, player votes (time), restart
warnings, advanced logging, cloud ban list; the Vision web side adds livemap, player history,
audit logs, scheduled messages, metrics, Discord webhooks, role-based members.

Both run the admin's actions on the admin's own machine, with fixed admin levels.

## Where ours is already ahead

- Every action is checked again on the server (`ALife_fnc_adminAction`) against the staff
  member's website rank permissions, and the important ones go to the staff log and #staff-log.
- Bans, kicks and compensation are database records the website shows; the website already
  has the livemap, player lookup, staff log, ban list, Discord integration and server control.
- Reasons are required for warn / kick / ban / compensate; kick / ban / delete need a confirm.

## The new menu

One window, the player list always on the left, tabs on the right. (Built as phase 1; the
admin panel below replaced the tabs: Self / World are panel rows now.)

```
ADMIN · Owner                     42 online · up 3h 12m                          [x]
[ Player ][ Self ][ World ][ Spawn ][ Logs ]
+ PLAYERS -------------+ +---------------------------------------------------------+
| search name / UID    | | Andrew Thompson  Civilian · Rebel · [TAG] Gang          |
| [All v] [Staff first]| | UID 7656...  Health 100%  Grid 063092  412 m away       |
| -- Staff --          | | Cash $4,200  Bank $81,000  Bounty $0  Jail -            |
| Andrew      Civ  ●   | | Licences Driver, Gun, Rebel Training                    |
| -- Players --        | | Warnings 2 · Kicks 0 · Bans 1 · Played 41 h             |
| Sam         Cop      | +-- MODERATE ---------------------------------------------+
| Kim         EMS      | | [Message] [Warn] [Freeze] [Restrain] [Jail] [Kick] [Ban] |
| ...                  | +-- MOVE -------------------------------------------------+
|                      | | [Go to] [Bring] [Spectate] [Into their vehicle] [Eject]  |
|                      | +-- CARE / ECONOMY ---------------------------------------+
|                      | | [Heal / revive] [Give cash] [Compensate] [Give item]     |
|                      | | [Licences] [Inventory] [Their vehicles]                  |
|                      | +-- the inputs the picked action needs -------------------+
+----------------------+ +---------------------------------------------------------+
```

- **Player list:** search by name or UID; filter by faction (All / Civilian / Police / EMS /
  Staff); staff first; faction colour, and a dot for downed / restrained / frozen / in spawn menu.
  Double-click = spectate (like Fini).
- **Player tab:** the details above (live: health, grid, distance, state; from the server:
  cash, bank, licences, gang, bounty, jail, warning / kick / ban counts, play time), actions in
  groups, and only the inputs the picked action needs (reason, amount, length, item, licence).
- **Inventory** (from the Player tab): their gear (uniform, vest, backpack, weapons, items) and
  virtual items; remove one, or clear it, logged.
- **Self tab:** God mode, Invisible, Player markers, Name tags (ESP, staff only), Map teleport,
  Free camera, Heal me, Vehicle god mode, Arsenal, Stop spectating.
- **World tab:** Announce, time of day / weather (global, logged), Revive near / all,
  Repair / Refuel / Unflip / Delete the vehicle you look at, delete wrecks nearby.
- **Spawn tab:** searchable lists of vehicles and virtual items with the game's names (not a
  class-name text box); spawn at you or give to the selected player.
- **Logs tab:** the recent staff log (who did what to whom), kills and deaths, and anticheat
  flags, newest first, filtered to the selected player with one click.

## The admin panel (Left Shift + F1)

From the owner's Photoshop design: a navy panel on the right of the screen with a white rounded
border, and every tool as an outlined row (`ui/adminPanel.hpp`, `ALife_fnc_adminPanel`). The
player window above is now its **Players** row.

```
+------------------------------+
|  Admin Menu              [x] |
|  [ Search...             Q ] |
|  FAVOURITES                  |
|  ( * God Mode           ON ) |
|  SELF                        |
|  ( * Map Teleport          ) |
|  PLAYERS                     |
|  ( * Ban                  ^ ) |
|  |  Target (Required)      | |
|  |  [ Select Target    v ] | |
|  |  Reason (Required)      | |
|  |  [                    ] | |
|  |  Length  [ 1 day    v ] | |
|  (               [ Ban ]  ) |
+------------------------------+
```

- **Rows:** click one with nothing to fill in and it runs; toggles show ON. A row with a
  chevron opens in place to show its inputs and Confirm (one open at a time).
- **Star:** favourites go to the top, saved in the Arma profile.
- **Search** filters the rows; **headings:** Self, Players, Vehicles, Server.
- **Rows:**
  - Self: God Mode, Invisible, Map Teleport, Self Revive, Free Cam, Virtual Arsenal,
    Player Markers, Stop Spectating, Self Disconnect.
  - Players: Players (the player window), Revive Near Players, Revive All Players, Message,
    Warn, Teleport To, Bring, Spectate, Eject From Vehicle, Heal / Revive, Freeze, Give Virtual
    Arsenal, Kick, Ban, Ban ID (Steam64, online or not), Give Vehicle (theirs, recorded: next to
    them, locked, or into their garage), Give License, Give Whitelist (police / EMS level),
    Give Cash, Compensate, Give Item, Their Vehicles.
  - Vehicles: Vehicle Spawn (picked from the shops' list), Repair, Refuel, Unflip, Delete.
  - Server: Mass Message, Change Time (global), Change Weather (global), Admin Console.
- **New permissions used:**

  | Row | Permission |
  |---|---|
  | Revive Near Players / All Players | `game.heal` (near: everyone within 50 m) |
  | Eject From Vehicle | `game.teleport` |
  | Unflip Vehicle | `game.vehicles` |
  | Ban ID | `bans.issue` (Permanent needs `bans.permanent`) |
  | Give Vehicle, Give Virtual Arsenal | `game.spawn` |
  | Give Whitelist | `players.edit_police` / `players.edit_medic` |
  | Change Time, Change Weather | `server.control` |
  | Admin Console | `dev.tools`; every run is logged in full to the staff log first |
  | Free Cam | `game.spectate` (logged) |

  Gear from a staff-given arsenal isn't flagged by the anticheat for that life.
- **Look:** no custom fonts are possible in a mission, so it uses PuristaLight / PuristaMedium.
  Rounded corners are images (`tools/phone_icons/make_admin.py` → `ui/admin/*.paa`). Like any
  Arma dialog, it has the mouse, so you can't walk while it's open. The search box has the
  keyboard as soon as it opens.
- **The player window** (Players) has the same look, laid out in 1080p pixels: the player list
  on the left, the selected player's details, the player actions as buttons in groups
  (Moderate, Move, Care & economy, More) and the inputs box at the bottom. The Self / World
  tabs are gone: those tools are the panel's rows.
- Both windows keep their display in `uiNamespace`: `findDisplay` doesn't find a dialog during
  its own onLoad, which is why the first version drew the panel's rows only after a search and
  stacked the player window's tabs on top of each other.

## Left out on purpose

- **Executor on other players' machines / Zeus:** any code on any machine is the biggest risk
  a menu can carry. The panel's Admin Console runs only on your own game or the server, needs
  `dev.tools`, and every run is logged in full before it runs.
- **Cheat toggles** (rapid fire, no recoil, non-finite ammo, vehicle boost): they're for testing,
  not running a server; god mode and the arsenal cover testing.

## Phases (one PR each)

1. The new window: tabs, the searchable / filterable player list, richer player details, the
   actions moved into groups with only the inputs each needs, double-click to spectate. Same
   permissions and server checks.
2. Inventory view and remove; restrain / jail / eject / move into vehicle; vehicle god mode;
   name tags; free camera; time / weather; revive near / all.
3. Spawn tab (searchable vehicles and items); Logs tab and the warning / ban counts and play
   time (new read-only queries in the extension, so a DLL build).
