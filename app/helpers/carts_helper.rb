module CartsHelper
    def total_price(current_cart)
        @current_cart.products.sum(:price)
    end
end
