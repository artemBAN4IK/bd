CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    display_name VARCHAR(100) NOT NULL
);

CREATE TABLE albums (
    album_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_date DATE NOT NULL
);

CREATE TABLE artists (
    artist_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE playlists (
    playlist_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users (user_id),
    title VARCHAR(150) NOT NULL
);

CREATE TABLE tracks (
    track_id INTEGER PRIMARY KEY,
    album_id INTEGER REFERENCES albums (album_id),
    title VARCHAR(255) NOT NULL,
    duration_seconds INTEGER NOT NULL CHECK (duration_seconds > 0),
    track_number INTEGER NOT NULL CHECK (track_number > 0)
);

CREATE TABLE track_artists (
    track_id INTEGER REFERENCES tracks (track_id),
    artist_id INTEGER REFERENCES artists (artist_id),
    credit_position INTEGER NOT NULL CHECK (credit_position > 0),
    PRIMARY KEY (track_id, artist_id),
    UNIQUE (track_id, credit_position)
);

CREATE TABLE playlist_tracks (
    playlist_id INTEGER REFERENCES playlists (playlist_id),
    track_id INTEGER REFERENCES tracks (track_id),
    position INTEGER NOT NULL CHECK (position > 0),
    PRIMARY KEY (playlist_id, track_id),
    UNIQUE (playlist_id, position)
);
