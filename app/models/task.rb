class Task < ApplicationRecord
  include Elasticsearch::Model
  include Elasticsearch::Model::Callbacks

  has_many :task_assignments, dependent: :destroy
  has_many :users, through: :task_assignments

  enum :status, { pending: 0, in_progress: 1, completed: 2 }

  validates :title, presence: true
  def as_indexed_json(options = {})
    {
      title: title,
      description: description,
      status: status
    }
  end
end
