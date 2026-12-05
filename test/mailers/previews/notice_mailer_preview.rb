# Preview all emails at http://localhost:3000/rails/mailers/notice_mailer
class NoticeMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/notice_mailer/sendmail_confirm
  #
  # 戻り値:: Mail::Message
  def sendmail_confirm
    NoticeMailer.sendmail_confirm("SERVER_NAME\tlocalhost\nREQUEST_METHOD\tPOST\n")
  end
end
