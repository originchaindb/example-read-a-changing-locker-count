-- Read a changing locker count
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.lockers (id TEXT PRIMARY KEY, opened BIGINT, returned BIGINT);

INSERT INTO unishop.lockers VALUES ('East', 22, 19), ('West', 15, 15), ('North', 18, 12);

SELECT id, opened - returned AS in_use
FROM unishop.lockers
ORDER BY id;

SELECT SUM(opened) - SUM(returned) AS busy
FROM unishop.lockers;
