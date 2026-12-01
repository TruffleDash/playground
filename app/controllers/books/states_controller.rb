
# frozen_string_literal: true

module Books
  class StatesController < ApplicationController
    before_action :doorkeeper_authorize!

    def update
      book = ::Book.find(params[:book_id])
      event = params.require(:event)

      case event
      when 'submit_for_review'
        authorize! book, to: :submit_for_review?
        book.submit_for_review!
      when 'publish'
        authorize! book, to: :publish?
        book.publish!
      when 'reject'
        authorize! book, to: :reject?
        book.reject!
      when 'revise'
        authorize! book, to: :revise?
        book.revise!
      else
        return head :unprocessable_entity
      end

      render json: book, serializer: BookSerializer
    end
  end
end
