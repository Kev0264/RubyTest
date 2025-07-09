class ProductsController < ApplicationController
  def index
    @products = Product.all
  end

  def show
    @product = Product.find(params[:id])
    if @product.nil?
      render action: :index
    end
  end

  def create
    @product = Product.new(params[:product])
    if @product.save
      redirect_to @product
    else
      render :new
    end
  end

  def edit
    
  end

  def update
    $product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to(@product)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    
  end
end
