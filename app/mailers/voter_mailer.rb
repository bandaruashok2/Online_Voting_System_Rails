class VoterMailer < ApplicationMailer
    # default from: 'noreply@yourdomain.com'
    def send_voter_id(voter)
        @voter = voter
        mail(to: @voter.email, subject: "Your Voter ID")
      end
end
