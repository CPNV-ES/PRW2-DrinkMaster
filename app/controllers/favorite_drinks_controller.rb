class FavoriteDrinksController < ApplicationController
  before_action :set_drink, except: :index

  def index
    @user = User.find(params.expect(:user_id))
    @favorite_drinks = @user.favorite_drinks
  end

  def update
    @drink.favoriters.push(Current.user)
    redirect_back_or_to drinks_url
  end

  def destroy
    @drink.favoriters.delete(Current.user)
    redirect_back_or_to drinks_url
  end

  private
    def set_drink
      @drink = Drink.find(params.expect(:id))
    end
end
