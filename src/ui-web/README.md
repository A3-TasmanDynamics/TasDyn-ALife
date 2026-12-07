# In-game web UI

Screens drawn as web pages inside Arma 3, with its browser control (`CT_WEBBROWSER`, type 106, Arma
2.20+). They're written in Vue 3, TypeScript and SCSS, and built with Vite into **one self-contained
HTML file per page** in the mission: `src/ALife.Altis/ui/web/<page>.html`. Arma loads the page as
data (`ctrlWebBrowserAction ["OpenDataAsURL", loadFile ...]`), so a separate `.js` / `.css` file or a
code-split chunk would never be found. `vite-plugin-singlefile` inlines everything.

Pages so far: **garage** (prototype; `CfgALife >> webGarage`, owners always get it).

## Working on a page

```powershell
cd src/ui-web
npm install
npm run dev        # http://localhost:5178/garage.html, with pretend data (src/<page>/mock.ts)
npm run build      # type-check, then write ../ALife.Altis/ui/web/garage.html
```

Commit the built `ui/web/*.html` with the change: the mission is packed from the repo, and the server
doesn't need Node. Another page: `PAGE=phone npm run build` (one page per build), with its own
`<page>.html` entry and `src/<page>/`.

## Talking to the game (`src/bridge.ts`, `ALife_fnc_webUI`)

| Direction | How |
|---|---|
| page → game | `send(type, data)` → `alert("alife:" + JSON)`; the control's `JSDialog` event answers the alert at once and hands `[type, hashmap]` (`fromJSON`) to the page's SQF handler |
| game → page | `["send", [type, [[key, value], ...]]] call ALife_fnc_webUI` → `ExecJS "window.alife.receive(<toJSON>)"`; the page listens with `on(type, fn)` |

- The page calls `ready()` when mounted; the game keeps what it sends until then. `send("close")`
  closes the dialog.
- In a normal browser (`npm run dev`) there's no game: `send()` goes to the page's mock instead.
- Pages are trusted no more than the old dialogs were: every action goes to the server, which checks
  it again.
- Debugging in game: start Arma with `-debug`, then `ctrlWebBrowserAction ["OpenDevConsole"]` on the
  browser control (`(findDisplay 6200) displayCtrl 6201`) opens Chrome DevTools.
