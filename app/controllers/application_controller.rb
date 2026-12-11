class ApplicationController < ActionController::API
  include AbstractController::Helpers
  include ActionController::Cookies
  include ActionController::RequestForgeryProtection
  
  include Authentication
end
