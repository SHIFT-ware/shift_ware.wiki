本サイクルでは以下の機能を実装していきましょう。

* サービス`httpd`を任意の自動起動設定にする

## Serverspecの実装
Serverspecロールを修正していきます。以下のテストを`Serverspec/spec/1-0199_httpd/httpd_spec.rb`に追加します。

```
describe ("check httpd service's autostart setting is enabled"), if: property[:httpd][:enabled] == true do
  describe service("httpd") do
    it { should be_enabled }
  end
end

describe ("check httpd service's autostart setting is disabled"), if: property[:httpd][:enabled] == false do
  describe service("httpd") do
    it { should_not be_enabled }
  end
end
```

パラメータを持つテストを実装したため、パラメータファイル`Shift_Env/properties.yml`を以下のように書き換えます。

```
192.168.127.100:
  operating_system: "Linux"
  httpd:
    state: "started"
    enabled: yes
```

では、Serverspecを実行し、テストが失敗することを確認します。

```
# Shift_Bin/Spec-play.sh run
```

さて、このままではパラメータ`httpd.enabled`が`yes`だったときのテストしか失敗を確認してません。そこで手動でターゲットのサービス`httpd`の自動起動設定をonにした後、パラメータを以下のように修正します。

```
  httpd:
    state: "started"
    enabled: no
```

そして再度Serverspecを実行し、テストが失敗することを確認します。

```
# Shift_Bin/Spec-play.sh run
```

## Ansibleの実装
Serverspecロールの修正が終わったので、Ansibleロールを修正します。`Ansible/roles/1-0199_httpd/tasks/main.yml`に以下のタスクを追加します。

```
- name: change httpd service's autostart setting
  service:
    name: httpd
    enabled: "{{ httpd.enabled }}"
  when: httpd.enabled is defined
```

Ansibleロールもパラメータを持つタスクを実装したので、パラメータファイルを修正します。ファイル`Shift_Env/host_vars/192.168.127.100.yml`の内容を以下のように修正します。

```
httpd:
  state: "started"
  enabled: no
```

では、Ansibleを実行してみましょう。

```
# Shift_Bin/Ansible-play.sh run
```

次にServerspecを実行し、テストが成功することを確認します。

```
# Shift_Bin/Spec-play.sh run
```

Serverspecロールと同様に、パラメータを変えたときも想定通りの動作をすることを確認しておきます。`Shift_Env/properties.yml`と`Shift_Env/host_vars/192.168.127.100.yml`のパラメータを共に以下のように書き換えます。

```
httpd:
  state: "started"
  enabled: yes
```

Ansibleを実行します。

```
# Shift_Bin/Ansible-play.sh run
```

Serverspecを実行し、テストが成功することを確認します。

```
# Shift_Bin/Spec-play.sh run
```