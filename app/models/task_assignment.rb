class TaskAssignment < ApplicationRecord
  belongs_to :task
  belongs_to :user

  def send_assignment_email
    TaskMailer.assignment_email(user, task).deliver_now
  end
end
