// The link between a page and the game (ALife_fnc_webUI on the client).
//
//   Page -> game:  alert("alife:" + JSON). The browser control's "JSDialog"
//                  event hands the text to SQF, which answers the alert at
//                  once (JSDialogResponse) and reads it with fromJSON.
//   Game -> page:  ctrlWebBrowserAction ["ExecJS", "window.alife.receive(<json>)"]
//                  with toJSON of a hashmap: { type, ... }.
//
// The page says "ready" when it's mounted; the game holds what it sends
// until then. Nothing here is trusted by the server: every action is
// checked again there, as with the old dialogs.
//
// Outside Arma (npm run dev, a normal browser) there's no game: send()
// goes to a mock instead, so pages can be built and styled in the browser.

export type Message = { type: string; [key: string]: unknown };
type Handler = (msg: Message) => void;

/** True inside Arma: the page was loaded as data, not from the dev server. */
export const inArma = !/^https?:$/.test(location.protocol);

const handlers = new Map<string, Set<Handler>>();
let mock: ((msg: Message) => void) | null = null;

function dispatch(msg: Message) {
  if (!msg || typeof msg.type !== "string") return;
  handlers.get(msg.type)?.forEach((h) => h(msg));
  handlers.get("*")?.forEach((h) => h(msg));
}

declare global {
  interface Window {
    alife?: { receive: (msg: Message) => void };
  }
}
window.alife = { receive: dispatch };

/** Listen for one type of message from the game ("*" for every one). Returns an unsubscribe. */
export function on(type: string, handler: Handler): () => void {
  if (!handlers.has(type)) handlers.set(type, new Set());
  handlers.get(type)!.add(handler);
  return () => handlers.get(type)?.delete(handler);
}

/** Send a request to the game. */
export function send(type: string, data: Record<string, unknown> = {}) {
  const msg: Message = { ...data, type };
  if (inArma) {
    window.alert("alife:" + JSON.stringify(msg));
  } else {
    console.info("[alife] ->", msg);
    mock?.(msg);
  }
}

/** Dev only: what answers send() in a normal browser. Its replies go through receive(). */
export function useMock(fn: (msg: Message, reply: (msg: Message) => void) => void) {
  if (inArma) return;
  mock = (msg) => fn(msg, (r) => setTimeout(() => dispatch(r), 150));
}

/** Tell the game the page is listening (call once, when mounted). */
export function ready() {
  send("ready");
}
