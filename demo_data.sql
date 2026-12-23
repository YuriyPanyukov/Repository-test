-- Демонстрационные данные (загружаются из main.py)
INSERT OR IGNORE INTO genres(name) VALUES
('Фантастика'), ('Драма'), ('Комедия'), ('Боевик');

INSERT OR IGNORE INTO persons(full_name) VALUES
('Кристофер Нолан'), ('Стивен Спилберг'), ('Дени Вильнёв');

INSERT INTO movies(title, duration, rating, status_id)
SELECT 'Начало', 148, 8.8, id FROM statuses WHERE name = 'Завершено'
AND NOT EXISTS (SELECT 1 FROM movies WHERE title = 'Начало');

INSERT INTO movies(title, duration, rating, status_id)
SELECT 'Дюна', 155, 8.0, id FROM statuses WHERE name = 'В процессе'
AND NOT EXISTS (SELECT 1 FROM movies WHERE title = 'Дюна');

INSERT INTO movie_genres(movie_id, genre_id)
SELECT m.id, g.id FROM movies m, genres g
WHERE m.title = 'Начало' AND g.name IN ('Фантастика', 'Боевик')
AND NOT EXISTS (
    SELECT 1 FROM movie_genres mg WHERE mg.movie_id=m.id AND mg.genre_id=g.id
);

INSERT INTO movie_genres(movie_id, genre_id)
SELECT m.id, g.id FROM movies m, genres g
WHERE m.title = 'Дюна' AND g.name IN ('Фантастика', 'Драма')
AND NOT EXISTS (
    SELECT 1 FROM movie_genres mg WHERE mg.movie_id=m.id AND mg.genre_id=g.id
);

INSERT INTO movie_persons(movie_id, person_id, role)
SELECT m.id, p.id, 'режиссёр' FROM movies m, persons p
WHERE m.title='Начало' AND p.full_name='Кристофер Нолан'
AND NOT EXISTS (
    SELECT 1 FROM movie_persons mp WHERE mp.movie_id=m.id AND mp.person_id=p.id AND mp.role='режиссёр'
);

INSERT INTO movie_persons(movie_id, person_id, role)
SELECT m.id, p.id, 'режиссёр' FROM movies m, persons p
WHERE m.title='Дюна' AND p.full_name='Дени Вильнёв'
AND NOT EXISTS (
    SELECT 1 FROM movie_persons mp WHERE mp.movie_id=m.id AND mp.person_id=p.id AND mp.role='режиссёр'
);
