---------  DATA VALIDATION 


-- verify the change on cart_products  generating the surrogate key

SELECT
    column_name,
    is_identity,
    identity_generation,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'cart_products'
  AND column_name = 'cart_product_key';



-- show all records

SELECT * FROM cart_products;


-- confirm total rows imported

SELECT COUNT(*) AS total_records
	FROM cart_products;



--check for missing values in important columns

SELECT
    COUNT(*) FILTER (WHERE cart_id IS NULL) AS missing_cart_id,
    COUNT(*) FILTER (WHERE user_id IS NULL) AS missing_user_id,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE product IS NULL) AS missing_product
FROM cart_products;


-- check the uniqueness of the surrogate key

SELECT COUNT(*) AS total , cart_product_key
FROM cart_products
GROUP BY cart_product_key
HAVING COUNT(*) > 1;


-- check datatypes

SELECT
    column_name,
    data_type,
    is_nullable,
    column_default,
    is_identity
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'cart_products'
ORDER BY ordinal_position;


--check business rule

SELECT*
FROM cart_products
WHERE price <= 0
OR Quantity <= 0
OR Total <= 0
OR Discount_percentage < 0
OR Discount_percentage > 0;


-- check for duplicate records

SELECT cart_id,product_id,COUNT(*) AS occurrences
FROM cart_products
GROUP BY cart_id, product_id
HAVING COUNT(*) > 1;

