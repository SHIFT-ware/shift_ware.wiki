SHIFT wareを一通り体験してみましょう。

## Get Startedのゴール

ここではSHIFT wareを利用してターゲットマシン(Linux/Windows)のOS設定を行うシナリオを取り上げます。

![GetStartedの環境](https://github.com/SHIFT-ware/shift_ware/wiki/images/GetStarted.png)

このシナリオでは同一のネットワークに接続された4台のマシンを利用します。

| マシン名        | 役割                          | 備考                         |
|:---------------|:-----------------------------|:-----------------------------|
| ツール実行PC    | Excel2YAMLツールを実行するマシン | OSはWindows7<br> Microsoft Excelを事前導入済 |
| コントロールマシン | SHIFT wareを実行するマシン      | OSはCentOS7.1<br> IPアドレスは192.168.151.10  |
| ターゲットマシン1 | OS設定を行いたいマシン           | OSはCentOS7.1<br> IPアドレスは192.168.151.11  |
| ターゲットマシン2 | OS設定を行いたいマシン           | OSはWindowsServer2012R2<br>IPアドレスは192.168.151.12 |

コントロールマシンおよびターゲットマシンはOSのインストールとIPアドレスの設定を行い、コントロールマシンからターゲットマシンにアクセスできるようにしておいてください。

## コントロールマシンのセットアップ

ターミナルソフトを使ってコントロールマシンへrootユーザで接続し、![セットアップ用スクリプト](https://github.com/SHIFT-ware/shift_ware/wiki/control_setup.sh)を適当なディレクトリ(ここでは/root)にコピーして実行します。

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
コントロールマシンに SHIFT ware ダウンロードしましょう。
```
[root@control ~]# git clone https://github.com/SHIFT-ware/shift_ware.git
```

## ターゲットマシン1のセットアップ

## ターゲットマシン2のセットアップ

リモートデスクトップを使ってターゲットマシン2にAdministratorユーザでログインし、コントロールマシンにダウンロードしたSHIFT wareから以下のフォルダをコピーします。
```
/root/shift_ware/Ansible/tools/2-9901_PreDev/PSscripts
```
ターゲットマシン2で、コピーしたPowerShellのスクリプトを実行します。
```
PS C:\Users\Administrator\Desktop\PSscripts> .\ConfigureRemotingForAnsible.ps1

wxf                 : http://schemas.xmlsoap.org/ws/2004/09/transfer
a                   : http://schemas.xmlsoap.org/ws/2004/08/addressing
w                   : http://schemas.dmtf.org/wbem/wsman/1/wsman.xsd
lang                : ja-JP
Address             : http://schemas.xmlsoap.org/ws/2004/08/addressing/role/anonymous
ReferenceParameters : ReferenceParameters

OK
```
コントロールマシンにログインし、以下のディレクトリに移動します。
```
[root@control ~]# cd shift_ware/Shift_Env/tools/
```
PreDevツールの設定ファイルを作成します。ここではあらかじめ用意されているサンプルファイルを編集します。
```
[root@control tools]# cp 2-9901_PreDev.inventory.sample 2-9901_PreDev.inventory
[root@control tools]# vi 2-9901_PreDev.inventory
```
編集後の設定ファイルは以下の様になります。
```
[targethost]
192.168.151.12  ansible_user=Administrator  ansible_ssh_pass=(Administratorユーザのパスワード)

[targethost:vars]
ansible_ssh_port = 5986
ansible_connection = winrm

#全台共通の場合はここに記載
#ansible_ssh_pass=password
```
PreDevツールを実行します。
```
[root@control shift_ware]# cd ~/shift_ware
[root@control shift_ware]# Shift_Bin/tools/2-9901_PreDev.sh run
2-9901_PreDev.sh run is doing...
-----------------------------------------------------
2017/09/15 13:56:20  [ 2-9901_PreDev run ] start

PLAY [2-9901_PreDev] ***********************************************************

TASK [setup] *******************************************************************
ok: [192.168.151.12]

TASK [include] *****************************************************************
included: /root/shift_ware/Ansible/tools/2-9901_PreDev/2-9901-01_CreateTmp.yml for 192.168.151.12

TASK [2-9901-01_CreateTmp] *****************************************************
changed: [192.168.151.12]

TASK [include] *****************************************************************
included: /root/shift_ware/Ansible/tools/2-9901_PreDev/2-9901-02_SendFiles.yml for 192.168.151.12

TASK [2-9901-02_SendFiles] *****************************************************
changed: [192.168.151.12] => (item=Windows8-RT-KB2842230-x64.msu)
changed: [192.168.151.12] => (item=nvspbind.exe)

TASK [include] *****************************************************************
skipping: [192.168.151.12]

PLAY RECAP *********************************************************************
192.168.151.12             : ok=5    changed=2    unreachable=0    failed=0

2017/09/15 13:56:31  [ 2-9901_PreDev run ] end
-----------------------------------------------------
```

## インベントリファイルの作成と配置

## Ansible ロールの実行

## Serverspec テストコードの実行