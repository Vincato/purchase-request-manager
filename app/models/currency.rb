class Currency < ApplicationRecord
    has_many :purchase_requests

    validates :code, presence: true
end
