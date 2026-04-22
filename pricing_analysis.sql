-- Category-wise Pricing Strategy
SELECT 
    category,
    COUNT(*) AS total_products,
    AVG(discounted_price) AS avg_price,
    AVG(discount_percent) AS avg_discount,
    AVG(rating) AS avg_demand
FROM products
GROUP BY category
ORDER BY avg_price DESC;

-- Price vs Demand Analysis
SELECT 
    discounted_price,
    ROUND(AVG(rating)::numeric, 2) AS avg_demand
FROM products
GROUP BY discounted_price
ORDER BY discounted_price;

-- Top Revenue Potential Products
SELECT 
    product_name,
    brand,
    discounted_price,
    rating,
    (discounted_price * rating) AS estimated_revenue
FROM products
ORDER BY estimated_revenue DESC
LIMIT 10;

-- Discount Impact on Demand
SELECT 
    CASE 
        WHEN discount_percent < 20 THEN 'Low Discount'
        WHEN discount_percent BETWEEN 20 AND 50 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_range,
    COUNT(*) AS total_products,
    ROUND(AVG(rating)::numeric, 2) AS avg_demand
FROM products
GROUP BY discount_range
ORDER BY avg_demand DESC;


-- Brand-wise Pricing Strategy
SELECT 
    brand,
    COUNT(*) AS total_products,
    AVG(discounted_price) AS avg_price,
    AVG(discount_percent) AS avg_discount,
    AVG(rating) AS avg_rating
FROM products
GROUP BY brand
HAVING COUNT(*) > 5
ORDER BY avg_rating DESC;


-- High vs Low Price Segmentation
SELECT 
    CASE 
        WHEN discounted_price < 500 THEN 'Low Price'
        WHEN discounted_price BETWEEN 500 AND 2000 THEN 'Medium Price'
        ELSE 'High Price'
    END AS price_segment,
    COUNT(*) AS total_products,
    ROUND(AVG(rating)::numeric, 2) AS avg_demand
FROM products
GROUP BY price_segment;

-- Identify Price Sensitive Products
SELECT 
    product_name,
    discounted_price,
    discount_percent,
    rating
FROM products
WHERE discount_percent > 50
ORDER BY rating DESC
LIMIT 10;

-- Best Price Range
SELECT 
    ROUND(discounted_price::numeric, -2) AS price_bucket,
    COUNT(*) AS total_products,
    ROUND(AVG(rating)::numeric, 2) AS avg_demand
FROM products
GROUP BY price_bucket
ORDER BY avg_demand DESC;

-- Top Categories by Demand
SELECT 
    category,
    ROUND(AVG(rating)::numeric, 2) AS avg_demand
FROM products
GROUP BY category
ORDER BY avg_demand DESC
LIMIT 10;

-- Low Price but High Demand
SELECT 
    product_name,
    discounted_price,
    rating
FROM products
WHERE discounted_price < 500
ORDER BY rating DESC
LIMIT 10;