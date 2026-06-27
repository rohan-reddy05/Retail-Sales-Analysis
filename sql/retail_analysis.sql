    -- ======================================================
    -- RETAIL SALES ANALYSIS SQL PROJECT
    -- ======================================================

    -- ======================================================
    -- 1. Executive KPI
    -- ======================================================

    SELECT
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit,
        COUNT(DISTINCT order_id) AS Total_Orders,
        COUNT(DISTINCT customer_id) AS Total_Customers
    FROM orders;

    -- ======================================================
    -- 2. Sales & Profit by Category
    -- ======================================================

    SELECT
        category,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY category
    ORDER BY Total_Sales DESC;

    -- ======================================================
    -- 3. Sales & Profit by Sub Category
    -- ======================================================

    SELECT
        sub_category,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY sub_category
    ORDER BY Total_Sales DESC;

    -- ======================================================
    -- 4. Region Performance
    -- ======================================================

    SELECT
        region,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY region
    ORDER BY Total_Sales DESC;

    -- ======================================================
    -- 5. Top 10 States
    -- ======================================================

    SELECT
        state,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY state
    ORDER BY Total_Sales DESC
    LIMIT 10;

    -- ======================================================
    -- 6. Top Customers
    -- ======================================================

    SELECT
        customer_name,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY customer_name
    ORDER BY Total_Sales DESC
    LIMIT 10;

    -- ======================================================
    -- 7. Top Products
    -- ======================================================

    SELECT
        product_name,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY product_name
    ORDER BY Total_Sales DESC
    LIMIT 10;

    -- ======================================================
    -- 8. Top Loss Making Products
    -- ======================================================

    SELECT
        product_name,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY product_name
    ORDER BY Total_Profit ASC
    LIMIT 10;

    -- ======================================================
    -- 9. Loss Making Sub Categories
    -- ======================================================

    SELECT
        sub_category,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY sub_category
    HAVING SUM(profit) < 0
    ORDER BY Total_Profit ASC;

    -- ======================================================
    -- 10. Discount Analysis (CASE)
    -- ======================================================

    SELECT
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 0.20 THEN 'Low Discount'
            WHEN discount <= 0.50 THEN 'Medium Discount'
            ELSE 'High Discount'
        END AS Discount_Level,
        COUNT(*) AS Total_Orders,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY Discount_Level
    ORDER BY Total_Profit DESC;

    -- ======================================================
    -- 11. Customer Sales Ranking
    -- ======================================================

    SELECT
        customer_name,
        ROUND(SUM(sales),2) AS Total_Sales,
        RANK() OVER (
            ORDER BY SUM(sales) DESC
        ) AS Sales_Rank
    FROM orders
    GROUP BY customer_name
    ORDER BY Sales_Rank
    LIMIT 10;

    -- ======================================================
    -- 12. Category Contribution %
    -- ======================================================

    SELECT
        category,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(
            SUM(sales) * 100 /
            (SELECT SUM(sales) FROM orders),
            2
        ) AS Sales_Percentage
    FROM orders
    GROUP BY category
    ORDER BY Sales_Percentage DESC;

    -- ======================================================
    -- 13. Most Sold Products
    -- ======================================================

    SELECT
        product_name,
        SUM(quantity) AS Total_Quantity_Sold
    FROM orders
    GROUP BY product_name
    ORDER BY Total_Quantity_Sold DESC
    LIMIT 10;

    -- ======================================================
    -- 14. Customer Segment Analysis
    -- ======================================================

    SELECT
        segment,
        COUNT(DISTINCT customer_id) AS Total_Customers,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY segment
    ORDER BY Total_Sales DESC;

    -- ======================================================
    -- 15. Shipping Mode Analysis
    -- ======================================================

    SELECT
        ship_mode,
        COUNT(*) AS Total_Orders,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY ship_mode
    ORDER BY Total_Sales DESC;

    -- ======================================================
    -- 16. Monthly Sales Trend
    -- ======================================================

    SELECT
        YEAR(order_date) AS Year,
        MONTH(order_date) AS Month,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY YEAR(order_date), MONTH(order_date)
    ORDER BY Year, Month;

    -- ======================================================
    -- 17. Top Cities
    -- ======================================================

    SELECT
        city,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit
    FROM orders
    GROUP BY city
    ORDER BY Total_Sales DESC
    LIMIT 10;

    -- ======================================================
    -- 18. Average Discount by Category
    -- ======================================================

    SELECT
        category,
        ROUND(AVG(discount),2) AS Average_Discount
    FROM orders
    GROUP BY category
    ORDER BY Average_Discount DESC;

    -- ======================================================
    -- 19. Profit Margin by Category
    -- ======================================================

    SELECT
        category,
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit,
        ROUND((SUM(profit)/SUM(sales))*100,2) AS Profit_Margin_Percentage
    FROM orders
    GROUP BY category
    ORDER BY Profit_Margin_Percentage DESC;

    -- ======================================================
    -- 20. Executive Dashboard KPI
    -- ======================================================

    SELECT
        ROUND(SUM(sales),2) AS Total_Sales,
        ROUND(SUM(profit),2) AS Total_Profit,
        ROUND((SUM(profit)/SUM(sales))*100,2) AS Profit_Margin,
        COUNT(DISTINCT order_id) AS Total_Orders,
        COUNT(DISTINCT customer_id) AS Total_Customers,
        SUM(quantity) AS Total_Items_Sold
    FROM orders;
