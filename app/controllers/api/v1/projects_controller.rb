module Api
  module V1
    class ProjectsController < ApplicationController
      before_action :set_project, only: [:show, :update, :destroy]

      def create
        @project = Project.new(project_params)
        if @project.save
          render json: @project, status: :created
        else
          render json: @project.errors, status: :unprocessable_entity
        end
      end

      def index
        @projects = Project.all
        render json: @projects, status: :ok
      end

      def show
        render json: @project, status: :ok
      end

      def update
        if @project.update(project_params)
          render json: @project, status: :ok
        else
          render json: @project.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @project.destroy
        head :no_content
      end

      private

      def project_params
        params.require(:project).permit(:name, :description, :status, :start_date, :end_date, :budget, :priority, tags: [], tasks_attributes: [:id, :name, :description, :status, :assigned_to_user_id, :due_date, :_destroy ])
      end

      def set_project
        @project = Project.find(params[:id])
      end
    end
  end
end
