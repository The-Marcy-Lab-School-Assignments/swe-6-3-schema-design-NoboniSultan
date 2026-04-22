-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: A Music Streaming App (K-Pop Edition)
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

\c music_db


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

CREATE TABLE users (
    user_id     SERIAL PRIMARY KEY,
    username    TEXT NOT NULL,
    email       TEXT NOT NULL
);

CREATE TABLE artists (
    artist_id   SERIAL PRIMARY KEY,
    name        TEXT   NOT NULL,
    debut_year  INT
);

CREATE TABLE songs (
    song_id      SERIAL     PRIMARY KEY,
    title        TEXT       NOT NULL,
    artist_id    INTEGER    REFERENCES artists(artist_id),
    release_year INT
);

CREATE TABLE playlists (
    playlist_id     SERIAL     PRIMARY KEY,
    name            TEXT       NOT NULL,
    user_id         INTEGER    REFERENCES users(user_id)
);

CREATE TABLE playlist_songs (
    playlist_song_id    SERIAL  PRIMARY KEY,
    playlist_id         INTEGER REFERENCES playlists(playlist_id),
    song_id             INTEGER REFERENCES songs(song_id),
    UNIQUE (playlist_id, song_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO users (username, email) VALUES
    ('bangtan_army', 'bangtanarmy@example.com'),
    ('txt_moa', 'txtmoa@example.com'),
    ('lesserafim_fearnot', 'fearnot@example.com');

INSERT INTO artists (name, debut_year) VALUES
    ('BTS',         2013),
    ('TXT',         2019),
    ('LE SSERAFIM', 2022);

INSERT INTO songs (title, artist_id, release_year) VALUES
    ('SWIM',                1, 2026),
    ('Boy With Luv',        1, 2019),
    ('Spring Day',          1, 2017),
    ('Sugar Rush Ride',     2, 2023),
    ('0X1=LOVESONG',        2, 2021),
    ('Take Me To Nirvana',  2, 2026),
    ('FEARLESS',            3, 2022),
    ('Smart',               3, 2024),
    ('Different',           3, 2025);

INSERT INTO playlists (name, user_id) VALUES
    ('Favorites',                   1),
    ('Hey Jimin You Got No Jaems',  2),
    ('Bighit Exclusive',            3);

INSERT INTO playlist_songs (playlist_id, song_id) VALUES
    (1, 1), (1, 2), (1, 3), (1, 7),

    (2, 4), (2, 5), (2, 6),

    (3, 1), (3, 4), (3, 6), (3, 7), (3, 8), (3, 9);