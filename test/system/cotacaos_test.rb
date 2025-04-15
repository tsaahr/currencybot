require "application_system_test_case"

class CotacaosTest < ApplicationSystemTestCase
  setup do
    @cotacao = cotacaos(:one)
  end

  test "visiting the index" do
    visit cotacaos_url
    assert_selector "h1", text: "Cotacaos"
  end

  test "should create cotacao" do
    visit cotacaos_url
    click_on "New cotacao"

    fill_in "Data", with: @cotacao.data
    fill_in "Moeda", with: @cotacao.moeda
    fill_in "User", with: @cotacao.user_id
    fill_in "Valor", with: @cotacao.valor
    click_on "Create Cotacao"

    assert_text "Cotacao was successfully created"
    click_on "Back"
  end

  test "should update Cotacao" do
    visit cotacao_url(@cotacao)
    click_on "Edit this cotacao", match: :first

    fill_in "Data", with: @cotacao.data
    fill_in "Moeda", with: @cotacao.moeda
    fill_in "User", with: @cotacao.user_id
    fill_in "Valor", with: @cotacao.valor
    click_on "Update Cotacao"

    assert_text "Cotacao was successfully updated"
    click_on "Back"
  end

  test "should destroy Cotacao" do
    visit cotacao_url(@cotacao)
    click_on "Destroy this cotacao", match: :first

    assert_text "Cotacao was successfully destroyed"
  end
end
