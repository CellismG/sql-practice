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
