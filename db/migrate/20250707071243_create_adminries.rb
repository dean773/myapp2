class CreateAdminries < ActiveRecord::Migration[8.0]
  def change
    create_table :adminries do |t|
      t.string :name
      t.text :description

      t.timestamps
    end
  end
end
