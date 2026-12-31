# 第5章 集計（GROUP BY・HAVING）

## つまずいたポイント

### WHEREとGROUP BY・HAVINGの使い分け
「捨てる」タイミングで考えるとしっくりきた。

| 句 | 役割 |
|---|---|
| `WHERE` | まとめる**前**に、行を捨てる |
| `GROUP BY` | 残った行をまとめる |
| `HAVING` | まとめた**あと**に、グループを捨てる |

動く順番：`FROM / JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT`

- WHEREはGROUP BYより先に動くので、WHEREの中では `COUNT(*)` などの集計した値は使えない
- 集計した値で絞り込みたいときはHAVING

### 迷ったときの見分け方
| 問題文の言葉 | 使うもの |
|---|---|
| 「〜年の」「〜以上の価格の」（1行ずつ判断できる） | `WHERE` |
| 「〜ごとに」「〜別に」 | `GROUP BY` |
| 「件数が〜以上の」「合計が〜より多い」（まとめないと分からない） | `HAVING` |

### 例（Q39）
```sql
SELECT O_CUSTKEY, COUNT(*) AS order_cnt
FROM ORDERS
WHERE YEAR(O_ORDERDATE) = 1996   -- ① 1996年以外の行を捨てる
GROUP BY O_CUSTKEY               -- ② 顧客ごとにまとめる
HAVING COUNT(*) >= 5             -- ③ 5件未満の顧客を捨てる
ORDER BY order_cnt DESC;
```
