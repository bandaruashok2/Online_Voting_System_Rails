class SessionsController < ApplicationController
  def new
  end

  def create
    admin = Admin.find_by(username: params[:username])

    if admin && admin.authenticate(params[:password])
      session[:admin_id] = admin.id  # Set session to persist login
      flash[:notice] = "Logged in successfully"
      redirect_to admin_dashboard_path  # Redirect to dashboard
    else
      flash.now[:alert] = "Invalid username or password"
      render :new, status: :unprocessable_entity  # Re-render login form
    end
  end

  def create_voter_session
    voter = Voter.find_by(email: params[:email], voter_id: params[:voter_id])
  
    if voter
      session[:voter_id] = voter.id  # Store voter ID in session
      flash[:notice] = "Logged in successfully"
      redirect_to election_results_path(voter.election_id)
    else
      flash.now[:alert] = "Invalid voter ID or email"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:admin_id] = nil
    flash[:notice] = "Logged out successfully."
    redirect_to root_path
  end
end
