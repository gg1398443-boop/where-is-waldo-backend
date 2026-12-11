class CsrfController < ApplicationController
  allow_unauthenticated_access only: %i[ show ]

  def show
    render json: { token: form_authenticity_token }
  end
end
