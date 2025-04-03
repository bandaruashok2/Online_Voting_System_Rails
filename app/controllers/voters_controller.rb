class VotersController < ApplicationController
  before_action :set_election, only: [:new, :create]
  before_action :authenticate_admin!, only: [:new, :create] 

  def index
    @voters = Voter.all.order(created_at: :desc)  # Fetch all voters
  end
  
  def new
    @voter = @election.voters.new
  end


  

  def create
    @election = Election.find(params[:voter][:election_id]) rescue nil
  
    unless @election
      flash[:alert] = "Invalid election selection. Please try again."
      redirect_to new_voter_path and return
    end
  
    existing_voter = @election.voters.find_by(email: params[:voter][:email])
  
    if existing_voter
      flash[:alert] = "You are already registered! Please log in with your voter ID."
      redirect_to voter_login_path
    else
      @voter = @election.voters.new(voter_params)
      @voter.voter_id = rand(1000..9999).to_s  # Generate a unique 4-digit voter ID
  
      if @voter.save
        # Send voter ID email to the voter's provided email
        VoterMailer.send_voter_id(@voter).deliver_now 
  
        flash[:notice] = "Voter registered successfully. Check your email for the voter ID."
        redirect_to voter_created_path(@voter)  # Redirect to the voter confirmation page
      else
        flash[:alert] = "Registration failed. Please check the details."
        render :new, status: :unprocessable_entity
      end
    end
  end
  
  

  def login_form
  end

  def login
    voter = Voter.find_by(name: params[:name], voter_id: params[:voter_id])
  
    if voter && voter.election
      session[:voter_id] = voter.id
      flash[:notice] = "Login successful!"
      redirect_to election_election_voting_page_path(voter.election_id)

    else
      flash[:alert] = "Invalid credentials. Please try again."
      redirect_to voter_login_path
    end
  end
  

  def logout
    session[:voter_id] = nil
    flash[:notice] = "Logged out successfully."
    redirect_to voter_login_path
  end

  def destroy
    @voter = Voter.find(params[:id])
    
    if @voter.destroy
      flash[:notice] = "Voter deleted successfully."
    else
      flash[:alert] = "Failed to delete voter."
    end

    redirect_to voters_path
  end

  def voter_created
    @voter = Voter.find(params[:id])
  end

  private

  
  def set_election
    if params[:election_id].present?
      @election = Election.find(params[:election_id])
    else
      @election = Election.last  # Fallback to the most recent election
    end
  end

  def voter_params
    params.require(:voter).permit(:name, :age, :gender, :email, :election_id)
  end
end
