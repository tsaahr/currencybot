require "net/http"
require "json"
require "pry"

class AwesomeApiService
  URL = "https://economia.awesomeapi.com.br/json/last/USD-BRL,EUR-BRL,BTC-BRL"

  def self.pegar_cotacoes
    uri = URI(URL)
    response = Net::HTTP.get(uri)
    data = JSON.parse(response)

    return {} unless data["USDBRL"] && data["EURBRL"] && data["BTCBRL"]

    {
      usd: data["USDBRL"]["bid"],
      eur: data["EURBRL"]["bid"],
      btc: data["BTCBRL"]["bid"]
    }
  end
end
