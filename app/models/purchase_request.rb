class PurchaseRequest < ApplicationRecord
  belongs_to :department, optional: true
  belongs_to :currency, optional: true

  validates :title, presence: true
  validates :requester_name, presence: true
  validates :amount, numericality: { greater_than: 0 }

  enum :status, {
    draft:     "DRAFT",
    submitted: "SUBMITTED",
    approved:  "APPROVED",
    rejected:  "REJECTED"
  }

  validates :status, presence: true
end