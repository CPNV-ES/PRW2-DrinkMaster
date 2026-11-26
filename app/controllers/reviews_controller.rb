class ReviewsController < ApplicationController
  before_action :set_drink
  before_action :set_review, only: [:show, :edit, :update, :destroy]

  # GET /reviews/1
  def show
  end

  # GET /reviews/new
  def new
    @review = Review.new
  end

  # GET /reviews/1/edit
  def edit
  end

  # POST /reviews
  def create
    @review = @drink.reviews.new(review_params)
    @review.author = Current.user

    if @review.save
      redirect_to @drink, notice: "Review was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /reviews/1
  def update
    if @review.update(review_params)
      redirect_to @drink, notice: "Review was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /reviews/1
  def destroy
    @review.destroy!
    redirect_to @drink, notice: "Review was successfully destroyed.", status: :see_other
  end

  private
    def set_drink
      @drink = Drink.find(params.expect(:drink_id))
    end

    def set_review
      @review = @drink.reviews.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def review_params
      params.expect(review: [:comment, :rating])
    end
end
