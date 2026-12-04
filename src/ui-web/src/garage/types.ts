// What ALife_fnc_garageMenu sends the garage page.

export type Status = "garaged" | "spawned" | "impounded" | string;
export type Kind = "land" | "air" | "ship" | "";

export interface Vehicle {
  id: string;
  name: string;
  plate: string;
  status: Status;
  fee: number; // impound release fee (bank)
  sell: number; // what this garage pays for it (0 = can't sell here)
  trunk: number;
  kind: Kind;
}

/** { type: "init" }: once, when the page is ready. */
export interface Init {
  title: string; // "Air Garage", "House Garage"...
  keeps: string; // "cars and trucks", "aircraft"...
  atHouse: boolean; // houses don't sell
  bank: number;
}

/** { type: "list" }: the vehicles, after every action. */
export interface List {
  bank: number;
  rows: Vehicle[];
}
