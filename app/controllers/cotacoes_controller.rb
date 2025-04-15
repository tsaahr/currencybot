class CotacoesController < ApplicationController
  def index
    @cotacoes = AwesomeApiService.pegar_cotacoes
    @chart_data = []
  end
end
