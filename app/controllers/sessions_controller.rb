class SessionsController < ApplicationController
  skip_before_action :authorized, only: [:new, :create]
  def new
  end

  def create
    applicant = Applicant.find_by(email:params[:email_address])
    agent = Leasingagent.find_by(email:params[:email_address])
    administer = Administer.find_by(email:params[:email_address])
    if (applicant)
      user = applicant
      session[:lever] = 1
      session[:applicant_id] = applicant.id
    elsif(agent)
      user = agent
      session[:lever] = 2
      session[:agent_id] = agent.id
    elsif(administer)
      user = administer
      session[:lever] = 3
      session[:agent_id] = nil
      session[:applicant_id] = nil
      session[:admin_id] = administer.id
    else
      user = nil 
    end


    # user = User.find_by_email_address(params[:email_address])
    if user && user.authenticate(params[:password])
      # session[:user_id] = user.id
      # redirect_to root_url
    else
      flash.now[:alert] = "Email or password is invalid"
      render "new"
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_url
  end
end
