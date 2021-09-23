class ApplicationController < ActionController::Base
  helper_method :current_applicant


  def current_applicant
    if session[:applicant_id]
      @current_applicant ||= Applicant.find(session[:applicant_id])
    else
      @current_applicant = nil
    end
  end


end
