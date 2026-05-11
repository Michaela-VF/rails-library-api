class Book < ApplicationRecord
  validates :title, presence: true
  validates :author, presence: true
  validates :date_of_publication, presence: true,
            comparison: { less_than: Date.today }
end
