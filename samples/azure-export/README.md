# Azure からのエクスポート(架空のサンプル)

`/build-inventory` に渡す入力の例。すべて架空。

| ファイル | 中身 | 必須 |
|---|---|---|
| `vms.json` | Azure の VM 一覧(Resource Graph の結果) | 必須 |
| `software.csv` | VM 上のソフト一覧(Change Tracking and Inventory の結果) | 任意 |

わざと不完全にしてある(実際のエクスポートもそうなるため):
- batch-01 のソフト情報がない(Change Tracking の対象外という想定)
- db-01 と batch-01 は重要度・担当のタグが一部ない
- 業務時間はどの VM のタグにもない
- オンプレミスのサーバーは Azure から出てこない

取り出し方は [../../docs/export.md](../../docs/export.md)。
