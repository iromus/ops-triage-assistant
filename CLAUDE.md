# 運用の一次判断アシスタント

運用担当に届く「判断が要るもの」(監視アラート、Azure のサービス正常性、脆弱性情報)を、Claude Code が構成台帳と照らして一次判断する。概要は README.md。

- 一次判断の手順:`.claude/skills/triage/SKILL.md`
- 台帳づくりの手順:`.claude/skills/build-inventory/SKILL.md`
- 構成台帳とサンプル:`samples/`(すべて架空。実在の組織・環境とは関係ない)
- `*.expected.md` は評価用の正解。**判断するときに読んではいけない。**
