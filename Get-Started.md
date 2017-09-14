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

スクリプトの実行が完了したら、必要なツール(Ansible,Serverspec等)がイントールされていることを確認しましょう。
```
[root@control ~]# ansible --version
ansible 2.0.0.1 (v2.0.0.1-1 a50d1ea756) last updated 2017/09/14 11:06:46 (GMT +900)
  lib/ansible/modules/core: (detached HEAD b895ac0425) last updated 2017/09/14 11:06:51 (GMT +900)
  lib/ansible/modules/extras: (detached HEAD 3b12cc7e54) last updated 2017/09/14 11:06:56 (GMT +900)
  config file =
  configured module search path = Default w/o overrides
[root@control ~]# gem list | grep serverspec
serverspec (2.37.0)
```

## ターゲットマシンのセットアップ

## インベントリファイルの作成と配置

## Ansible ロールの実行

## Serverspec テストコードの実行