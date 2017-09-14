SHIFT wareを一通り体験してみましょう。

## Get Startedのゴール

ここではSHIFT wareを利用してターゲットマシン(Linux/Windows)のOS設定を行うシナリオを取り上げます。

![GetStartedの環境](https://github.com/SHIFT-ware/shift_ware/wiki/images/GetStarted.png)

このシナリオでは同一のネットワークに接続された4台のマシンを利用します。

| マシン名        | 役割                          | 備考                         |
|:---------------|:-----------------------------|:-----------------------------|
| ツール実行PC    | Excel2YAMLツールを実行するマシン | OSはWindows7<br> Microsoft Excelを事前導入済 |
| コントロールマシン | SHIFT wareを実行するマシン      | OSはCentOS7.1<br> IPアドレスはxxx.xxx.xxx.xxx  |
| ターゲットマシン1 | OS設定を行いたいマシン           | OSはCentOS7.1<br> IPアドレスはxxx.xxx.xxx.xxx  |
| ターゲットマシン2 | OS設定を行いたいマシン           | OSはWindowsServer2012R2<br>IPアドレスはxxx.xxx.xxx.xxx |

コントロールマシンおよびターゲットマシンはOSのインストールとIPアドレスの設定を行い、コントロールマシンからターゲットマシンにアクセスできるようにしておいてください。

## コントロールマシンのセットアップ

ターミナルソフトを使ってコントロールマシンへrootユーザで接続し、![セットアップ用スクリプト](https://github.com/SHIFT-ware/shift_ware/wiki/control_setup.sh)を適当なディレクトリにコピーして実行します。

```
[root@control ~]# pwd
/root
[root@control ~]# ./control_setup.sh
```

スクリプトの実行が完了したら、必要なツール(Ansible,Serverspec等)イントールされています。
```
```

## ターゲットマシンのセットアップ

## インベントリファイルの作成と配置

## Ansible ロールの実行

## Serverspec テストコードの実行