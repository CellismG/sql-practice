--Q51 地域ごとに、1997年の注文の合計金額（列名 total_1997）を出し、多い順に表示してください。

SELECT R_NAME, SUM(O_TOTALPRICE) AS total_1997
FROM ORDERS o
JOIN CUSTOMER c ON o.O_CUSTKEY = c.c_CUSTKEY
JOIN NATION n ON c.C_NATIONKEY = n.N_NATIONKEY
JOIN REGION r ON n.N_REGIONKEY = r.R_REGIONKEY
WHERE YEAR(O_ORDERDATE) = 1997
GROUP BY R_NAME
ORDER BY total_1997 DESC;

--Q52 部品名に chocolate を含み、サイズが10以下の部品を、小売価格の高い順に5件表示してください。

SELECT P_NAME, P_SIZE, P_RETAILPRICE
FROM PART 
WHERE P_NAME LIKE '%chocolate%' 
    AND P_SIZE  <= 10
ORDER BY P_RETAILPRICE DESC
LIMIT 5;

--Q53 国ごとの顧客の平均残高（小数2桁、列名 avg_balance）を出し、高い順に5か国表示してください。

SELECT N_NAME, ROUND(AVG(C_ACCTBAL), 2) AS avg_balance
FROM CUSTOMER c
JOIN NATION n ON c.C_NATIONKEY = n.n_nationkey
GROUP BY n.N_NAME
ORDER BY avg_balance DESC
LIMIT 5;

--Q554 1998年の注文のうち、注文優先度が 1-URGENT のものについて、月ごとの件数を、月の順に表示してください。月は「その月の1日」の日付で表してください。

SELECT DATE_TRUNC(MONTH, O_ORDERDATE) AS order_date, COUNT(*) AS order_cnt
FROM ORDERS 
WHERE YEAR(O_ORDERDATE) = 1998
    AND O_ORDERPRIORITY = '1-URGENT'
GROUP BY order_date
ORDER BY order_date ASC;

--Q55 LINEITEM表で、出荷日（L_SHIPDATE）が1995年1月1日より前の明細について、返品フラグ（L_RETURNFLAG）ごとの明細数と、割引後の金額（L_EXTENDEDPRICE × (1 − L_DISCOUNT)）の合計（小数2桁）を表示してください。

SELECT L_RETURNFLAG, COUNT(*) AS line_cnt, ROUND(SUM(L_EXTENDEDPRICE * (1 - L_DISCOUNT)), 2) AS net_total
FROM LINEITEM 
WHERE L_SHIPDATE < '1995-01-01' 
GROUP BY L_RETURNFLAG
ORDER BY L_RETURNFLAG;

--Q56 顧客名・残高と、残高が全顧客の平均以上なら 平均以上、そうでなければ 平均未満 と表示する列を、20件表示してください。

SELECT C_NAME, 
    C_ACCTBAL,
    CASE 
        WHEN C_ACCTBAL >= (SELECT AVG(C_ACCTBAL) FROM CUSTOMER) THEN '平均以上'
        ELSE '平均未満'
    END AS balance_level
FROM CUSTOMER
LIMIT 20;

--Q57 国ごとの仕入先（SUPPLIER）の数を表示してください。仕入先が1社もない国があっても、0として表示されるようにしてください。仕入先数の少ない順、同じなら国名の順に並べてください。

SELECT N_NAME, COUNT(s.S_SUPPKEY) AS supplier_cnt
FROM NATION n
LEFT JOIN SUPPLIER s ON n.N_NATIONKEY = s.s_nationkey
GROUP BY n.N_NAME
ORDER BY supplier_cnt, n.N_NAME;

--Q58 合計金額が高い注文トップ100のうち、どれか1つでも注文した顧客の名前を、重複なしで、名前の順に表示してください。

WITH top100  AS (
    SELECT O_CUSTKEY
    FROM ORDERS
    ORDER BY O_TOTALPRICE DESC
    LIMIT 100
)
SELECT DISTINCT c.C_NAME
FROM CUSTOMER c
JOIN top100 t ON c.C_CUSTKEY = t.O_CUSTKEY
ORDER BY c.C_NAME;

--Q59 ブランド（P_BRAND）が Brand#13 か Brand#23 の部品について、容器ごとの部品数と平均価格（小数2桁）を出し、部品数の多い順に10件表示してください。

SELECT P_CONTAINER,
    COUNT(P_PARTKEY) AS part_cnt,
    ROUND(AVG(P_RETAILPRICE), 2) AS avg_price
FROM PART 
WHERE P_BRAND = 'Brand#13' 
    OR P_BRAND = 'Brand#23'
GROUP BY P_CONTAINER
ORDER BY part_cnt DESC
LIMIT 10;

--Q60 「顧客の残高の最大値」と「仕入先の残高（S_ACCTBAL）の最大値」を、2行の一覧にして表示してください。kind 列には customer / supplier と入れてください。

SELECT 'customer' AS kind,
    MAX(C_ACCTBAL) AS max_balance
FROM CUSTOMER
UNION ALL 
SELECT 'supplier' AS kind,
    MAX(S_ACCTBAL) AS max_balance
FROM SUPPLIER;
