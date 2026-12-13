-- Run on the existing normalized Students database.
-- Every listed city has one statistic, even if its count is zero.
CREATE TABLE IF NOT EXISTS statistic_tmp (
    city_id INT NOT NULL PRIMARY KEY,
    student_count INT UNSIGNED NOT NULL,
    CONSTRAINT fk_statistic_tmp_city FOREIGN KEY (city_id)
        REFERENCES cities (id) ON DELETE CASCADE
) ENGINE=InnoDB;

DROP PROCEDURE IF EXISTS refresh_city_statistics;
DELIMITER //
CREATE PROCEDURE refresh_city_statistics(IN target_city_id INT)
MODIFIES SQL DATA
BEGIN
    INSERT INTO statistic_tmp (city_id, student_count)
    SELECT counted.city_id, counted.student_count
    FROM (
        SELECT c.id AS city_id, COUNT(s.id) AS student_count
        FROM cities AS c
        LEFT JOIN student AS s ON s.city_id = c.id
        WHERE target_city_id IS NULL OR c.id = target_city_id
        GROUP BY c.id
    ) AS counted
    ON DUPLICATE KEY UPDATE statistic_tmp.student_count = counted.student_count;
END//
DELIMITER ;

-- Initialize every city. NULL requests a full refresh.
CALL refresh_city_statistics(NULL);
