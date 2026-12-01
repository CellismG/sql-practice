-- Q1 REGIONテーブルのすべての列、すべての行を表示する。

SELECT *
FROM REGION;

-- Q2 NATIONテーブルから国名（N_NAME）だけを表示する。

SELECT N_NAME 
FROM NATION;

-- Q3 CUSTOMER表から、顧客名（C_NAME）と残高（C_ACCTBAL）を10件だけ表示してください。

SELECT C_NAME, C_ACCTBAL
FROM CUSTOMER
LIMIT 10;

-- Q4 PART表から、部品名（P_NAME）と小売価格（P_RETAILPRICE）を、列名を part_name・price に変えて10件表示してください。

SELECT P_NAME AS part_name, P_RETAILPRICE AS price
FROM PART
LIMIT 10;

-- Q5 CUSTOMER表の市場セグメント（C_MKTSEGMENT）に、どんな種類があるかを重複なしで表示してください。

SELECT DISTINCT C_MKTSEGMENT
FROM CUSTOMER;

-- Q6 PART表から、部品名・小売価格・小売価格を1.1倍した値（列名 price_up）を10件表示してください。

SELECT P_RETAILPRICE, P_RETAILPRICE * 1.1 AS price_up
FROM PART
LIMIT 10;
