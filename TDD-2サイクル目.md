本サイクルでは以下の機能を実装していきましょう。

* サービス`httpd`を任意の起動状態にする

## Serverspecの実装
TDDにしたがい、Serverspecロールを修正していきます。以下のテストを`Serverspec/spec/httpd/httpd_spec.rb`に追加します。

```
describe ("check httpd service state is started"), if: property[:httpd][:state] == "started" do
  describe service("httpd") do
    it { should be_running }
  end
end

describe ("check httpd service state is started"), if: property[:httpd][:state] == "stopped" do
  describe service("httpd") do
    it { should_not be_running }
  end
end
```

今度はパラメータを持つテストを実装したため、パラメータファイル`Shift_Env/properties.yml`を以下のように書き換えます。

```
192.168.127.100:
  operating_system: "Linux"
  httpd:
    state: "started"
```

では、Serverspecを実行してみます。