module ReviewsHelper
  def star_rating(rating)
    tag.span("★" * rating + "☆" * (5 - rating), role: 'img', 'aria-label': "#{rating} out of 5 stars")
  end
end
