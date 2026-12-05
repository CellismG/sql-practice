-- Q23 LINEITEM表から、注文番号（L_ORDERKEY）と、割引後の金額（L_EXTENDEDPRICE × (1 − L_DISCOUNT)）を小数2桁に丸めて（列名 net_price）10件表示してください。

SELECT L_ORDERKEY, 
    ROUND(L_EXTENDEDPRICE * (1 - L_DISCOUNT), 2) AS net_price
FROM LINEITEM
LIMIT 10;

-- Q24 NATION表から、JAPAN (12) のように「国名 (国番号)」の形の文字列を、列名 label で表示してください。

SELECT N_NAME || '(' || N_NATIONKEY::VARCHAR || ')' AS label
FROM NATION;

-- Q25 REGION表から、地域名・地域名を小文字にしたもの・地域名の文字数を表示してください。

SELECT R_NAME, LOWER(R_NAME) AS lower_name, LENGTH(R_NAME) AS name_length
FROM REGION;
