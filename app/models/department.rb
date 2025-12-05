class Department < ApplicationRecord
    has_many :purchase_requests

    validates :name, presence: true
end
