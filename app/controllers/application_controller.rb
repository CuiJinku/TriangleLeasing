class ApplicationController < ActionController::Base
  helper_method :current_lever
  # before_action :authorized
  # helper_method :logged_in?

  def current_lever
    @current_lever = session[:lever]
  end

  # def logged_in?
  #   !current_user.nil?
  # end
  #
  # def authorized
  #   redirect_to  unless logged_in?
  # end


end
