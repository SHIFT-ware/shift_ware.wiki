最後にExcel2YAMLに今回作成したロール部分を追加していきます。今回は以下のパラメータを持つロールを作成しました。このパラメータを出力可能になるようExcel2YAMLを機能拡張していきます。

```
httpd:
  state:
  enabled:
  listen_port:
```

## パラメータシートの編集
まず、Excel2YAMLを開いたら、シート「RedHat71」の末尾に4行エントリを追加します。
![](images/sample_create_Excel2YAML_01.png)

次に下図の「+」ボタンをクリックして非表示セルを展開します。
![](images/sample_create_Excel2YAML_02.png)

追加した行の列「変数名」に今回作成したロールのパラメータを以下のように記載します。このとき、末尾のコロン(:)は入力しないようにします。
![](images/sample_create_Excel2YAML_03.png)

その他の列は以下のように入力します。

|変数名|型|複数入力可(Ansible)|複数入力可(Serverspec)|入力必須(Ansible)|入力必須(Serverspec)|入力可(Ansible)|入力可(Serverspec)|対応Role|
|---|---|---|---|---|---|---|---|---|
|httpd|Object|FALSE|FALSE|FALSE|FALSE|FALSE|FALSE|1-0199_httpd|
|state|String|FALSE|FALSE|FALSE|FALSE|TRUE|TRUE|1-0199_httpd|
|enabled|Boolean|FALSE|FALSE|FALSE|FALSE|TRUE|TRUE|1-0199_httpd|
|listen_port|Integer|FALSE|FALSE|FALSE|FALSE|TRUE|TRUE|1-0199_httpd|

下図の「-」ボタンをクリックしてセルを非表示にします。
![](images/sample_create_Excel2YAML_04.png)

最後に列「設定項目」に各行にどんなパラメータを記載したらよいかわかりやすいよう、以下のように説明を記入します。
![](images/sample_create_Excel2YAML_05.png)

## インベントリシートの編集
インベントリシート「Inventory」を表示します。その後下図のように末尾にロール「1-0199_httpd」を追加します。
![](images/sample_create_Excel2YAML_06.png)
