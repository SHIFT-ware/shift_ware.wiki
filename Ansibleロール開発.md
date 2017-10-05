以下の手順に従うことで、Ansibleロールを開発し、SHIFT wareに追加することができます。

1. ロールディレクトリ作成
2. filesリンクの作成(オプション)
3. コーディング
4. site.ymlの修正

## ロールディレクトリ作成
以下のコマンドで`Ansible/roles`配下に作成したいロールの名称を持つディレクトリを作成します。

```
# mkdir Ansible/roles/<ロール名>
```

## filesリンクの作成(オプション)
ロールに`files`ディレクトリが必要な場合は、以下のコマンドで`Shift_Env/files`へのシンボリックリンクを作成します。これによりユーザはロール実行に必要なファイルを`Shift_Env/files`に配置することができます。

```
# ln -s ../../../Shift_Env/files Ansible/roles/<ロール名>/files
```

## コーディング
`Ansible/roles/<ロール名>`配下にAnsibleロールを実装していきます。まず始めに`Ansible/roles/<ロール名>/tasks/main.yml`を最低限作成することとなるでしょう。

## site.ymlの修正
ロールを実行するためのプレイブックである、`Ansible/site.yml`を修正します。`Ansible/site.yml`の任意の個所に以下のエントリを追加します。

```
- name: <ロール名>
  hosts: <ロール名>_GROUP
  become: yes
  roles:
    - <ロール名>
```