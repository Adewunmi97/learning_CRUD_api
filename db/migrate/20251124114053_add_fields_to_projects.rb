class AddFieldsToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :budget, :decimal
    add_column :projects, :priority, :integer
  end
end
