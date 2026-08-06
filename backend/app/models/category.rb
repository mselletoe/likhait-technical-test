class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  before_validation { self.name = name.strip if name.present? }

  validates :name, presence: true,
                    uniqueness: { case_sensitive: false },
                    length: { maximum: 100 }
end