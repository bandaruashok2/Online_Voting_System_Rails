class CandidatesController < ApplicationController
  before_action :set_election
  before_action :set_candidate, only: [:destroy, :remove_candidate]
  before_action :require_voter_login,except:[:new, :create, :remove_candidate]


  def new
    @candidate = @election.candidates.new
  end

  def create
    @election = Election.find(params[:election_id])
    @candidate = @election.candidates.new(candidate_params)
    if @candidate.save
      flash[:success] = "Candidate added successfully!"
      redirect_to election_path(@election)
    else
      flash[:error] = "Error adding candidate."
      render :new
    end
  end

  def index
    @election = Election.find(params[:election_id])

    @candidates = @election.candidates
  end

  def show
    @candidate = @election.candidates.find(params[:id])
  end

  # ✅ Move these methods above `private`
  def remove_candidate
    @election = Election.find(params[:election_id])  # ✅ Find the election first
    @candidate = @election.candidates.find(params[:id])  # ✅ Then find the candidate
    @candidate.destroy
    redirect_to election_path(@election), notice: 'Candidate removed successfully.'
  end

  def destroy
    @candidate.destroy
    redirect_to election_path(@election), notice: 'Candidate removed successfully.'
  end

  private

  def set_election
    @election = Election.find(params[:election_id])
  end

  def set_candidate
    @candidate = @election.candidates.find(params[:id])
  end

  def candidate_params
    params.require(:candidate).permit(:name, :party_id, :party_logo, :election_id)
  end

  def require_voter_login
    unless session[:voter_id]
      redirect_to voter_login_path, alert: "You must log in first!"
    end
  end
end
