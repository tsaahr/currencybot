require "rubygems"
require "twilio-ruby"
require "dotenv/load"
require_relative "../../config/environment"



class SendMessage
  def self.sendar(texto)
    user = User.find_by(email: "lithierry@hotmail.com")
    whatsapp = user.numero_whatsapp

    account_sid = ENV["TWILIO_ACCOUNT_SID"]
    auth_token = ENV["TWILIO_AUTH_TOKEN"]
    client = Twilio::REST::Client.new(account_sid, auth_token)

    message = client.messages.create(
      from: "whatsapp:+14155238886",
      to: "whatsapp:#{whatsapp}",
      body: texto
    )

    puts "✅ Mensagem enviada! SID: #{message.sid}"
  end
end
