class Challenge < ApplicationRecord

  scope :active, -> { where('start_date < ? AND end_date >= ?', Date.today, Date.today) }
end
