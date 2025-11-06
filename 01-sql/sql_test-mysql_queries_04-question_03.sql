/*
  Question 3:
  'You have a user_session table(session_id, user_id, start_time, end_time).
  Write a SQL query to find the longest continuous session for each user.'.
*/

-- General queries.
SELECT * FROM user_session;

-- Main query.
SELECT
    ss.user_id,
    ss.session_id,
    TIMESTAMPDIFF(SECOND, ss.start_time, ss.end_time) AS session_duration_seconds
FROM user_session AS ss
-- Using SELF JOINS.
JOIN (
    SELECT
        user_id,
        MAX(TIMESTAMPDIFF(SECOND, start_time, end_time)) AS max_duration
    FROM user_session
    GROUP BY user_id
) AS ss_max
ON ss.user_id = ss_max.user_id
AND TIMESTAMPDIFF(SECOND, ss.start_time, ss.end_time) = ss_max.max_duration  #  Filter on max session duration.
ORDER BY ss.user_id
;
-- EOF.