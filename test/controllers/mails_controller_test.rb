require "test_helper"

# MailsController のテスト。元の spec/controllers と spec/requests の内容を minitest に移したもの。
class MailsControllerTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper

  setup do
    @original_user_name = ENV["USER_NAME"]
    ENV["USER_NAME"] = "to@example.org"
  end

  teardown do
    ENV["USER_NAME"] = @original_user_name
  end

  # トップに「Send」ボタンが表示されることを確かめる。
  #
  # 戻り値:: なし
  test "トップに Send ボタンを表示する" do
    get root_url

    assert_response :success
    assert_select "title", "Mail App"
    assert_select "form[action=?][method=post] button", mails_transmit_path, text: "Send"
  end

  # 送信すると、ブラウザの情報を書いたメールを 1 通送り、トップに戻って「sent」と表示することを確かめる。
  #
  # 戻り値:: なし
  test "送信するとメールを送ってトップに戻る" do
    assert_emails 1 do
      post mails_transmit_url, headers: { "User-Agent" => "TestBrowser/1.0" }
    end

    assert_redirected_to root_url
    body = ActionMailer::Base.deliveries.last.text_part.body.decoded
    assert_match "REQUEST_METHOD\tPOST", body
    assert_match "HTTP_USER_AGENT\tTestBrowser/1.0", body

    follow_redirect!
    assert_select ".alert-success", "sent"
  end

  # 宛先 (USER_NAME) が無ければ、送らずにその旨を表示することを確かめる。
  #
  # 戻り値:: なし
  test "宛先が無ければ送らずにその旨を表示する" do
    ENV["USER_NAME"] = nil

    assert_no_emails do
      post mails_transmit_url
    end

    assert_redirected_to root_url
    follow_redirect!
    assert_select ".alert-error", "USER_NAME is not set"
  end

  # GET では送信しないことを確かめる (リンクの先読みで送られないように)。
  #
  # 戻り値:: なし
  test "GET では送信しない" do
    assert_no_emails do
      get "/mails/transmit"
    end

    assert_response :not_found
  end
end
