module Admin
  class MunicipalitiesController < BaseController
    before_action :set_municipality, only: [ :show, :edit, :update, :destroy ]

    def index
      @municipalities = Municipality.ordered
    end

    def show
    end

    def new
      @municipality = Municipality.new
    end

    def create
      @municipality = Municipality.new(municipality_params)
      if @municipality.save
        redirect_to admin_municipality_path(@municipality), notice: "Municipality created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @municipality.update(municipality_params)
        redirect_to admin_municipality_path(@municipality), notice: "Municipality updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @municipality.destroy
      redirect_to admin_municipalities_path, notice: "Municipality deleted."
    end

    private

    def set_municipality
      @municipality = Municipality.find_by!(slug: params[:id])
    end

    def municipality_params
      params.require(:municipality).permit(
        :name, :state, :county, :website, :population,
        :government_type, :council_size, :ward_count, :timezone, :slug
      )
    end
  end
end
