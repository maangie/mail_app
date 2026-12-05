# 「Send」ボタンで、アクセスしてきたブラウザの情報をメールで送るコントローラ。
class MailsController < ApplicationController
  # メールに書くリクエストの環境変数の名前。
  CLIENT_INFO = %w[
    SERVER_NAME PATH_INFO REMOTE_HOST HTTP_ACCEPT_ENCODING HTTP_USER_AGENT SERVER_PROTOCOL
    HTTP_CACHE_CONTROL HTTP_ACCEPT_LANGUAGE HTTP_HOST REMOTE_ADDR SERVER_SOFTWARE HTTP_KEEP_ALIVE
    HTTP_REFERER HTTP_ACCEPT_CHARSET REQUEST_URI SERVER_PORT GATEWAY_INTERFACE QUERY_STRING
    REMOTE_USER HTTP_ACCEPT REQUEST_METHOD HTTP_CONNECTION
  ].freeze

  # GET /
  # 「Send」ボタンを表示する。
  #
  # 戻り値:: なし
  def index
  end

  # POST /mails/transmit
  # ブラウザの情報をメールで送り、トップに戻る。
  # 宛先 (環境変数 USER_NAME) が無ければ送らずにその旨を表示する。
  #
  # 戻り値:: なし
  def transmit
    if ENV["USER_NAME"].blank?
      flash[:error] = "USER_NAME is not set"
    else
      NoticeMailer.sendmail_confirm(client_info).deliver_now
      flash[:success] = "sent"
    end
    redirect_to root_path
  end

  private

  # リクエストの環境変数を 1 行ずつ "名前<TAB>値" で並べる。
  #
  # 戻り値:: 文字列
  def client_info
    CLIENT_INFO.map { |name| "#{name}\t#{request.env[name]}\n" }.join
  end
end
