// npm run dev: a pretend garage, so the page works in a normal browser.
import { useMock, type Message } from "../bridge";
import type { Vehicle } from "./types";

export function installMock() {
  let bank = 48_250;
  const rows: Vehicle[] = [
    { id: "11", name: "Offroad", plate: "ALF 204", status: "garaged", fee: 0, sell: 6_250, trunk: 65, kind: "land" },
    { id: "12", name: "SUV", plate: "KVL 771", status: "impounded", fee: 3_000, sell: 15_000, trunk: 50, kind: "land" },
    { id: "13", name: "Hatchback (Sport)", plate: "PYR 019", status: "spawned", fee: 0, sell: 4_000, trunk: 40, kind: "land" },
    { id: "14", name: "Zamak Transport", plate: "TRK 552", status: "garaged", fee: 0, sell: 37_500, trunk: 150, kind: "land" },
    { id: "15", name: "Quad Bike", plate: "QD 0042", status: "garaged", fee: 0, sell: 1_250, trunk: 25, kind: "land" },
  ];
  const list = (reply: (m: Message) => void) => reply({ type: "list", bank, rows: rows.map((r) => ({ ...r })) });
  const toast = (text: string) => console.info("[alife] toast:", text);

  useMock((msg, reply) => {
    const row = rows.find((r) => r.id === msg.id);
    switch (msg.type) {
      case "ready":
        reply({ type: "init", title: "Garage", keeps: "cars and trucks", atHouse: false, bank });
        list(reply);
        break;
      case "retrieve":
        if (row?.status === "impounded") {
          if (bank < row.fee) return toast("Not enough in the bank.");
          bank -= row.fee;
        }
        if (row) row.status = "spawned";
        list(reply);
        break;
      case "store": {
        const out = rows.find((r) => r.status === "spawned");
        if (out) out.status = "garaged";
        else toast("Park one of your cars and trucks within 30 m first.");
        list(reply);
        break;
      }
      case "sell":
        if (row) {
          bank += row.sell;
          rows.splice(rows.indexOf(row), 1);
        }
        list(reply);
        break;
      case "close":
        toast("(the dialog would close)");
        break;
    }
  });
}
