class TasksController < ApplicationController
  def index
    @tasks = Task.order(:id)
    @done = @tasks.count(&:done)
    @open = @tasks.size - @done
  end

  def create
    Task.create(title: params[:title].to_s.strip)
    redirect_to root_path
  end

  def toggle
    task = Task.find(params[:id])
    task.update!(done: !task.done)
    redirect_to root_path
  end

  def destroy
    Task.find(params[:id]).destroy
    redirect_to root_path
  end
end
