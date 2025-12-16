
-- Unlocking SMB Growth: SQL Analysis

-- 1. High-potential underperforming advertisers
SELECT advertiser_id,
       SUM(impressions) AS impressions,
       SUM(clicks) AS clicks,
       ROUND(SUM(clicks)*1.0 / SUM(impressions), 4) AS ctr,
       SUM(revenue) AS revenue
FROM campaigns c
JOIN ad_performance ap USING(campaign_id)
GROUP BY advertiser_id
HAVING SUM(impressions) > 100000
   AND (SUM(clicks)*1.0 / SUM(impressions)) < 0.01;

-- 2. Campaign type effectiveness
SELECT campaign_type,
       COUNT(DISTINCT advertiser_id) AS advertisers,
       SUM(conversions) AS conversions,
       SUM(revenue) AS revenue
FROM campaigns c
JOIN ad_performance ap USING(campaign_id)
GROUP BY campaign_type;

-- 3. Sales interaction impact
SELECT interaction_type,
       AVG(revenue) AS avg_revenue
FROM sales_interactions si
JOIN campaigns c USING(advertiser_id)
JOIN ad_performance ap USING(campaign_id)
GROUP BY interaction_type;

-- 4. Support response vs revenue
SELECT
  CASE WHEN response_time_hours <= 6 THEN 'Fast Support'
       ELSE 'Slow Support' END AS support_speed,
  AVG(revenue) AS avg_revenue
FROM support_tickets st
JOIN campaigns c USING(advertiser_id)
JOIN ad_performance ap USING(campaign_id)
GROUP BY support_speed;
