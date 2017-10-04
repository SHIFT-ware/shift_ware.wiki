以下の手順に従うことで、Serverspecロールを開発し、SHIFT wareに追加することができます。

1. ロールディレクトリ作成
2. コーディング

## ロールディレクトリ作成
以下のコマンドで`Serverspec/spec`配下に作成したいロールの名称を持つディレクトリを作成します。

```
# mkdir Serverspec/spec/<ロール名>
```

## コーディング
作成したロールディレクトリ配下に「*_spec.rb」の名称でテストコードを記載するファイルを作成します。

```
# touch Serverspec/spec/<ロール名>/test_spec.rb
```

その後、作成したファイルにServerspecの記法に則ってテストコードを実装していきます。

## コーディングにおける注意点
* テストコードを記載したファイルは、以下のように複数分割して用意することができます。この場合、テストコードが読み込まれる順はServerspec(rspec)の仕様に準拠します。
```
Serverspec/spec/<ロール名>
|-- test01_spec.rb
|-- test02_spec.rb
`-- test03_spec.rb
```

* パラメータファイル`Shift_Env/properties.yml`に記載したパラメータをテストコード内で利用したいときには、変数`property`を使って読み出すことが可能です。例として以下のように`Shift_Env/properties.yml`が用意されていたとします。ホスト`192.168.127.100`のテスト中に`sample_role`配下の`key`の値を取り出すには`property[:sample_role][:key]`とします。
```
192.168.127.100:
  operating_system: "Linux"
  sample_role:
    key: "value"  
```