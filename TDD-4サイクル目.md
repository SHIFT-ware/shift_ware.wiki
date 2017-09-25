本サイクルでは以下の機能を実装していきましょう。

* サービス`httpd`のListenポートをTCPの任意の番号にする

## Serverspecの実装
Serverspecロールを修正していきます。以下のテストを`Serverspec/spec/1-0199_httpd/httpd_spec.rb`に追加します。

```
describe ("check httpd service's port is listened"), if: property[:httpd][:listen_port] != nil do
  describe port(property[:httpd][:listen_port]) do
    it { should be_listening }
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
    listen_port: 8080
```

では、Serverspecを実行し、テストが失敗することを確認します。

```
# Shift_Bin/Spec-play.sh run
```

さて、このままではパラメータ`httpd.listen_port`が`8080`だったときのテストしか失敗を確認してません。そこでパラメータを以下のように修正します。

```
  httpd:
    state: "started"
    enabled: yes
    listen_port: 10080
```

そして再度Serverspecを実行し、テストが失敗することを確認します。

```
# Shift_Bin/Spec-play.sh run
```

## Ansibleの実装
Serverspecロールの修正が終わったので、Ansibleロールを修正します。`Ansible/roles/1-0199_httpd/tasks/main.yml`に以下のタスクを追加します。

```
- name: change httpd service's listen port
  lineinfile:
    dest: /etc/httpd/conf/httpd.conf
    regexp: "#?Listen .*"
    line: "Listen {{ httpd.listen_port }}"
  notify: restart httpd
  when: httpd.listen_port is defined
```

handlerを呼ぶようにタスクを記載したので、該当handlerも実装していきます。まずファイル`Ansible/roles/1-0199_httpd/handlers/main.yml`を作成します。

```
# mkdir Ansible/roles/1-0199_httpd/handlers
# touch Ansible/roles/1-0199_httpd/handlers/main.yml
```

次にこのファイルに以下を記載します。

```
---
- name: restart httpd
  service:
    name: httpd
    state: restarted
```

さて、Ansibleロールもパラメータを持つタスクを実装したので、パラメータファイルを修正します。ファイル`Shift_Env/host_vars/192.168.127.100.yml`の内容を以下のように修正します。

```
httpd:
  state: "started"
  enabled: no
  listen_port: 10080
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
  listen_port: 8080
```

Ansibleを実行します。

```
# Shift_Bin/Ansible-play.sh run
```

Serverspecを実行し、テストが成功することを確認します。

```
# Shift_Bin/Spec-play.sh run
```