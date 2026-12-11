# アラート(架空)
- 発生日時:2026-12-07 04:10
- ホスト:lake-ingest-01
- トリガー:Free disk space is less than 10% on volume /landing
- 重要度:High
- 値:/landing 空き 6%(使用 940GB / 1000GB)

## 関連ログ(抜粋)
```
# ジョブランナー(2026-12-07)
02:05 ジョブ ingest_sales_daily 開始
02:31 ジョブ ingest_sales_daily 正常終了
03:00 ジョブ ingest_orders_daily 開始
03:12 ジョブ ingest_orders_daily 異常終了(HDFS 書き込みエラー: could not find 3 DataNodes)
03:12 後続ジョブ ingest_inventory_daily 待機(前のジョブが失敗したため実行されない)
03:40 受信 inventory_daily.csv.gz (62GB) → /landing

# HDFS(hdfs dfsadmin -report、04:11)
Live datanodes (3): lake-dn-01, lake-dn-02, lake-dn-04
Dead datanodes (1): lake-dn-03  (最後の応答 02:58)

# lake-dn-03(Zabbix)
02:58 以降 agent 応答なし。ping 応答あり
```
