SELECT
  oi.order_id,
  o.user_id,
  u.country,
  oi.created_at AS created_at,     
  oi.sale_price,
  p.cost,
  p.category,
  p.brand
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
JOIN `bigquery-public-data.thelook_ecommerce.products` p
  ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id
WHERE p.brand = {{brand}}
  AND DATE(oi.created_at) BETWEEN {{start_date}} AND {{end_date}}
;
