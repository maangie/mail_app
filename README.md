# README

最初に依存関係をインストールします。
```shell-session
% bin/setup --skip-server
```

以下のように `rails_server_development.sh` を作成・編集して下さい。
```shell-session
% cp rails_server_development.sh.template rails_server_development.sh
% vi rails_server_development.sh
```

メイルアドレスとパスワードを設定して、同スクリプトを実行するとアプリケーションが立ち上がります。
[Send]ボタンをクリックすると、設定したメイルアドレスにメイルが送信されます。

Gmail で送る場合、パスワードには Google アカウントの「アプリパスワード」を使います。

## テスト
```shell-session
% bin/rails test
```
