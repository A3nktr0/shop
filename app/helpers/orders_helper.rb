module OrdersHelper
    def destroy_order(order_id)
        @order = Order.find(order_id)
        @order.destroy
    end
end
