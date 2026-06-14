class Post < ApplicationRecord
  belongs_to :user
  belongs_to :creator, class_name: "User"
  has_many :edits, dependent: :destroy
  has_many :editors, through: :edits, source: :editor
end
