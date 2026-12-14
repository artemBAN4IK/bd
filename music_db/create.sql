CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email VARCHAR,
    display_name VARCHAR
);

CREATE TABLE albums (
    album_id INTEGER PRIMARY KEY,
    title VARCHAR,
    release_date DATE
);

CREATE TABLE artists (
    artist_id INTEGER PRIMARY KEY,
    name VARCHAR
);

CREATE TABLE playlists (
    playlist_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users (user_id),
    title VARCHAR
);

CREATE TABLE tracks (
    track_id INTEGER PRIMARY KEY,
    album_id INTEGER REFERENCES albums (album_id),
    title VARCHAR,
    duration_seconds INTEGER,
    track_number INTEGER
);

CREATE TABLE track_artists (
    track_id INTEGER REFERENCES tracks (track_id),
    artist_id INTEGER REFERENCES artists (artist_id),
    credit_position INTEGER,
    PRIMARY KEY (track_id, artist_id)
);

CREATE TABLE playlist_tracks (
    playlist_id INTEGER REFERENCES playlists (playlist_id),
    track_id INTEGER REFERENCES tracks (track_id),
    position INTEGER,
    PRIMARY KEY (playlist_id, track_id)
);
