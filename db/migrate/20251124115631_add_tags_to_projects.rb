class AddTagsToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :tags, :text, array: true, default: []
  end
end
