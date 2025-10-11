class TestController < ApplicationController
  skip_before_action :authenticate_user!, only: [:send_email]

  def send_email
    TestMailer.welcome.deliver_now
    redirect_to "/letter_opener", notice: "Test email sent! Check /letter_opener to view it."
  end
end
