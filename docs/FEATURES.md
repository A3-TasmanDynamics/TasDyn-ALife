# Features

What ALife does today, what's being worked on, and what's on the idea list. Snapshot of
**16 November 2026**, taken from the code itself (mission, C++ extension, website, Discord bot,
Server Manager), not from plans.

The Admin panel's **Development → Project board** mirrors this list: *Finished* is the **Done**
column, *In progress* is **In progress**, *Ideas* is **To do**. Update both when something moves.
[ROADMAP.md](ROADMAP.md) is the older phase plan and is behind this list.

- [Finished](#finished)
  - [In game](#in-game)
  - [Website](#website)
  - [Discord and TeamSpeak](#discord-and-teamspeak)
  - [Server Manager](#server-manager)
- [In progress](#in-progress)
- [Ideas](#ideas)

---

## Finished

### In game

**Core and saving**
- Custom C++ extension talking to PostgreSQL: prepared statements only, idempotent request tokens
  so a repeated save or purchase can never apply twice, and server-side checks on everything a
  client asks for (`CfgRemoteExec` allowlist, server-authoritative actions).
- Join → load your character → spawn menu → play. Saved on spawn, every 60 seconds, on death and
  on disconnect. Each faction keeps its own alive state and position, so logging off to dodge
  death or arrest doesn't work.
- 48 slots across Civilian, Police (BLUFOR) and EMS (Independent). Spawn points for Civilian,
  Rebel, Cartel, Police and EMS, plus *Last position* when you logged off alive.
- Loading screen with a clear message for every failure (including a missing database extension).

**Player basics**
- Food and water with a HUD; you lose health when either runs out.
- Interaction and radial menus, player tags, group markers, notifications, jump, holster,
  surrender and synced animations.
- Virtual inventory with weight, giving items, dropping gear, bags and containers. Backpacks add
  carry weight (+4 Messenger Bag up to +20 Carryall).

**Phone** (Y)
- Messages, Bank, Inventory, Player ID, Settings (wallpapers), Market (live prices), Perks (the
  talent tree), and Wanted for police.

**Civilian work**
- Mining: one mine of each kind, mining keeps going until you stop, and each swing finds
  something at random (a Diamond Mine is mostly stone with the odd diamond). Keep everything or only
  the rare find.
- Skills and talent tree (phone > Perks): Mining, Processing, Mechanic, Medical and Fitness, each
  levelled by doing it, with three or four perks per branch.
- Processing oil, copper, iron, salt, sand into glass, diamonds, rock into cement, sold at the
  resource trader.
- Farming: orchards for apples, pears, peaches, oranges, lemons, olives and grapes; presses make
  cider, jam, orange juice, lemonade, olive oil and wine. Farming skill with its own perks.
- Licences: driver, truck, pilot, boat, dive, gun, hunting, home, rebel, and one per processing
  route.

**Houses**
- Any of Altis's own houses can be bought by a civilian (Windows on it, or standing inside): sheds,
  small houses, houses and large houses, priced by size, from the bank. Up to 2 each; sell back for
  half.
- Garages (Altis's roller-door garages) are bought the same way: $75,000, up to 2 on top of your
  houses, with a vehicle garage, a spawn point and a little storage.
- Lock and unlock every door; give keys to other players, change the locks to take them back.
- Storage for items and cash, and gear storage for weapons, clothing and magazines (a crate in
  Arma's own inventory), both bigger in bigger houses; owners can upgrade both three times from the
  bank. A spawn point at the house, and a vehicle garage the owner can build ($60,000, once the
  storage is upgraded once).
- Your houses (and ones you have a key to) are marked on your map.
- Police can raid a wanted owner's house and seize illegal items from its storage; robbers can cut
  the lock with bolt cutters while the owner is online, which alerts the owner and police.

**Economy**
- Cash and bank are separate; ATMs for deposits, withdrawals and transfers.
- Dynamic market: buying pushes prices up, selling pushes them down, prices recover over time and
  survive restarts.
- Shops: general store and market, clothing, gun store, licence office, and car, truck, air and boat
  dealers, each limited to the right faction.
- Gas stations: fuel from any pump, paid by cash or bank.
- Every economy action is logged per player (shown in the website's player history).

**Vehicles**
- Buy at vehicle shops; store, retrieve and sell at garages (their own NPCs: one each for
  cars, aircraft and boats, per faction), impound, lock and unlock with keys, trunk storage,
  faction skins, tyres and fuel. T opens the trunk of a vehicle you're looking at (within 5 m).

**Crime**
- Gas station robberies (hold up the cashier with a weapon out).
- Police evidence vault robbery: bolt cutters, keypad decoder, blasting charge, then cracking the
  vault; police are alerted with a map marker.
- Wanted list with 17 crimes, from speeding to murder.
- Rebel market, armoury, clothing and vehicles.

**Police**
- Restraints (zip ties), search, seize items into the evidence vault, fines, jail and bail.
- Placeables: spike strips, cones, barriers, road lights and arrow signs.
- Lights, sirens and a pull-over whoop on every police vehicle; taser.
- Personal lockers; police market, armoury, clothing, cars, helicopters and boats.

**EMS**
- Revive with a defibrillator, and a death screen while you wait.
- CPR for anyone: no defibrillator, a chance to bring a downed player back.
- Lights and sirens; personal lockers; medical market, equipment, clothing, vehicles and air.

**Staff tools in game**
- Admin menu: bring, heal, freeze, warn, kick, ban, compensate, give item or cash, give or take a
  licence, arsenal, god mode, invisibility, announcements, spawn and delete vehicles. Every action
  checks the staff member's website permissions and is logged to the staff log.
- Anti-cheat logging: unusual activity (like actions fired faster than a person could) is flagged
  for staff to review. Nothing kicks or bans automatically.

### Website

**Public**
- Landing page: live server status, players online by faction, how to join, faction cards,
  leaderboard teaser, FAQ, latest devlog. Link previews in Discord and search engines.
- Leaderboards (opt-in, wealth shown as a band): richest, most playtime, most houses, most
  vehicles, police service, EMS service, most wanted, richest and largest gangs.
- Public Police and EMS rosters, server status with uptime history, rules, devlog, 404 page.

**Players** (Steam sign-in)
- Dashboard: characters per faction, net worth, playtime chart, bank balance chart, recent
  activity, vehicles, houses, licences, gang, tickets, notifications, milestones, a "get set up"
  checklist, ban appeals. Money moves in game only.
- Profile: display name, Discord and TeamSpeak linking.
- Faction, division and staff applications; faction documents.
- Support tickets.

**Faction Command** (Police and EMS command)
- Overview with on-duty hours, strength by rank and members who've gone quiet.
- Roster with filters, personnel files, recruitment and training, divisions and qualifications,
  ranks and gear, discipline and blacklist, a document drive with version history, and the command
  log.

**Admin and support**
- Home page, one staff inbox, quick search.
- Live: online players (message, warn, kick, announce) and the live map.
- Moderation: cases (player reports become cases), bans and appeals, punishment points,
  anti-cheat review, watchlist.
- Players and world: player lookup and timeline, vehicles, houses, gangs, wanted board, event log,
  economy charts.
- Support: ticket queue, saved replies, player history on tickets.
- Staff: list and profiles, activity, applications, staff log, roles and permissions, role sync.
- Content: devlog, rules, item prices, notices, scheduled messages, Discord settings.
- Server control (start, stop, scheduled restarts) and development tools (health, logs, database
  browser, this project board).

### Discord and TeamSpeak
- Discord bot: account linking (website or `/link`), player and staff commands (`/players`,
  `/whois`, `/lookup`, `/profile`, `/status`, `/loa`, `/rank`, promote, demote, reinstate, `/sync`),
  onboarding, a live status message, and alerts for staff (tickets, staff log, anti-cheat, watchlist).
- Role sync from website ranks to Discord roles and TeamSpeak server groups.

### Server Manager
- Desktop app that runs the game server, website, Discord bot and TeamSpeak, restarts them if they
  crash, and rebuilds the website and bot from the code on every start.
- Deploys the mission and extension, edits `server.cfg`, live console and RPT log, performance
  graphs, staff and anti-cheat logs, and a local control API.

---

## In progress

- **Gangs**: managed on the website (invite, ranks, remove), with gang leaderboards and an admin
  board, but creating, leaving and disbanding a gang in game isn't built yet.
- **Phone apps**: Gang, Keys and Admin show as "coming soon".
- **Farming, part 2: plant and grow**: seeds, farm plots and growth over time, on top of the
  public orchards. **Dev only until release**: built behind a switch that's off on the live
  server (staff can test it), and turned on when it ships. Needs design decisions first.
  Part 1 (the public orchards and presses) is live for everyone.
- **Farm markers**: the 7 orchards (`farm_*`) and 6 presses (`process_cider` ...) need placing in Eden.
- **More skills**: the talent tree takes more branches easily (driving, police, crime, ...).
- **Live map terrain**: the export script is ready (`feat/map-export`); waiting on an export from
  the game to draw the map tiles.
- **Website speed**: compressing pages and caching files properly (started on `feat/speed`).
- **Website accessibility and security**: keyboard focus, contrast, reduced motion, security
  headers. Approved, not started.
- **Player extras on the website**: opt-in public player profiles, gang pages, a restart
  countdown. Approved, not started.
- **Going public**: set `SITE_BASE_URL` to the real address, HTTPS hosting, a backup and restore
  drill, rate limits on sign-in.
- **BattlEye**: not enabled yet.
- **Real-player testing**: a full session with real players across all three factions, then a
  closed alpha.

---

## Ideas

**Gameplay**
- Drugs: growing or processing, selling and trafficking (the crimes already exist).
- Hunting and fishing (the hunting licence already exists).
- Uranium mining and other late-game resources.
- Speed cameras (speeding is already a crime).
- Rebel and Cartel gameplay beyond spawns and shops, like territory or hideouts.
- A second vehicle tier for Police and EMS.

**Staff tools**
- In-game spectate, teleport, staff-only live map, object tools.
- Server lockdown, restart countdown warnings in game, time and weather control.
- Arsenal editor: item pools per faction and saved loadouts.
- Debug console for the top rank only.

**Website and community**
- Two-way Discord ticket sync (reply from a Discord thread).
- Staff meetings and an internal wiki ([OPERATIONS.md](OPERATIONS.md)).
- Faction duty logs for Police, EMS and gangs.

**Engineering**
- Load test of the extension with many players saving at once.
