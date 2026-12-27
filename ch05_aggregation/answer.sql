--Q32 ORDERS表の行数（注文の件数）を表示してください。

SELECT COUNT(*) AS order_cnt 
FROM ORDERS;

--Q33 ORDERS表に出てくる顧客番号（O_CUSTKEY）が、重複なしで何人分あるかを表示してください。

SELECT COUNT(DISTINCT(O_CUSTKEY)) AS customer_cnt
FROM ORDERS;

--Q34 ORDERS表の合計金額について、合計・平均（小数2桁）・最小・最大を1行で表示してください。

SELECT SUM(O_TOTALPRICE) AS total, 
    ROUND(AVG(O_TOTALPRICE), 2) AS average, 
    MIN(O_TOTALPRICE) AS min_price,
    MAX(O_TOTALPRICE) AS max_price
FROM ORDERS;

--Q35 CUSTOMER表で、セグメントごとの顧客数を表示してください。

SELECT C_MKTSEGMENT, COUNT(*) AS customer_cnt
FROM CUSTOMER
GROUP BY C_MKTSEGMENT;

--Q36 ORDERS表で、注文優先度（O_ORDERPRIORITY）ごとの件数と平均金額（小数2桁）を、優先度の順に表示してください。

SELECT O_ORDERPRIORITY, 
    COUNT(*) AS order_cnt,
    ROUND(AVG(O_TOTALPRICE))
FROM ORDERS
GROUP BY O_ORDERPRIORITY
ORDER BY O_ORDERPRIORITY;

--Q37 ORDERS表で、注文年とステータスの組み合わせごとの件数を、年・ステータスの順に表示してください。

SELECT YEAR(O_ORDERDATE) AS order_year,
    O_ORDERSTATUS,
    COUNT(*) AS order_cnt
FROM ORDERS
GROUP BY YEAR(O_ORDERDATE), O_ORDERSTATUS
ORDER BY 1, 2;

--Q38 CUSTOMER表で、国番号（C_NATIONKEY）ごとの顧客数を出し、6000人より多い国だけを表示してください。

SELECT C_NATIONKEY AS cunstomer_cnt, COUNT(*)
FROM CUSTOMER
GROUP BY C_NATIONKEY
HAVING COUNT(*) > 6000;

--Q39 ORDERS表で、1996年の注文だけを対象に、顧客ごとの注文件数を出し、5件以上の顧客を件数の多い順に20件表示してください。

SELECT O_CUSTKEY, COUNT(*) AS order_cnt
FROM ORDERS 
WHERE YEAR(O_ORDERDATE) = 1996
GROUP BY O_CUSTKEY
HAVING COUNT(*) >= 5
ORDER BY COUNT(*) DESC
LIMIT 20;

--Q40 ORDERS表で、注文年ごとに、ステータスが F の件数（f_cnt）と、それ以外の件数（other_cnt）を、年の順に表示してください。

SELECT YEAR(O_ORDERDATE) AS order_year,
  SUM(CASE WHEN O_ORDERSTATUS = 'F' THEN 1 ELSE 0 END) AS f_cnt,
  SUM(CASE WHEN O_ORDERSTATUS <> 'F' THEN 1 ELSE 0 END) AS other_cnt
FROM ORDERS
GROUP BY order_year
ORDER BY order_year DESC;
