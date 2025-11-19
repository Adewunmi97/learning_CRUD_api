Exercises and Practice Activities
To solidify your understanding of crafting API controllers for CRUD operations, try the following exercises:

Extend the Project Management API with a Task Resource:

Goal: Create a new resource, Task, that belongs to a Project.
Steps:
Generate a new Rails model for Task with attributes like name (string), description (text), status (string, e.g., 'pending', 'in_progress', 'completed'), and project_id (integer). Remember to add belongs_to :project in the Task model and has_many :tasks in the Project model.
Migrate your database to create the tasks table.
Add resources :tasks to your config/routes.rb.
Generate a new controller, TasksController.
Implement all five standard RESTful actions (index, show, create, update, destroy) in TasksController for the Task resource.
Include before_action :set_task and a private task_params method (similar to project_params).
Test your API using a tool like curl or Postman to create, retrieve, update, and delete tasks. Pay attention to the HTTP status codes.
Enhance ProjectsController with a Filtered index Action:

Goal: Allow clients to filter projects based on a specific criterion.
Steps:
In your ProjectsController#index action, modify the query to accept an optional status parameter. For example, a request to /projects?status=active should only return projects marked as 'active'. (You'll need to add a status column to your Project model first, if it doesn't exist).
If the status parameter is not provided, the index action should return all projects, as it currently does.
Consider how you would handle invalid status values (e.g., return all projects, or return an error). For this exercise, you can simply ignore invalid statuses and return all projects.