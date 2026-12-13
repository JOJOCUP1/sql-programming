-- The database administrator must enable the server's event_scheduler.
-- Run in a session set to the time zone in which 03:00 should occur.
DROP EVENT IF EXISTS refresh_city_statistics_daily;
CREATE EVENT refresh_city_statistics_daily
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 3 HOUR
DO CALL refresh_city_statistics(NULL);

-- For a lab test on an isolated database, temporarily create an event
-- with EVERY 3 MINUTE and STARTS CURRENT_TIMESTAMP + INTERVAL 3 MINUTE.
