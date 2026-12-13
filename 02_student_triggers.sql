-- Each affected city is counted after the student row changes.
DROP TRIGGER IF EXISTS student_statistics_after_insert;
DROP TRIGGER IF EXISTS student_statistics_after_update;
DROP TRIGGER IF EXISTS student_statistics_after_delete;

DELIMITER //
CREATE TRIGGER student_statistics_after_insert AFTER INSERT ON student
FOR EACH ROW
BEGIN
    IF NEW.city_id IS NOT NULL THEN
        CALL refresh_city_statistics(NEW.city_id);
    END IF;
END//

CREATE TRIGGER student_statistics_after_update AFTER UPDATE ON student
FOR EACH ROW
BEGIN
    IF NOT (OLD.city_id <=> NEW.city_id) THEN
        IF OLD.city_id IS NOT NULL THEN
            CALL refresh_city_statistics(OLD.city_id);
        END IF;
        IF NEW.city_id IS NOT NULL THEN
            CALL refresh_city_statistics(NEW.city_id);
        END IF;
    END IF;
END//

CREATE TRIGGER student_statistics_after_delete AFTER DELETE ON student
FOR EACH ROW
BEGIN
    IF OLD.city_id IS NOT NULL THEN
        CALL refresh_city_statistics(OLD.city_id);
    END IF;
END//
DELIMITER ;
