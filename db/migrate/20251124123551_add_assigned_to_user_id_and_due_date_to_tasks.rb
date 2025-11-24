class AddAssignedToUserIdAndDueDateToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :assigned_to_user_id, :integer
    add_column :tasks, :due_date, :datetime
  end
end
