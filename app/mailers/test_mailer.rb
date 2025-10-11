class TestMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.test_mailer.welcome.subject
  #
  def welcome
    @greeting = "Hi"

    mail to: "to@example.org", subject: "Welcome to Bug Hopper!"
  end
end
