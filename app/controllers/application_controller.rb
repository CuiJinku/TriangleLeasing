class ApplicationController < ActionController::Base
  helper_method :current_lever
  helper_method :current_applicant
  # before_action :authorized
  # helper_method :logged_in?

  def current_applicant
    if session[:applicant_id]
      @current_applicant ||= Applicant.find(session[:applicant_id])
    else
      @current_applicant = nil
    end
  end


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
