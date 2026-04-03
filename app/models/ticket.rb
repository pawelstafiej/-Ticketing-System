class Ticket < ApplicationRecord
  enum status: { open: "open", in_progress: "in_progress", closed: "closed" }
  enum priority: { low: 0, medium: 1, high: 2 }

  validates :title, presence: true
end
