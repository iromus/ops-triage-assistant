# アラート(架空)
- 発生日時:2026-12-04 03:42
- ホスト:batch-01
- トリガー:Free disk space is less than 10% on volume /data
- 重要度:High
- 値:空き 6.2%(512GB 中 31.7GB)

## 関連ログ(抜粋)
```
# df -h /data
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdc1       512G  480G   32G  94% /data

# du -sh /data/*
 12G  /data/input
 41G  /data/output
421G  /data/work

# ls -lt /data/work | head
-rw-r--r-- 1 batch batch 18G Dec  4 03:10 tmp_sales_20261204.csv
-rw-r--r-- 1 batch batch 18G Dec  3 03:09 tmp_sales_20261203.csv
-rw-r--r-- 1 batch batch 17G Dec  2 03:11 tmp_sales_20261202.csv
...(同様のファイルが 11月10日分から続く)

# /var/log/batch/aggregate.log
2026-12-04 03:00:01 INFO  集計バッチ 1.8.0 開始
2026-12-04 03:38:12 INFO  集計完了。レポートを /data/output に出力
2026-12-04 03:38:13 WARN  一時ファイルの削除をスキップ(cleanup.enabled=false)
```

## 参考
- 11月9日に集計バッチを 1.7.3 → 1.8.0 にバージョンアップ済み
