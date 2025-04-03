class VotesController < ApplicationController
  before_action :require_voter_login
  before_action :require_admin_login, only: [:index]

  def index
    @votes = Vote.includes(:voter, :party).order(created_at: :desc).limit(10)  
  end


  
  def new
    @election = Election.find(params[:election_id])
    @candidates = @election.candidates
  
    if session[:voter_id].nil?
      redirect_to root_path, alert: "Please log in to vote."
      return
    end
  
    @voter = Voter.find(session[:voter_id])
    existing_vote = Vote.where(voter_id: @voter.id, candidate_id: @candidates.pluck(:id)).exists?
  
    if existing_vote
      flash[:notice] = "You have already voted."
      redirect_to election_results_path(@election)
    else
      Rails.logger.debug "Voter #{@voter.id} has not voted yet. Displaying voting page."
      render 'new'
    end
  end
  
  def create
    @election = Election.find(params[:election_id])
    @voter = Voter.find(params[:vote][:voter_id])
    @candidates = @election.candidates
  
    # Check if voter has already voted in this election
    existing_vote = Vote.find_by(voter_id: @voter.id, election_id: @election.id)
  
    if existing_vote
      redirect_to root_path, alert: "You have already voted in this election!"
      return
    end
  
    candidate = Candidate.find(params[:vote][:candidate_id])
    @vote = Vote.new(voter_id: @voter.id, candidate_id: candidate.id, party_id: candidate.party_id, election_id: @election.id)
  
    if @vote.save
      redirect_to vote_success_path(vote_id: @vote.id), notice: "Your vote has been cast successfully!"
    else
      puts @vote.errors.full_messages # Debugging: Print errors to the console
      render :new, status: :unprocessable_entity
    end
  end


  def results
    @election = Election.find(params[:id])
    @candidates = @election.candidates
  
    if session[:voter_id].present?
      @voter = Voter.find_by(id: session[:voter_id])
      @voter_votes = Vote.includes(:candidate).where(voter_id: @voter.id)
  
      Rails.logger.debug "Session Voter ID: #{session[:voter_id]}"
      Rails.logger.debug "Voter Found: #{@voter.inspect}"
      Rails.logger.debug "Voter Votes: #{@voter_votes.inspect}"
    else
      @voter_votes = []
      Rails.logger.debug "No voter session found"
    end
  
    @results = @candidates.map do |candidate|
      {
        candidate: candidate,
        party: candidate.party,
        total_votes: Vote.where(candidate_id: candidate.id).count
      }
    end
  
    render 'results'
  end
  
  

  def success
    @vote = Vote.find_by(id: params[:vote_id])
    if @vote.nil?
      redirect_to root_path, alert: "No vote found!"
    end
  end
  

  private

  def require_admin_login
    unless session[:admin_id]
      flash[:alert] = "You must be logged in as an admin to view votes."
      redirect_to admin_login_path
    end
  end

  def vote_params
    params.require(:vote).permit(:voter_id, :candidate_id)
  end

  def require_voter_login
    unless session[:voter_id]
      flash[:alert] = "You must be logged in to vote."
      redirect_to voter_login_path
    end
  end
end
