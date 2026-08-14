class Api::CategoriesController < ApplicationController
  def index
    categories = Category.order(:name)
    render json: categories
  end

  def create
    category = Category.new(category_params)

    if category.save
      render json: format_expense(category), status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def category_params
    params.require(:category).permit(:name, :emoji)
  end

  def format_expense(category)
    {
      id: category.id,
      name: category.name,
      emoji: category.emoji,
      created_at: category.created_at,
      updated_at: category.updated_at
    }
  end
end
