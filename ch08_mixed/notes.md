## Q57：COUNTにはCOALESCEがいらない

### つまずいたこと
LEFT JOINで「0件も出す」問題なのに、COALESCEでNULLを0にしなくていいのか分からなかった。

### 分かったこと
相手がいない（LEFT JOINで相手の列が全部NULL）とき、集計関数によって結果が違う。

| 関数 | 結果 | COALESCE |
|---|---|---|
| `COUNT(列)` | 0 | いらない |
| `SUM(列)` | NULL | 必要 |
| `AVG` / `MAX` / `MIN` | NULL | 0にしたいなら必要 |

- 「数えるものがない」→ COUNTは0
- 「足すものがない」→ SUMはNULL

### 例（Q46）
```sql
COUNT(o.O_ORDERKEY)              AS order_cnt,  -- そのままで0
COALESCE(SUM(o.O_TOTALPRICE), 0) AS total       -- SUMだけ0に置きかえ
```

### 関連
- LEFT JOINで件数を数えるときは `COUNT(*)` ではなく `COUNT(相手の表の列)`（`COUNT(*)` だと0件が1件になる）
