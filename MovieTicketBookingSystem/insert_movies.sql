USE movieticketdb;

INSERT INTO movies (id, movie_name) VALUES 
(1, 'Dune: Part Two'),
(2, 'Oppenheimer'),
(3, 'Spider-Man: Across the Spider-Verse'),
(4, 'Inception')
ON DUPLICATE KEY UPDATE movie_name=VALUES(movie_name);
