class CotacaoAtualizacaoJob < ApplicationJob
  queue_as :default

  def perform
    cotacoes = ExchangerateService.pegar_cotacoes
    cotacoes.each do |moeda, valor|
      Cotacao.create!(
        moeda: moeda,
        valor: valor,
        data: Time.zone.now,
        user: nil # ou um user padrão se quiser associar
      )
    end
  end
end
