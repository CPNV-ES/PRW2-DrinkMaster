class CartsController < ApplicationController
  before_action :set_cart
  allow_unauthenticated_access except: [:toggle, :merge]

  def show
    @has_two_carts = authenticated? && cookies.signed[:guest_cart_id]
    @show_guest_cart = session[:show_guest_cart]
  end

  def toggle
    session[:show_guest_cart] = !session[:show_guest_cart]
    redirect_to action: :show
  end

  def merge
    own_cart = Current.user.cart
    guest_cart = Cart.find_by(id: cookies.signed[:guest_cart_id], user_id: nil)

    guest_cart.cart_items.each do |guest_cart_item|
      own_cart_item = own_cart.cart_items.find_or_create_by(drink_id: guest_cart_item.drink_id)
      own_cart_item.update!(quantity: own_cart_item.quantity + guest_cart_item.quantity)
    end
    guest_cart.destroy
    cookies.delete(:guest_cart_id)

    redirect_to action: :show
  end

  def add
    @cart.cart_items.find_or_create_by(drink_id: params[:drink_id]).increment!(:quantity)
  end

  def update
    @cart.cart_items.find_or_create_by(drink_id: params[:drink_id]).update!(quantity: params[:quantity])
    redirect_to action: :show
  end

  def remove
    @cart.cart_items.find_by(drink_id: params[:drink_id])&.destroy
    redirect_to action: :show
  end

  def destroy
    @cart.cart_items.destroy_all
    redirect_to action: :show
  end

  private
    def set_cart
      @cart = case
      when authenticated? && cookies.signed[:guest_cart_id]
        session[:show_guest_cart] ? Cart.find_by(id: cookies.signed[:guest_cart_id], user_id: nil) : Current.user.cart
      when authenticated?
        Current.user.cart
      when cookies.signed[:guest_cart_id]
        Cart.find_by(id: cookies.signed[:guest_cart_id], user_id: nil)
      else
        Cart.create!(user_id: nil).tap do |cart|
          cookies.signed[:guest_cart_id] = { value: cart.id, expires: 30.days.from_now, httponly: true, secure: request.ssl? }
        end
      end
    end
end
