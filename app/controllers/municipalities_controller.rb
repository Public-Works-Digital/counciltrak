class MunicipalitiesController < ApplicationController
  allow_unauthenticated_access

  def index
    @municipalities = Municipality.ordered
  end

  def show
    @municipality = Municipality.find_by!(slug: params[:id])
    @council_members = @municipality.council_members.active.ordered
  end
end
