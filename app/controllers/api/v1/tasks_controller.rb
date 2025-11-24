module Api
  module V1
    class TasksController < ApplicationController
      before_action :set_task, only: [:show, :update, :destroy]
    
      def index 
        @tasks = Task.all
        render json: @tasks, status: :ok
      end
    
      def create
        @task = Task.new(task_params)
        if @task.save
          render json: @task, status: :created, location: task_url(@task)
        else
          render json: @task.errors, status: :unprocessible_entity
        end
      end
    
      def show
        render json: @task, status: :ok
      end
    
      def update
        if @task.update(task_params)
          render json: @task, status: :ok
        else
          render json: @task.errors, status: :unprocessible_entity
        end
      end
    
      def destroy
        @task.destroy
        head :no_content
      end
    
      private
    
      def set_task
        @task = Task.find(params[:id]) 
      end
    
      def task_params
        params.require(:task).permit(:name, :description, :status, :project_id, :assigned_to_user_id, :due_date)
      end
    end
    
  end
end