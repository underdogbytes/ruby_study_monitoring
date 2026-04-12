class CreateStudySessions < ActiveRecord::Migration[8.1]
  def change
    create_table :study_sessions do |t|
      t.string :subject
      t.integer :minutes
      t.date :date

      t.timestamps
    end
  end
end
