class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_voter
  helper_method :current_admin, :admin_logged_in?

  def current_admin
    @current_admin ||= Admin.find(session[:admin_id]) if session[:admin_id]
  end

  def admin_logged_in?
    !!current_admin
  end

  def authenticate_admin!
    unless admin_logged_in?
      flash[:alert] = "You must be logged in as an admin to access this page."
      redirect_to admin_login_path 
    end
  end

  def current_voter
    @current_voter ||= Voter.find_by(id: session[:voter_id]) if session[:voter_id]
  end
end
