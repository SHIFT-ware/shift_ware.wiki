本サイクルでは以下の機能を実装していきましょう。

* サービス`httpd`を任意の起動状態にする

## Serverspecの実装
TDDにしたがい、Serverspecロールを修正していきます。以下のテストを`Serverspec/spec/httpd/httpd_spec.rb`に追加します。

```
describe ("check httpd service") do
  describe service("httpd") do

    it { should be_installed }
  end
end
```
