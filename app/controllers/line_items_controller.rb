class LineItemsController < ApplicationController


    def create
        chosen_product = Product.find(params[:product_id])
        current_cart = @current_cart

        @line_item = LineItem.new
        @line_item.cart = current_cart
        @line_item.product = chosen_product
        @line_item.save
        flash[:notice] = "Added to your cart"
        redirect_to root_path
    end

    def destroy
        @line_item = LineItem.find(params[:id])
        @line_item.destroy
        flash[:notice] = "Removed from your cart"
        redirect_to cart_path(@current_cart)
    end

    private 

        def line_item_params
            params.require(:line_item).permit(:product_id, :cart_id)
        end

end
