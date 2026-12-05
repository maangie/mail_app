# アクセスしてきたブラウザの情報を、環境変数 USER_NAME のアドレスに知らせるメイラー。
class NoticeMailer < ApplicationMailer
  default from: "from@example.com"

  # ブラウザの情報を書いた確認のメールを作る。件名は "Sendmail confirm"。
  #
  # client_info:: リクエストの環境変数を 1 行ずつ "名前<TAB>値" で並べた文字列
  # 戻り値:: Mail::Message
  def sendmail_confirm(client_info)
    @client_info = client_info
    @greeting = "Hi"

    mail to: ENV["USER_NAME"]
  end
end
