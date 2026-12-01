-- Skills and the talent tree. A skill (e.g. "mining") gains XP as you do
-- it; its level (CfgSkills in the mission) gives points to spend on perks in
-- that skill's branch (CfgPerks). One row per player per skill / perk; rows
-- appear the first time they're earned. Additive and safe to re-run.
CREATE TABLE IF NOT EXISTS player_skills (
    player_id   BIGINT NOT NULL REFERENCES players(id) ON DELETE CASCADE,
    skill       TEXT NOT NULL CHECK (skill ~ '^[a-z][a-z0-9_]{0,31}$'),
    xp          BIGINT NOT NULL DEFAULT 0 CHECK (xp >= 0),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (player_id, skill)
);

CREATE TABLE IF NOT EXISTS player_perks (
    player_id   BIGINT NOT NULL REFERENCES players(id) ON DELETE CASCADE,
    perk        TEXT NOT NULL CHECK (perk ~ '^[a-z][a-zA-Z0-9_]{0,31}$'),
    rank        INTEGER NOT NULL DEFAULT 0 CHECK (rank BETWEEN 0 AND 20),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (player_id, perk)
);
