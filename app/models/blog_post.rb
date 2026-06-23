class BlogPost < ApplicationRecord
  has_one_attached :image
  scope :contributors, -> { pluck(:author).uniq }
end
