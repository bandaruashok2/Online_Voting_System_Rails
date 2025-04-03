class AdminsController < ApplicationController
  before_action :authenticate_admin, except: [:new, :create] # Allow signup without login

  def new
    @admin = Admin.new
  end
  def dashboard
    @votes = Vote.includes(:party, :voter).order(created_at: :desc).limit(10)
    @total_voters = Voter.count
    @total_votes = Vote.count
    @elections = Election.all.order(created_at: :desc) || []
    @leading_party = Party.joins(:votes).group(:name).order("count_all DESC").count.first&.first || "No votes yet"

    # Fetch the votes per party
    @party_votes = Party.joins(:candidates)
                        .joins("JOIN votes ON votes.candidate_id = candidates.id")
                        .group("parties.name")
                        .count("votes.id")

    @party_names = @party_votes.keys
    @party_vote_counts = @party_votes.values

    
  end

  def create
    @admin = Admin.new(admin_params)
    if @admin.save
      session[:admin_id] = @admin.id  # Auto-login after signup
      flash[:notice] = "Admin registered successfully!"
      redirect_to admin_dashboard_path
    else
      flash.now[:alert] = "Error creating admin account."
      render :new, status: :unprocessable_entity
    end
  end
  def results
    @elections = Election.all
    @parties = Party.all
    @voters = Voter.all
    @votes = Vote.includes(:voter, :candidate).all
    @party_names = @parties.pluck(:name)
    @party_vote_counts = @parties.map { |party| party.votes.count }
    puts "Party Names: #{@party_names.inspect}"
    puts "Vote Counts: #{@party_vote_counts.inspect}"
  end


  def logout
    reset_session  # Clears the admin's session
    redirect_to root_path, notice: "Logged out successfully!"
  end

  def admin_params
    params.require(:admin).permit(:username, :email, :password, :password_confirmation)
  end

  private

  def authenticate_admin
    unless session[:admin_id]
      flash[:alert] = "You must be logged in as an admin"
      redirect_to admin_login_path
    end
  end
end
