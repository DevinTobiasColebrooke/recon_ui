class Conversation < ApplicationRecord
  has_many :messages, dependent: :destroy
  # Default title
  before_create -> { self.title ||= "Research #{Time.current.strftime('%m/%d %H:%M')}" }
end
