-- 1. В каких альбомах меньше всего треков?
SELECT a.album_id, a.title, COUNT(t.track_id) AS track_count
FROM albums AS a
LEFT JOIN tracks AS t ON t.album_id = a.album_id
GROUP BY a.album_id, a.title
ORDER BY track_count ASC
FETCH FIRST 1 ROW WITH TIES;

-- 2. Сколько треков у каждого исполнителя в среднем на один альбом?
SELECT ar.artist_id, ar.name,
       ROUND(AVG(aa.track_count), 2) AS avg_tracks_per_album
FROM artists AS ar
LEFT JOIN (
    SELECT ta.artist_id, t.album_id, COUNT(*) AS track_count
    FROM track_artists AS ta
    JOIN tracks AS t ON t.track_id = ta.track_id
    WHERE t.album_id IS NOT NULL
    GROUP BY ta.artist_id, t.album_id
) AS aa ON aa.artist_id = ar.artist_id
GROUP BY ar.artist_id, ar.name
ORDER BY ar.artist_id;

-- 3. Сколько альбомов выпущено в текущем календарном году?
SELECT COUNT(*) AS albums_this_year
FROM albums
WHERE release_date >= '2026-01-01'
  AND release_date < '2027-01-01';

-- 4. Какова средняя продолжительность треков каждого исполнителя в секундах?
SELECT ar.artist_id, ar.name,
       ROUND(AVG(t.duration_seconds), 2) AS avg_duration_seconds
FROM artists AS ar
LEFT JOIN track_artists AS ta ON ta.artist_id = ar.artist_id
LEFT JOIN tracks AS t ON t.track_id = ta.track_id
GROUP BY ar.artist_id, ar.name
ORDER BY avg_duration_seconds DESC NULLS LAST, ar.artist_id;

-- 5. Для каждого выбранного исполнителя определите, сколько уникальных
-- пользователей добавили хотя бы один его трек в свои плейлисты.
SELECT ar.artist_id, ar.name,
       COUNT(DISTINCT p.user_id) AS user_count
FROM artists AS ar
LEFT JOIN track_artists AS ta ON ta.artist_id = ar.artist_id
LEFT JOIN playlist_tracks AS pt ON pt.track_id = ta.track_id
LEFT JOIN playlists AS p ON p.playlist_id = pt.playlist_id
WHERE ar.artist_id IN (1, 2, 3)
GROUP BY ar.artist_id, ar.name
ORDER BY ar.artist_id;
