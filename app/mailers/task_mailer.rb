class TaskMailer < ApplicationMailer
  default from: "no-reply@taskmanager.com"

  def assignment_email(user, task)
    @user = user
    @task = task
    mail(to: @user.email, subject: "You have been assigned a task")
  end
end