--Q47 サブクエリを使って、国名が JAPAN の顧客の名前を20件表示してください（JOINは使わずに）。

SELECT C_NAME
FROM CUSTOMER
WHERE C_NATIONKEY IN (
    SELECT N_NATIONKEY FROM NATION WHERE N_NAME = 'JAPAN'
)
LIMIT 20;

--Q48 残高が、全顧客の平均残高より多い顧客が何人いるかを表示してください。

SELECT COUNT(*) AS rich_cnt
FROM CUSTOMER
WHERE C_ACCTBAL > (
    SELECT AVG(C_ACCTBAL) FROM CUSTOMER
);

--Q49 まず「顧客ごとの注文件数」を出し、次に「注文件数ごとに、顧客が何人いるか」を、件数の少ない順に表示してください。

WITH cust_orders AS (
    SELECT O_CUSTKEY, COUNT(*) AS order_cnt
    FROM ORDERS 
    GROUP BY O_CUSTKEY
)
SELECT order_cnt, COUNT(*) AS customer_cnt
FROM cust_orders
GROUP BY order_cnt
ORDER BY order_cnt ASC;
