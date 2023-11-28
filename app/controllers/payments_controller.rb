class PaymentsController < ApplicationController
  include OrdersHelper
  
  def new
    @client_token = Braintree::ClientToken.generate
  end

  def create
    
    # session[:amount] = nil
    result = Braintree::Transaction.sale(
      amount: session[:amount] ,
      payment_method_nonce: params[:payment_method_nonce]
    )

    if result.success?
      # Transaction successful
      @current_cart.destroy
      session[:cart_id] = nil
      redirect_to root_path, notice: "Payment successful!\nYour order was successfully created. Thank you for your purchase!"
    else
      # Transaction failed
      helpers.destroy_order(session[:order_id])
      redirect_to root_path, alert: 'Payment failed!'
    end
  end
end