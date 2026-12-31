# 第7章 サブクエリ・WITH・UNION

## つまずいたポイント

### Q49：WITH（初めて）
途中の結果に名前をつけて、表のように使う書き方。**集計を2回したいとき**に使う。

```sql
WITH cust_orders AS (            -- ① 下ごしらえ：顧客ごとの注文件数
    SELECT O_CUSTKEY, COUNT(*) AS order_cnt
    FROM ORDERS
    GROUP BY O_CUSTKEY
)
SELECT order_cnt, COUNT(*) AS customer_cnt   -- ② 本番：件数ごとに顧客を数える
FROM cust_orders
GROUP BY order_cnt
ORDER BY order_cnt;
```

- WITHはクエリのいちばん最初に書く
- まず①だけを実行して結果を見てから、②を足すと分かりやすい
- `FROM ( SELECT ... ) AS cust_orders` のサブクエリでも同じ結果になる

### Q50：UNION ALL
2つのSELECTの結果を、**縦に**積み重ねる書き方。

| 書き方 | つなぎ方 |
|---|---|
| `JOIN` | 横につなぐ（列が増える） |
| `UNION ALL` | 縦につなぐ（行が増える） |
| `UNION` | 縦につないで、重複した行を1つにまとめる（そのぶん重い） |

- 上下のSELECTは、列の数と型をそろえる
- 列名は1つ目のSELECTのものになる（2つ目には `AS` がいらない）
