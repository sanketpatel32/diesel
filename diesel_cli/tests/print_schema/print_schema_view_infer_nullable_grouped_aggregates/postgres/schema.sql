CREATE TABLE t (id INT PRIMARY KEY, g INT NOT NULL, n INT NOT NULL, nullable_n INT);
CREATE TABLE child (id INT PRIMARY KEY, parent_id INT NOT NULL, n INT NOT NULL);

INSERT INTO t VALUES (1, 1, 10, 100), (2, 1, 20, NULL), (3, 2, 30, 300);
INSERT INTO child VALUES (1, 1, 5), (2, 3, 15);

CREATE VIEW grouped_aggregates AS
SELECT g, sum(n) AS total, min(n) AS minimum, max(n) AS maximum, avg(n) AS average
FROM t
GROUP BY g;

CREATE VIEW global_aggregate AS
SELECT sum(n) AS total FROM t;

CREATE VIEW nullable_input_aggregate AS
SELECT g, sum(nullable_n) AS total FROM t GROUP BY g;

CREATE VIEW outer_join_aggregate AS
SELECT t.g, sum(child.n) AS total
FROM t
LEFT JOIN child ON child.parent_id = t.id
GROUP BY t.g;

CREATE VIEW filtered_aggregate AS
SELECT g, sum(n) FILTER (WHERE n > 0) AS total FROM t GROUP BY g;

CREATE VIEW windowed_aggregate AS
SELECT g, sum(sum(n)) OVER () AS total FROM t GROUP BY g;

CREATE VIEW empty_grouping_set_aggregate AS
SELECT sum(n) AS total FROM t GROUP BY GROUPING SETS ((g), ());
