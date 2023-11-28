module ProductsHelper
  def product_author(product)
    product.user.name
  end

  def is_author(product)
    if current_user
      product.user.name == current_user.name
    end
  end
end
