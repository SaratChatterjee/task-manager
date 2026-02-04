    class TasksController < ApplicationController
    before_action :authenticate_user!
    before_action :set_task, only: [:show, :edit, :update, :destroy]

    def index
        @users = User.all

        if params[:q].present?
            response = Task.search(
            query: {
                multi_match: {
                query: params[:q],
                fields: ["title^2", "description"]
                }
            }
            )

            @tasks = response.records.includes(:users)
        else
            @tasks = Task.includes(:users)
        end

        if params[:status].present?
            @tasks = @tasks.where(status: params[:status])
        end

        if params[:user_id].present?
            @tasks = @tasks.joins(:task_assignments)
                        .where(task_assignments: { user_id: params[:user_id] })
        end
    end

        def show
            redirect_to edit_task_path(@task)
        end

    def new
        @task = Task.new
    end

    def edit; end

        def create
            @task = Task.new(task_params)

            if @task.save
                @task.users.each do |user|
                TaskMailer.assignment_email(user, @task).deliver_now
                end

                redirect_to tasks_path, notice: "Task created successfully"
            else
                render :new, status: :unprocessable_entity
            end
        end


        def update
            old_user_ids = @task.user_ids

            if @task.update(task_params)
                new_user_ids = @task.user_ids
                added_user_ids = new_user_ids - old_user_ids

                User.where(id: added_user_ids).each do |user|
                TaskMailer.assignment_email(user, @task).deliver_now
                end

                redirect_to tasks_path, notice: "Task updated successfully"
            else
                render :edit, status: :unprocessable_entity
            end
        end

    def destroy
        @task.destroy
        redirect_to tasks_path, notice: "Task deleted successfully"
    end

    private

    def set_task
        @task = Task.find(params[:id])
    end

    def task_params
        params.require(:task).permit(
        :title,
        :description,
        :due_date,
        :status,
        user_ids: []
        )
    end
    end
