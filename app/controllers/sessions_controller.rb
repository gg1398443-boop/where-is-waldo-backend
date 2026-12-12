class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { render json: { message: "failed" }, status: :too_many_requests }

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
      render json: { message: "ok" }, status: :ok
    else
      render json: { message: "failed" }, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_session
    render json: { message: "ok" }, status: :ok
  end
end
