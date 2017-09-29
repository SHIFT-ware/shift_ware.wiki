# タイトル
バグ報告のタイトルは以下の例にを参考に記入ください。

**Ansible・Serverspec部分のバグの場合**
- [Ansible][Windows][2-0001_Base]バグの簡単な説明

**SHIFT ware本体部分の場合**
- [Core][Ansible-play]バグの簡単な説明

**Excel2YAMLの場合**
- [Excel2YAML][Linux]バグの簡単な説明


# 本文
バグ報告のissueの本文は以下のフォーマットに従って記述してください。
不明箇所は空欄で大丈夫ですが、詳細な情報があるとバグ解決に役立ちます。

```
**issue　Type**

- Bug Report

**Defective Spot**

- Ansible
- 1-0001_Base
-  shift_ware/Ansible/roles/1-0001_Base/tasks/Base/ID/1-0001-24_OSUser.yml

**SHIFT ware VERSION**

- 1.0.0

**OS / Environment**

- Controller : CentOS 7.2
- Target : RHEL 7.1

**Description** 
バグのの内容の説明

**Steps to Reproduce**
入力値やターゲットの状態等発生条件の説明

**Acyual log**
バグが発生したときのログファイルを添付

**Improvement**
バグ解消のためのコードの修正個所・修正内容
```