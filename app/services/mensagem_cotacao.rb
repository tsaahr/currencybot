require "rubygems"
require "twilio-ruby"
require "dotenv/load"
require_relative "../../config/environment"
require "pry"
require_relative "./awesome_api_service.rb"
require_relative "./send_whatsapp"

class MensagemCotacao
  def self.gerar_mensagem
    cotacoes = AwesomeApiService.pegar_cotacoes

    <<~MSG
      💰 *Cotação Atual das Moedas*
      🇺🇸 Dólar: R$ #{cotacoes[:usd]}
      🇪🇺 Euro: R$ #{cotacoes[:eur]}
      ₿ Bitcoin: R$ #{cotacoes[:btc]}
    MSG
  end

  def self.enviar
    mensagem = gerar_mensagem
    SendMessage.sendar(mensagem)
  end
end
