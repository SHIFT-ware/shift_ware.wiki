では実際に開発を進めていきます。まずは以下の機能を実装していきましょう。

* Apache HTTP Serverのパッケージ`httpd`をインストールされた状態にする

## Serverspecの実装
Serverspecロールから開発していきます。はじめにロールディレクトリ`1-0199_httpd`を作成します。

```
# mkdir Serverspec/spec/1-0199_httpd
```

次にその中にテストコードを記載していくファイル`httpd_spec.rb`を作成します。ファイル名は`*_spec.rb`の形式になっている必要があります。

```
# touch Serverspec/spec/1-0199_httpd/httpd_spec.rb
```

次にこのファイルに目的のテストコードを記載します。

```
describe ("check httpd package") do
  describe package("httpd") do
    it { should be_installed }
  end
end
```

これでServerspecの実装は終了です。TDDにしたがってこのテストが失敗することを確認しましょう。

まず、インベントリを記載するファイルを作成します。

```
# touch Shift_Env/Serverspec.1.inventory
```

次に、このファイルにロール`httpd`を実行するインベントリを記載します。

```
- :name: 192.168.127.100
  :roles:
     - 1-0199_httpd
  :conn_user: root
  :conn_password: password
```

また、接続対象がLinuxであるかWindowsであるかをServerspecに教えるために、パラメータの記載も必要です。`Shift_Env/properties.yml`を以下のように編集します。

```
192.168.127.100:
  operating_system: "Linux"
```

ここまででServerspecの実行準備が出来ました。実際に以下のコマンドで実行してみましょう。

```
# Shift_Bin/Spec-play.sh run
```

すると以下の通りテストが失敗することを確認できるでしょう。

```
<前略>

### start 192.168.127.100 serverspec... ###

check httpd package
  Package "httpd"
    should be installed (FAILED - 1)
192.168.127.100:         OK=0    NG=1

<後略>
```

## Ansibleの実装
次にAnsibleロールの開発をしていきます。まず、ロールディレクトリ`1-0199_httpd`と最低限必要なディレクトリである`tasks`を作成します。

```
# mkdir -p Ansible/roles/1-0199_httpd/tasks
```

Ansibleのタスクを記載していくファイルとなる`main.yml`を作成します。

```
# touch Ansible/roles/1-0199_httpd/tasks/main.yml
```

次にこのファイルに目的のコードを記載していきます。

```
---
- name: install httpd pacakge
  yum:
    name: httpd
    state: installed
```

これでAnsibleロールの実装は終了ですが、ロールを実行するplaybookに修正を加える必要があります。ファイル`Ansible/site.yml`を開き、末尾に以下の内容を記載します。

```
- name: 1-0199_httpd
  hosts: 1-0199_httpd_GROUP
  become: yes
  roles:
    - 1-0199_httpd
```

また、Serverspec同様、インベントリファイルの作成も必要です。インベントリを記載するファイルを作成します。

```
# touch Shift_Env/Ansible.1.inventory
```

次に、このファイルにロール`httpd`を実行するインベントリを記載します。

```
[1-0199_httpd_GROUP]
192.168.127.100 ansible_user=root ansible_ssh_pass=password
[linux:children]
1-0199_httpd_GROUP
[linux:vars]
ansible_ssh_port = 22
```

ここまででAnsibleの実行準備が出来ました。実際に以下のコマンドで実行してみましょう。

```
# Shift_Bin/Ansible-play.sh run
```

以下のように、`unreachable=0`かつ`failed=0`となっていれば実行は成功しています。

```
PLAY RECAP *********************************************************************
192.168.127.100            : ok=2    changed=1    unreachable=0    failed=0
```

ではこのサイクルの最後に、Ansibleが正しく実装されているか、Serverspecを実行し、テストが成功することを以て確認します。

```
# Shift_Bin/Spec-play.sh run
```

今度は以下の通り、テストが成功することが確認できるでしょう。

```
### start 192.168.127.100 serverspec... ###

check httpd package
  Package "httpd"
    should be installed
192.168.127.100:         OK=1    NG=0
```