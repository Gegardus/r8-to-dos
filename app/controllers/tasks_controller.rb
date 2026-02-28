class TasksController < ApplicationController
  before_action :set_task, only: %i[ show edit update destroy ]
  before_action :confirm_login
  before_action :load_task, :confirm_owner, except: [ :index, :new, :create ]

  # GET /tasks
  def index
    @tasks = current_user.tasks.all
  end

  # GET /tasks/1
  def show
  end

  # GET /tasks/new
  def new
    @task = Task.new
  end

  # GET /tasks/1/edit
  def edit
  end

  # POST /tasks
  def create
    # @task = current_user.tasks.new(task_params)
    @task = current_user.tasks.build(task_params)

    if @task.save
      redirect_to @task, notice: "Task was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /tasks/1
  def update
    if @task.update(task_params)
      redirect_to @task, notice: "Task was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /tasks/1 or /tasks/1.json
  def destroy
    @task.destroy!

    redirect_to tasks_path, notice: "Task was successfully destroyed.", status: :see_other
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_task
    @task = Task.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def task_params
    params.expect(task: [ :title, :details, :completed ])
  end

  def confirm_login
    unless current_user
      redirect_to root_path, alert: "Must log in to manage tasks."
    end
  end

  def load_task
    @task = Task.find(params[:id])
  end

  def confirm_owner
    if @task && current_user != @task.user
      redirect_to tasks_path, alert: "You do not have permission to access that task."
    end
  end
end
