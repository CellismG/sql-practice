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

-- Q26 CUSTOMER表から、顧客名と、電話番号（C_PHONE）の先頭2文字（列名 phone_head）を10件表示してください。

SELECT C_NAME, 
    SUBSTR(C_PHONE, 1, 2) AS phone_head
FROM CUSTOMER 
LIMIT 10;

-- Q27 ORDERS表から、注文番号・注文日・注文日の「年」・注文日の「月」を10件表示してください。

SELECT O_ORDERKEY, 
    O_ORDERDATE,
    YEAR(O_ORDERDATE) AS order_year,
    MONTH(O_ORDERDATE) AS order_month
FROM ORDERS
LIMIT 10;

--Q28 LINEITEM表から、出荷日（L_SHIPDATE）・受取日（L_RECEIPTDATE）と、出荷から受取までの日数（列名 days）を10件表示してください。

SELECT L_SHIPDATE, L_RECEIPTDATE,
       DATEDIFF(day, L_SHIPDATE, L_RECEIPTDATE) AS days
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.LINEITEM
LIMIT 10;

--Q29 ORDERS表から、注文日と、その注文日を「その月の1日」に変えたもの（列名 order_month）を10件表示してください。

SELECT O_ORDERDATE, DATE_TRUNC(month, O_ORDERDATE)
FROM ORDERS
LIMIT 10;

--Q30 CUSTOMER表から、顧客名・残高と、残高が5000以上なら 高い、0以上なら 普通、それ以外は マイナス と表示する列（列名 balance_rank）を20件表示してください。

SELECT C_NAME, C_ACCTBAL, 
    CASE 
        WHEN C_ACCTBAL >= 5000 THEN '高い'
        WHEN C_ACCTBAL >= 0 THEN '普通'
        ELSE 'マイナス'
    END AS balance_rank
FROM CUSTOMER
LIMIT 20;

--Q31 ORDERS表から、合計金額を整数に変えたもの（列名 price_int）と、注文日を文字列に変えたもの（列名 date_text）を10件表示してください。

SELECT CAST(O_TOTALPRICE AS INTEGER), CAST(O_ORDERDATE AS VARCHAR)
FROM ORDERS
LIMIT 10;
