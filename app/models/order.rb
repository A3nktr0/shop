class Order < ApplicationRecord
    has_many :cart
    has_many :payment

    validates :first_name, :last_name, :email, :address, :phone, presence: true

end
