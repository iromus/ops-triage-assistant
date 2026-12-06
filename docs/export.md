# 構成情報の取り出し方

`/build-inventory` は、次のファイルを読んで構成台帳(`inventory.yaml`)を作る。
取り出したファイルは `input/` などのフォルダにまとめて置く。

## ① Azure の VM 一覧(必須)→ `vms.json`

Azure ポータルの **Resource Graph Explorer** で次のクエリを実行し、結果を JSON でダウンロードする。

```kusto
Resources
| where type =~ 'microsoft.compute/virtualmachines'
| project name, resourceGroup, location,
    vmSize = tostring(properties.hardwareProfile.vmSize),
    osType = tostring(properties.storageProfile.osDisk.osType),
    imageReference = properties.storageProfile.imageReference,
    zones, availabilitySet = properties.availabilitySet.id,
    osDiskSizeGB = properties.storageProfile.osDisk.diskSizeGB,
    dataDisks = properties.storageProfile.dataDisks,
    tags
```

Azure CLI を使う場合:

```powershell
az graph query -q "<上のクエリ>" --first 1000 --query data -o json > vms.json
```

## ② VM 上のソフト一覧(任意)→ `software.csv`

### Change Tracking and Inventory を使っている場合
Log Analytics ワークスペースで次のクエリを実行し、CSV でエクスポートする。

```kusto
ConfigurationData
| where ConfigDataType == "Software"
| summarize arg_max(TimeGenerated, *) by Computer, SoftwareName
| project Computer, SoftwareName, CurrentVersion, Publisher, SoftwareType
```

### 使っていない場合
各 VM で収集スクリプトを実行し、出てきた CSV を1つにまとめる。

- Windows:`scripts/collect-software.ps1`
- Linux:`scripts/collect-software.sh`

Azure の **実行コマンド(Run Command)** を使えば、VM にログインせずに実行できる。

## ③ 業務の情報(任意)
VM のタグに次のキーがあれば、そのまま使う。なければ `/build-inventory` が質問する。

| タグ | 例 |
|---|---|
| `system` | sales-web |
| `importance` | high / medium / low |
| `owner` | 営業システム担当 |
| `business_hours` | 平日 8:00-20:00 |

## Azure の外にあるサーバー
オンプレミスのサーバーは Azure から出てこない。台帳ができたあとに手で足すか、`/build-inventory` に「オンプレのサーバーを足したい」と伝える。
