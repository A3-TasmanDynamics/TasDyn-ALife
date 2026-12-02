-- Houses in game. A bought building is a house or a garage (CfgHouses in
-- the mission): each player may own a few of each, counted separately.
ALTER TABLE houses ADD COLUMN IF NOT EXISTS kind TEXT NOT NULL DEFAULT 'house';
DO $$ BEGIN
    ALTER TABLE houses ADD CONSTRAINT houses_kind_check CHECK (kind IN ('house', 'garage'));
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

-- Anyone the owner gives a key to can get in and use the
-- storage (until the owner changes the locks or sells). One row per key.
-- houses.house_key for a bought map house is "<class>@<x>_<y>": the
-- building's class and its position in whole metres (e.g.
-- "Land_i_House_Small_01_V1_F@3511_13012"). Additive and safe to re-run.
CREATE TABLE IF NOT EXISTS house_keys (
    house_id    BIGINT NOT NULL REFERENCES houses(id) ON DELETE CASCADE,
    player_id   BIGINT NOT NULL REFERENCES players(id) ON DELETE CASCADE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (house_id, player_id)
);

CREATE INDEX IF NOT EXISTS idx_house_keys_player_id ON house_keys(player_id);
