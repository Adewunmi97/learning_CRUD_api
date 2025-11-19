class projectsController < ApplicationController::API
  before_action :set_project, only: [:show, :update, :destroy]
  def create
    @project = Project.new(project_params)
    if @project.save?
      render json: @project, status: :created, location: project_url(@project)
    else
      render json:@project.errors, status: :unprocessible_entity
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
      render json: @project.errors, status: :unprocessible_entity
    end
  end

  def destroy
    @project.destroy

    head :no_content
  end

  private
  def project_params
    params.require(:project).permit(:name, :description)
  end

  def set_project
    @project = Project.find(params[:id])
  end
end