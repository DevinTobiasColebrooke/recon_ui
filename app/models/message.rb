class Message < ApplicationRecord
  belongs_to :conversation
  # Uses Turbo to auto-update the view
  after_create_commit -> { broadcast_append_to conversation, target: "messages" }
  validates :role, :content, presence: true
end
