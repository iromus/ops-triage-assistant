# アラート(架空)
- 発生日時:2026-12-06 01:20
- ホスト:db-01
- トリガー:High CPU utilization (over 90% for 5m)
- 重要度:Warning
- 値:CPU 96%

## 関連ログ(抜粋)
```
# top(01:21 時点、上位)
  PID USER      %CPU  COMMAND
 4120 postgres  88.0  postgres: pg_dump sales_db
 1033 postgres   4.1  postgres: walwriter

# /var/log/backup/pg_dump.log
2026-12-06 01:00:01 バックアップ開始(sales_db)
2026-12-06 01:20:44 処理中...

# 過去のバックアップ所要時間(同ログより)
12-01: 18分 / 12-02: 19分 / 12-03: 19分 / 12-04: 20分 / 12-05: 21分

# Zabbix(db-01 の CPU、過去7日の 1:00-1:30)
毎日 85-95% まで上昇し、バックアップ終了とともに 10% 前後に戻る
```
