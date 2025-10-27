class TasksController < ApplicationController
  before_action :set_task, only: [:update, :destroy, :toggle]

  def index
    @tasks = Task.all.order(created_at: :desc)
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    
    respond_to do |format|
      if @task.save
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.prepend("tasks-list", partial: "tasks/task", locals: { task: @task }),
            turbo_stream.replace("task-form", partial: "tasks/form", locals: { task: Task.new }),
            turbo_stream.update("tasks-count", html: "#{Task.count} tasks")
          ]
        end
        format.html { redirect_to tasks_path, notice: 'Task was successfully created.' }
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("task-form", partial: "tasks/form", locals: { task: @task })
        end
        format.html { render :index, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task.update(task_params)
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("task-#{@task.id}", partial: "tasks/task", locals: { task: @task })
        end
        format.html { redirect_to tasks_path, notice: 'Task was successfully updated.' }
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("task-#{@task.id}", partial: "tasks/form", locals: { task: @task })
        end
        format.html { render :index, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task.destroy
    
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.remove("task-#{@task.id}"),
          turbo_stream.update("tasks-count", html: "#{Task.count} tasks")
        ]
      end
      format.html { redirect_to tasks_path, notice: 'Task was successfully deleted.' }
    end
  end

  def toggle
    @task.update(completed: !@task.completed)
    
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace("task-#{@task.id}", partial: "tasks/task", locals: { task: @task })
      end
      format.html { redirect_to tasks_path }
    end
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :completed)
  end
end
