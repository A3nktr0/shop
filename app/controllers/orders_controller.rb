class OrdersController < ApplicationController


    def show
        @order = Order.find(params[:id])
    end

    def new
        @order = Order.new
    end

    def create        
        @order = Order.new(order_params)
        
        if @order.valid?
            @order.total_amount = helpers.total_price(@current_cart)
            @order.cart_id = @current_cart.id
            @order.save
            session[:order_id] = @order.id
            session[:amount] = @order.total_amount
            redirect_to payments_new_path
        else
            flash[:alert] = 'Invalid order details'
            render :new
        end
    end

    private

    def order_params
        params.require(:order).permit(:first_name, :last_name, :email, :address, :phone)
    end
end
