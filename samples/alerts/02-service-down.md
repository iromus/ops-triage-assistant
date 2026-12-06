# アラート(架空)
- 発生日時:2026-12-05 10:15
- ホスト:web-02
- トリガー:Service "SalesWebApp" is not running
- 重要度:High

## 関連ログ(抜粋)
```
# Windows イベントログ(System)
2026-12-05 10:14:58 Service Control Manager 7034
  SalesWebApp サービスは予期せぬ原因により終了しました。このサービスの終了は 1 回目です。

# Windows イベントログ(Application)
2026-12-05 10:14:57 .NET Runtime 1026
  Application: SalesWebApp.exe
  Exception Info: System.OutOfMemoryException
2026-12-05 10:14:57 Application Error 1000
  障害が発生しているアプリケーション名: SalesWebApp.exe、バージョン: 3.4.2

# Zabbix(web-02 のメモリ使用率、直近)
10:00 78% / 10:05 86% / 10:10 95% / 10:14 99%
# Zabbix(web-01 のメモリ使用率、直近)
10:00 41% / 10:05 42% / 10:10 41% / 10:14 43%

# Azure Load Balancer の正常性プローブ
web-01: 正常 / web-02: 異常(10:15 から)
```
