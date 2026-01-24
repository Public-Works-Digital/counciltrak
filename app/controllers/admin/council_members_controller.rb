module Admin
  class CouncilMembersController < BaseController
    before_action :set_municipality
    before_action :set_council_member, only: [ :show, :edit, :update, :destroy ]

    def index
      @council_members = @municipality.council_members.ordered
    end

    def show
    end

    def new
      @council_member = @municipality.council_members.build
    end

    def create
      @council_member = @municipality.council_members.build(council_member_params)
      if @council_member.save
        redirect_to admin_municipality_council_member_path(@municipality, @council_member), notice: "Council member created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @council_member.update(council_member_params)
        redirect_to admin_municipality_council_member_path(@municipality, @council_member), notice: "Council member updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @council_member.destroy
      redirect_to admin_municipality_council_members_path(@municipality), notice: "Council member deleted."
    end

    private

    def set_municipality
      @municipality = Municipality.find_by!(slug: params[:municipality_id])
    end

    def set_council_member
      @council_member = @municipality.council_members.find_by!(slug: params[:id])
    end

    def council_member_params
      params.require(:council_member).permit(
        :first_name, :last_name, :suffix, :title, :seat_type,
        :ward, :party, :email, :phone, :term_start, :term_end,
        :active, :bio, :photo_url, :slug
      )
    end
  end
end
