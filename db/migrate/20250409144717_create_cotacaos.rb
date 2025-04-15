class CreateCotacaos < ActiveRecord::Migration[8.0]
  def change
    create_table :cotacaos do |t|
      t.string :moeda
      t.float :valor
      t.date :data
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
