class CouncilMembersController < ApplicationController
  allow_unauthenticated_access

  def show
    @municipality = Municipality.find_by!(slug: params[:municipality_id])
    @council_member = @municipality.council_members.find_by!(slug: params[:id])
  end
end
