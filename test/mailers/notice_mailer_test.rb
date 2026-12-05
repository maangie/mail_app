require "test_helper"

# NoticeMailer のテスト。元の spec/mailers/notice_mailer_spec.rb を minitest に移したもの。
class NoticeMailerTest < ActionMailer::TestCase
  setup do
    @original_user_name = ENV["USER_NAME"]
    ENV["USER_NAME"] = "to@example.org"
  end

  teardown do
    ENV["USER_NAME"] = @original_user_name
  end

  # 件名・宛先・差出人が正しいことを確かめる。宛先は環境変数 USER_NAME。
  #
  # 戻り値:: なし
  test "ヘッダが正しい" do
    mail = NoticeMailer.sendmail_confirm("SERVER_NAME\tlocalhost\n")

    assert_equal "Sendmail confirm", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
  end

  # HTML とテキストの両方の本文に、あいさつとブラウザの情報が入ることを確かめる。
  #
  # 戻り値:: なし
  test "本文にあいさつとブラウザの情報が入る" do
    mail = NoticeMailer.sendmail_confirm("SERVER_NAME\tlocalhost\nREQUEST_METHOD\tPOST\n")

    [ mail.html_part, mail.text_part ].each do |part|
      body = part.body.decoded
      assert_match "Hi", body
      assert_match "SERVER_NAME\tlocalhost", body
      assert_match "REQUEST_METHOD\tPOST", body
    end
  end
end
