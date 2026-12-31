# 第4章 計算・関数・CASE

## つまずいたポイント

### Q28：正しいSQLなのに「表が見つからない」エラーになった
- SQL自体（`DATEDIFF(day, 古い日, 新しい日)`）は合っていた
- 原因は、どのスキーマを使うかが指定されていなかったこと
- ノートブックを開き直したら、最初に準備のセルを実行する

```sql
USE SCHEMA SNOWFLAKE_SAMPLE_DATA.TPCH_SF1;
```

- または、表名の前にデータベース名とスキーマ名をつける

```sql
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.LINEITEM
```

| エラーメッセージ（一部） | 原因 |
|---|---|
| `Object 'LINEITEM' does not exist or not authorized` | スキーマが指定されていない |
| `No active warehouse selected` | ウェアハウスが選ばれていない |
