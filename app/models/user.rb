class User < ApplicationRecord
    has_secure_password

    has_many :task_assignments
    has_many :tasks, through: :task_assignments

    validates :name, presence: true
    validates :email, presence: true, uniqueness: true
end
