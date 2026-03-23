CREATE TABLE funnel_events (
    user_id TEXT,
    event TEXT,
    event_time DATE
);


INSERT INTO funnel_events VALUES
('U1','visit','2024-01-01'),
('U1','product_view','2024-01-01'),
('U1','add_to_cart','2024-01-01'),
('U1','checkout','2024-01-01'),
('U1','payment','2024-01-01'),
('U2','visit','2024-01-01'),
('U2','product_view','2024-01-01'),
('U3','visit','2024-01-02'),
('U3','product_view','2024-01-02'),
('U3','add_to_cart','2024-01-02'),
('U4','visit','2024-01-02'),
('U5','visit','2024-01-02'),
('U5','product_view','2024-01-02'),
('U5','add_to_cart','2024-01-02'),
('U5','checkout','2024-01-02'),
('U6','visit','2024-01-03'),
('U6','product_view','2024-01-03'),
('U6','add_to_cart','2024-01-03'),
('U6','checkout','2024-01-03'),
('U6','payment','2024-01-03');


SELECT * FROM funnel_events;


SELECT event, COUNT(DISTINCT user_id) AS users
FROM funnel_events
GROUP BY event
ORDER BY users DESC;


SELECT COUNT(DISTINCT CASE WHEN event='payment' THEN user_id END) * 1.0 /
COUNT(DISTINCT CASE WHEN event='visit' THEN user_id END) 
AS conversion_rate
FROM funnel_events;


SELECT DISTINCT user_id
FROM funnel_events
WHERE event='add_to_cart'
AND user_id NOT IN (
    SELECT user_id
    FROM funnel_events
    WHERE event='payment'
);


SELECT event, COUNT(DISTINCT user_id)
FROM funnel_events
GROUP BY event;

SELECT event_time, event, COUNT(DISTINCT user_id) AS users
FROM funnel_events
GROUP BY event_time, event
ORDER BY event_time;

SELECT user_id,
GROUP_CONCAT(event, ' → ') AS user_journey
FROM funnel_events
GROUP BY user_id;
