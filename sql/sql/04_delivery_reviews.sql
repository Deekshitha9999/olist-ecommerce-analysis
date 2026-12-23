SELECT CASE WHEN o.order_delivered_customer_date::date
               > o.order_estimated_delivery_date::date
            THEN 'Late' ELSE 'On time' END AS delivery,
       COUNT(*) AS orders,
       ROUND(AVG(r.score), 2) AS avg_review_score
FROM orders o
JOIN (
  SELECT order_id, AVG(review_score) AS score
  FROM reviews
  GROUP BY order_id
) r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1;
