-- Houses no longer come with a vehicle garage: the owner builds one
-- (CfgHouses >> Garage: a price, from the bank, once the storage is at
-- minLevel). Roller-door garages (kind 'garage') always have theirs, so
-- this column only matters for houses. Additive; safe to run again.
ALTER TABLE houses ADD COLUMN IF NOT EXISTS garage BOOLEAN NOT NULL DEFAULT false;
