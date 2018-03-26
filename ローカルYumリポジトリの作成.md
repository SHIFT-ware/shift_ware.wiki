エンタープライズにおいてはインターネットと通信できないクローズドな環境も多いことでしょう。SHIFT wareではそのような環境でもRPMパッケージをターゲットにインストールすることができるよう、簡易的なYumリポジトリを作成するツールを用意しています。本項では簡易的なYumリポジトリの作成方法とrepoファイルのターゲットへの配布方法について説明します。

## Yumリポジトリの作成方法

簡易的なYumリポジトリの作成はツール「1-9908_RepoUp」にて行うことができます。本ツールを実行することで以下を行うことができます。

* ターゲットにYumリポジトリを作成
* HTTPプロトコルに対応したYumリポジトリサーバの起動

具体的な実行方法はツールの[[README | https://github.com/SHIFT-ware/shift_ware/tree/develop/Ansible/tools/1-9908_RepoUp]]をご覧ください。

## repoファイルの配布方法

ツール「1-9908_RepoUp」にて作成したYumリポジトリに接続するためには、ツール「1-9910_RepofilePut」を用いて接続設定をターゲットに実施する必要があります。本ツールを実行することで以下を行うことができます。

* ターゲットにrepoファイルの配布
* 既存repoファイルの別ディレクトリへの退避

具体的な実行方法はツールの[[README | https://github.com/SHIFT-ware/shift_ware/tree/develop/Ansible/tools/1-9910_RepofilePut]]をご覧ください。

## repoファイルの削除方法

RPMパッケージのインストールが終了し、元のrepoファイルを復元したいときはツール「1-9911_RepofileRemove」を実行します。本ツールを実行することで以下を行うことができます。

* ツール「1-9910_RepofilePut」で配布したrepoファイルの削除
* 別ディレクトリに退避したrepoファイルの復元

具体的な実行方法はツールの[[README | https://github.com/SHIFT-ware/shift_ware/tree/develop/Ansible/tools/1-9911_RepofileRemove]]をご覧ください。

## Yumリポジトリの削除方法

ツール「1-9908_RepoUp」で作成したYumリポジトリはツール「1-9909_RepoDestroy」を利用して削除することができます。本ツールを実行することで以下を行うことができます。

* ターゲットのYumリポジトリサーバを停止
* ターゲットのYumリポジトリを削除

具体的な実行方法はツールの[[README | https://github.com/SHIFT-ware/shift_ware/tree/develop/Ansible/tools/1-9909_RepoDestroy]]をご覧ください。
