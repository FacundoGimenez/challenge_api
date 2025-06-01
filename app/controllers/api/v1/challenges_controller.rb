module Api
  module V1
    class ChallengesController < ApplicationController

      def index
        @challenges = Challenge.all
        render json: @challenges, status: :ok
      end

      def show
        @challenge = Challenge.find_by(id: params[:id])
        if @challenge
          render json: @challenge, status: :ok
        else
          render json: 'Challenge not found', status: :not_found
        end
      end

      def create
        @challenge = Challenge.new(permitted_params)
        if @challenge.valid?
          @challenge.save!
          render json: @challenge, status: :created
        else
          render json: 'There was an error creating the challenge', status: :bad_request
        end
      end

      def active
        @challenges = Challenge.active
        if @challenges
          render json: @challenges, status: :ok
        else
          render json: 'There are no active challenges', status: :not_found
        end
      end

      private

      def permitted_params
        params[:challenge].permit(:title, :description, :start_date, :end_date)
      end
    end
  end
end