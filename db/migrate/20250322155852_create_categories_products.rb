class CreateCategoriesProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :categories_products, id: false do |t|
      t.references :category, foreign_key: true
      t.references :product, foreign_key: true
      t.timestamps
    end
  end
end