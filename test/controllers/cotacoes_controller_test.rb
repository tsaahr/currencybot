require "test_helper"

class CotacoesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get cotacoes_index_url
    assert_response :success
  end
end
