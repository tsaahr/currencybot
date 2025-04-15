class AddNumeroWhatsappToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :numero_whatsapp, :string
  end
end
