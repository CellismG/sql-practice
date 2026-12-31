# 第6章 JOIN

## つまずいたポイント

### Q44：GROUP BYに書く列
GROUP BYを使うときは、SELECTに書ける列が「GROUP BYに書いた列」か「SUMなどで集計した値」だけというルールがある。

| SELECTの列 | 書いてOK？ |
|---|---|
| GROUP BYに書いた列（`c.C_CUSTKEY`） | ◯ |
| 集計した値（`SUM(...)`） | ◯ |
| それ以外の列（`c.C_NAME`） | ✕ → エラー |

- `GROUP BY c.C_CUSTKEY, c.C_NAME` の2つの意味
  - `C_CUSTKEY`：顧客を確実に区別するため（名前は同じ人がいるかもしれない）
  - `C_NAME`：SELECTで表示しているため
- 人間には「番号が決まれば名前も決まる」と分かるが、Snowflakeはそこまで判断しない
- MySQLは主キーでまとめれば動くことがあるので、混乱しやすい

### Q46：COUNT(*) と COUNT(列) の違い
LEFT JOINで相手がいないと、相手の列が全部NULLの行が1行できる。

| 書き方 | 数えるもの | 注文がない顧客 |
|---|---|---|
| `COUNT(*)` | 行の数（NULLの行も数える） | 1（まちがい） |
| `COUNT(o.O_ORDERKEY)` | NULLではない行の数 | 0（正しい） |

- LEFT JOINで「0件」を出したいときは、相手の表の列を `COUNT(列)` で数える
- INNER JOINならNULLの行ができないので、`COUNT(*)` でもいい
- TPCHでは、顧客番号が3の倍数の顧客は注文がない
