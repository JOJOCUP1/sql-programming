-- Phone numbers are text so the leading zero or plus sign is preserved.
DROP FUNCTION IF EXISTS format_phone;
DELIMITER //
CREATE FUNCTION format_phone(raw_phone VARCHAR(28))
RETURNS VARCHAR(32)
DETERMINISTIC
NO SQL
BEGIN
    DECLARE cleaned VARCHAR(28);
    SET cleaned = TRIM(raw_phone);

    IF cleaned REGEXP '^86[0-9]{7}$' THEN
        RETURN CONCAT('+370', SUBSTRING(cleaned, 2));
    END IF;
    IF cleaned REGEXP '^85[0-9]{7}$' THEN
        RETURN CONCAT('0', SUBSTRING(cleaned, 2));
    END IF;
    RETURN cleaned;
END//
DELIMITER ;
