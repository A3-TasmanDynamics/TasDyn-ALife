-- Houses keep gear too (weapons, clothing, magazines: the police locker's
-- gear format) and can have their storage upgraded (CfgHouses >> Upgrades:
-- each level adds space for items and gear). Additive and safe to re-run.
ALTER TABLE houses ADD COLUMN IF NOT EXISTS gear JSONB NOT NULL DEFAULT '[]'::jsonb;
ALTER TABLE houses ADD COLUMN IF NOT EXISTS storage_level INTEGER NOT NULL DEFAULT 0;
DO $$ BEGIN
    ALTER TABLE houses ADD CONSTRAINT houses_storage_level_check CHECK (storage_level BETWEEN 0 AND 10);
EXCEPTION WHEN duplicate_object THEN NULL; END $$;
