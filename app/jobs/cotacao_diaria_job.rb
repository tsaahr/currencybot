require "pry"
require_relative "../services/awesome_api_service"
require_relative "../services/send_whatsapp"


class CotacaoDiariaJob < ApplicationJob
  sidekiq_options lock: :until_executed, queue: :default

  def perform
    puts "Executando job CotacaoDiariaJob..."
    User.find_each do |user|
      cotacoes = AwesomeApiService.pegar_cotacoes

      mensagem = "Olá! Aqui estão as cotações de hoje (#{Date.today.strftime("%d/%m/%Y")}):\n\n"

      cotacoes.each do |moeda, valor|
        Cotacao.create!(
          moeda: moeda,
          valor: valor,
          data: Date.today,
          user: user
        )
        mensagem += "#{moeda}: R$ #{'%.2f' % valor}\n"
      end

      SendMessage.sendar(mensagem)
    end
  end
end
