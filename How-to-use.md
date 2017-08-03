* [[SHIFT ware 適用の概観|Overview SHIFT ware]]
# 利用要件
SHIFT wareの利用に推奨するバージョンを下記に示します。これは2016年10月時点の安定版かつSHIFT wareの動作確認が取れた中での最新版を選定しています。下記バージョンと異なっても動作する可能性はありますが、SHIFT wareの開発および動作確認は下記のバージョンで行っていますので、可能な限りあわせることを推奨します。
## コントロールマシン
### OS
| ディストリビューション         | バージョン    | 備考          |
|:-------------------------|------------:|:-------------|
| Red Hat Enterprise Linux | 6.7 or 7.x  | **★バージョンの対応範囲は？★** |
| CentOS                   | 6.7 or 7.x  | **★バージョンの対応範囲は？★** |
### ソフトウェア
| ソフトウェア  | バージョン    | 備考          |
|:-----------|------------:|:-------------|
| Python     | 2.6.6       |              |
| ansible    | 2.0.0.1     |              |
| paramiko   | 2.0.2       |              |
| pywinrm    | 0.1.1       | 安定版が存在しないためβ版を利用。<br>0.2.0以降は一部機能の仕様が変わるため、<br>SHIFT wareではエラーとなります。          | 
| Jinja2     | 2.8         |              |
| PyYAML     | 3.12        |              |
| setuptools | 28.6.1      |              |
| pycrypto   | 2.6.1       |              |
| Ruby       | 2.3.0p0     |              |
| serverspec | 2.37.0      |              |
| activesupport | 5.0.0.1  |              |
| winrm      | 1.8.0       | 2.0以降は一部機能の仕様が変わるため、<br>SHIFT wareではエラーとなります。 |
| httpclient | 2.8.2.4     |              |
## ターゲットマシン
### OS
### ソフトウェア
* [[利用時の注意事項|Notes]]
* [[SHIFT ware のインストール|Install]]
  * コントロールマシンの導入
  * SHIFTware のインストール
  * Excel2YAML の入手
* [[SHIFT ware のディレクトリ構造|Directory]]
  * Ansible
  * Serverspec
  * Shift_Bin
  * Shift_Env
  * Shift_Log
  * Shift_Tmp
* [[SHIFT ware の実行方法|Execute]]
  * PreDev Tool
  * Excel2YAML
  * Ansible Role
  * Serverspec Role
  * PostDev Tool
  * その他の Tool
  * SHIFT ware の出力ログについて